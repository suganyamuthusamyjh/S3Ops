import { useState } from 'react';
import { downloadFile } from '../../api/client.js';
import DataGrid from '../ticket-intelligence/DataGrid.jsx';

const VIEWS = [['notFound', 'Not in access list'], ['inactive', 'Found / inactive'], ['active', 'Found / active'], ['review', 'Needs review']];
const EXPORTS = [
  ['notFound', 'Export Case 1 Excel', 'Self_Service_User_Not_Found.xlsx'],
  ['found', 'Export Found Users Excel (2 sheets)', 'Self_Service_Found_Users.xlsx'],
];

export default function DecisionViews({ decision, ready, busy, onRun, rulesFile }) {
  const [selected, setSelected] = useState('notFound');
  const [exporting, setExporting] = useState('');
  const [error, setError] = useState('');
  const completed = decision?.status === 'completed';
  const dataset = completed ? decision.datasets[selected] : null;

  async function exportWorkbook(key, fileName) {
    setError('');
    setExporting(key);
    try {
      await downloadFile(`/api/self-service/decision/export/${key}`, fileName);
    } catch (caught) {
      setError(caught.message);
    } finally {
      setExporting('');
    }
  }

  function moveTab(event) {
    const index = VIEWS.findIndex(([key]) => key === selected);
    const next = { ArrowRight: (index + 1) % VIEWS.length, ArrowLeft: (index + VIEWS.length - 1) % VIEWS.length, Home: 0, End: VIEWS.length - 1 }[event.key];
    if (next === undefined) return;
    event.preventDefault();
    setSelected(VIEWS[next][0]);
    event.currentTarget.querySelectorAll('[role=tab]')[next].focus();
  }

  return <section className="hub-card reconciliation-views" aria-labelledby="decision-title">
    <div className="hub-card-heading"><h2 id="decision-title">Decision Agent</h2><p>Match task Employee number to monthly access-list User Name, then check the active-user snapshot.</p></div>
    <p>Rules: <code>{rulesFile}</code> (re-read on every run). All actions are proposals only. No requests are closed and no access is removed.</p>
    <p>Not in the complete scoped active-user snapshot means inferred inactive, not HR-confirmed. Multiple matching access entries are preserved and flagged for entitlement review.</p>
    {decision?.error && <p className="sync-error" role="alert">{decision.error}</p>}
    {error && <p className="sync-error" role="alert">{error}</p>}
    <div className="reconciliation-exports">
      <button className="primary-button" disabled={!ready || busy || Boolean(exporting)} onClick={onRun}>
        {decision?.status === 'running' ? 'Running Decision Agent...' : decision?.status === 'failed' ? 'Retry Decision Agent' : completed ? 'Rerun Decision Agent' : 'Run Decision Agent'}
      </button>
      {EXPORTS.map(([key, title, fileName]) => <button key={key} className="outline-button" disabled={!completed || busy || Boolean(exporting)} onClick={() => exportWorkbook(key, fileName)}>
        {exporting === key ? 'Exporting...' : title}
      </button>)}
    </div>
    {completed && <p role="status">{decision.summary.tasks} tasks: {decision.summary.notFound} not in access list; {decision.summary.inactive} inferred inactive; {decision.summary.active} active; {decision.summary.review} need review. Counts are tasks; tables may contain multiple matching access rows.</p>}
    {completed && decision.summary.review > 0 && <p className="sync-error warning" role="status">Needs review: {decision.summary.review} tasks are excluded from actionable Excel files. Check the Needs review tab before proceeding.</p>}
    <div className="primary-tabs sheet-tabs" role="tablist" aria-label="Decision results" onKeyDown={moveTab}>
      {VIEWS.map(([key, title]) => <button key={key} id={`decision-tab-${key}`} role="tab" aria-selected={selected === key} aria-controls="decision-panel" tabIndex={selected === key ? 0 : -1} className={selected === key ? 'active' : ''} onClick={() => setSelected(key)}>{title}</button>)}
    </div>
    <div id="decision-panel" role="tabpanel" aria-labelledby={`decision-tab-${selected}`}>
      {dataset
        ? <DataGrid key={selected} title={dataset.title} columns={dataset.columns} rows={dataset.rows} emptyMessage={selected === 'review' ? 'No tasks need additional review.' : 'No tasks in this case. Excel still includes the sheet headers.'} />
        : <p className="analysis-empty">Waiting for complete Reconciliation and a successful Decision Agent run.</p>}
    </div>
  </section>;
}
