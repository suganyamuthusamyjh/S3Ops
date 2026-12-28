export type Incident = {
  incident_id: string;
  title: string;
  description: string;
  symptoms: string;
  ci_name: string;
  category: string;
  priority: string;
  resolution: string;
  root_cause: string;
  work_notes: string;
  comments: string;
  affected_users_count: number;
};

export type RCATraceStep = {
  step: string;
  status: string;
  details: Record<string, unknown>;
};

export type RCAProcessingStep = {
  key: string;
  label: string;
  status: "pending" | "running" | "completed";
  details?: string;
  startedAt?: number;
  completedAt?: number;
};

export type RetrievalItem = {
  incident_id: string;
  chunk_id: string;
  score: number;
  source: string;
  text: string;
  metadata: Record<string, string>;
};

export type HybridSearchResponse = {
  query: string;
  results: RetrievalItem[];
};

export type RCARunResponse = {
  workflow_id: string;
  status: "completed" | "failed";
};

export type ConfidenceBreakdown = {
  similarity: number;
  coverage: number;
  agent_consensus: number;
  feedback_impact: number;
};

export type RCAOutput = {
  workflow_id: string;
  incident_id: string;
  hypothesis: string;
  validation_steps: string[];
  root_cause: string;
  confidence_score: number;
  confidence_breakdown: ConfidenceBreakdown;
  resolution: string;
  merged_resolution: string;
  action_items: string[];
  similar_incident_numbers: string[];
  reference_close_notes: string[];
  servicenow_status: string;
  servicenow_message: string;
  llm_status: string;
  llm_message: string;
  work_notes: string;
  evidence_chunk_ids: string[];
  trace: RCATraceStep[];
};
