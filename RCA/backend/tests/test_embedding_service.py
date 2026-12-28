from app.services.embedding_service import EmbeddingService


class FakeEmbeddingModel:
    def get_sentence_embedding_dimension(self) -> int:
        return 4

    def encode(self, text: str, normalize_embeddings: bool = True) -> list[float]:
        assert normalize_embeddings is True
        return [0.1, 0.2, 0.3, 0.4]


def test_embedding_service_returns_zero_vector_for_empty_text() -> None:
    service = EmbeddingService(model=FakeEmbeddingModel())
    vector = service.embed("   ")

    assert vector == [0.0, 0.0, 0.0, 0.0]


def test_embedding_service_returns_model_vector() -> None:
    service = EmbeddingService(model=FakeEmbeddingModel())
    vector = service.embed("router link flapping")

    assert vector == [0.1, 0.2, 0.3, 0.4]
    assert len(vector) == 4
