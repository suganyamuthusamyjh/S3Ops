from collections import Counter

from fastapi import APIRouter, Depends, Query

from app.dependencies import ServiceContainer, get_container

router = APIRouter(prefix="/debug", tags=["debug"])


@router.get("/chunks")
def debug_chunks(
    limit: int = Query(default=10, ge=1, le=200),
    offset: int = Query(default=0, ge=0),
    incident_id: str | None = None,
    include_embeddings: bool = Query(default=False),
    embedding_preview_dims: int = Query(default=8, ge=1, le=64),
    container: ServiceContainer = Depends(get_container),
) -> dict:
    rows = container.vector_store.list_chunks(
        limit=limit,
        offset=offset,
        incident_id=incident_id,
        include_embeddings=include_embeddings,
        embedding_preview_dims=embedding_preview_dims,
    )

    counts = Counter()
    for row in rows:
        counts[row.get("incident_id", "")] += 1

    return {
        "store_mode": container.vector_store.mode(),
        "collection_count": container.vector_store.count(),
        "page": {
            "limit": limit,
            "offset": offset,
            "returned": len(rows),
            "incident_id_filter": incident_id,
        },
        "incident_counts_in_page": dict(counts),
        "chunks": rows,
    }
