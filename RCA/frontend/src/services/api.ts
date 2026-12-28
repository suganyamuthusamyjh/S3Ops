import type {
  HybridSearchResponse,
  Incident,
  RCAOutput,
  RCARunResponse,
} from "../types";

// Relative (e.g. "/api") = same-origin, proxied by Vite (dev) or IIS URL Rewrite (prod).
// Absolute (e.g. "https://api.example.com/api") = direct call; backend CORS_ORIGINS must allow it.
const API_BASE = (import.meta.env.VITE_API_BASE_URL || "/api").replace(/\/+$/, "");

export async function fetchIncident(incidentId: string): Promise<Incident> {
  const response = await fetch(`${API_BASE}/incidents/${incidentId}`);
  if (!response.ok) {
    throw new Error("Incident not found");
  }
  return response.json();
}

export async function hybridSearch(incidentId: string): Promise<HybridSearchResponse> {
  const response = await fetch(`${API_BASE}/search/hybrid`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ incident_id: incidentId }),
  });
  if (!response.ok) {
    throw new Error("Search failed");
  }
  return response.json();
}

export async function runRca(incidentId: string, extendedSearch = false): Promise<RCARunResponse> {
  const response = await fetch(`${API_BASE}/rca/run`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ incident_id: incidentId, extended_search: extendedSearch }),
  });
  if (!response.ok) {
    throw new Error("RCA run failed");
  }
  return response.json();
}

export async function getRca(workflowId: string): Promise<RCAOutput> {
  const response = await fetch(`${API_BASE}/rca/${workflowId}`);
  if (!response.ok) {
    throw new Error("Unable to fetch RCA output");
  }
  return response.json();
}

export async function submitFeedback(
  workflowId: string,
  incidentId: string,
  isHelpful: boolean
): Promise<void> {
  const response = await fetch(`${API_BASE}/feedback`, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      workflow_id: workflowId,
      incident_id: incidentId,
      is_helpful: isHelpful,
    }),
  });
  if (!response.ok) {
    throw new Error("Failed to submit feedback");
  }
}

export async function resetEmbeddings(): Promise<{
  status: string;
  count_before: number;
  count_after: number;
  removed_files: number;
  removed_directories: number;
}> {
  const response = await fetch(`${API_BASE}/admin/embeddings/reset`, {
    method: "POST",
  });
  if (!response.ok) {
    throw new Error("Failed to reset embeddings");
  }
  return response.json();
}
