import shutil

from fastapi import APIRouter, Depends, HTTPException

from app.config import settings
from app.dependencies import ServiceContainer, get_container

router = APIRouter(prefix="/admin", tags=["admin"])


@router.get("/reindex/status")
def reindex_status(container: ServiceContainer = Depends(get_container)) -> dict:
    return container.refresh_status()


@router.post("/reindex")
def reindex_now(container: ServiceContainer = Depends(get_container)) -> dict:
    if not settings.admin_reindex_enabled:
        raise HTTPException(status_code=403, detail="Admin reindex endpoint is disabled")
    return container.refresh_retrieval_index(reason="api")


@router.post("/embeddings/reset")
def reset_embeddings(container: ServiceContainer = Depends(get_container)) -> dict:
    store = container.vector_store
    before_count = store.count()
    store.reset()

    removed_entries = 0
    removed_directories = 0
    errors: list[str] = []

    persist_dir = settings.chroma_persist_dir
    if persist_dir.exists():
        for child in persist_dir.iterdir():
            try:
                if child.is_dir():
                    shutil.rmtree(child)
                    removed_directories += 1
                else:
                    child.unlink()
                    removed_entries += 1
            except Exception as exc:
                errors.append(f"{child.name}: {exc}")

    after_count = store.count()
    return {
        "status": "ok" if not errors else "partial",
        "vector_store_mode": store.mode(),
        "count_before": before_count,
        "count_after": after_count,
        "removed_files": removed_entries,
        "removed_directories": removed_directories,
        "persist_dir": str(persist_dir),
        "errors": errors,
    }
