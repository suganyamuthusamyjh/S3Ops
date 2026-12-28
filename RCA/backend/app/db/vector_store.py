from dataclasses import dataclass
import os
from pathlib import Path


try:
    import chromadb  # type: ignore
except Exception:  # pragma: no cover - optional dependency
    chromadb = None

if os.getenv("DISABLE_CHROMA", "false").strip().lower() == "true":
    chromadb = None


@dataclass
class VectorRecord:
    chunk_id: str
    incident_id: str
    text: str
    vector: list[float]
    metadata: dict


class InMemoryVectorStore:
    def __init__(self) -> None:
        self.records: dict[str, VectorRecord] = {}

    def upsert(self, record: VectorRecord) -> None:
        self.records[record.chunk_id] = record

    def query(self, vector: list[float], top_k: int = 20) -> list[tuple[VectorRecord, float]]:
        scored: list[tuple[VectorRecord, float]] = []
        for record in self.records.values():
            score = sum(a * b for a, b in zip(vector, record.vector))
            scored.append((record, score))
        scored.sort(key=lambda x: x[1], reverse=True)
        return scored[:top_k]

    def all(self) -> list[VectorRecord]:
        return list(self.records.values())


class VectorStore:
    def __init__(self, persist_dir: Path, collection_name: str = "resolved_incidents") -> None:
        self._fallback = InMemoryVectorStore()
        self._chroma_collection = None
        self._client = None
        self._collection_name = collection_name

        if chromadb is not None:
            try:
                persist_dir.mkdir(parents=True, exist_ok=True)
                self._client = chromadb.PersistentClient(path=str(persist_dir))
                self._chroma_collection = self._client.get_or_create_collection(collection_name)
            except Exception:
                # If Chroma cannot initialize (state corruption or client lifecycle issue),
                # keep service available using in-memory fallback.
                self._client = None
                self._chroma_collection = None

    def _ensure_chroma_collection(self) -> bool:
        if self._client is None:
            return False
        self._chroma_collection = self._client.get_or_create_collection(self._collection_name)
        return self._chroma_collection is not None

    def _disable_chroma(self) -> None:
        self._chroma_collection = None

    def _recover_or_disable_chroma(self) -> bool:
        try:
            return self._ensure_chroma_collection()
        except Exception:
            self._disable_chroma()
            return False

    def upsert(self, record: VectorRecord) -> None:
        self._fallback.upsert(record)
        if self._chroma_collection is None:
            return
        try:
            self._chroma_collection.upsert(
                ids=[record.chunk_id],
                documents=[record.text],
                embeddings=[record.vector],
                metadatas=[{**record.metadata, "incident_id": record.incident_id}],
            )
        except Exception:
            # Chroma can briefly return NotFound during collection reset/compaction windows.
            if not self._recover_or_disable_chroma():
                return
            try:
                self._chroma_collection.upsert(
                    ids=[record.chunk_id],
                    documents=[record.text],
                    embeddings=[record.vector],
                    metadatas=[{**record.metadata, "incident_id": record.incident_id}],
                )
            except Exception:
                # If recovery fails, keep serving from in-memory fallback.
                self._disable_chroma()

    def query(self, vector: list[float], top_k: int = 20) -> list[tuple[VectorRecord, float]]:
        if self._chroma_collection is None:
            return self._fallback.query(vector, top_k=top_k)
        try:
            result = self._chroma_collection.query(query_embeddings=[vector], n_results=top_k)
        except Exception:
            if not self._recover_or_disable_chroma():
                return self._fallback.query(vector, top_k=top_k)
            try:
                result = self._chroma_collection.query(query_embeddings=[vector], n_results=top_k)
            except Exception:
                self._disable_chroma()
                return self._fallback.query(vector, top_k=top_k)

        ids = result.get("ids", [[]])[0]
        docs = result.get("documents", [[]])[0]
        distances = result.get("distances", [[]])[0]
        metadatas = result.get("metadatas", [[]])[0]

        scored: list[tuple[VectorRecord, float]] = []
        for idx, chunk_id in enumerate(ids):
            metadata = metadatas[idx] if idx < len(metadatas) and metadatas[idx] else {}
            incident_id = str(metadata.get("incident_id", ""))
            text = docs[idx] if idx < len(docs) else ""
            distance = float(distances[idx]) if idx < len(distances) else 1.0
            score = 1.0 / (1.0 + distance)
            record = VectorRecord(
                chunk_id=chunk_id,
                incident_id=incident_id,
                text=text,
                vector=vector,
                metadata=dict(metadata),
            )
            scored.append((record, score))
        return scored

    def all(self) -> list[VectorRecord]:
        return self._fallback.all()

    def reset(self) -> None:
        self._fallback.records = {}

        if self._chroma_collection is None or self._client is None:
            return

        try:
            self._client.delete_collection(name=self._collection_name)
        except Exception:
            pass
        if not self._recover_or_disable_chroma():
            return

    def drop_collection(self) -> None:
        self._fallback.records = {}
        if self._client is None:
            self._chroma_collection = None
            return

        try:
            self._client.delete_collection(name=self._collection_name)
        except Exception:
            pass
        self._chroma_collection = None

    def delete_by_incident_ids(self, incident_ids: list[str]) -> int:
        """Delete all chunks belonging to the given incident IDs. Returns count deleted."""
        if not incident_ids:
            return 0
        id_set = set(incident_ids)
        to_delete = [cid for cid, r in self._fallback.records.items() if r.incident_id in id_set]
        for cid in to_delete:
            del self._fallback.records[cid]
        deleted = len(to_delete)

        if self._chroma_collection is not None:
            try:
                result = self._chroma_collection.get(where={"incident_id": {"$in": list(id_set)}})
                ids = result.get("ids", [])
                if ids:
                    self._chroma_collection.delete(ids=ids)
                    deleted = max(deleted, len(ids))
            except Exception:
                pass
        return deleted

    def count(self) -> int:
        if self._chroma_collection is None:
            return len(self._fallback.records)
        try:
            return int(self._chroma_collection.count())
        except Exception:
            self._disable_chroma()
            return len(self._fallback.records)

    def mode(self) -> str:
        return "chroma" if self._chroma_collection is not None else "in-memory"

    def list_chunks(
        self,
        limit: int = 10,
        offset: int = 0,
        incident_id: str | None = None,
        include_embeddings: bool = False,
        embedding_preview_dims: int = 8,
    ) -> list[dict]:
        safe_limit = max(1, min(limit, 200))
        safe_offset = max(0, offset)

        if self._chroma_collection is None:
            records = self._fallback.all()
            if incident_id:
                records = [record for record in records if record.incident_id == incident_id]
            page = records[safe_offset : safe_offset + safe_limit]

            result: list[dict] = []
            for record in page:
                item = {
                    "chunk_id": record.chunk_id,
                    "incident_id": record.incident_id,
                    "text": record.text,
                    "char_count": len(record.text),
                    "metadata": record.metadata,
                }
                if include_embeddings:
                    item["embedding_preview"] = [float(v) for v in record.vector[:embedding_preview_dims]]
                    item["embedding_dim"] = len(record.vector)
                result.append(item)
            return result

        include = ["documents", "metadatas"]
        if include_embeddings:
            include.append("embeddings")

        where = {"incident_id": incident_id} if incident_id else None
        try:
            payload = self._chroma_collection.get(
                where=where,
                limit=safe_limit,
                offset=safe_offset,
                include=include,
            )
        except Exception:
            self._disable_chroma()
            return self.list_chunks(
                limit=safe_limit,
                offset=safe_offset,
                incident_id=incident_id,
                include_embeddings=include_embeddings,
                embedding_preview_dims=embedding_preview_dims,
            )

        ids = payload.get("ids", [])
        docs = payload.get("documents", [])
        metas = payload.get("metadatas", [])
        vectors = payload.get("embeddings", []) if include_embeddings else []

        result: list[dict] = []
        for idx, chunk_id in enumerate(ids):
            text = docs[idx] if idx < len(docs) and docs[idx] else ""
            metadata = metas[idx] if idx < len(metas) and metas[idx] else {}
            record_incident_id = str(metadata.get("incident_id", ""))
            item = {
                "chunk_id": chunk_id,
                "incident_id": record_incident_id,
                "text": text,
                "char_count": len(text),
                "metadata": dict(metadata),
            }

            if include_embeddings:
                vec = vectors[idx] if idx < len(vectors) and vectors[idx] is not None else []
                item["embedding_preview"] = [float(v) for v in list(vec)[:embedding_preview_dims]]
                item["embedding_dim"] = len(vec)

            result.append(item)
        return result
