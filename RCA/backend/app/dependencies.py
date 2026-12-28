from functools import lru_cache
import logging
from datetime import datetime, timezone
from threading import RLock

from app.config import settings
from app.db.feedback_store import FeedbackStore
from app.db.vector_store import VectorStore
from app.services.bm25_service import BM25Service
from app.services.chunking_service import ChunkingService
from app.services.confidence_engine import ConfidenceEngine
from app.services.data_loader import DataLoader
from app.services.embedding_service import EmbeddingService
from app.services.hybrid_search_service import HybridSearchService
from app.services.multi_agent_rca import RCAService
from app.services.reranker_service import RerankerService
from app.services.azure_openai_service import AzureOpenAIService

logger = logging.getLogger(__name__)


class ServiceContainer:
    def __init__(self) -> None:
        self._refresh_lock = RLock()
        self.last_refresh_at_utc: str | None = None
        self.last_refresh_status: str = "never-run"
        self.last_refresh_message: str = ""

        self.data_loader = DataLoader(settings)
        self.chunking_service = ChunkingService(settings.chunk_size, settings.chunk_overlap)

        self._embedding_service: EmbeddingService | None = None
        self._vector_store: VectorStore | None = None
        self._bm25_service: BM25Service | None = None
        self._reranker_service: RerankerService | None = None
        self._hybrid_search_service: HybridSearchService | None = None

        self.confidence_engine = ConfidenceEngine()
        self.feedback_store = FeedbackStore(settings.sqlite_path)
        self._rca_service: RCAService | None = None
        self._llm_service: AzureOpenAIService | None = None

        if settings.startup_reindex_enabled:
            self.refresh_retrieval_index(reason="startup")
        else:
            self.last_refresh_status = "deferred"
            self.last_refresh_message = "startup reindex disabled"

    @property
    def embedding_service(self) -> EmbeddingService:
        if self._embedding_service is None:
            self._embedding_service = EmbeddingService(
                model_name=settings.embedding_model_name,
                allow_remote_download=settings.embedding_allow_remote_download,
            )
        return self._embedding_service

    @property
    def vector_store(self) -> VectorStore:
        if self._vector_store is None:
            self._vector_store = VectorStore(
                persist_dir=settings.chroma_persist_dir,
                collection_name=settings.chroma_collection_name,
            )
        return self._vector_store

    @property
    def bm25_service(self) -> BM25Service:
        if self._bm25_service is None:
            self._bm25_service = BM25Service()
        return self._bm25_service

    @property
    def reranker_service(self) -> RerankerService:
        if self._reranker_service is None:
            self._reranker_service = RerankerService()
        return self._reranker_service

    @property
    def hybrid_search_service(self) -> HybridSearchService:
        if self._hybrid_search_service is None:
            self._hybrid_search_service = HybridSearchService(
                chunking_service=self.chunking_service,
                embedding_service=self.embedding_service,
                vector_store=self.vector_store,
                bm25_service=self.bm25_service,
                reranker_service=self.reranker_service,
                top_k_bm25=settings.top_k_bm25,
                top_k_vector=settings.top_k_vector,
                top_k_rerank=settings.top_k_rerank,
            )
        return self._hybrid_search_service

    @property
    def llm_service(self) -> AzureOpenAIService:
        if self._llm_service is None:
            self._llm_service = AzureOpenAIService(
                api_key=settings.azure_openai_api_key,
                endpoint=settings.azure_openai_endpoint,
                deployment=settings.azure_openai_deployment,
                api_version=settings.azure_openai_api_version,
                system_prompt=settings.llm_system_prompt,
            )
        return self._llm_service

    @property
    def rca_service(self) -> RCAService:
        if self._rca_service is None:
            self._rca_service = RCAService(
                confidence_engine=self.confidence_engine,
                llm_service=self.llm_service,
            )
        return self._rca_service

    def refresh_retrieval_index(self, reason: str = "manual") -> dict:
        with self._refresh_lock:
            try:
                self.data_loader.reload()
                historical = self.data_loader.historical_incidents()
                self.hybrid_search_service.rebuild_index(historical)

                self.last_refresh_at_utc = datetime.now(timezone.utc).isoformat()
                self.last_refresh_status = "ok"
                self.last_refresh_message = (
                    f"source={self.data_loader.data_source} incidents={len(self.data_loader.list_incidents())} "
                    f"historical={len(historical)} chunks={self.vector_store.count()} reason={reason}"
                )
                logger.info("Refresh complete: %s", self.last_refresh_message)
            except Exception as exc:
                self.last_refresh_at_utc = datetime.now(timezone.utc).isoformat()
                self.last_refresh_status = "failed"
                self.last_refresh_message = f"reason={reason} error={exc}"
                logger.exception("Refresh failed: %s", exc)
                raise

            return {
                "status": self.last_refresh_status,
                "timestamp_utc": self.last_refresh_at_utc,
                "message": self.last_refresh_message,
                "data_source": self.data_loader.data_source,
                "incidents": len(self.data_loader.list_incidents()),
                "historical": len(historical),
                "chunks": self.vector_store.count(),
                "store_mode": self.vector_store.mode(),
            }

    def refresh_status(self) -> dict:
        chunk_count = self._vector_store.count() if self._vector_store is not None else 0
        store_mode = self._vector_store.mode() if self._vector_store is not None else "not-initialized"
        return {
            "status": self.last_refresh_status,
            "timestamp_utc": self.last_refresh_at_utc,
            "message": self.last_refresh_message,
            "data_source": self.data_loader.data_source,
            "incidents": len(self.data_loader.list_incidents()),
            "chunks": chunk_count,
            "store_mode": store_mode,
        }


@lru_cache
def get_container() -> ServiceContainer:
    return ServiceContainer()
