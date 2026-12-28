import { useState } from 'react';
import Icon from '../../components/Icon.jsx';
import Metrics, { StatsRow } from './Metrics.jsx';
import WorkbenchCatalog from './WorkbenchCatalog.jsx';

function formatNow() {
  const now = new Date();
  return `${new Intl.DateTimeFormat('en-US', { hour: 'numeric', minute: '2-digit', second: '2-digit' }).format(now)}, ${new Intl.DateTimeFormat('en-US', { weekday: 'short', month: 'short', day: 'numeric', year: 'numeric' }).format(now)}`;
}

export default function Dashboard({ onOpen }) {
  const [updatedAt, setUpdatedAt] = useState(formatNow);
  return <>
    <section className="welcome-banner"><div><span className="welcome-icon"><Icon name="sun" size={21} /></span><div><h1>Welcome, <span>select a workbench to begin</span></h1><p>Your operations, connected. Your next move, intelligent.</p></div></div><div className="welcome-right"><time aria-live="polite">{updatedAt}</time><button className="outline-button" onClick={() => setUpdatedAt(formatNow())}><Icon name="refresh" size={13} />Refresh</button></div></section>
    <StatsRow />
    <Metrics />
    <WorkbenchCatalog onOpen={onOpen} />
  </>;
}
