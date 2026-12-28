import os
from pathlib import Path

from pydantic_settings import BaseSettings, SettingsConfigDict

BACKEND_DIR = Path(__file__).resolve().parents[1]
S3OPS_DIR = BACKEND_DIR.parent.parent
# APP_ENV (e.g. dev / prod) selects backend/.env.<APP_ENV>, layered on top of backend/.env.
APP_ENV = os.getenv("APP_ENV", "").strip().lower()
ENV_FILES = (
    S3OPS_DIR / ".env",
    BACKEND_DIR / ".env",
) + ((BACKEND_DIR / f".env.{APP_ENV}",) if APP_ENV else ())


class Settings(BaseSettings):
    model_config = SettingsConfigDict(
        env_file=ENV_FILES,
        env_file_encoding="utf-8",
        extra="ignore",
    )

    app_name: str = "RCA Agent PoC"
    app_env: str = APP_ENV or "local"
    host: str = "127.0.0.1"
    port: int = 8001
    api_prefix: str = "/api"
    cors_origins: list[str] = [
        "http://localhost:5173",
        "http://127.0.0.1:5173",
    ]
    data_dir: Path = Path(__file__).resolve().parents[2] / "data"
    chroma_persist_dir: Path = data_dir / "embeddings" / "chroma"
    sqlite_path: Path = data_dir / "feedback.db"
    top_k_bm25: int = 20
    top_k_vector: int = 20
    top_k_rerank: int = 5
    chunk_size: int = 500
    chunk_overlap: int = 50
    embedding_model_name: str = "sentence-transformers/all-MiniLM-L6-v2"
    embedding_allow_remote_download: bool = False
    azure_openai_api_key: str = ""
    azure_openai_endpoint: str = ""
    azure_openai_deployment: str = ""
    azure_openai_api_version: str = "2024-08-01-preview"
    llm_system_prompt: str = (
        "You are a concise incident root-cause-analysis assistant. Answer in 1-2 short sentences."
    )

    chroma_collection_name: str = "resolved_incidents"

    servicenow_base_url: str = "https://manulifetest.service-now.com/api/now/table/incident/"
    servicenow_username: str = ""
    servicenow_password: str = ""
    servicenow_query: str = "incident_state=7^ORDERBYDESCsys_updated_on"
    servicenow_fields: str = (
        "number,sys_id,short_description,description,close_notes,work_notes,comments,category,subcategory,priority,"
        "severity,opened_at,resolved_at,closed_at,cmdb_ci,u_root_cause,"
        "u_cause_what_caused_the_symptoms,u_itil_root_cause_category,"
        "u_number_customer_impacted,assignment_group"
    )
    servicenow_limit: int = 30
    servicenow_timeout_seconds: float = 60.0
    servicenow_solved_batch_size: int = 10
    servicenow_solved_max_batches: int = 1
    servicenow_similarity_threshold: float = 0.12

    admin_reindex_enabled: bool = True
    startup_reindex_enabled: bool = False
    scheduled_reindex_enabled: bool = True
    scheduled_reindex_hour_utc: int = 2
    scheduled_reindex_minute_utc: int = 0

    @property
    def servicenow_enabled(self) -> bool:
        return bool(self.servicenow_base_url and self.servicenow_username and self.servicenow_password)

    @property
    def llm_enabled(self) -> bool:
        return bool(self.azure_openai_api_key and self.azure_openai_endpoint and self.azure_openai_deployment)


settings = Settings()
