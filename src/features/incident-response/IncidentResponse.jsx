import { useEffect, useState } from 'react';
import { getJson, postJson } from '../../api/client.js';
import Icon from '../../components/Icon.jsx';
import DataGrid from '../ticket-intelligence/DataGrid.jsx';

function todayDate() {
  const now = new Date();
  const year = now.getFullYear();
  const month = String(now.getMonth() + 1).padStart(2, '0');
  const day = String(now.getDate()).padStart(2, '0');
  return `${year}-${month}-${day}`;
}

const AGENT_NAMES = ['Input', 'Intent Agent', 'Log Analysis Agent', 'GitHub Agent', 'Code Modification Agent', 'Communication Agent', 'SNOW Agent'];
const LABELS = {
  ready: 'Ready', running: 'Running', completed: 'Completed', failed: 'Failed',
  'completed-with-errors': 'Completed with errors',
  'not-applicable': 'No eligible incidents',
  blocked: 'Waiting for previous agent', 'not-implemented': 'Awaiting implementation',
  pending: 'Pending', selected: 'Waiting for log analysis', skipped: 'Excluded: no COMM',
  'handoff-ready': 'GitHub handoff ready', 'not-sql': 'Stopped: not SQL Exception',
  'override-created': 'Override JCL ready',
  unprocessed: 'Unprocessed: workflow stopped',
};
const COLUMNS = [
  { key: 'number', label: 'Incident', type: 'text' },
  { key: 'shortDescription', label: 'Short description', type: 'longtext' },
  { key: 'jobName', label: 'Job name', type: 'text' },
  { key: 'outcome', label: 'Outcome', type: 'text' },
  { key: 'currentAgent', label: 'Last agent', type: 'text' },
  { key: 'message', label: 'Details', type: 'longtext' },
  { key: 'logPath', label: 'Latest log', type: 'longtext' },
  { key: 'logModifiedAt', label: 'Log modified', type: 'datetime' },
  { key: 'returnCode', label: 'Matching Return Code', type: 'text' },
  { key: 'matchingSteps', label: 'Matching steps and lines', type: 'longtext' },
  { key: 'sourceSelections', label: 'Selected PROC/JCL', type: 'longtext' },
  { key: 'overridePaths', label: 'Override outputs', type: 'longtext' },
  { key: 'replacementCount', label: 'Prior GDG reuses updated', type: 'integer' },
  { key: 'resolvedParameters', label: 'Resolved PROC parameters', type: 'integer' },
];

export default function IncidentResponse() {
  const [workflow, setWorkflow] = useState(null);
  const [error, setError] = useState('');
  const [attempt, setAttempt] = useState(0);
  const [startDate, setStartDate] = useState(todayDate);
  const [endDate, setEndDate] = useState(todayDate);

  useEffect(() => {
    const controller = new AbortController();
    let timer;
    function receive(snapshot) {
      if (controller.signal.aborted) return;
      setWorkflow(snapshot);
      setError('');
      timer = setTimeout(refresh, snapshot.run?.status === 'running' ? 1500 : 15000);
    }
    async function refresh() {
      try {
        receive(await getJson('/api/incident-response/workflow', { signal: controller.signal }));
      } catch (caught) {
        if (controller.signal.aborted) return;
        setError(caught.message);
        timer = setTimeout(refresh, 3000);
      }
    }
    timer = setTimeout(refresh, 0);
    return () => { controller.abort(); clearTimeout(timer); };
  }, [attempt]);

  const run = workflow?.run;
  const inputs = workflow?.inputs;
  const agents = workflow?.agents || AGENT_NAMES.map((name, index) => ({
    name, status: index === 0 ? (error ? 'failed' : 'running') : index < 5 ? 'blocked' : 'not-implemented',
  }));
  const rows = (run?.incidents || []).map(row => ({
    ...row,
    outcome: row.status === 'failed' ? 'Skipped: processing error' : LABELS[row.status],
    matchingSteps: row.evidence?.map(match => `Line ${match.lineNumber}: ${match.stepName}${match.procStep ? ` / ${match.procStep}` : ''}`).join('; '),
    sourceSelections: row.sources?.map(source => `${source.sourceType} ${source.memberName}: ${source.sourcePath}, from line ${source.startLine}`).join('; '),
    overridePaths: row.overrides?.map(output => `${output.outputPath} (${output.status})`).join('; '),
    replacementCount: row.overrides?.reduce((total, output) => total + output.replacementCount, 0),
    resolvedParameters: row.overrides?.reduce((total, output) => total + (output.resolvedParameterCount || 0), 0),
  }));
  const skippedErrors = rows.filter(row => row.status === 'failed').length;
  const cards = [
    ['Fetched incidents', rows.length],
    ['COMM incidents', rows.filter(row => /COMM/i.test(row.shortDescription)).length],
    ['Incidents with overrides', rows.filter(row => row.status === 'override-created').length],
    ['Stopped: not SQL Exception', rows.filter(row => row.status === 'not-sql').length],
    ['Excluded: no COMM', rows.filter(row => row.status === 'skipped').length],
    ['Skipped: processing errors', skippedErrors],
  ];

  function retry() {
    setWorkflow(null);
    setError('');
    startWorkflow();
  }

  async function startWorkflow() {
    if (!startDate || !endDate) {
      setError('Choose a valid start date and end date.');
      return;
    }
    if (startDate > endDate) {
      setError('The start date must be on or before the end date.');
      return;
    }
    try {
      setError('');
      setWorkflow(null);
      const controller = new AbortController();
      const snapshot = await postJson('/api/incident-response/run', { startDate, endDate }, { signal: controller.signal });
      setWorkflow(snapshot);
      setAttempt(value => value + 1);
    } catch (caught) {
      setError(caught.message);
    }
  }

  return <section className="hub incident-response-hub">
    <div className="hub-heading">
      <span className="hub-icon incident-response"><Icon name="siren" size={27} /></span>
      <div><div className="hub-title-line"><h1>Incident Response</h1><span className="available-badge">AGENT WORKFLOW</span></div><p>LCS incident intake, intent detection and SQL Exception log routing</p></div>
    </div>
    <ol className="agent-workflow incident-workflow" aria-label="Incident Response agent workflow">
      {agents.map((agent, index) => <li key={agent.name} className={`agent-stage ${agent.status}`}>
        <span className="agent-stage-number">{index + 1}</span>
        <strong>{agent.name}</strong>
        <span role="status">{LABELS[agent.status]}</span>
        {agent.description && <small>{agent.description}</small>}
      </li>)}
    </ol>
    <section className="hub-card retrieval-policy" aria-labelledby="incident-input-title">
      <div className="hub-card-heading"><h2 id="incident-input-title">Input</h2><p>Choose the opened-date range, then start Incident Response.</p></div>
      <div className="retrieval-filters incident-response-date-range">
        <label>
          <span>Start date</span>
          <input type="date" value={startDate} max={endDate} onChange={event => setStartDate(event.target.value)} />
        </label>
        <label>
          <span>End date</span>
          <input type="date" value={endDate} min={startDate} onChange={event => setEndDate(event.target.value)} />
        </label>
      </div>
      <button className="outline-button" type="button" onClick={startWorkflow} disabled={Boolean(run?.status === 'running')}>
        {run?.status === 'running' ? 'Workflow running...' : 'Run Incident Response'}
      </button>
      {inputs ? <dl className="retrieval-filters">
        <div><dt>Assignment group</dt><dd>{inputs.assignmentGroup}</dd></div>
        <div><dt>Incident scope</dt><dd>Open only (active=true), opened within the selected date range, all pages</dd></div>
        {run?.filters && <div><dt>Selected date range</dt><dd>{run.filters.startDate} through {run.filters.endDate}</dd></div>}
        {inputs.priorityIncident && <div><dt>First incident to process</dt><dd>{inputs.priorityIncident}</dd></div>}
        <div><dt>Local codebase (instead of GitHub repository)</dt><dd><code>{inputs.codebasePath}</code></dd></div>
        <div><dt>Job log root</dt><dd><code>{inputs.logsPath}</code></dd></div>
      </dl> : <p role="status">{error ? 'Unable to load workflow inputs.' : 'Starting Incident Response...'}</p>}
      <p>Intent selects short descriptions containing COMM (case-insensitive). Log Analysis reads the newest TXT file by modification time in each job folder and checks for exactly <code>ABEND (S888)/(9080)</code> in the Return Code column.</p>
      <p>GitHub Agent selects the PROC using Step Name and also resolves the matching JCL by the log-header Job Name. Code Modification copies the original job card and control preamble, resolves PROC defaults plus JCL invocation parameters, and inlines the failed Proc Step through EOF. The original full-PROC EXEC is not rerun. The override is named after the job. A prior GDG reused later becomes <code>(0)</code>; new outputs and their consumers keep <code>(+1)</code>. No catalog lookup or submission occurs.</p>
      {workflow?.rulesFiles && <p>Executable agent rules (re-read per incident): <code>{workflow.rulesFiles.github}</code> and <code>{workflow.rulesFiles.codeModification}</code>. Identical outputs are reused; conflicting existing files are not overwritten.</p>}
      <p>If an incident cannot be processed, its error is recorded, that incident is skipped, and processing continues with the next incident. A failure to retrieve the incident list still stops the run.</p>
      {inputs?.priorityIncident && <p>All matching incidents are fetched and displayed. {inputs.priorityIncident} is attempted first, then processing continues with the remaining incidents.</p>}
      {inputs?.priorityIncident && run?.priorityIncidentFound === false && <p className="sync-error warning" role="status">{inputs.priorityIncident} was not found in the retrieved open incidents for this assignment group. Processing continues with the other incidents.</p>}
      {run && <p role="status">Workflow: <strong>{LABELS[run.status]}</strong>{run.finishedAt && <> - finished {new Date(run.finishedAt).toLocaleString()}</>}</p>}
      {error && <p className="sync-error" role="alert">{error}</p>}
      {run?.error && <p className="sync-error" role="alert">{run.error}</p>}
      {skippedErrors > 0 && <p className="sync-error warning" role="status">{skippedErrors} incident{skippedErrors === 1 ? ' was' : 's were'} skipped due to processing errors. These errors do not stop processing other incidents. See the results for details.</p>}
      {(['failed', 'completed-with-errors'].includes(run?.status) || (error && run?.status !== 'running')) && <button className="outline-button" onClick={retry}>Retry workflow</button>}
    </section>
    {run?.stages[0] === 'completed' && <>
      <div className="hub-summary results-summary">{cards.map(([label, count]) => <div key={label}><span>{label}</span><strong>{count}</strong></div>)}</div>
      <DataGrid columns={COLUMNS} rows={rows} rowKey={row => row.sysId} title="Incident routing results"
        description="Each incident is attempted through override creation before moving to the next. Errors skip only that incident; evidence, source selection and output decisions remain visible."
        emptyMessage="No active incidents opened today were found for the configured assignment group." />
      {rows.length > 0 && <section className="hub-card incident-process-explanations" aria-labelledby="process-explanation-title">
        <div className="hub-card-heading">
          <h2 id="process-explanation-title">Process Explanation</h2>
          <p>What happened after Log Analysis for each incident, without exposing raw log or JCL content.</p>
        </div>
        {rows.map(row => <details className="incident-process-item" key={row.sysId}>
          <summary><strong>{row.number}</strong><span>{row.outcome}</span></summary>
          <ol>
            {(row.processExplanation || []).map((step, index) => <li key={`${row.sysId}-${index}`} className={`process-decision ${step.decision}`}>
              <span className="process-agent">{step.agent}</span>
              <strong>{step.title}</strong>
              <p>{step.details}</p>
            </li>)}
          </ol>
        </details>)}
      </section>}
      {rows.filter(row => row.status === 'not-sql').map(row => <p key={row.sysId} className="sync-error warning" role="status"><strong>{row.number}:</strong> {row.message}</p>)}
    </>}
    <div className="hub-footnote"><Icon name="shield" size={15} />Only Override Library files are created; original PROC/JCL files and logs are unchanged. Generated JCL is not executed or deployed. Communication and SNOW actions remain unimplemented; no ServiceNow tickets are changed.</div>
  </section>;
}
