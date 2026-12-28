import { useState } from "react";

import IncidentDetailPanel from "./components/IncidentDetailPanel";
import IncidentSearch from "./components/IncidentSearch";
import RCAResultPanel from "./components/RCAResultPanel";
import { fetchIncident, getRca, runRca, submitFeedback } from "./services/api";
import type { Incident, RCAOutput, RCAProcessingStep } from "./types";

const DEFAULT_PROCESSING_STEPS: RCAProcessingStep[] = [
  { key: "source_incident", label: "Loaded source incident", status: "pending" },
  { key: "fetch_solved", label: "Fetched 10 solved incidents from ServiceNow", status: "pending" },
  { key: "chunking", label: "Chunked solved incidents for retrieval", status: "pending" },
  { key: "embedding", label: "Stored temporary vectors for similarity search", status: "pending" },
  { key: "similarity", label: "Computed similarity and selected top 3 incidents", status: "pending" },
  { key: "resolution", label: "Merged close notes and generated resolution", status: "pending" },
];

export default function App() {
  const [incidentId, setIncidentId] = useState("INC00001");
  const [incident, setIncident] = useState<Incident | null>(null);
  const [rcaOutput, setRcaOutput] = useState<RCAOutput | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [loadingIncident, setLoadingIncident] = useState(false);
  const [runningRca, setRunningRca] = useState(false);
  const [processingSteps, setProcessingSteps] = useState<RCAProcessingStep[]>(DEFAULT_PROCESSING_STEPS);

  function updateStep(stepKey: string, status: RCAProcessingStep["status"], details?: string) {
    const now = Date.now();
    setProcessingSteps((current) =>
      current.map((step) =>
        step.key === stepKey
          ? {
              ...step,
              status,
              details: details ?? step.details,
              startedAt: status === "running" ? now : step.startedAt,
              completedAt: status === "completed" ? now : step.completedAt,
            }
          : step
      )
    );
  }

  async function handleSearch() {
    setError(null);
    setLoadingIncident(true);
    setRcaOutput(null);

    try {
      const data = await fetchIncident(incidentId.trim());
      setIncident(data);
    } catch (err) {
      setIncident(null);
      setError(err instanceof Error ? err.message : "Failed to fetch incident");
    } finally {
      setLoadingIncident(false);
    }
  }

  async function handleRunRca(extendedSearch = false) {
    if (!incident) {
      setError("Load an incident first");
      return;
    }

    setError(null);
    setRunningRca(true);
    setProcessingSteps(DEFAULT_PROCESSING_STEPS);
    let timers: number[] = [];
    try {
      updateStep("source_incident", "running", `Incident ${incident.incident_id}`);

      // Timed visual progress so users see what stage is happening during long backend processing.
      timers.push(window.setTimeout(() => updateStep("source_incident", "completed"), 500));
      timers.push(window.setTimeout(() => updateStep("fetch_solved", "running"), 600));
      timers.push(window.setTimeout(() => updateStep("fetch_solved", "completed"), 2200));
      timers.push(window.setTimeout(() => updateStep("chunking", "running"), 2300));
      timers.push(window.setTimeout(() => updateStep("chunking", "completed"), 4200));
      timers.push(window.setTimeout(() => updateStep("embedding", "running"), 4300));
      timers.push(window.setTimeout(() => updateStep("embedding", "completed"), 6800));
      timers.push(window.setTimeout(() => updateStep("similarity", "running"), 6900));
      timers.push(window.setTimeout(() => updateStep("similarity", "completed"), 8500));
      timers.push(window.setTimeout(() => updateStep("resolution", "running"), 8600));

      const run = await runRca(incident.incident_id, extendedSearch);
      const output = await getRca(run.workflow_id);
      setRcaOutput(output);

      updateStep("resolution", "completed", "Resolution generation finished");

      // Align completed statuses using backend trace when available.
      const traceSteps = new Set((output.trace || []).map((item) => item.step));
      if (traceSteps.has("incident_loaded")) {
        updateStep("source_incident", "completed");
      }
      if (traceSteps.has("servicenow_live_similar_lookup")) {
        updateStep("fetch_solved", "completed", "ServiceNow retrieval completed");
      }
      if (traceSteps.has("recent_incident_chunking")) {
        updateStep("chunking", "completed");
      }
      if (traceSteps.has("evidence_selection")) {
        updateStep("similarity", "completed");
      }
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to run RCA");
      setProcessingSteps((current) =>
        current.map((step) =>
          step.status === "running"
            ? {
                ...step,
                status: "completed",
                details: step.details ? `${step.details} (ended with error)` : "Ended with error",
              }
            : step
        )
      );
    } finally {
      timers.forEach((id) => window.clearTimeout(id));
      setRunningRca(false);
    }
  }

  async function handleFeedback(isHelpful: boolean) {
    if (!incident || !rcaOutput) {
      return;
    }

    try {
      await submitFeedback(rcaOutput.workflow_id, incident.incident_id, isHelpful);
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to submit feedback");
    }
  }

  return (
    <div className="app-shell">
      <div className="hero">
        <h1>RCA Agent PoC</h1>
        <p>Fetch incident, run hybrid retrieval, then generate RCA with confidence.</p>
      </div>

      {error ? <p className="error">{error}</p> : null}

      <div className="layout">
        <div className="panel">
          <IncidentSearch
            incidentId={incidentId}
            onIncidentIdChange={setIncidentId}
            onSearch={handleSearch}
            loading={loadingIncident}
          />

          <div className="search-row">
            <button className="secondary" onClick={() => handleRunRca()} disabled={!incident || runningRca}>
              Run RCA
            </button>
          </div>

          <RCAResultPanel
            output={rcaOutput}
            running={runningRca}
            processingSteps={processingSteps}
            onHelpful={handleFeedback}
            onSearchMore={() => handleRunRca(true)}
          />
        </div>

        <IncidentDetailPanel incident={incident} />
      </div>
    </div>
  );
}
