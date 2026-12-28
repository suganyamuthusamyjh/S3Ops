import { useEffect, useState } from 'react';
import { getJson } from './api/client.js';
import Header from './components/Header.jsx';
import Dashboard from './features/dashboard/Dashboard.jsx';
import SelfServiceHub from './features/self-service/SelfServiceHub.jsx';
import TicketIntelligence from './features/ticket-intelligence/TicketIntelligence.jsx';
import IncidentResponse from './features/incident-response/IncidentResponse.jsx';
import IncidentRca from './features/incident-rca/IncidentRca.jsx';

const VIEWS = {
  dashboard: { hash: 'dashboard' },
  hub: { hash: 'ticket-intelligence', crumb: 'Ticket Intelligence' },
  'self-service': { hash: 'self-service', crumb: 'Self-Service Hub' },
  'incident-response': { hash: 'incident-response', crumb: 'Incident Response' },
  'incident-rca': { hash: 'incident-rca', crumb: 'Incident RCA' },
};

function currentView() {
  const hash = window.location.hash.slice(1);
  return Object.keys(VIEWS).find(key => VIEWS[key].hash === hash) || 'dashboard';
}

export default function App() {
  const [view, setView] = useState(currentView);
  const [dark, setDark] = useState(false);
  const [serviceNow, setServiceNow] = useState({ state: 'checking' });
  useEffect(() => {
    const controller = new AbortController();
    getJson('/api/servicenow/status', { signal: controller.signal })
      .then(status => setServiceNow({ state: status.connected ? 'connected' : 'offline', message: status.message }))
      .catch(error => { if (error.name !== 'AbortError') setServiceNow({ state: 'offline', message: error.message }); });
    return () => controller.abort();
  }, []);
  useEffect(() => {
    const handleNavigation = () => { setView(currentView()); window.scrollTo(0, 0); };
    window.addEventListener('hashchange', handleNavigation);
    return () => window.removeEventListener('hashchange', handleNavigation);
  }, []);
  useEffect(() => { document.documentElement.dataset.theme = dark ? 'dark' : 'light'; }, [dark]);
  function navigate(next) {
    window.location.hash = VIEWS[next].hash;
    setView(next);
    window.scrollTo(0, 0);
  }
  return <>
    <a className="skip-link" href="#main-content">Skip to content</a>
    <Header crumb={VIEWS[view].crumb} onHome={() => navigate('dashboard')} dark={dark} onTheme={() => setDark(value => !value)} serviceNow={serviceNow} />
    <main id="main-content">
      {view === 'hub' && <TicketIntelligence />}
      {view === 'self-service' && <SelfServiceHub />}
      {view === 'incident-response' && <IncidentResponse />}
      {view === 'incident-rca' && <IncidentRca />}
      {view === 'dashboard' && <Dashboard onOpen={navigate} />}
    </main>
    <footer className="app-footer"><span><strong>S3OPS</strong> Workbench <span className="footer-divider">/</span> Intelligence in every operation.</span><span>v1.0</span></footer>
  </>;
}
