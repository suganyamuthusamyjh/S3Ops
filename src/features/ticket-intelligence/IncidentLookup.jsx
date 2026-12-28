import { useState } from 'react';
import Icon from '../../components/Icon.jsx';
import { getJson } from '../../api/client.js';

const INCIDENT_NUMBER = /^[A-Z]{2,5}\d{5,12}$/;
const formatDateTime = value => (value ? new Date(value).toLocaleString('en-US', { dateStyle: 'medium', timeStyle: 'short' }) : '—');

export default function IncidentLookup() {
  const [number, setNumber] = useState('');
  const [state, setState] = useState({ status: 'idle' });

  async function lookup(event) {
    event.preventDefault();
    const value = number.trim().toUpperCase();
    if (!INCIDENT_NUMBER.test(value)) {
      setState({ status: 'error', message: 'Enter a valid incident number, for example INC08753044.' });
      return;
    }
    setState({ status: 'loading', number: value });
    try {
      const body = await getJson(`/api/incidents/${encodeURIComponent(value)}`);
      setState({ status: 'ready', incident: body.incident });
    } catch (error) {
      setState({ status: 'error', message: error.message });
    }
  }

  const incident = state.incident;
  return <section className="hub-card lookup-card" aria-labelledby="lookup-title">
    <div className="hub-card-heading"><h3 id="lookup-title"><Icon name="search" size={16} />Look up a single incident</h3><p>Search ServiceNow directly by incident number.</p></div>
    <form className="lookup-form" onSubmit={lookup}>
      <div className="search-field"><Icon name="ticket" size={16} /><input aria-label="Incident number" placeholder="e.g. INC08753044" value={number} onChange={event => setNumber(event.target.value)} /></div>
      <button className="primary-button" type="submit" disabled={state.status === 'loading'}>{state.status === 'loading' ? 'Searching…' : 'Search'}</button>
    </form>
    {state.status === 'loading' && <p className="analysis-empty" role="status">Searching ServiceNow for {state.number}…</p>}
    {state.status === 'error' && <p className="sync-error" role="alert">{state.message}</p>}
    {state.status === 'ready' && <div className="incident-detail">
      <div className="incident-detail-heading">
        <div><span>Fetched live from ServiceNow</span><h4>{incident.number}</h4><p>{incident.summary}</p></div>
        {incident.url && <a className="outline-button" href={incident.url} target="_blank" rel="noreferrer">Open in ServiceNow</a>}
      </div>
      <dl>{[
        ['State', incident.state], ['Priority', incident.priority || '—'], ['Category', incident.category],
        ['Assignment group', incident.group], ['Configuration item', incident.ci], ['Opened', formatDateTime(incident.opened)],
        ['Resolved', formatDateTime(incident.resolved)], ['Resolution code', incident.resolutionCode],
        ['Root cause category', incident.rootCauseCategory], ['Root cause', incident.rootCause],
      ].map(([label, value]) => <div key={label}><dt>{label}</dt><dd>{value}</dd></div>)}</dl>
      <dl className="incident-notes"><div><dt>Close notes</dt><dd>{incident.closeNotes}</dd></div></dl>
    </div>}
  </section>;
}
