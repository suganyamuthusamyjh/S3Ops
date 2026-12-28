from fastapi import APIRouter, Depends, HTTPException

from app.dependencies import ServiceContainer, get_container
from app.models.schemas import HybridSearchResponse, IncidentSearchRequest

router = APIRouter(prefix="/search", tags=["search"])


@router.post("/hybrid", response_model=HybridSearchResponse)
def hybrid_search(
    request: IncidentSearchRequest,
    container: ServiceContainer = Depends(get_container),
) -> HybridSearchResponse:
    if request.incident_id:
        incident = container.data_loader.get_incident(request.incident_id)
        if not incident:
            raise HTTPException(status_code=404, detail="Incident not found")
        query = f"{incident.title} {incident.symptoms}"
    else:
        query = request.query or ""

    if not query.strip():
        raise HTTPException(status_code=400, detail="Query or incident_id is required")

    results = container.hybrid_search_service.search(
        query=query,
        assignment_group=request.assignment_group,
        application_name=request.application_name,
        ci_name=request.ci_name,
        category=request.category,
        priority=request.priority,
    )
    return HybridSearchResponse(query=query, results=results)
