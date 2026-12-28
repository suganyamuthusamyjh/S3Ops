import re
from math import sqrt
from typing import Protocol
import logging


logger = logging.getLogger(__name__)


class EmbeddingModel(Protocol):
    def encode(self, text: str, normalize_embeddings: bool = True):
        ...

    def get_sentence_embedding_dimension(self) -> int:
        ...


def _load_sentence_transformer(model_name: str, allow_remote_download: bool = False) -> EmbeddingModel:
    try:
        from sentence_transformers import SentenceTransformer
    except ImportError as exc:  # pragma: no cover - dependency error surfaced at startup
        raise RuntimeError(
            "sentence-transformers is required for EmbeddingService. Install backend requirements."
        ) from exc

    try:
        # Local-first load avoids slow network retries on restricted environments.
        return SentenceTransformer(model_name, local_files_only=True)
    except Exception as local_exc:
        if allow_remote_download:
            try:
                return SentenceTransformer(model_name)
            except Exception as remote_exc:
                logger.warning(
                    "Embedding model load failed (local and remote). Falling back to deterministic model. "
                    "local_error=%s remote_error=%s",
                    local_exc,
                    remote_exc,
                )
                return _FallbackEmbeddingModel()

        logger.warning(
            "Embedding model not found locally and remote download is disabled. "
            "Falling back to deterministic model. local_error=%s",
            local_exc,
        )
        return _FallbackEmbeddingModel()


class _FallbackEmbeddingModel:
    def __init__(self, dim: int = 384) -> None:
        self._dim = dim

    def get_sentence_embedding_dimension(self) -> int:
        return self._dim

    def encode(self, text: str, normalize_embeddings: bool = True) -> list[float]:
        vec = [0.0] * self._dim
        for token in text.split():
            idx = hash(token) % self._dim
            vec[idx] += 1.0

        if not normalize_embeddings:
            return vec

        norm = sqrt(sum(v * v for v in vec))
        if norm == 0:
            return vec
        return [v / norm for v in vec]


class EmbeddingService:
    def __init__(
        self,
        model_name: str = "sentence-transformers/all-MiniLM-L6-v2",
        allow_remote_download: bool = False,
        model: EmbeddingModel | None = None,
    ) -> None:
        self._model = (
            model
            if model is not None
            else _load_sentence_transformer(model_name, allow_remote_download=allow_remote_download)
        )
        self.dim = int(self._model.get_sentence_embedding_dimension())

    def embed(self, text: str) -> list[float]:
        vec = [0.0] * self.dim
        tokens = re.findall(r"[a-zA-Z0-9_]+", text.lower())
        if not tokens:
            return vec

        encoded = self._model.encode(" ".join(tokens), normalize_embeddings=True)
        if hasattr(encoded, "tolist"):
            values = encoded.tolist()
        else:
            values = list(encoded)
        return [float(v) for v in values]

    @staticmethod
    def cosine_similarity(a: list[float], b: list[float]) -> float:
        if len(a) != len(b):
            return 0.0
        return sum(x * y for x, y in zip(a, b))
