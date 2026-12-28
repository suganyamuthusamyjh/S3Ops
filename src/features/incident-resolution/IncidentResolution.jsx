import { useEffect, useMemo, useState } from 'react';
import { getJson, postJson } from '../../api/client.js';
import Icon from '../../components/Icon.jsx';

function todayDate() {
  const now = new Date();
  return `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}-${String(now.getDate()).padStart(2, '0')}`;
}

function eventMessage(event) {
  if (event.type === 'investigation_chat_message') return event.message;
  if (event.type === 'agent_log') return `${event.agent}: ${event.summary}`;
  if (event.type === 'investigation_error') return event.error?.message || 'The investigation failed.';
  if (event.type === 'run_finished') return event.status === 'completed' ? 'Investigation completed.' : 'Investigation failed.';
  if (event.type === 'knowledge_saved') return 'Reviewed diagnostic knowledge saved to the workbook.';
  return '';
}

const PHASES = [
  { id: 1, label: 'Triage' },
  { id: 2, label: 'Diagnosis' },
  { id: 3, label: 'Resolution' },
  { id: 4, label: 'Post-resolution' },
];

export default function IncidentResolution() {
  const [assignmentGroup, setAssignmentGroup] = useState('');
  const [startDate, setStartDate] = useState(todayDate);
  const [endDate, setEndDate] = useState(todayDate);
  const [queueFilters, setQueueFilters] = useState(null);
  const [queue, setQueue] = useState([]);
  const [queueFetchedAt, setQueueFetchedAt] = useState('');
  const [queueLoading, setQueueLoading] = useState(false);
  const [queueError, setQueueError] = useState('');
  const [activeTicket, setActiveTicket] = useState(null);
  const [investigationIssue, setInvestigationIssue] = useState('');
  const [runStatus, setRunStatus] = useState('');
  const [events, setEvents] = useState([]);
  const [steps, setSteps] = useState([]);
  const [stepFeedback, setStepFeedback] = useState({});
  const [tree, setTree] = useState({});
  const [phases, setPhases] = useState({});
  const [pendingAction, setPendingAction] = useState('');
  const [actionError, setActionError] = useState('');
  const [streamError, setStreamError] = useState('');
  const [saved, setSaved] = useState(false);

  useEffect(() => {
    const controller = new AbortController();
    getJson('/api/incident-resolution/options', { signal: controller.signal })
      .then(options => setAssignmentGroup(options.assignmentGroup || ''))
      .catch(error => {
        if (error.name !== 'AbortError') setQueueError(error.message);
      });
    return () => controller.abort();
  }, []);

  useEffect(() => {
    if (!activeTicket?.ticketId || runStatus !== 'running') return undefined;
    const source = new EventSource(`/api/incident-resolution/events?ticketId=${encodeURIComponent(activeTicket.ticketId)}`);
    source.onmessage = message => {
      let event;
      try {
        event = JSON.parse(message.data);
      } catch {
        setStreamError('The event stream returned an unreadable update.');
        return;
      }
      setEvents(previous => previous.some(item => item.id === event.id) ? previous : [...previous, event]);
      setStreamError('');
      if (event.type === 'investigation_started') setRunStatus('running');
      if (event.type === 'ai_suggested_steps') {
        setSteps((event.steps || []).map(step => ({ ...step, feedback: null })));
        setStepFeedback({});
      }
      if (event.type === 'investigation_tree') {
        const nodeId = event.nodeId || event.hypothesisId;
        if (nodeId) setTree(previous => ({ ...previous, [nodeId]: { ...previous[nodeId], ...event } }));
      }
      if (event.type === 'phase_bar') setPhases(previous => ({
        ...previous,
        [event.phase]: { percent: event.percent, status: event.status },
      }));
      if (event.type === 'run_finished') setRunStatus(event.status);
      if (event.type === 'analyst_feedback_received' && event.feedbackType !== 'ai_step_feedback') {
        setPendingAction('');
      }
      if (event.type === 'knowledge_saved') setSaved(true);
    };
    source.onerror = () => setStreamError('Live updates are reconnecting. The workflow continues on the server.');
    return () => source.close();
  }, [activeTicket?.ticketId, runStatus]);

  const timeline = useMemo(() => events.map(event => ({
    id: event.id,
    text: eventMessage(event),
    createdAt: event.createdAt,
  })).filter(item => item.text), [events]);
  const evidenceCards = events.filter(event => event.type === 'evidence_card');
  const hypothesisNodes = Object.values(tree)
    .filter(node => node.nodeType === 'hypothesis')
    .map(node => ({
      ...node,
      steps: steps.filter(step => step.hypothesisId === node.hypothesisId),
    }));
  const rootCauseNode = Object.values(tree).find(node => node.nodeType === 'root_cause');
  const findingNodes = Object.values(tree).filter(node => node.nodeType === 'finding');
  const actionNodes = Object.values(tree).filter(node => node.nodeType === 'action');
  const latestSummary = [...events].reverse().find(event => event.type === 'investigation_summary_ready');
  const resolutionPrompt = [...events].reverse().find(event => event.type === 'resolution_prompt');
  const verificationPrompt = [...events].reverse().find(event => event.type === 'verification_prompt');
  const problemPrompt = [...events].reverse().find(event => event.type === 'problem_record_prompt');
  const kbPrompt = events.some(event => event.type === 'kb_save_prompt');

  async function loadQueue(event) {
    event?.preventDefault();
    const group = assignmentGroup.trim();
    if (!group) {
      setQueueError('Enter an assignment group name.');
      return;
    }
    if (!startDate || !endDate) {
      setQueueError('Choose a valid start date and end date.');
      return;
    }
    if (startDate > endDate) {
      setQueueError('The start date must be on or before the end date.');
      return;
    }
    setQueueLoading(true);
    setQueueError('');
    try {
      const result = await getJson(`/api/incident-resolution/incidents?startDate=${encodeURIComponent(startDate)}&endDate=${encodeURIComponent(endDate)}`);
      setQueue(result.incidents || []);
      setQueueFilters({ startDate, endDate });
      setAssignmentGroup(result.assignmentGroup || group);
      setQueueFetchedAt(result.fetchedAt || '');
      if (!result.incidents?.length) setQueueError(`No open incidents were found in ${group}.`);
    } catch (error) {
      setQueueError(error.message);
    } finally {
      setQueueLoading(false);
    }
  }

  async function selectIncident(incident) {
    setActionError('');
    setStreamError('');
    setEvents([]);
    setSteps([]);
    setTree({});
    setPhases({});
    setStepFeedback({});
    setSaved(false);
    setPendingAction('');
    setActiveTicket(incident);
    setInvestigationIssue('');
    setRunStatus('ready');
  }

  async function startInvestigation(event) {
    event?.preventDefault();
    const issue = investigationIssue.trim();
    if (!activeTicket?.ticketId) return;
    if (!issue) {
      setActionError('Describe what you want the agents to investigate before starting.');
      return;
    }
    if (issue.length > 2000) {
      setActionError('Keep the investigation request under 2,000 characters.');
      return;
    }
    setActionError('');
    setRunStatus('starting');
    setPendingAction('start');
    try {
      const started = await postJson('/api/incident-resolution/select', {
        ticketId: activeTicket.ticketId,
        startDate: queueFilters?.startDate,
        endDate: queueFilters?.endDate,
        investigationIssue: issue,
      });
      setRunStatus(started.status);
    } catch (error) {
      setRunStatus('ready');
      setActionError(error.message);
    } finally {
      setPendingAction('');
    }
  }

  async function submitFeedback(type, payload) {
    if (!activeTicket?.ticketId) return;
    setPendingAction(type);
    setActionError('');
    try {
      await postJson('/api/incident-resolution/feedback', {
        ticketId: activeTicket.ticketId,
        type,
        ...payload,
      });
      if (type === 'ai_step_feedback') {
        setStepFeedback(previous => ({ ...previous, [payload.stepIndex]: payload.action }));
      }
      setPendingAction('');
    } catch (error) {
      setActionError(error.message);
      setPendingAction('');
    }
  }

  async function saveKnowledge() {
    setPendingAction('knowledge');
    setActionError('');
    try {
      await postJson('/api/incident-resolution/knowledge/save', { ticketId: activeTicket.ticketId });
      setSaved(true);
      setPendingAction('');
    } catch (error) {
      setActionError(error.message);
      setPendingAction('');
    }
  }

  return <section className="incident-resolution page-shell" aria-labelledby="incident-resolution-title">
    <header className="resolution-heading">
      <div>
        <div className="resolution-kicker"><Icon name="siren" size={16} /> INCIDENT OPERATIONS</div>
        <h1 id="incident-resolution-title">Incident Resolution</h1>
        <p>Investigate ServiceNow incidents with evidence, analyst checkpoints, and a tracked resolution summary.</p>
      </div>
      <span className="resolution-live-badge"><span className="status-dot" /> ServiceNow queue</span>
    </header>

    <section className="resolution-panel" aria-labelledby="queue-title">
      <div className="resolution-panel-heading">
        <div><h2 id="queue-title">Open incident queue</h2><p>Uses the Incident Response assignment group and opened-date filtering.</p></div>
        <span className="resolution-count">{queue.length} incidents</span>
      </div>
      <form className="resolution-queue-form" onSubmit={loadQueue}>
        <label>Assignment group
          <input value={assignmentGroup || 'Loading…'} readOnly />
        </label>
        <label>Start date
          <input type="date" value={startDate} max={endDate} onChange={event => setStartDate(event.target.value)} />
        </label>
        <label>End date
          <input type="date" value={endDate} min={startDate} onChange={event => setEndDate(event.target.value)} />
        </label>
        <button className="primary-button" type="submit" disabled={queueLoading || !assignmentGroup}>
          <Icon name="refresh" size={15} />{queueLoading ? 'Loading queue…' : 'Load open incidents'}
        </button>
      </form>
      {queueFetchedAt && <p className="resolution-fetched">Last fetched {new Date(queueFetchedAt).toLocaleString()}</p>}
      {queueError && <p className="resolution-error" role="alert">{queueError}</p>}
      {actionError && !activeTicket && <p className="resolution-error" role="alert">{actionError}</p>}
      {queue.length > 0 && <div className="resolution-queue-list">
        {queue.map(incident => <article className={`resolution-ticket ${activeTicket?.ticketId === incident.ticketId ? 'selected' : ''}`} key={incident.ticketId}>
          <div className="resolution-ticket-main">
            <strong>{incident.ticketId}</strong>
            <span className="resolution-priority">Priority {incident.priority || '—'}</span>
            <p>{incident.shortDescription || incident.description || 'No short description'}</p>
            <small>{incident.state || 'Open'} · {incident.assignedTo || 'Unassigned'} · {incident.openedAt ? new Date(incident.openedAt).toLocaleString() : 'Opened date unavailable'}</small>
          </div>
          <button className="outline-button" type="button" onClick={() => selectIncident(incident)} disabled={runStatus === 'starting'}>
            {activeTicket?.ticketId === incident.ticketId && runStatus === 'running' ? 'Investigation active' : 'Investigate'}
          </button>
        </article>)}
      </div>}
    </section>

    {activeTicket && <div className="resolution-workspace">
      <section className="resolution-panel resolution-investigation" aria-labelledby="investigation-title">
        <div className="resolution-panel-heading">
          <div><h2 id="investigation-title">{activeTicket.ticketId} investigation</h2><p>{activeTicket.description}</p></div>
          <span className={`resolution-status ${runStatus}`}>{runStatus || 'connecting'}</span>
        </div>
        {streamError && <p className="resolution-warning" role="status">{streamError}</p>}
        {actionError && <p className="resolution-error" role="alert">{actionError}</p>}

        {runStatus === 'ready' && <form className="resolution-gate" onSubmit={startInvestigation}>
          <h3>What issue would you like the agents to investigate?</h3>
          <p><strong>ServiceNow description:</strong> {activeTicket.details || activeTicket.description || 'No incident description provided.'}</p>
          <label className="resolution-issue-label" htmlFor="resolution-investigation-issue">
            Describe the issue, impact, or symptoms to diagnose
            <textarea
              id="resolution-investigation-issue"
              value={investigationIssue}
              onChange={event => setInvestigationIssue(event.target.value)}
              maxLength={2000}
              required
              placeholder="For example: explain what is failing, who is affected, and when it started."
            />
          </label>
          <div className="resolution-step-actions">
            <button type="submit" className="primary-button" disabled={Boolean(pendingAction)}>
              {pendingAction === 'start' ? 'Starting…' : 'Start diagnosis'}
            </button>
          </div>
        </form>}

        {Object.keys(phases).length > 0 && <section className="resolution-phase-bar" aria-label="Investigation phase progress">
          {PHASES.map(phase => {
            const progress = phases[phase.id] || { percent: 0, status: 'pending' };
            return <div className={`resolution-phase ${progress.status}`} key={phase.id}>
              <div><strong>{phase.id}. {phase.label}</strong><span>{progress.status === 'complete' ? 'Complete' : progress.status === 'error' ? 'Error' : progress.status === 'in-progress' ? 'In progress' : 'Pending'}</span></div>
              <div className="resolution-phase-track" aria-label={`${phase.label} ${progress.percent}%`}>
                <span style={{ width: `${progress.percent}%` }} />
              </div>
            </div>;
          })}
        </section>}

        {(hypothesisNodes.length > 0 || steps.length > 0) && <section className="resolution-tree" aria-labelledby="investigation-tree-title">
          <div className="resolution-tree-heading">
            <h3 id="investigation-tree-title">Investigation tree</h3>
            <span>Hypotheses, findings, and diagnostic steps</span>
          </div>
          {rootCauseNode && <div className="resolution-root-cause">
            <strong>Root cause confirmed: {rootCauseNode.title}</strong>
            {rootCauseNode.description && <p>{rootCauseNode.description}</p>}
            {rootCauseNode.confidence !== null && rootCauseNode.confidence !== undefined && <span>{Math.round(rootCauseNode.confidence * 100)}% confidence</span>}
          </div>}
          {(hypothesisNodes.length ? hypothesisNodes : [{
            hypothesisId: 'unassigned',
            title: 'Diagnostic steps',
            description: '',
            status: 'pending',
            confidence: null,
            steps,
          }]).map((hypothesis, hypothesisIndex) => <details className="resolution-hypothesis" key={hypothesis.hypothesisId} open={hypothesisIndex === 0}>
            <summary>
              <strong>Hypothesis {hypothesisIndex + 1}: {hypothesis.title || hypothesis.hypothesisId}</strong>
              <span className={`resolution-node-status ${hypothesis.status || 'pending'}`}>{hypothesis.status || 'pending'}</span>
            </summary>
            {hypothesis.description && <p className="resolution-hypothesis-description">{hypothesis.description}</p>}
            {hypothesis.confidence !== null && hypothesis.confidence !== undefined && <div className="resolution-confidence">
              <span>Confidence {Math.round(hypothesis.confidence * 100)}%</span>
              <div><span style={{ width: `${Math.round(hypothesis.confidence * 100)}%` }} /></div>
            </div>}
            {findingNodes.filter(finding => finding.parentId === hypothesis.hypothesisId).map(finding => <div className="resolution-finding" key={finding.nodeId}>
              <strong>{finding.title}</strong><p>{finding.description}</p>
            </div>)}
            {hypothesis.steps.map((step, index) => {
              const stepNode = tree[`step-${step.stepIndex}`];
              const status = stepNode?.status || stepFeedback[step.stepIndex] || step.initialStatus || 'pending';
              const responded = Boolean(stepFeedback[step.stepIndex]);
              const feedbackLabel = { rule_out: 'ruled out', skipped: 'skipped', executed: 'executed', confirmed: 'confirmed' }[stepFeedback[step.stepIndex]];
              return <article className={`resolution-tree-step ${status}`} key={`${step.stepIndex}-${step.query}`}>
                <div className="resolution-step-title">
                  <strong>Step {index + 1} · {step.queryType || 'diagnostic'}</strong>
                  <span>{status}</span>
                </div>
                <p>{step.query || 'Review the diagnostic evidence.'}</p>
                {step.simulatedResult && <p className="resolution-evidence"><strong>Expected result:</strong> {step.simulatedResult}</p>}
                <div className="resolution-step-actions">
                  <button type="button" className="outline-button" disabled={responded || Boolean(pendingAction)} onClick={() => submitFeedback('ai_step_feedback', { stepIndex: step.stepIndex, action: 'executed' })}>Mark executed</button>
                  <button type="button" className="outline-button" disabled={responded || Boolean(pendingAction)} onClick={() => submitFeedback('ai_step_feedback', { stepIndex: step.stepIndex, action: 'confirmed' })}>Confirm finding</button>
                  <button type="button" className="outline-button" disabled={responded || Boolean(pendingAction)} onClick={() => submitFeedback('ai_step_feedback', { stepIndex: step.stepIndex, action: 'rule_out' })}>Rule out</button>
                  <button type="button" className="text-button" disabled={responded || Boolean(pendingAction)} onClick={() => submitFeedback('ai_step_feedback', { stepIndex: step.stepIndex, action: 'skipped' })}>Skip step</button>
                  {responded && <span className="feedback-saved">Recorded: {feedbackLabel}</span>}
                </div>
              </article>;
            })}
          </details>)}
          {actionNodes.length > 0 && <div className="resolution-tree-actions">
            <strong>Resolution actions</strong>
            {actionNodes.map(action => <div key={action.nodeId}><span className="resolution-node-status complete">Complete</span>{action.title}</div>)}
          </div>}
        </section>}

        {resolutionPrompt && runStatus === 'running' && <div className="resolution-gate" role="group" aria-label="Resolution approval">
          <h3>Analyst approval required</h3>
          <p>{resolutionPrompt.resolutionText || 'No resolution steps are available for this incident. Continue only after reviewing the evidence.'}</p>
          {resolutionPrompt.scriptName && <p className="resolution-warning">Configured script: {resolutionPrompt.scriptName}. It will run only after you explicitly approve.</p>}
          <div className="resolution-step-actions">
            <button type="button" className="primary-button" disabled={Boolean(pendingAction)} onClick={() => submitFeedback('resolution_feedback', { action: 'proceed' })}>Approve resolution</button>
            <button type="button" className="outline-button" disabled={Boolean(pendingAction)} onClick={() => submitFeedback('resolution_feedback', { action: 'skip' })}>Do not apply</button>
          </div>
        </div>}

        {verificationPrompt && runStatus === 'running' && <div className="resolution-gate" role="group" aria-label="Fix verification">
          <h3>Verify the proposed fix</h3>
          <p>Confirm the service behavior in the target system. This workbench does not run diagnostic SQL or log commands against production systems.</p>
          <div className="resolution-step-actions">
            <button type="button" className="primary-button" disabled={Boolean(pendingAction)} onClick={() => submitFeedback('fix_verification_feedback', { action: 'verified' })}>Verified</button>
            <button type="button" className="outline-button" disabled={Boolean(pendingAction)} onClick={() => submitFeedback('fix_verification_feedback', { action: 'failed' })}>Not verified</button>
          </div>
        </div>}

        {problemPrompt && runStatus === 'running' && <div className="resolution-gate" role="group" aria-label="Create problem record">
          <h3>Create a ServiceNow problem record?</h3>
          <p>The proposed resolution appears to be temporary or mitigating.</p>
          <div className="resolution-step-actions">
            <button type="button" className="primary-button" disabled={Boolean(pendingAction)} onClick={() => submitFeedback('problem_record_feedback', { action: 'create' })}>Create problem</button>
            <button type="button" className="outline-button" disabled={Boolean(pendingAction)} onClick={() => submitFeedback('problem_record_feedback', { action: 'skip' })}>Skip</button>
          </div>
        </div>}

        {kbPrompt && <div className="resolution-gate">
          <h3>Save reviewed knowledge</h3>
          <p>Save the reviewed hypotheses, diagnostic steps, and resolution text to the incident metadata workbook.</p>
          <button type="button" className="outline-button" onClick={saveKnowledge} disabled={saved || Boolean(pendingAction) || !['completed', 'failed'].includes(runStatus)}>
            {saved ? 'Knowledge saved' : pendingAction === 'knowledge' ? 'Saving…' : !['completed', 'failed'].includes(runStatus) ? 'Available after investigation' : 'Save knowledge'}
          </button>
        </div>}

        {latestSummary && (() => {
          const summary = latestSummary.summary || latestSummary;
          return <div className="resolution-summary" aria-live="polite">
            <h3>Investigation summary</h3>
            {summary.problemStatement && <p><strong>Issue investigated:</strong> {summary.problemStatement}</p>}
            <p><strong>Root cause:</strong> {summary.rootCause || summary.root_cause || 'Pending analyst review'}</p>
            {summary.rootCauseDescription && <p>{summary.rootCauseDescription}</p>}
            <p><strong>Confidence:</strong> {typeof summary.confidence === 'number' ? `${Math.round(summary.confidence * 100)}%` : 'Not scored'}</p>
            {summary.keyEvidence?.length > 0 && <div>
              <strong>Key evidence</strong>
              <ul>{summary.keyEvidence.map((item, index) => <li key={`${item.hypothesisId}-${index}`}>{item.result || item.query} <span>({item.status})</span></li>)}</ul>
            </div>}
            {summary.hypotheses?.length > 0 && <details className="resolution-summary-details">
              <summary>Hypothesis analysis ({summary.hypotheses.length})</summary>
              {summary.hypotheses.map(hypothesis => <article key={hypothesis.hypothesisId}>
                <strong>{hypothesis.title}</strong><span className={`resolution-node-status ${hypothesis.status}`}>{hypothesis.status}</span>
                {hypothesis.description && <p>{hypothesis.description}</p>}
                {hypothesis.steps?.map((step, index) => <p key={`${hypothesis.hypothesisId}-${index}`}><strong>Step:</strong> {step.query} <span>({step.status})</span>{step.result ? ` — ${step.result}` : ''}</p>)}
              </article>)}
            </details>}
            {summary.resolutionActions?.length > 0 && <div><strong>Resolution actions</strong><ol>{summary.resolutionActions.map((action, index) => <li key={`${index}-${action}`}>{action}</li>)}</ol></div>}
            {summary.fixVerified !== null && summary.fixVerified !== undefined && <p><strong>Fix verification:</strong> {summary.fixVerified ? 'Verified' : 'Not verified'}</p>}
            {summary.scriptOutput && <details className="resolution-summary-details"><summary>Script output</summary><pre>{summary.scriptOutput.stdout || summary.scriptOutput.stderr || 'No script output.'}</pre></details>}
            {summary.postMortem && <details className="resolution-summary-details"><summary>Post-mortem report</summary><pre>{JSON.stringify(summary.postMortem, null, 2)}</pre></details>}
          </div>;
        })()}

        {evidenceCards.length > 0 && <section className="resolution-evidence-list" aria-labelledby="evidence-title">
          <h3 id="evidence-title">Supporting evidence</h3>
          {evidenceCards.map((card, index) => <details className={`resolution-evidence-card ${card.severity || 'info'}`} key={card.id} open={index === evidenceCards.length - 1}>
            <summary><strong>{card.title || 'Evidence'}</strong><time>{card.createdAt ? new Date(card.createdAt).toLocaleTimeString() : ''}</time></summary>
            <p>{card.content}</p>
            {card.confidence !== null && card.confidence !== undefined && <span>{Math.round(card.confidence * 100)}% confidence</span>}
          </details>)}
        </section>}

        <div className="resolution-timeline" aria-live="polite">
          <h3>Agent activity</h3>
          {timeline.length ? timeline.map(item => <article key={item.id}><time>{item.createdAt ? new Date(item.createdAt).toLocaleTimeString() : ''}</time><p>{item.text}</p></article>)
            : <p className="resolution-muted">Select an incident to start the investigation.</p>}
        </div>
      </section>
    </div>}
  </section>;
}
