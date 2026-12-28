import { useState } from 'react';
import { downloadFile } from '../../api/client.js';
import DataGrid from '../ticket-intelligence/DataGrid.jsx';

const INPUTS = [['activeUsers', 'Active user list'], ['userList', 'Uploaded user list'], ['tasks', 'ServiceNow tasks']];

export default function ReconciliationViews({ reconciliation }) {
  const [selected, setSelected] = useState('activeUsers');
  const [exporting, setExporting] = useState('');
  const [error, setError] = useState('');
  const completed = reconciliation?.status === 'completed';
  const dataset = completed ? reconciliation.datasets[selected] : null;

  async function exportInput(key) {
    setError('');
    setExporting(key);
    try {
      await downloadFile(`/api/self-service/reconciliation/export/${key}`, `Self_Service_${key}.xlsx`);
    } catch (caught) {
      setError(caught.message);
    } finally {
      setExporting('');
    }
  }

  function moveTab(event) {
    const index = INPUTS.findIndex(([key]) => key === selected);
    const next = { ArrowRight: (index + 1) % 3, ArrowLeft: (index + 2) % 3, Home: 0, End: 2 }[event.key];
    if (next === undefined) return;
    event.preventDefault();
    setSelected(INPUTS[next][0]);
    event.currentTarget.querySelectorAll('[role=tab]')[next].focus();
  }

  return <section className="hub-card reconciliation-views" aria-labelledby="reconciliation-title">
    <div className="hub-card-heading"><h2 id="reconciliation-title">Reconciliation Agent</h2><p>Cleaning only: trim User Name in the CSV and Employee number in ServiceNow tasks and active users. No VLOOKUP, matching or access decisions.</p></div>
    {completed && <p>{reconciliation.changedIdentifiers} identifier values trimmed. Raw input snapshots are preserved.</p>}
    {reconciliation?.error && <p className="sync-error" role="alert">{reconciliation.error}</p>}
    {error && <p className="sync-error" role="alert">{error}</p>}
    <div className="reconciliation-exports" aria-label="Export cleaned inputs">
      {INPUTS.map(([key, title]) => <button key={key} className="outline-button" disabled={!completed || Boolean(exporting)} onClick={() => exportInput(key)}>
        {exporting === key ? 'Exporting...' : `Export ${title} Excel`}
      </button>)}
    </div>
    <div className="primary-tabs sheet-tabs" role="tablist" aria-label="Reconciliation input views" onKeyDown={moveTab}>
      {INPUTS.map(([key, title]) => <button key={key} id={`input-tab-${key}`} role="tab" aria-selected={selected === key} aria-controls="reconciliation-input-panel" tabIndex={selected === key ? 0 : -1} className={selected === key ? 'active' : ''} onClick={() => setSelected(key)}>{title}</button>)}
    </div>
    <div id="reconciliation-input-panel" role="tabpanel" aria-labelledby={`input-tab-${selected}`}>
      {dataset
        ? <DataGrid key={selected} title={dataset.title} columns={dataset.columns} rows={dataset.rows} emptyMessage="No rows in this input. The Excel export still includes the column headers." />
        : <p className="analysis-empty">Waiting for complete Data Retrieval inputs and successful cleaning.</p>}
    </div>
  </section>;
}
