from pathlib import Path

import app.db.vector_store as vector_store_module
from app.db.vector_store import VectorRecord, VectorStore


class FakeCollection:
    def __init__(self) -> None:
        self.upsert_calls: list[dict] = []

    def upsert(self, ids, documents, embeddings, metadatas) -> None:
        self.upsert_calls.append(
            {
                "ids": ids,
                "documents": documents,
                "embeddings": embeddings,
                "metadatas": metadatas,
            }
        )


class FakeClient:
    def __init__(self, collection: FakeCollection) -> None:
        self._collection = collection

    def get_or_create_collection(self, _name: str) -> FakeCollection:
        return self._collection


class FakeChromaModule:
    def __init__(self, collection: FakeCollection) -> None:
        self._collection = collection

    def PersistentClient(self, path: str) -> FakeClient:
        assert isinstance(path, str)
        return FakeClient(self._collection)


class FailingChromaModule:
    class _Failure(Exception):
        pass

    def PersistentClient(self, _path: str):
        raise self._Failure("init failed")


def test_vector_store_upsert_persists_chunk_to_chroma(monkeypatch, tmp_path: Path) -> None:
    collection = FakeCollection()
    monkeypatch.setattr(vector_store_module, "chromadb", FakeChromaModule(collection))

    store = VectorStore(tmp_path)
    record = VectorRecord(
        chunk_id="INC1-0",
        incident_id="INC1",
        text="Interface reset observed on core switch",
        vector=[0.1, 0.2, 0.3],
        metadata={"category": "network", "priority": "P2"},
    )

    store.upsert(record)

    assert len(collection.upsert_calls) == 1
    payload = collection.upsert_calls[0]
    assert payload["ids"] == ["INC1-0"]
    assert payload["documents"] == ["Interface reset observed on core switch"]
    assert payload["embeddings"] == [[0.1, 0.2, 0.3]]
    assert payload["metadatas"] == [{"category": "network", "priority": "P2", "incident_id": "INC1"}]


def test_vector_store_falls_back_to_memory_when_chroma_init_fails(monkeypatch, tmp_path: Path) -> None:
    monkeypatch.setattr(vector_store_module, "chromadb", FailingChromaModule())

    store = VectorStore(tmp_path)
    record = VectorRecord(
        chunk_id="INC2-0",
        incident_id="INC2",
        text="Recovered via fallback",
        vector=[0.2, 0.1, 0.0],
        metadata={"category": "platform", "priority": "P3"},
    )

    store.upsert(record)

    assert store.mode() == "in-memory"
    assert store.count() == 1
    queried = store.query([0.2, 0.1, 0.0], top_k=1)
    assert queried
    assert queried[0][0].chunk_id == "INC2-0"
