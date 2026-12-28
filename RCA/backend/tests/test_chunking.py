from app.services.chunking_service import ChunkingService


def test_chunking_respects_max_size() -> None:
    service = ChunkingService(chunk_size=120, overlap=20)
    text = "A" * 260
    chunks = service.chunk_text("INCX", text, {"category": "network"})

    assert chunks
    assert all(len(chunk.text) <= 120 for chunk in chunks)
