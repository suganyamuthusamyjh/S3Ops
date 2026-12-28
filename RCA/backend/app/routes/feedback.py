import logging

from fastapi import APIRouter, Depends

from app.db.vector_store import VectorRecord
from app.dependencies import ServiceContainer, get_container
from app.models.schemas import FeedbackRequest, FeedbackResponse

router = APIRouter(prefix="/feedback", tags=["feedback"])
logger = logging.getLogger(__name__)


def _persist_matched_embeddings(incident_ids: list[str], container: ServiceContainer) -> None:
    """Store embeddings for helpful-rated matched incidents in the permanent vector store."""
    for incident_id in incident_ids:
        incident = container.data_loader.get_incident(incident_id)
        if not incident:
            continue
        text = container.chunking_service.build_knowledge_text(incident.model_dump(mode="json"))
        chunks = container.chunking_service.chunk_text(
            incident_id=incident.incident_id,
            text=text,
            metadata={
                "ci_name": incident.ci_name,
                "category": incident.category,
                "priority": incident.priority,
                "assignment_group": incident.assignment_group,
                "application_name": incident.application_name,
                "resolution": incident.resolution,
            },
        )
        for chunk in chunks:
            vector = container.embedding_service.embed(chunk.text)
            container.vector_store.upsert(
                VectorRecord(
                    chunk_id=chunk.chunk_id,
                    incident_id=chunk.incident_id,
                    text=chunk.text,
                    vector=vector,
                    metadata=chunk.metadata,
                )
            )
    logger.info("Stored embeddings for %d helpful incidents: %s", len(incident_ids), incident_ids)


@router.post("", response_model=FeedbackResponse)
def add_feedback(
    request: FeedbackRequest,
    container: ServiceContainer = Depends(get_container),
) -> FeedbackResponse:
    feedback_id = container.feedback_store.add_feedback(
        workflow_id=request.workflow_id,
        incident_id=request.incident_id,
        is_helpful=request.is_helpful,
        user_notes=request.user_notes,
    )

    workflow = container.rca_service.get(request.workflow_id)
    matched_ids = list(workflow.similar_incident_numbers) if workflow else []

    if matched_ids:
        if request.is_helpful:
            _persist_matched_embeddings(matched_ids, container)
        else:
            removed = container.vector_store.delete_by_incident_ids(matched_ids)
            logger.info("Removed embeddings for %d not-helpful incidents: %s", removed, matched_ids)

    return FeedbackResponse(status="ok", feedback_id=feedback_id)
