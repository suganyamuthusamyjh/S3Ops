from fastapi import APIRouter, Depends, HTTPException

from app.dependencies import ServiceContainer, get_container
from app.models.schemas import Incident, LiveIncidentMatchItem, LiveIncidentMatchResponse, RandomIncidentResponse

router = APIRouter(prefix="/incidents", tags=["incidents"])


@router.get("/random", response_model=RandomIncidentResponse)
def random_incident(container: ServiceContainer = Depends(get_container)) -> RandomIncidentResponse:
    incident = container.data_loader.random_incident()
    if not incident:
        raise HTTPException(status_code=404, detail="No incidents available")
    return RandomIncidentResponse(data_source=container.data_loader.data_source, incident=incident)


@router.get("/{incident_id}", response_model=Incident)
def get_incident(incident_id: str, container: ServiceContainer = Depends(get_container)) -> Incident:
    incident = container.data_loader.get_incident(incident_id)
    if not incident:
        incident = container.data_loader.get_incident_live(incident_id)
    if not incident:
        raise HTTPException(status_code=404, detail="Incident not found")
    return incident


@router.get("/live/{incident_id}/similar", response_model=LiveIncidentMatchResponse)
def get_live_similar_incidents(
    incident_id: str,
    batch_size: int | None = None,
    max_batches: int | None = None,
    similarity_threshold: float | None = None,
    container: ServiceContainer = Depends(get_container),
) -> LiveIncidentMatchResponse:
    try:
        payload = container.data_loader.find_similar_solved_from_live_incident(
            incident_id=incident_id,
            batch_size=batch_size,
            max_batches=max_batches,
            similarity_threshold=similarity_threshold,
        )
    except LookupError as exc:
        raise HTTPException(status_code=404, detail=str(exc)) from exc
    except RuntimeError as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc
    except Exception as exc:
        raise HTTPException(status_code=502, detail=f"ServiceNow lookup failed: {exc}") from exc

    source_incident: Incident = payload["source_incident"]
    matches: list[LiveIncidentMatchItem] = []
    for entry in payload["matches"]:
        match_incident: Incident = entry["incident"]
        matches.append(
            LiveIncidentMatchItem(
                incident_id=match_incident.incident_id,
                assignment_group=match_incident.assignment_group,
                application_name=match_incident.application_name,
                short_description=match_incident.title,
                description=match_incident.description,
                ci_name=match_incident.ci_name,
                close_notes=match_incident.resolution,
                comments=match_incident.comments,
                work_notes=match_incident.work_notes,
                resolved_date=match_incident.resolved_date,
                similarity_score=entry["similarity_score"],
            )
        )

    return LiveIncidentMatchResponse(
        source_incident=source_incident,
        matches=matches,
        diagnostics=payload["diagnostics"],
    )


@router.get("", response_model=list[Incident])
def list_incidents(container: ServiceContainer = Depends(get_container)) -> list[Incident]:
    return container.data_loader.list_incidents()
