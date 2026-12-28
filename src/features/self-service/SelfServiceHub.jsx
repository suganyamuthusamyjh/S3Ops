import { useEffect, useRef, useState } from 'react';
import Icon from '../../components/Icon.jsx';
import { getJson, postJson } from '../../api/client.js';
import DataGrid from '../ticket-intelligence/DataGrid.jsx';
import AgentWorkflow from './AgentWorkflow.jsx';

const STEPS = [['filters', 'Set filters'], ['tasks', 'Review tasks']];
const TASK_COLUMNS = [
  { key: 'number', label: 'Task', type: 'text' },
  { key: 'parent', label: 'Parent Incident / RITM', type: 'text' },
  { key: 'task_type', label: 'Task Type', type: 'text' },
  { key: 'opened_at', label: 'Opened', type: 'datetime' },
  { key: 'state', label: 'State', type: 'text' },
  { key: 'priority', label: 'Priority', type: 'text' },
  { key: 'assignment_group', label: 'Assignment Group', type: 'text' },
  { key: 'assigned_to', label: 'Assigned To', type: 'text' },
  { key: 'short_description', label: 'Short Description', type: 'longtext' },
  { key: 'parent_description', label: 'Parent Short Description', type: 'longtext' },
  { key: 'description', label: 'Description', type: 'longtext' },
  { key: 'due_date', label: 'Due', type: 'datetime' },
  { key: 'closed_at', label: 'Closed', type: 'datetime' },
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
const isClosed = row => !row.active;

function Stepper({ step }) {
  const index = step === 'tasks' ? 1 : 0;
  return <ol className="hub-stepper" aria-label="Progress">{STEPS.map(([key, label], position) =>
    <li key={key} className={position < index ? 'done' : position === index ? 'current' : ''} aria-current={position === index ? 'step' : undefined}>
      <span>{position < index ? <Icon name="check" size={13} /> : position + 1}</span>{label}
    </li>)}</ol>;
}

function TaskFilterForm({ initial, onLoaded }) {
  const [options, setOptions] = useState(null);
  const [form, setForm] = useState(initial || { startDate: daysAgo(30), endDate: isoDate(new Date()), group: '', state: 'all', application: '1099PRO' });
  const [status, setStatus] = useState({ busy: false, error: '' });
  const controllerRef = useRef(null);

  useEffect(() => {
    const controller = new AbortController();
    getJson('/api/tasks/options', { signal: controller.signal })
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
      onLoaded(await postJson('/api/tasks/search', form, { signal: controller.signal }), form);
    } catch (error) {
      if (error.name !== 'AbortError') setStatus({ busy: false, error: error.message });
    }
  }

  return <form className="hub-card filter-form" onSubmit={submit}>
    <div className="hub-card-heading"><h3><Icon name="workflow" size={16} />ServiceNow task filters</h3><p>Match the application in a task or parent incident/RITM short description, then show related tasks within the selected date range, group and state.</p></div>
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
      <label>Application
        <select required value={form.application} onChange={update('application')} disabled={!options}>
          {options?.applications.map(application => <option key={application} value={application}>{application}</option>)}
        </select>
      </label>
      <label>Task state
        <select value={form.state} onChange={update('state')} disabled={!options}>
          {options?.states.map(state => <option key={state.value} value={state.value}>{state.label}</option>)}
        </select>
      </label>
    </div>
    {status.error && <p className="sync-error" role="alert"><Icon name="siren" size={14} />{status.error}</p>}
    <div className="form-actions">
      <button type="submit" className="primary-button" disabled={status.busy || !options}>
        {status.busy ? <><span className="loading-spinner small" aria-hidden="true" />Fetching tasks…</> : <><Icon name="search" size={14} />Fetch tasks</>}
      </button>
    </div>
  </form>;
}

function TasksStep({ result, onChangeFilters }) {
  const { source, total, tasks } = result;
  const closed = tasks.filter(isClosed).length;
  const cards = [
    ['Total tasks', total.toLocaleString('en-US')],
    ['Open', (total - closed).toLocaleString('en-US')],
    ['Closed', closed.toLocaleString('en-US')],
    ['Parent records', new Set(tasks.map(row => row.parent).filter(Boolean)).size.toLocaleString('en-US')],
  ];
  return <>
    <div className="dataset-bar">
      <div>
        <span className="dataset-label"><span className="status-dot" />ServiceNow</span>
        <h2>{total.toLocaleString('en-US')} task{total === 1 ? '' : 's'}</h2>
        <p>{source.label} · loaded {formatTimestamp(source.fetchedAt)}</p>
      </div>
      {onChangeFilters && <div className="dataset-actions">
        <button className="outline-button" onClick={onChangeFilters}><Icon name="refresh" size={13} />Change filters</button>
      </div>}
    </div>
    {source.truncated && <p className="sync-error warning" role="status"><Icon name="siren" size={14} />The search reached the server record limit. These {total.toLocaleString('en-US')} tasks are an incomplete result; narrow the date range to load all related tasks.</p>}
    {total > 0 && <div className="hub-summary results-summary">{cards.map(([label, value]) => <div key={label}><span>{label}</span><strong>{value}</strong></div>)}</div>}
    {total
      ? <DataGrid columns={result.columns || TASK_COLUMNS} rows={tasks} rowKey={row => row.number} title="Service tasks" description="Search, sort and filter tasks by any column. Related tasks can have descriptions that do not mention the application." />
      : <div className="placeholder-state"><span className="placeholder-icon"><Icon name="search" size={30} /></span><h2>No tasks found</h2><p>Try a wider date range or a different assignment group.</p></div>}
  </>;
}

export default function SelfServiceHub() {
  const [step, setStep] = useState('filters');
  const [result, setResult] = useState(null);
  const [filters, setFilters] = useState(null);

  function loaded(data, form) {
    setResult(data);
    setFilters(form);
    setStep('tasks');
  }

  return <section className="hub self-service-hub">
    <div className="hub-heading">
      <span className="hub-icon self-service"><Icon name="headphones" size={27} /></span>
      <div><div className="hub-title-line"><h1>Self-Service Hub</h1><span className="available-badge">AGENT WORKFLOW</span></div><p>Monthly task retrieval and sequential operations</p></div>
    </div>
    <AgentWorkflow renderResults={data => <TasksStep result={data} />} />
    <details className="hub-card manual-task-search">
      <summary>Optional manual task search (separate from the agent workflow)</summary>
      <p>These filters do not change the monthly agent rules or complete any agent stage.</p>
      <Stepper step={step} />
    {step === 'filters' && <>
      <div className="step-intro"><h2>Which tasks do you want to review?</h2><p>Set the filters. Nothing is fetched until you confirm.</p></div>
      <TaskFilterForm initial={filters} onLoaded={loaded} />
    </>}
    {step === 'tasks' && result && <TasksStep result={result} onChangeFilters={() => setStep('filters')} />}
    </details>
    <div className="hub-footnote"><Icon name="workflow" size={15} />Data Retrieval completes before Reconciliation cleans the inputs and Decision Agent prepares proposed actions. No access changes or ServiceNow updates are performed.</div>
  </section>;
}
