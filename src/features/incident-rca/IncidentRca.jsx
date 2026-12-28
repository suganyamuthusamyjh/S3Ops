import { useEffect, useRef, useState } from 'react';
import { getJson, postJson } from '../../api/client.js';
import Icon from '../../components/Icon.jsx';

const PROCESSING_STEPS = [
  { key: 'source_incident', label: 'Load source incident' },
  { key: 'fetch_solved', label: 'Fetch solved incidents from ServiceNowTest' },
  { key: 'chunking', label: 'Chunk incidents for retrieval' },
  { key: 'embedding', label: 'Generate temporary similarity vectors' },
  { key: 'similarity', label: 'Select the top 3 matching incidents' },
  { key: 'resolution', label: 'Generate RCA and resolution guidance' },
];

const EMPTY_STEPS = PROCESSING_STEPS.map(step => ({ ...step, status: 'pending' }));

async function rcaRequest(path, options) {
  try {
    const response = await fetch(path, options);
    const body = await response.json().catch(() => null);
    if (!response.ok) {
      throw new Error(body?.error || body?.detail || `Incident RCA request failed with HTTP ${response.status}.`);
    }
    return body;
  } catch (error) {
    if (error instanceof TypeError) {
      throw new Error('Cannot reach the S3Ops Incident RCA API. Make sure the S3Ops and RCA services are running.');
    }
    throw error;
  }
}

function Detail({ label, value, multiline = false }) {
  return <div className={`rca-detail ${multiline ? 'wide' : ''}`}>
    <dt>{label}</dt>
    <dd>{value || '—'}</dd>
  </div>;
}

function ProcessingSteps({ steps }) {
  return <ol className="rca-steps" aria-label="RCA processing steps">
    {steps.map((step, index) => <li key={step.key} className={step.status}>
      <span className="rca-step-number">{step.status === 'completed' ? <Icon name="check" size={14} /> : index + 1}</span>
      <span>{step.label}</span>
      {step.startedAt && step.completedAt && <small>{((step.completedAt - step.startedAt) / 1000).toFixed(1)}s</small>}
      <b>{step.status === 'running' ? 'Running' : step.status === 'completed' ? 'Completed' : step.status === 'failed' ? 'Failed' : 'Pending'}</b>
    </li>)}
  </ol>;
}

function OutputPanel({ output, steps, running, onFeedback, onExtendedSearch, feedback }) {
  const matched = output?.similar_incident_numbers || [];
  const closeNotes = output?.reference_close_notes || [];
  const confidence = output ? Math.round(output.confidence_score * 100) : 0;

  return <section className="hub-card rca-output-card" aria-labelledby="rca-output-title">
    <div className="hub-card-heading">
      <h2 id="rca-output-title">RCA output</h2>
      <p>Evidence, confidence, resolution guidance and the complete processing trace.</p>
    </div>
    {(running || (!output && steps.some(step => step.status !== 'pending'))) && <ProcessingSteps steps={steps} />}
    {!running && !output && <div className="rca-empty">
      <span><Icon name="activity" size={28} /></span>
      <h3>Ready for analysis</h3>
      <p>Fetch a ServiceNowTest incident, then run RCA to compare it with recently resolved incidents.</p>
    </div>}
    {output && <>
      <div className="rca-confidence">
        <div><span>Overall confidence</span><strong>{confidence}%</strong></div>
        <div className="rca-confidence-track" aria-label={`${confidence}% confidence`}><span style={{ width: `${confidence}%` }} /></div>
        <dl>
          <Detail label="Similarity" value={output.confidence_breakdown.similarity.toFixed(2)} />
          <Detail label="Coverage" value={output.confidence_breakdown.coverage.toFixed(2)} />
          <Detail label="Consensus" value={output.confidence_breakdown.agent_consensus.toFixed(2)} />
          <Detail label="Feedback" value={output.confidence_breakdown.feedback_impact.toFixed(2)} />
        </dl>
      </div>
      <div className="rca-result-block">
        <span className="rca-result-label">Root cause</span>
        <h3>{output.root_cause}</h3>
      </div>
      <div className="rca-result-block">
        <span className="rca-result-label">Merged resolution</span>
        <p className="rca-preserve">{output.merged_resolution || output.resolution}</p>
      </div>
      {output.llm_status !== 'ok' && output.llm_message && <p className="sync-error warning">{output.llm_message}</p>}
      {output.servicenow_message && <p className="sync-error warning">ServiceNow status: {output.servicenow_status}. {output.servicenow_message}</p>}
      <div className="rca-result-grid">
        <div>
          <h3>Action items</h3>
          <ol className="rca-list">{output.action_items.map((item, index) => <li key={`${index}-${item}`}>{item}</li>)}</ol>
        </div>
        <div>
          <h3>Validation steps</h3>
          <ol className="rca-list">{output.validation_steps.map((step, index) => <li key={`${index}-${step}`}>{step}</li>)}</ol>
        </div>
      </div>
      {matched.length > 0 && <div className="rca-match-row">
        <h3>Top similar resolved incidents</h3>
        <div>{matched.slice(0, 3).map(id => <span className="rca-incident-chip" key={id}><Icon name="ticket" size={13} />{id}</span>)}</div>
      </div>}
      {closeNotes.length > 0 && <details className="rca-disclosure">
        <summary>Exact close notes <span>{closeNotes.length}</span></summary>
        <div>{closeNotes.map((note, index) => <pre key={`${index}-${note.slice(0, 30)}`}>{note}</pre>)}</div>
      </details>}
      <details className="rca-disclosure">
        <summary>Work notes and processing trace <span>{output.trace?.length || 0}</span></summary>
        <pre>{output.work_notes}</pre>
        {(output.trace || []).map((item, index) => <div className="rca-trace" key={`${item.step}-${index}`}>
          <div><strong>{item.step}</strong><span>{item.status}</span></div>
          <pre>{JSON.stringify(item.details, null, 2)}</pre>
        </div>)}
      </details>
      <div className="rca-output-actions">
        <button className="outline-button" onClick={() => onFeedback(true)} disabled={feedback !== null}><Icon name="check" size={14} />Helpful</button>
        <button className="outline-button" onClick={() => onFeedback(false)} disabled={feedback !== null || matched.length === 0}><Icon name="close" size={14} />Not helpful</button>
        <span aria-live="polite">{feedback === true ? 'Feedback saved.' : feedback === false ? 'Feedback saved and matches removed from learned evidence.' : ''}</span>
        <button className="primary-button" onClick={onExtendedSearch} disabled={running}><Icon name="search" size={15} />Search 50 incidents</button>
      </div>
      <ProcessingSteps steps={steps} />
    </>}
  </section>;
}

export default function IncidentRca() {
  const [incidentId, setIncidentId] = useState('INC00001');
  const [incident, setIncident] = useState(null);
  const [output, setOutput] = useState(null);
  const [error, setError] = useState('');
  const [loadingIncident, setLoadingIncident] = useState(false);
  const [running, setRunning] = useState(false);
  const [steps, setSteps] = useState(EMPTY_STEPS);
  const [feedback, setFeedback] = useState(null);
  const timers = useRef([]);

  useEffect(() => () => clearTimers(), []);

  function clearTimers() {
    timers.current.forEach(clearTimeout);
    timers.current = [];
  }

  function updateStep(key, status) {
    const now = Date.now();
    setSteps(current => current.map(step => step.key === key ? {
      ...step,
      status,
      startedAt: status === 'running' ? now : step.startedAt,
      completedAt: status === 'completed' ? now : step.completedAt,
    } : step));
  }

  async function fetchIncident() {
    const id = incidentId.trim().toUpperCase();
    if (!id) {
      setError('Enter an incident number.');
      return;
    }
    setError('');
    setLoadingIncident(true);
    setIncident(null);
    setOutput(null);
    setFeedback(null);
    try {
      const next = await rcaRequest(`/api/incident-rca/incidents/${encodeURIComponent(id)}`);
      setIncident(next);
      setIncidentId(next.incident_id || id);
      setSteps(EMPTY_STEPS);
    } catch (caught) {
      setError(caught.message);
    } finally {
      setLoadingIncident(false);
    }
  }

  async function runRca(extendedSearch = false) {
    if (!incident) {
      setError('Fetch an incident before running RCA.');
      return;
    }
    clearTimers();
    setError('');
    setOutput(null);
    setFeedback(null);
    setRunning(true);
    setSteps(EMPTY_STEPS);
    updateStep('source_incident', 'running');
    const schedule = [
      [400, 'source_incident', 'completed'],
      [500, 'fetch_solved', 'running'],
      [1800, 'fetch_solved', 'completed'],
      [1900, 'chunking', 'running'],
      [3100, 'chunking', 'completed'],
      [3200, 'embedding', 'running'],
      [4800, 'embedding', 'completed'],
      [4900, 'similarity', 'running'],
      [6200, 'similarity', 'completed'],
      [6300, 'resolution', 'running'],
    ];
    for (const [delay, key, status] of schedule) timers.current.push(setTimeout(() => updateStep(key, status), delay));

    try {
      const run = await postJson('/api/incident-rca/rca/run', {
        incident_id: incident.incident_id,
        extended_search: extendedSearch,
      });
      const result = await getJson(`/api/incident-rca/rca/${encodeURIComponent(run.workflow_id)}`);
      clearTimers();
      const completed = new Set((result.trace || []).map(item => item.step));
      setSteps(EMPTY_STEPS.map(step => ({
        ...step,
        status: 'completed',
        startedAt: Date.now(),
        completedAt: Date.now(),
        completedBy: completed.has(step.key),
      })));
      setOutput(result);
    } catch (caught) {
      clearTimers();
      setSteps(current => current.map(step => step.status === 'running' ? { ...step, status: 'failed' } : step));
      setError(caught.message);
    } finally {
      setRunning(false);
    }
  }

  async function submitFeedback(helpful) {
    try {
      await postJson('/api/incident-rca/feedback', {
        workflow_id: output.workflow_id,
        incident_id: incident.incident_id,
        is_helpful: helpful,
      });
      setFeedback(helpful);
      setError('');
    } catch (caught) {
      setError(caught.message);
    }
  }

  return <section className="hub incident-rca-hub">
    <div className="hub-heading">
      <span className="hub-icon incident-rca"><Icon name="search" size={27} /></span>
      <div>
        <div className="hub-title-line"><h1>Incident RCA</h1><span className="available-badge">SERVICE NOW TEST</span></div>
        <p>Find evidence from similar resolved incidents and generate actionable root-cause guidance.</p>
      </div>
    </div>

    <section className="hub-card rca-search-card" aria-labelledby="rca-search-title">
      <div className="hub-card-heading">
        <h2 id="rca-search-title">Find incident</h2>
        <p>The incident and similar resolved records are retrieved from the configured ServiceNowTest instance.</p>
      </div>
      <div className="rca-search-row">
        <label>
          <span>Incident number</span>
          <div className="rca-input-wrap"><Icon name="ticket" size={17} /><input
            value={incidentId}
            onChange={event => setIncidentId(event.target.value)}
            onKeyDown={event => { if (event.key === 'Enter') fetchIncident(); }}
            placeholder="INC00001"
            autoComplete="off"
            aria-label="ServiceNow incident number"
          /></div>
        </label>
        <button className="outline-button" onClick={fetchIncident} disabled={loadingIncident}><Icon name="search" size={15} />{loadingIncident ? 'Fetching…' : 'Fetch incident'}</button>
        <button className="primary-button" onClick={() => runRca(false)} disabled={!incident || loadingIncident || running}><Icon name="sparkles" size={15} />{running ? 'Analyzing…' : 'Run RCA'}</button>
      </div>
      {error && <p className="sync-error" role="alert">{error}</p>}
    </section>

    <div className="rca-layout">
      <OutputPanel output={output} steps={steps} running={running} onFeedback={submitFeedback} onExtendedSearch={() => runRca(true)} feedback={feedback} />
      <aside className="hub-card rca-incident-card" aria-labelledby="rca-incident-title">
        <div className="hub-card-heading">
          <h2 id="rca-incident-title">Incident details</h2>
          <p>{incident ? incident.incident_id : 'No incident loaded'}</p>
        </div>
        {incident ? <dl className="rca-details">
          <Detail label="Incident ID" value={incident.incident_id} />
          <Detail label="Priority" value={incident.priority} />
          <Detail label="Title" value={incident.title} multiline />
          <Detail label="CI" value={incident.ci_name} />
          <Detail label="Assignment group" value={incident.assignment_group} />
          <Detail label="Category" value={incident.category} />
          <Detail label="Symptoms" value={incident.symptoms} multiline />
          <Detail label="Description" value={incident.description} multiline />
          <Detail label="Work notes" value={incident.work_notes} multiline />
          <Detail label="Comments" value={incident.comments} multiline />
        </dl> : <div className="rca-empty compact">
          <span><Icon name="ticket" size={27} /></span>
          <h3>Incident details appear here</h3>
          <p>Enter an incident number and fetch it from ServiceNowTest.</p>
        </div>}
      </aside>
    </div>
    <div className="hub-footnote"><Icon name="shield" size={15} />RCA is evidence-assisted guidance. Validate recommendations before changing production systems.</div>
  </section>;
}
