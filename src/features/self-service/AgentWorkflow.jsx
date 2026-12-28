import { useEffect, useState } from 'react';
import { getJson, postJson, uploadFile } from '../../api/client.js';
import ReconciliationViews from './ReconciliationViews.jsx';
import DecisionViews from './DecisionViews.jsx';
import ServiceNowAgentPanel from './ServiceNowAgentPanel.jsx';

const LABELS = {
  scheduled: 'Scheduled', running: 'Running', completed: 'Completed', failed: 'Failed',
  blocked: 'Waiting for previous agent', 'not-implemented': 'Awaiting implementation',
  'awaiting-input': 'Waiting for User List CSV', ready: 'Ready',
};

const timestamp = (value, timeZone) => new Intl.DateTimeFormat('en-US', {
  dateStyle: 'medium', timeStyle: 'short', timeZone,
}).format(new Date(value));

export default function AgentWorkflow({ renderResults }) {
  const [workflow, setWorkflow] = useState(null);
  const [error, setError] = useState('');
  const [fetchError, setFetchError] = useState('');
  const [running, setRunning] = useState(false);
  const [file, setFile] = useState(null);

  useEffect(() => {
    const controller = new AbortController();
    let timer;
    async function refresh() {
      try {
        setWorkflow(await getJson('/api/self-service/workflow', { signal: controller.signal }));
        setFetchError('');
      } catch (caught) {
        if (caught.name !== 'AbortError') setFetchError(caught.message);
      } finally {
        if (!controller.signal.aborted) timer = setTimeout(refresh, 3000);
      }
    }
    void refresh();
    return () => { controller.abort(); clearTimeout(timer); };
  }, []);

  async function runRetrieval() {
    setRunning(true);
    setError('');
    try {
      setWorkflow(await postJson('/api/self-service/retrieval/run', {}));
    } catch (caught) {
      setError(caught.message);
    } finally {
      setRunning(false);
    }
  }

  async function uploadUsers(event) {
    event.preventDefault();
    if (!file) return;
    setError('');
    if (!/\.csv$/i.test(file.name) || file.size > 25 * 1024 * 1024) {
      setError('Choose a CSV file no larger than 25 MB.');
      return;
    }
    setRunning(true);
    try {
      setWorkflow(await uploadFile('/api/self-service/user-list', file));
      setFile(null);
    } catch (caught) {
      setError(caught.message);
    } finally {
      setRunning(false);
    }
  }

  async function retryCleaning() {
    setError('');
    setRunning(true);
    try {
      setWorkflow(await postJson('/api/self-service/reconciliation/run', {}));
    } catch (caught) {
      setError(caught.message);
    } finally {
      setRunning(false);
    }
  }

  async function runDecision() {
    setError('');
    setRunning(true);
    try {
      setWorkflow(await postJson('/api/self-service/decision/run', {}));
    } catch (caught) {
      setError(caught.message);
    } finally {
      setRunning(false);
    }
  }

  async function serviceNowAction(kind, path, body) {
    setError('');
    setRunning(true);
    try {
      setWorkflow(await postJson(`/api/self-service/servicenow/${kind}/${path}`, body));
    } catch (caught) {
      setError(caught.message);
    } finally {
      setRunning(false);
    }
  }
  const current = workflow?.currentRun;
  const latest = workflow?.latestRun;
  const busy = running || current?.status === 'running' || current?.reconciliation?.status === 'running' || current?.decision?.status === 'running';
  const filters = workflow?.period.filters;
  const zone = workflow?.serverTimeZone;

  return <>
    {error && <p className="sync-error" role="alert">{error}</p>}
    {fetchError && <p className="sync-error" role="alert">{fetchError}</p>}
    {!workflow && !fetchError && <p role="status">Loading agent workflow...</p>}
    {workflow && <>
      <ol className="agent-workflow" aria-label="Agent workflow">
        {workflow.agents.map((agent, index) => <li key={agent.name} className={`agent-stage ${agent.status}`}>
          <span className="agent-stage-number">{index + 1}</span>
          <strong>{agent.name}</strong>
          <span role="status">{LABELS[agent.status]}</span>
          {index > 0 && <small>{index === 1 ? 'Cleans the three inputs after retrieval completes.' : index === 2 ? 'Matches cleaned inputs and prepares two decision workbooks.' : 'Creates incidents and closes tasks in ServiceNow, only after two approvals each.'}</small>}
        </li>)}
      </ol>
      <section className="hub-card retrieval-policy" aria-labelledby="retrieval-title">
        <div className="hub-card-heading"><h2 id="retrieval-title">Data Retrieval Agent</h2><p>Manual testing mode. Automatic retrieval scheduling is disabled.</p></div>
        <dl className="retrieval-filters">
          <div><dt>Start date</dt><dd>{filters.startDate}</dd></div>
          <div><dt>End date</dt><dd>{filters.endDate}</dd></div>
          <div><dt>Assignment group</dt><dd>{filters.group}</dd></div>
          <div><dt>Application</dt><dd>{filters.application}</dd></div>
          <div><dt>Task state</dt><dd>Open only</dd></div>
        </dl>
        <p>This test run uses the fixed ServiceNow dates shown above and runs only when started here.</p>
        <p>Rules are re-read from <code>{workflow.rulesFile}</code> on every run.</p>
        <p><strong>Active-user scope:</strong> {workflow.activeUserScope}</p>
        {workflow.unmappedTaskFields?.length > 0 && <p className="sync-error warning" role="status">Unmapped ServiceNow columns: {workflow.unmappedTaskFields.join(', ')}. These are blank until their exact field names are confirmed.</p>}
        <p>Automatic retrieval: <strong>disabled</strong>.</p>
        {current && <p>Current period: <strong>{LABELS[current.status]}</strong> · started {timestamp(current.startedAt, zone)}{current.finishedAt && <> · finished {timestamp(current.finishedAt, zone)}</>}</p>}
        {current?.error && <p className="sync-error" role="alert">{current.error}</p>}
        <form className="user-list-upload" onSubmit={uploadUsers}>
          <label htmlFor="user-list-csv">User List CSV (required for this month)</label>
          <p>Required columns: User Name, FULL NAME, Access, User ID. Equivalent headers such as Username, Full_Name and UserID are accepted. UTF-8 CSV, up to 25 MB / 20,000 rows. IDs are kept as text.</p>
          <input id="user-list-csv" type="file" accept=".csv,text/csv" disabled={busy} onChange={event => setFile(event.target.files?.[0] || null)} />
          <button type="submit" className="primary-button" disabled={busy || !file}>{busy ? 'Processing inputs...' : 'Upload user list'}</button>
          {workflow.userList && <p>Uploaded: <strong>{workflow.userList.fileName}</strong> · {workflow.userList.total} rows. Replacing it refreshes active users and reruns cleaning.</p>}
        </form>
        <div className="form-actions">
          <button className="primary-button" onClick={runRetrieval} disabled={busy || !workflow.due || (!workflow.retrievalRefreshRequired && (current?.status === 'completed' || current?.status === 'awaiting-input'))}>
            {busy ? 'Processing inputs...' : workflow.retrievalRefreshRequired ? 'Refresh Data Retrieval' : current?.status === 'failed' ? 'Retry Data Retrieval' : current?.status === 'completed' ? 'Monthly retrieval completed' : current?.status === 'awaiting-input' ? 'Upload CSV to complete retrieval' : 'Run Data Retrieval now'}
          </button>
        </div>
      </section>
      <p className="reconciliation-policy-note">Cleaning rules: <code>{workflow.reconciliationRulesFile}</code> (re-read on every cleaning run).</p>
      {current?.status === 'completed' && current.reconciliation?.status !== 'completed' && <button className="outline-button" disabled={busy} onClick={retryCleaning}>Retry Reconciliation</button>}
      <ReconciliationViews reconciliation={current?.reconciliation} />
      <DecisionViews decision={current?.decision} ready={current?.status === 'completed' && current.reconciliation?.status === 'completed'} busy={busy} onRun={runDecision} rulesFile={workflow.decisionRulesFile} />
      {workflow.serviceNowAgent && <ServiceNowAgentPanel agent={workflow.serviceNowAgent} rulesFile={workflow.serviceNowAgentRulesFile} busy={busy} onAction={serviceNowAction} />}
      {latest?.result && current?.reconciliation?.status !== 'completed' && <section aria-label="Latest retrieved tasks">
        <div className="step-intro"><h2>Raw ServiceNow task input</h2><p>Period {latest.period} · {latest.trigger} run. Not ready for handoff until all inputs are available and cleaning completes.</p></div>
        {renderResults(latest.result)}
      </section>}
    </>}
  </>;
}
