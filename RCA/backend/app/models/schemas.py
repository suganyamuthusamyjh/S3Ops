from datetime import datetime
from typing import Literal

from pydantic import BaseModel, Field


class Incident(BaseModel):
    incident_id: str
    title: str
    description: str
    symptoms: str
    ci_name: str
    assignment_group: str = ""
    application_name: str = ""
    category: str
    subcategory: str = ""
    priority: str
    created_date: datetime | None = None
    resolved_date: datetime | None = None
    resolution: str = ""
    root_cause: str = ""
    work_notes: str = ""
    comments: str = ""
    service_now_id: str | None = None
    tags: list[str] = Field(default_factory=list)
    affected_users_count: int = 0


class IncidentSearchRequest(BaseModel):
    incident_id: str | None = None
    query: str | None = None
    assignment_group: str | None = None
    application_name: str | None = None
    ci_name: str | None = None
    category: str | None = None
    priority: str | None = None


class RetrievalItem(BaseModel):
    incident_id: str
    chunk_id: str
    score: float
    source: str
    text: str
    metadata: dict = Field(default_factory=dict)


class HybridSearchResponse(BaseModel):
    query: str
    results: list[RetrievalItem]


class ConfidenceBreakdown(BaseModel):
    similarity: float
    coverage: float
    agent_consensus: float
    feedback_impact: float


class RCAOutput(BaseModel):
    workflow_id: str
    incident_id: str
    hypothesis: str
    validation_steps: list[str]
    root_cause: str
    confidence_score: float
    confidence_breakdown: ConfidenceBreakdown
    resolution: str
    merged_resolution: str = ""
    action_items: list[str]
    similar_incident_numbers: list[str] = Field(default_factory=list)
    reference_close_notes: list[str] = Field(default_factory=list)
    servicenow_status: str = "ok"
    servicenow_message: str = ""
    llm_status: str = "not_configured"
    llm_message: str = ""
    work_notes: str
    evidence_chunk_ids: list[str] = Field(default_factory=list)
    trace: list[dict] = Field(default_factory=list)
    created_at: datetime = Field(default_factory=datetime.utcnow)


class RCARunRequest(BaseModel):
    incident_id: str
    extended_search: bool = False


class RCARunResponse(BaseModel):
    workflow_id: str
    status: Literal["completed", "failed"]


class RandomIncidentResponse(BaseModel):
    data_source: str
    incident: Incident


class RCARandomRunResponse(BaseModel):
    workflow_id: str
    status: Literal["completed", "failed"]
    incident_id: str
    data_source: str


class FeedbackRequest(BaseModel):
    workflow_id: str
    incident_id: str
    is_helpful: bool
    user_notes: str | None = None


class FeedbackResponse(BaseModel):
    status: Literal["ok"]
    feedback_id: int


class LiveIncidentMatchItem(BaseModel):
    incident_id: str
    assignment_group: str
    application_name: str
    short_description: str
    description: str
    ci_name: str
    close_notes: str
    comments: str
    work_notes: str
    resolved_date: datetime | None = None
    similarity_score: float


class LiveIncidentMatchDiagnostics(BaseModel):
    query_incident_id: str
    assignment_group: str
    inferred_application_name: str
    application_inference_source: Literal["text", "ci_name", "unknown"]
    batch_size: int
    max_batches: int
    batches_searched: int
    total_candidates_scanned: int
    stop_reason: str


class LiveIncidentMatchResponse(BaseModel):
    source_incident: Incident
    matches: list[LiveIncidentMatchItem]
    diagnostics: LiveIncidentMatchDiagnostics
