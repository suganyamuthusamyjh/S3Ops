import asyncio
import logging
from contextlib import asynccontextmanager
from datetime import UTC, datetime, timedelta

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.config import settings
from app.dependencies import get_container
from app.routes.admin import router as admin_router
from app.routes.debug import router as debug_router
from app.routes.feedback import router as feedback_router
from app.routes.incidents import router as incidents_router
from app.routes.rca import router as rca_router
from app.routes.search import router as search_router

logger = logging.getLogger(__name__)


def _seconds_until_next_run(hour_utc: int, minute_utc: int) -> float:
    now = datetime.now(UTC)
    next_run = now.replace(hour=hour_utc, minute=minute_utc, second=0, microsecond=0)
    if next_run <= now:
        next_run = next_run + timedelta(days=1)
    return (next_run - now).total_seconds()


async def _nightly_reindex_loop() -> None:
    container = None
    while True:
        sleep_seconds = _seconds_until_next_run(
            settings.scheduled_reindex_hour_utc,
            settings.scheduled_reindex_minute_utc,
        )
        await asyncio.sleep(max(1.0, sleep_seconds))
        try:
            if container is None:
                container = get_container()
            status = container.refresh_retrieval_index(reason="scheduler")
            logger.info("Scheduled reindex completed: %s", status)
        except Exception as exc:
            logger.exception("Scheduled reindex failed: %s", exc)


@asynccontextmanager
async def lifespan(_: FastAPI):
    task = None
    if settings.scheduled_reindex_enabled:
        task = asyncio.create_task(_nightly_reindex_loop())
        logger.info(
            "Nightly reindex scheduler enabled at %02d:%02d UTC",
            settings.scheduled_reindex_hour_utc,
            settings.scheduled_reindex_minute_utc,
        )
    try:
        yield
    finally:
        if task is not None:
            task.cancel()
            try:
                await task
            except asyncio.CancelledError:
                pass


app = FastAPI(title=settings.app_name, lifespan=lifespan)

app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.cors_origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(incidents_router, prefix=settings.api_prefix)
app.include_router(search_router, prefix=settings.api_prefix)
app.include_router(rca_router, prefix=settings.api_prefix)
app.include_router(feedback_router, prefix=settings.api_prefix)
app.include_router(debug_router, prefix=settings.api_prefix)
app.include_router(admin_router, prefix=settings.api_prefix)


@app.get("/health")
def health() -> dict[str, str]:
    return {"status": "ok"}
