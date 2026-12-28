from fastapi import APIRouter, Depends, HTTPException

from app.dependencies import ServiceContainer, get_container
from app.models.schemas import Incident, RCAOutput, RCARandomRunResponse, RCARunRequest, RCARunResponse, RetrievalItem

router = APIRouter(prefix="/rca", tags=["rca"])
RCA_MATCH_LIMIT = 3


def _top_chunk_preview(results: list, limit: int = 5) -> list[dict]:
    preview: list[dict] = []
    for item in results[:limit]:
        text = item.text.replace("\n", " ").strip()
        preview.append(
            {
                "chunk_id": item.chunk_id,
                "incident_id": item.incident_id,
                "score": round(float(item.score), 4),
                "source": item.source,
                "text_preview": text[:180],
            }
        )
    return preview


def _build_parent_incident_note_lookup(container: ServiceContainer) -> dict[str, dict[str, str]]:
    lookup: dict[str, dict[str, str]] = {}
    loader = container.data_loader

    sources: list[list] = []
    list_incidents = getattr(loader, "list_incidents", None)
    if callable(list_incidents):
        try:
            sources.append(list_incidents())
        except Exception:
            pass

    historical_incidents = getattr(loader, "historical_incidents", None)
    if callable(historical_incidents):
        try:
            sources.append(historical_incidents())
        except Exception:
            pass

    for incidents in sources:
        for item in incidents:
            incident_id = str(getattr(item, "incident_id", "")).strip()
            if not incident_id:
                continue

            resolution = str(getattr(item, "resolution", "") or "").strip()
            if resolution and incident_id not in lookup:
                lookup[incident_id] = {"resolution": resolution}

    return lookup


def _enrich_chunk_with_parent_notes(chunk_payload: dict, note_lookup: dict[str, dict[str, str]]) -> dict:
    enriched = dict(chunk_payload)
    metadata = dict(enriched.get("metadata", {}))

    incident_id = str(enriched.get("incident_id", "")).strip()
    if not metadata.get("resolution"):
        resolution = note_lookup.get(incident_id, {}).get("resolution", "")
        if resolution:
            metadata["resolution"] = resolution

    enriched["metadata"] = metadata
    return enriched


def _run_rca_for_incident_id(incident_id: str, container: ServiceContainer, extended_search: bool = False) -> RCARunResponse:
    incident = container.data_loader.get_incident(incident_id)
    if not incident:
        incident = container.data_loader.get_incident_live(incident_id)
    if not incident:
        current_status = str(getattr(container.data_loader, "servicenow_status", "")).strip().lower()
        if current_status == "unavailable":
            fallback_incident = Incident(
                incident_id=incident_id,
                title=f"Unavailable source incident {incident_id}",
                description="ServiceNow unavailable while fetching source incident.",
                symptoms="Source incident could not be loaded from ServiceNow.",
                ci_name="",
                category="unknown",
                priority="P3",
            )
            output = container.rca_service.run(
                incident=fallback_incident,
                retrieved_chunks=[],
                feedback_impact=0.0,
                trace=[
                    {
                        "step": "incident_load",
                        "status": "failed",
                        "details": {
                            "incident_id": incident_id,
                            "servicenow_status": current_status,
                            "servicenow_message": getattr(container.data_loader, "servicenow_message", ""),
                        },
                    }
                ],
                similar_incident_numbers=[],
                reference_close_notes=[],
                servicenow_status="unavailable",
                servicenow_message=(
                    f"Unable to load source incident from ServiceNow: "
                    f"{getattr(container.data_loader, 'servicenow_message', 'unavailable')}"
                ),
            )
            return RCARunResponse(workflow_id=output.workflow_id, status="completed")

        raise HTTPException(status_code=404, detail="Incident not found")

    search_query = f"{incident.title} {incident.symptoms}"
    trace: list[dict] = [
        {
            "step": "incident_loaded",
            "status": "ok",
            "details": {
                "incident_id": incident.incident_id,
                "ci_name": incident.ci_name,
                "category": incident.category,
                "priority": incident.priority,
            },
        },
        {
            "step": "query_built",
            "status": "ok",
            "details": {
                "search_query": search_query,
            },
        },
    ]

    incident_knowledge_text = container.chunking_service.build_knowledge_text(incident.model_dump(mode="json"))
    incident_chunks = container.chunking_service.chunk_text(
        incident_id=incident.incident_id,
        text=incident_knowledge_text,
        metadata={
            "assignment_group": incident.assignment_group,
            "application_name": incident.application_name,
            "ci_name": incident.ci_name,
            "category": incident.category,
            "priority": incident.priority,
        },
    )
    trace.append(
        {
            "step": "recent_incident_chunking",
            "status": "ok",
            "details": {
                "chunk_count": len(incident_chunks),
                "chunk_size": container.chunking_service.chunk_size,
                "overlap": container.chunking_service.overlap,
                "chunk_preview": [
                    {
                        "chunk_id": chunk.chunk_id,
                        "char_count": len(chunk.text),
                        "text_preview": chunk.text.replace("\n", " ")[:180],
                    }
                    for chunk in incident_chunks[:3]
                ],
            },
        }
    )

    results: list[RetrievalItem] = []
    similar_incident_numbers: list[str] = []
    servicenow_status = "ok"
    servicenow_message = ""

    infer_app_callable = getattr(container.data_loader, "_infer_application_name", None)
    if callable(infer_app_callable):
        inferred_app, app_source = infer_app_callable(incident)
    else:
        inferred_app, app_source = (incident.application_name or "", "unknown")
    trace.append(
        {
            "step": "servicenow_filter_context",
            "status": "ok",
            "details": {
                "assignment_group": incident.assignment_group or None,
                "ci_name": incident.ci_name or None,
                "inferred_application_name": inferred_app or None,
                "application_inference_source": app_source,
                "record_fetch_target": 50 if extended_search else 10,
            },
        }
    )

    try:
        live_payload = container.data_loader.find_similar_solved_from_live_incident(
            incident_id=incident.incident_id,
            batch_size=50 if extended_search else 10,
            max_batches=1,
            similarity_threshold=0.0,
            top_match_limit=RCA_MATCH_LIMIT,
        )
    except Exception as exc:
        servicenow_status = "unavailable"
        servicenow_message = f"ServiceNow similar incident lookup unavailable: {exc}"
        trace.append(
            {
                "step": "servicenow_live_similar_lookup",
                "status": "failed",
                "details": {"error": str(exc)},
            }
        )
    else:
        matches = live_payload.get("matches", [])
        for idx, entry in enumerate(matches[:RCA_MATCH_LIMIT]):
            matched = entry.get("incident")
            if matched is None:
                continue

            score = float(entry.get("similarity_score", 0.0))
            similar_incident_numbers.append(matched.incident_id)

            results.append(
                RetrievalItem(
                    incident_id=matched.incident_id,
                    chunk_id=f"{matched.incident_id}-live-{idx}",
                    score=score,
                    source="servicenow-live-similar",
                    text=(
                        f"Short Description: {matched.title}\n"
                        f"Resolution: {matched.resolution}"
                    ),
                    metadata={
                        "assignment_group": matched.assignment_group,
                        "application_name": matched.application_name,
                        "ci_name": matched.ci_name,
                        "category": matched.category,
                        "priority": matched.priority,
                        "resolution": matched.resolution,
                    },
                )
            )

        if results:
            trace.append(
                {
                    "step": "servicenow_live_similar_lookup",
                    "status": "ok",
                    "details": {
                        "result_count": len(results),
                        "matched_incident_count": len({item.incident_id for item in results}),
                        "diagnostics": live_payload.get("diagnostics", {}),
                        "top_results": _top_chunk_preview(results, limit=RCA_MATCH_LIMIT),
                    },
                }
            )
        else:
            servicenow_status = "partial"
            servicenow_message = "No similar incidents found from ServiceNow for strict filters"
            trace.append(
                {
                    "step": "servicenow_live_similar_lookup",
                    "status": "ok",
                    "details": {
                        "result_count": 0,
                        "matched_incident_count": 0,
                        "diagnostics": live_payload.get("diagnostics", {}),
                    },
                }
            )

    trace.append(
        {
            "step": "evidence_selection",
            "status": "ok",
            "details": {
                "selected_count": min(RCA_MATCH_LIMIT, len(results)),
                "selected_chunk_ids": [item.chunk_id for item in results[:RCA_MATCH_LIMIT]],
                "matched_incident_count": len({item.incident_id for item in results[:RCA_MATCH_LIMIT]}),
            },
        }
    )

    feedback_impact = container.feedback_store.helpful_ratio(incident_id)
    trace.append(
        {
            "step": "feedback_lookup",
            "status": "ok",
            "details": {
                "feedback_impact": feedback_impact,
            },
        }
    )

    note_lookup = _build_parent_incident_note_lookup(container)
    enriched_chunks = [_enrich_chunk_with_parent_notes(item.model_dump(), note_lookup) for item in results]

    output = container.rca_service.run(
        incident=incident,
        retrieved_chunks=enriched_chunks,
        feedback_impact=feedback_impact,
        trace=trace,
        similar_incident_numbers=similar_incident_numbers,
        reference_close_notes=None,
        servicenow_status=servicenow_status,
        servicenow_message=servicenow_message,
    )

    output.trace.append(
        {
            "step": "rca_generation_complete",
            "status": "ok",
            "details": {
                "workflow_id": output.workflow_id,
                "confidence": round(float(output.confidence_score), 4),
                "root_cause_preview": output.root_cause[:180],
                "resolution_preview": output.merged_resolution[:180],
                "servicenow_status": output.servicenow_status,
            },
        }
    )
    return RCARunResponse(workflow_id=output.workflow_id, status="completed")


@router.post("/run", response_model=RCARunResponse)
def run_rca(request: RCARunRequest, container: ServiceContainer = Depends(get_container)) -> RCARunResponse:
    return _run_rca_for_incident_id(
        incident_id=request.incident_id,
        container=container,
        extended_search=request.extended_search,
    )


@router.post("/run-random", response_model=RCARandomRunResponse)
def run_rca_random(container: ServiceContainer = Depends(get_container)) -> RCARandomRunResponse:
    incident = container.data_loader.random_incident()
    if not incident:
        raise HTTPException(status_code=404, detail="No incidents available")

    run_response = _run_rca_for_incident_id(incident_id=incident.incident_id, container=container)
    return RCARandomRunResponse(
        workflow_id=run_response.workflow_id,
        status=run_response.status,
        incident_id=incident.incident_id,
        data_source=container.data_loader.data_source,
    )


@router.get("/{workflow_id}", response_model=RCAOutput)
def get_rca(workflow_id: str, container: ServiceContainer = Depends(get_container)) -> RCAOutput:
    workflow = container.rca_service.get(workflow_id)
    if not workflow:
        raise HTTPException(status_code=404, detail="Workflow not found")
    return workflow
