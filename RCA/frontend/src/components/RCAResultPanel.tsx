import type { RCAOutput, RCAProcessingStep } from "../types";

type RCAResultPanelProps = {
  output: RCAOutput | null;
  running: boolean;
  processingSteps: RCAProcessingStep[];
  onHelpful: (value: boolean) => void;
  onSearchMore: () => void;
};

export default function RCAResultPanel({ output, running, processingSteps, onHelpful, onSearchMore }: RCAResultPanelProps) {
  const processSection = (
    <>
      <h4 className="section-heading">Processing Steps</h4>
      <ul className="step-list">
        {processingSteps.map((step) => {
          const duration =
            step.completedAt != null && step.startedAt != null
              ? ((step.completedAt - step.startedAt) / 1000).toFixed(1)
              : null;
          return (
            <li key={step.key} className={`step-item step-item--${step.status}`}>
              <span className="step-dot" />
              <span className="step-label">{step.label}</span>
              {duration != null && <span className="step-time">{duration}s</span>}
            </li>
          );
        })}
      </ul>
    </>
  );

  if (running) {
    return (
      <div className="panel">
        <h3 className="panel-title">RCA Output</h3>
        <p className="meta">Running multi-agent workflow…</p>
        {processSection}
      </div>
    );
  }

  if (!output) {
    return (
      <div className="panel">
        <h3 className="panel-title">RCA Output</h3>
        {processSection}
        <p className="meta">Click Run RCA after loading an incident.</p>
      </div>
    );
  }

  const matchedIncidentIds = (output.similar_incident_numbers ?? []).slice(0, 3);
  const closeNotes = output.reference_close_notes ?? [];

  return (
    <div className="panel">
      <h3 className="panel-title">RCA Output</h3>
      <p>
        <strong>Root Cause:</strong> {output.root_cause}
      </p>

      <p>
        <strong>Merged Resolution:</strong>
      </p>
      <div style={{ whiteSpace: "pre-wrap" }}>{output.merged_resolution || output.resolution}</div>

      {output.llm_status !== "ok" && output.llm_message ? (
        <p className="meta">{output.llm_message}</p>
      ) : null}

      <p>
        <strong>Confidence:</strong> {(output.confidence_score * 100).toFixed(1)}%
      </p>
      <p className="meta">
        Similarity {output.confidence_breakdown.similarity.toFixed(2)} | Coverage{" "}
        {output.confidence_breakdown.coverage.toFixed(2)} | Consensus{" "}
        {output.confidence_breakdown.agent_consensus.toFixed(2)} | Feedback{" "}
        {output.confidence_breakdown.feedback_impact.toFixed(2)}
      </p>

      <h4 className="section-heading">Action Items</h4>
      <ul className="list">
        {output.action_items.map((item) => (
          <li key={item}>{item}</li>
        ))}
      </ul>

      <p className="meta">
        ServiceNow Status: {output.servicenow_status}
        {output.servicenow_message ? ` | ${output.servicenow_message}` : ""}
      </p>

      {processSection}

      {matchedIncidentIds.length > 0 ? (
        <div>
          <h4 className="section-heading">Top 3 Similar Incidents</h4>
          <ul className="list">
            {matchedIncidentIds.map((incidentId) => (
              <li key={incidentId}>{incidentId}</li>
            ))}
          </ul>
        </div>
      ) : null}

      {closeNotes.length > 0 ? (
        <div>
          <h4 className="section-heading">Close Notes (Exact)</h4>
          <ul className="list">
            {closeNotes.map((note, index) => (
              <li key={`${index}-${note.slice(0, 40)}`}>
                <pre>{note}</pre>
              </li>
            ))}
          </ul>
        </div>
      ) : null}

      <h4 className="section-heading">Validation Steps</h4>
      <ul className="list">
        {output.validation_steps.map((step) => (
          <li key={step}>{step}</li>
        ))}
      </ul>

      <h4 className="section-heading">Work Notes</h4>
      <pre>{output.work_notes}</pre>

      <h4 className="section-heading">RCA Processing Trace</h4>
      <ul className="trace-list">
        {output.trace.map((item, index) => (
          <li key={`${item.step}-${index}`} className="trace-item">
            <div>
              <strong>{item.step}</strong> <span className="meta">[{item.status}]</span>
            </div>
            <pre>{JSON.stringify(item.details, null, 2)}</pre>
          </li>
        ))}
      </ul>

      <div className="search-row">
        <button className="ghost" onClick={() => onHelpful(true)}>
          Helpful
        </button>
        {matchedIncidentIds.length > 0 && (
          <button className="ghost" onClick={() => onHelpful(false)}>
            Not Helpful
          </button>
        )}
        <button className="secondary" onClick={onSearchMore}>
          Search ServiceNow — Fetch 50 Incidents
        </button>
      </div>
    </div>
  );
}
