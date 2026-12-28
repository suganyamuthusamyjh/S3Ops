const taskResultLabel = result => result.status === 'done' ? 'Closed' : result.status === 'skipped' ? 'Already closed' : 'Failed';

export default function ServiceNowAgentPanel({ agent, rulesFile, busy, onAction }) {
  const notFound = agent.operations.find(operation => operation.kind === 'notFound');
  const found = agent.operations.find(operation => operation.kind === 'found');

  function resultsTable(operation) {
    const results = Object.entries(operation.closeResults);
    if (!results.length) return null;
    return <table className="data-grid" aria-label={`Task closing results for ${operation.label}`}>
      <thead><tr><th>Task</th><th>Status</th><th>Result</th></tr></thead>
      <tbody>{results.map(([number, result]) => <tr key={number}>
        <td>{number}</td><td>{taskResultLabel(result)}</td><td>{result.message}</td>
      </tr>)}</tbody>
    </table>;
  }

  return <section className="hub-card" aria-labelledby="sn-agent-title">
    <div className="hub-card-heading">
      <h2 id="sn-agent-title">ServiceNow Agent</h2>
      <p>Rules: <code>{rulesFile}</code>{agent.assignment && <> · incidents go to {agent.assignment.group} / {agent.assignment.user}</>}.</p>
    </div>
    {!agent.writesEnabled && <p className="sync-error warning" role="status">ServiceNow writes are disabled ("writesEnabled" in the rules file). Automation and incident creation are paused.</p>}
    {agent.error && <p className="sync-error" role="alert">{agent.error}</p>}

    {notFound && <article className="agent-operation">
      <h3>Case 1: automatic task closure</h3>
      <p>{notFound.taskNumbers.length} task(s) for users not found in the access list.</p>
      {notFound.status === 'closed' && <p role="status"><strong>{notFound.taskNumbers.length} task(s) automatically closed by S3OPS Agent.</strong></p>}
      {notFound.status === 'ready' && <p role="status">Automatic closure will run now and is checked every 5 seconds.</p>}
      {notFound.status === 'closing' && <p role="status">S3OPS Agent is closing these tasks.</p>}
      {notFound.error && <p className="sync-error" role="alert">{notFound.error}</p>}
      {resultsTable(notFound)}
    </article>}

    {found && <article className="agent-operation">
      <h3>Cases 2 and 3: Found users</h3>
      <p>{found.taskNumbers.length} task(s) · {found.counts.inactive} inactive · {found.counts.active} active</p>
      {found.error && <p className="sync-error" role="alert">{found.error}</p>}
      {found.incident
        ? <>
            <p role="status">Incident <strong>{found.incident.number}</strong> is monitored every 5 seconds. Related tasks close automatically after the incident is resolved.</p>
            {found.incidentState && <p>Latest state: <strong>{found.incidentState.stateLabel || found.incidentState.state}</strong> · checked {new Date(found.incidentState.checkedAt).toLocaleString()}</p>}
            {found.status === 'closed' && <p role="status"><strong>All related tasks were processed and closed by S3OPS Agent.</strong></p>}
          </>
        : <>
            <details>
              <summary>Incident that will be created</summary>
              <p><strong>{found.preview.shortDescription}</strong></p>
              <pre className="agent-preview">{found.preview.description}</pre>
            </details>
            <div className="form-actions">
              <button className="primary-button" disabled={busy || !agent.writesEnabled} onClick={() => onAction(found.kind, 'incident', {})}>
                {busy ? 'Creating incident...' : 'Create one incident for found users'}
              </button>
            </div>
          </>}
      {resultsTable(found)}
    </article>}

    {!agent.operations.length && !agent.error && <p>Nothing to process for this period.</p>}
  </section>;
}
