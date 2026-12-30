import Icon from '../../components/Icon.jsx';
import { workbenches } from '../../data/workbenches.js';

const NA = 'N/A';
const responses = [
  ['MTTR Overall', 'clock', 'neutral'],
  ['P1 MTTR', 'clock', 'blue'],
  ['P2/P3 MTTR', 'clock', 'red'],
  ['MTTD', 'activity', 'orange'],
  ['Resolved Today', 'check', 'yellow'],
  ['SLA Compliance', 'shield', 'green'],
];

export function StatsRow({ jira }) {
  const stats = [
    ['N/A', 'P1 Critical', '#ef4444'], ['N/A', 'P2 High', '#f97316'],
    ['N/A', 'P3 Medium', '#eab308'], ['N/A', 'P4 Low', '#3b82f6'], ['N/A', 'Systems online', '#22c55e'],
    ['N/A', 'Pending approvals', '#22c55e'], ['N/A', 'Critical alerts', '#ef4444'],
    [jira?.storyCount ?? NA, 'JIRA stories', null, 'ticket'], [String(workbenches.length), 'Workbenches', null, 'grid'],
  ];
  return <section className="stats-grid" aria-label="Operations summary">{stats.map(([value, label, color, icon]) =>
    <article key={label} className="stat-card">
      <div className="stat-top"><span className={`stat-value ${value === NA ? 'na-value' : ''}`}>{value}</span>{icon && <Icon name={icon} size={17} />}</div>
      <div className="stat-label">{color && <span className="status-dot" style={{ background: color }} />}{label}</div>
    </article>,
  )}</section>;
}

export default function Metrics() {
  return <section className="metrics-grid" aria-label="Dashboard metrics">
    <article className="panel response-panel">
      <div className="panel-heading"><h2><Icon name="activity" size={17} />Response Metrics</h2><span className="period-label">NO DATA SOURCE</span></div>
      <div className="response-grid">{responses.map(([label, icon, color]) => <div className={`response-item ${color}`} key={label}><span className="metric-label">{label}</span><strong className="na-value">{NA}</strong><Icon name={icon} size={15} /></div>)}</div>
    </article>
    <article className="panel alerts-panel">
      <div className="panel-heading"><h2><Icon name="chart" size={17} />Alerts by Category</h2><span className="subtle-count">{NA}</span></div>
      <div className="panel-empty"><Icon name="chart" size={22} /><strong>No data available</strong><span>Alert feeds are not connected yet.</span></div>
    </article>
    <article className="panel ai-panel">
      <div className="panel-heading"><h2><Icon name="sparkles" size={17} />AI Usage Metrics</h2></div>
      <div className="token-total"><span className="metric-label">Total Tokens</span><strong className="na-value">{NA}</strong></div>
      <div className="ai-bottom"><div><span className="metric-label">Estimated Cost</span><strong className="na-value">{NA}</strong></div><div><span className="metric-label">LLM Calls</span><strong className="na-value">{NA}</strong></div></div>
    </article>
  </section>;
}
