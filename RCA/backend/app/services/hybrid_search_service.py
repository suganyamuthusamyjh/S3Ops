from threading import RLock

from app.db.vector_store import VectorRecord, VectorStore
from app.models.schemas import Incident, RetrievalItem
from app.services.bm25_service import BM25Service
from app.services.chunking_service import ChunkingService
from app.services.embedding_service import EmbeddingService
from app.services.reranker_service import RerankerService


class HybridSearchService:
    def __init__(
        self,
        chunking_service: ChunkingService,
        embedding_service: EmbeddingService,
        vector_store: VectorStore,
        bm25_service: BM25Service,
        reranker_service: RerankerService,
        top_k_bm25: int,
        top_k_vector: int,
        top_k_rerank: int,
    ) -> None:
        self.chunking_service = chunking_service
        self.embedding_service = embedding_service
        self.vector_store = vector_store
        self.bm25_service = bm25_service
        self.reranker_service = reranker_service
        self.top_k_bm25 = top_k_bm25
        self.top_k_vector = top_k_vector
        self.top_k_rerank = top_k_rerank
        self.chunk_map: dict[str, dict] = {}
        self._lock = RLock()

    def ingest(self, incidents: list[Incident], reset_index: bool = False) -> None:
        with self._lock:
            self._ingest_internal(incidents, reset_index=reset_index)

    def rebuild_index(self, incidents: list[Incident]) -> None:
        with self._lock:
            self._ingest_internal(incidents, reset_index=True)

    def _ingest_internal(self, incidents: list[Incident], reset_index: bool) -> None:
        if reset_index:
            self.vector_store.reset()
        self.chunk_map = {}
        docs_for_bm25: list[tuple[str, str]] = []

        for incident in incidents:
            incident_data = incident.model_dump(mode="json")
            text = self.chunking_service.build_knowledge_text(incident_data)
            remediation_note = incident.resolution or incident.work_notes or incident.comments or ""
            metadata = {
                "ci_name": incident.ci_name,
                "category": incident.category,
                "priority": incident.priority,
                "assignment_group": incident.assignment_group,
                "application_name": incident.application_name,
                "resolution": incident.resolution,
                "work_notes": incident.work_notes,
                "comments": incident.comments,
                "remediation_note": remediation_note,
            }
            chunks = self.chunking_service.chunk_text(incident.incident_id, text, metadata)
            for chunk in chunks:
                vector = self.embedding_service.embed(chunk.text)
                record = VectorRecord(
                    chunk_id=chunk.chunk_id,
                    incident_id=chunk.incident_id,
                    text=chunk.text,
                    vector=vector,
                    metadata=chunk.metadata,
                )
                self.vector_store.upsert(record)
                self.chunk_map[chunk.chunk_id] = {
                    "chunk_id": chunk.chunk_id,
                    "incident_id": chunk.incident_id,
                    "text": chunk.text,
                    "metadata": chunk.metadata,
                }
                docs_for_bm25.append((chunk.chunk_id, chunk.text))

        self.bm25_service.fit(docs_for_bm25)

    def search(
        self,
        query: str,
        assignment_group: str | None = None,
        application_name: str | None = None,
        ci_name: str | None = None,
        category: str | None = None,
        priority: str | None = None,
        result_limit: int | None = None,
    ) -> list[RetrievalItem]:
        with self._lock:
            bm25_results = self.bm25_service.query(query, top_k=self.top_k_bm25)
            query_vector = self.embedding_service.embed(query)
            vector_results = self.vector_store.query(query_vector, top_k=self.top_k_vector)

            merged: dict[str, dict] = {}

            for chunk_id, score in bm25_results:
                chunk = self.chunk_map.get(chunk_id)
                if chunk and self._passes_filters(
                    chunk["metadata"],
                    assignment_group,
                    application_name,
                    ci_name,
                    category,
                    priority,
                ):
                    merged[chunk_id] = {
                        **chunk,
                        "score": float(score),
                        "source": "bm25",
                    }

            for record, score in vector_results:
                chunk = self.chunk_map.get(record.chunk_id)
                if not chunk:
                    continue
                if not self._passes_filters(
                    chunk["metadata"],
                    assignment_group,
                    application_name,
                    ci_name,
                    category,
                    priority,
                ):
                    continue
                if record.chunk_id in merged:
                    merged[record.chunk_id]["score"] = max(merged[record.chunk_id]["score"], float(score))
                    merged[record.chunk_id]["source"] = "hybrid"
                else:
                    merged[record.chunk_id] = {
                        **chunk,
                        "score": float(score),
                        "source": "vector",
                    }

            top_k = self.top_k_rerank if result_limit is None else max(1, int(result_limit))
            reranked = self.reranker_service.rerank(query, list(merged.values()), top_k=top_k)

            result: list[RetrievalItem] = []
            for item in reranked:
                result.append(
                    RetrievalItem(
                        incident_id=item["incident_id"],
                        chunk_id=item["chunk_id"],
                        score=float(item.get("rerank_score", item.get("score", 0.0))),
                        source=item.get("source", "hybrid"),
                        text=item["text"],
                        metadata=item.get("metadata", {}),
                    )
                )
            return result

    @staticmethod
    def _passes_filters(
        metadata: dict,
        assignment_group: str | None,
        application_name: str | None,
        ci_name: str | None,
        category: str | None,
        priority: str | None,
    ) -> bool:
        if assignment_group and metadata.get("assignment_group") != assignment_group:
            return False
        if application_name and metadata.get("application_name") != application_name:
            return False
        if ci_name and metadata.get("ci_name") != ci_name:
            return False
        if category and metadata.get("category") != category:
            return False
        if priority and metadata.get("priority") != priority:
            return False
        return True
