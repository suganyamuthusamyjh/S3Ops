import { useEffect, useRef, useState } from 'react';
import Icon from '../../components/Icon.jsx';
import { downloadFile, getJson, postJson, uploadFile } from '../../api/client.js';
import DataGrid from './DataGrid.jsx';
import IncidentLookup from './IncidentLookup.jsx';

const ACCEPTED_FILES = '.xlsx,.xlsm,.csv';
const STEPS = [['source', 'Choose source'], ['incidents', 'Review incidents'], ['results', 'Agent results']];
const INCIDENT_COLUMNS = [
  { key: 'ticket_id', label: 'Ticket', type: 'text' },
  { key: 'opened_at', label: 'Opened', type: 'datetime' },
  { key: 'priority', label: 'Priority', type: 'text' },
  { key: 'state', label: 'State', type: 'text' },
  { key: 'assignment_group', label: 'Assignment Group', type: 'text' },
  { key: 'category', label: 'Category', type: 'text' },
  { key: 'ci', label: 'CI / Application', type: 'text' },
  { key: 'short_description', label: 'Short Description', type: 'longtext' },
  { key: 'resolved_at', label: 'Resolved', type: 'datetime' },
];

function isoDate(date) {
  const local = new Date(date.getTime() - date.getTimezoneOffset() * 60000);
  return local.toISOString().slice(0, 10);
}

function daysAgo(days) {
  const date = new Date();
  date.setDate(date.getDate() - days);
  return isoDate(date);
}

const formatTimestamp = value => (value ? new Intl.DateTimeFormat('en-US', { dateStyle: 'medium', timeStyle: 'short' }).format(new Date(value)) : '—');
const money = value => `$${Math.round(value || 0).toLocaleString('en-US')}`;

function Stepper({ step }) {
  const index = step === 'results' ? 2 : step === 'incidents' ? 1 : 0;
  return <ol className="hub-stepper" aria-label="Progress">{STEPS.map(([key, label], position) =>
    <li key={key} className={position < index ? 'done' : position === index ? 'current' : ''} aria-current={position === index ? 'step' : undefined}>
      <span>{position < index ? <Icon name="check" size={13} /> : position + 1}</span>{label}
    </li>)}</ol>;
}

function SourceChooser({ onChoose }) {
  return <div className="source-choice-grid">
    <button className="source-choice" onClick={() => onChoose('servicenow')}>
      <span className="source-choice-icon servicenow"><Icon name="workflow" size={26} /></span>
      <strong>Fetch from ServiceNow</strong>
      <span>Pull live incidents by date range and assignment group.</span>
      <span className="source-choice-cta">Set filters <Icon name="arrow" size={14} /></span>
    </button>
    <button className="source-choice" onClick={() => onChoose('upload')}>
      <span className="source-choice-icon excel"><Icon name="upload" size={26} /></span>
      <strong>Upload Incident Excel</strong>
      <span>Use an exported .xlsx or .csv file. Columns are mapped automatically.</span>
      <span className="source-choice-cta">Choose file <Icon name="arrow" size={14} /></span>
    </button>
  </div>;
}

function ServiceNowForm({ onLoaded, onBack }) {
  const [options, setOptions] = useState(null);
  const [form, setForm] = useState({ startDate: daysAgo(30), endDate: isoDate(new Date()), group: '', state: 'all' });
  const [status, setStatus] = useState({ busy: false, error: '' });
  const controllerRef = useRef(null);

  useEffect(() => {
    const controller = new AbortController();
    getJson('/api/assignment-groups', { signal: controller.signal })
      .then(data => { setOptions(data); setForm(current => ({ ...current, group: current.group || data.groups[0] })); })
      .catch(error => { if (error.name !== 'AbortError') setStatus({ busy: false, error: error.message }); });
    return () => { controller.abort(); controllerRef.current?.abort(); };
  }, []);

  const update = key => event => setForm(current => ({ ...current, [key]: event.target.value }));

  async function submit(event) {
    event.preventDefault();
    if (form.startDate > form.endDate) {
      setStatus({ busy: false, error: 'Start date must be on or before the end date.' });
      return;
    }
    controllerRef.current?.abort();
    const controller = new AbortController();
    controllerRef.current = controller;
    setStatus({ busy: true, error: '' });
    try {
      onLoaded(await postJson('/api/incidents/search', form, { signal: controller.signal }));
    } catch (error) {
      if (error.name !== 'AbortError') setStatus({ busy: false, error: error.message });
    }
  }

  return <form className="hub-card filter-form" onSubmit={submit}>
    <div className="hub-card-heading"><h3><Icon name="workflow" size={16} />ServiceNow filters</h3><p>Incidents opened within the date range for the selected assignment group.</p></div>
    <div className="filter-fields">
      <label>Start date<input type="date" required value={form.startDate} max={form.endDate} onChange={update('startDate')} /></label>
      <label>End date<input type="date" required value={form.endDate} min={form.startDate} onChange={update('endDate')} /></label>
      <label className="wide">Assignment group
        <select required value={form.group} onChange={update('group')} disabled={!options}>
          {!options && <option value="">Loading groups…</option>}
          {options?.groups.map(group => <option key={group} value={group}>{group}</option>)}
          {options && <option value={options.all}>{options.all} ({options.groups.length} groups)</option>}
        </select>
      </label>
      <label>Incident state
        <select value={form.state} onChange={update('state')} disabled={!options}>
          {options?.states.map(state => <option key={state.value} value={state.value}>{state.label}</option>)}
        </select>
      </label>
    </div>
    {status.error && <p className="sync-error" role="alert"><Icon name="siren" size={14} />{status.error}</p>}
    <div className="form-actions">
      <button type="button" className="outline-button" onClick={onBack} disabled={status.busy}>Back</button>
      <button type="submit" className="primary-button" disabled={status.busy || !options}>
        {status.busy ? <><span className="loading-spinner small" aria-hidden="true" />Fetching incidents…</> : <><Icon name="search" size={14} />Fetch incidents</>}
      </button>
    </div>
  </form>;
}

function UploadForm({ onLoaded, onBack }) {
  const [file, setFile] = useState(null);
  const [dragging, setDragging] = useState(false);
  const [status, setStatus] = useState({ busy: false, error: '' });
  const inputRef = useRef(null);

  function pick(candidate) {
    if (!candidate) return;
    if (!/\.(xlsx|xlsm|csv)$/i.test(candidate.name)) {
      setStatus({ busy: false, error: 'Only .xlsx, .xlsm and .csv files are supported.' });
      return;
    }
    setFile(candidate);
    setStatus({ busy: false, error: '' });
  }

  async function submit() {
    if (!file) return;
    setStatus({ busy: true, error: '' });
    try {
      onLoaded(await uploadFile('/api/incidents/upload', file));
    } catch (error) {
      setStatus({ busy: false, error: error.message });
    }
  }

  return <div className="hub-card">
    <div className="hub-card-heading"><h3><Icon name="upload" size={16} />Upload incident Excel</h3><p>The first sheet with data is used. Columns such as Number, Short description, Close notes and Assignment group are detected automatically.</p></div>
    <div
      className={`upload-zone ${dragging ? 'dragging' : ''}`}
      role="button"
      tabIndex={0}
      onClick={() => inputRef.current?.click()}
      onKeyDown={event => { if (event.key === 'Enter' || event.key === ' ') { event.preventDefault(); inputRef.current?.click(); } }}
      onDragOver={event => { event.preventDefault(); setDragging(true); }}
      onDragLeave={() => setDragging(false)}
      onDrop={event => { event.preventDefault(); setDragging(false); pick(event.dataTransfer.files?.[0]); }}
    >
      <span className="upload-emoji" aria-hidden="true">📁</span>
      <strong>{file ? file.name : 'Drag your incident Excel file here'}</strong>
      <span>{file ? `${(file.size / 1024).toFixed(1)} KB · click to choose a different file` : <>or <span className="browse-link">click to browse</span></>}</span>
      <small>Excel (.xlsx) or CSV • Any sheet name • Up to 25 MB</small>
      <input ref={inputRef} type="file" accept={ACCEPTED_FILES} hidden onChange={event => { pick(event.target.files?.[0]); event.target.value = ''; }} />
    </div>
    {status.error && <p className="sync-error" role="alert"><Icon name="siren" size={14} />{status.error}</p>}
    <div className="form-actions">
      <button type="button" className="outline-button" onClick={onBack} disabled={status.busy}>Back</button>
      <button type="button" className="primary-button" onClick={submit} disabled={!file || status.busy}>
        {status.busy ? <><span className="loading-spinner small" aria-hidden="true" />Reading file…</> : <><Icon name="upload" size={14} />Load incidents</>}
      </button>
    </div>
  </div>;
}

function MappingDetails({ source }) {
  const mapping = Object.entries(source.fieldMapping || {});
  if (source.type !== 'excel') return null;
  return <details className="mapping-details">
    <summary>Column mapping ({mapping.length} fields detected{source.unmappedColumns?.length ? `, ${source.unmappedColumns.length} columns ignored` : ''})</summary>
    <dl>{mapping.map(([field, column]) => <div key={field}><dt>{field.replaceAll('_', ' ')}</dt><dd>{column}</dd></div>)}</dl>
    {source.unmappedColumns?.length > 0 && <p>Ignored columns: {source.unmappedColumns.join(', ')}</p>}
  </details>;
}

function IncidentsStep({ dataset, onRun, onChangeSource, running, error }) {
  const { source, total, incidents } = dataset;
  return <>
    <div className="dataset-bar">
      <div>
        <span className="dataset-label"><span className="status-dot" />{source.type === 'servicenow' ? 'ServiceNow' : 'Excel upload'}</span>
        <h2>{total.toLocaleString('en-US')} incident{total === 1 ? '' : 's'}</h2>
        <p>{source.label} · loaded {formatTimestamp(source.fetchedAt)}</p>
      </div>
      <div className="dataset-actions">
        <button className="outline-button" onClick={onChangeSource} disabled={running}><Icon name="refresh" size={13} />Change source</button>
        <button className="primary-button run-agent" onClick={onRun} disabled={running || !total}>
          {running ? <><span className="loading-spinner small" aria-hidden="true" />Running agent…</> : <><Icon name="sparkles" size={15} />Run Agent</>}
        </button>
      </div>
    </div>
    {source.truncated && <p className="sync-error warning" role="status"><Icon name="siren" size={14} />ServiceNow matched {source.matched.toLocaleString('en-US')} incidents; only the newest {total.toLocaleString('en-US')} were loaded. Narrow the date range for a complete analysis.</p>}
    {error && <p className="sync-error" role="alert"><Icon name="siren" size={14} />{error}</p>}
    <MappingDetails source={source} />
    {total
      ? <DataGrid columns={INCIDENT_COLUMNS} rows={incidents} rowKey={row => row.ticket_id} title="Incidents" description="Search, sort and filter the incidents before running the agent." />
      : <div className="placeholder-state"><span className="placeholder-icon"><Icon name="search" size={30} /></span><h2>No incidents found</h2><p>Try a wider date range or a different assignment group.</p></div>}
  </>;
}

function ResultsStep({ analysis, onBack }) {
  const [active, setActive] = useState(0);
  const [exporting, setExporting] = useState({ busy: false, error: '' });
  const sheet = analysis.sheets[active];
  const { summary } = analysis;

  async function exportExcel() {
    setExporting({ busy: true, error: '' });
    try {
      await downloadFile(`/api/agent/export/${encodeURIComponent(analysis.datasetId)}`, 'Ticket_Intelligence_Analysis.xlsx');
      setExporting({ busy: false, error: '' });
    } catch (error) {
      setExporting({ busy: false, error: error.message });
    }
  }

  function handleKeyDown(event) {
    const count = analysis.sheets.length;
    const next = { ArrowRight: (active + 1) % count, ArrowLeft: (active + count - 1) % count, Home: 0, End: count - 1 }[event.key];
    if (next === undefined) return;
    event.preventDefault();
    setActive(next);
    event.currentTarget.querySelectorAll('[role="tab"]')[next]?.focus();
  }

  const cards = [
    ['Tickets analysed', summary.total.toLocaleString('en-US')],
    ['Months of data', summary.months],
    ['Average quality', `${summary.averageQuality}/100 · ${summary.grade}`],
    ['Sub-intents', summary.subIntents],
    ['Automation coverage', `${(summary.automationCoverage * 100).toFixed(1)}%`],
    ['Annual savings (T0–T2)', money(summary.annualSavings)],
    ['Chronic issues', summary.chronic],
    ['SLA risk tickets', summary.slaRisk],
  ];

  return <>
    <div className="dataset-bar">
      <div>
        <span className="dataset-label"><span className="status-dot" />Agent completed {formatTimestamp(analysis.generatedAt)}</span>
        <h2>Ticket Intelligence analysis</h2>
        <p>{analysis.source?.label} · ${analysis.assumptions.costPerHour}/hr, {analysis.assumptions.handleTimeHours * 60}-min handle time</p>
      </div>
      <div className="dataset-actions">
        <button className="outline-button" onClick={onBack}><Icon name="ticket" size={13} />Back to incidents</button>
        <button className="primary-button export-button" onClick={exportExcel} disabled={exporting.busy}>
          {exporting.busy ? <><span className="loading-spinner small" aria-hidden="true" />Exporting…</> : <><Icon name="download" size={14} />Export Excel</>}
        </button>
      </div>
    </div>
    {exporting.error && <p className="sync-error" role="alert"><Icon name="siren" size={14} />{exporting.error}</p>}
    <div className="hub-summary results-summary">{cards.map(([label, value]) => <div key={label}><span>{label}</span><strong>{value}</strong></div>)}</div>
    <div className="hub-panel">
      <div className="primary-tabs sheet-tabs" role="tablist" aria-label="Analysis sheets" onKeyDown={handleKeyDown}>
        {analysis.sheets.map((item, index) => <button key={item.name} id={`sheet-tab-${index}`} role="tab" className={index === active ? 'active' : ''} aria-selected={index === active} aria-controls="sheet-panel" tabIndex={index === active ? 0 : -1} onClick={() => setActive(index)}>
          <span className="sheet-number">{index + 1}</span>{item.name}
        </button>)}
      </div>
      <div id="sheet-panel" className="analysis-content sheet-panel" role="tabpanel" aria-labelledby={`sheet-tab-${active}`}>
        <div className="analysis-heading"><div><h2>{sheet.name}</h2><p>{sheet.description}</p></div></div>
        {sheet.parts.map(part => <DataGrid
          key={`${sheet.name}-${part.title || 'main'}`}
          title={sheet.parts.length > 1 ? part.title : undefined}
          columns={part.columns}
          rows={part.rows}
          defaultPageSize={sheet.parts.length > 1 ? 25 : 50}
          emptyMessage={sheet.name === 'SLA Risk Tickets' ? 'No P3/P4 tickets contain enough urgency language to be flagged.' : 'No rows for this dataset.'}
        />)}
      </div>
    </div>
  </>;
}

export default function TicketIntelligence() {
  const [step, setStep] = useState('source');
  const [dataset, setDataset] = useState(null);
  const [analysis, setAnalysis] = useState(null);
  const [run, setRun] = useState({ busy: false, error: '' });

  function loaded(data) {
    setDataset(data);
    setAnalysis(null);
    setRun({ busy: false, error: '' });
    setStep('incidents');
  }

  async function runAgent() {
    setRun({ busy: true, error: '' });
    try {
      const result = await postJson('/api/agent/run', { datasetId: dataset.datasetId });
      setAnalysis(result);
      setRun({ busy: false, error: '' });
      setStep('results');
      window.scrollTo(0, 0);
    } catch (error) {
      setRun({ busy: false, error: error.message });
    }
  }

  function changeSource() {
    setDataset(null);
    setAnalysis(null);
    setStep('source');
  }

  return <section className="hub">
    <div className="hub-heading">
      <span className="hub-icon"><Icon name="ticket" size={27} /></span>
      <div><div className="hub-title-line"><h1>Ticket Intelligence Hub</h1><span className="available-badge">AI POWERED</span></div><p>Quality Analysis &amp; Automation Opportunities</p></div>
      <Stepper step={step === 'servicenow' || step === 'upload' ? 'source' : step} />
    </div>
    {step === 'source' && <>
      <div className="step-intro"><h2>Where are your incidents?</h2><p>Choose a source. Nothing is fetched until you confirm.</p></div>
      <SourceChooser onChoose={setStep} />
      <IncidentLookup />
    </>}
    {step === 'servicenow' && <ServiceNowForm onLoaded={loaded} onBack={() => setStep('source')} />}
    {step === 'upload' && <UploadForm onLoaded={loaded} onBack={() => setStep('source')} />}
    {step === 'incidents' && dataset && <IncidentsStep dataset={dataset} onRun={runAgent} onChangeSource={changeSource} running={run.busy} error={run.error} />}
    {step === 'results' && analysis && <ResultsStep analysis={analysis} onBack={() => setStep('incidents')} />}
    <div className="hub-footnote"><Icon name="sparkles" size={15} />The agent scores quality, classifies intents into automation tiers, estimates ROI, and flags chronic issues and SLA risk — following the Ticket Intelligence Hub rules.</div>
  </section>;
}
