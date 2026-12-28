import type { Incident } from "../types";

type IncidentDetailPanelProps = {
  incident: Incident | null;
};

export default function IncidentDetailPanel({ incident }: IncidentDetailPanelProps) {
  if (!incident) {
    return (
      <div className="panel">
        <h3 className="panel-title">Incident Details</h3>
        <p className="meta">Search by incident number to view details.</p>
      </div>
    );
  }

  return (
    <div className="panel">
      <h3 className="panel-title">Incident Details</h3>
      <div className="key-value">
        <div className="key">Incident ID</div>
        <div>{incident.incident_id}</div>

        <div className="key">Title</div>
        <div>{incident.title}</div>

        <div className="key">CI</div>
        <div>{incident.ci_name}</div>

        <div className="key">Category</div>
        <div>{incident.category}</div>

        <div className="key">Priority</div>
        <div>{incident.priority}</div>

        <div className="key">Symptoms</div>
        <div>{incident.symptoms}</div>

        <div className="key">Description</div>
        <div>{incident.description}</div>

        <div className="key">Work Notes</div>
        <div>{incident.work_notes || "-"}</div>

        <div className="key">Comments</div>
        <div>{incident.comments || "-"}</div>
      </div>
    </div>
  );
}
