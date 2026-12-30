import { useEffect, useState } from 'react';
import { getJson, postJson } from './api/client.js';
import Header from './components/Header.jsx';
import Dashboard from './features/dashboard/Dashboard.jsx';
import SelfServiceHub from './features/self-service/SelfServiceHub.jsx';
import TicketIntelligence from './features/ticket-intelligence/TicketIntelligence.jsx';
import IncidentResponse from './features/incident-response/IncidentResponse.jsx';
import IncidentResolution from './features/incident-resolution/IncidentResolution.jsx';
import IncidentRca from './features/incident-rca/IncidentRca.jsx';

const VIEWS = {
  dashboard: { hash: 'dashboard' },
  hub: { hash: 'ticket-intelligence', crumb: 'Ticket Intelligence' },
  'self-service': { hash: 'self-service', crumb: 'Self-Service Hub' },
  'incident-response': { hash: 'incident-response', crumb: 'Incident Response' },
  'incident-resolution': { hash: 'incident-resolution', crumb: 'Incident Resolution' },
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
  const [jira, setJira] = useState({ state: 'checking', liveEnabled: false, storyCount: null });
  useEffect(() => {
    const controller = new AbortController();
    getJson('/api/servicenow/status', { signal: controller.signal })
      .then(status => setServiceNow({ ...status, state: status.liveEnabled === false ? 'offline' : status.connected ? 'connected' : 'offline' }))
      .catch(error => { if (error.name !== 'AbortError') setServiceNow({ state: 'offline', liveEnabled: true, message: error.message }); });
    return () => controller.abort();
  }, []);
  useEffect(() => {
    const controller = new AbortController();
    getJson('/api/jira/status', { signal: controller.signal })
      .then(status => setJira({ ...status, state: status.liveEnabled === false ? 'offline' : status.connected ? 'connected' : 'offline' }))
      .catch(error => { if (error.name !== 'AbortError') setJira({ state: 'offline', liveEnabled: false, storyCount: null, message: error.message }); });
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
  async function toggleServiceNow() {
    const liveEnabled = serviceNow.liveEnabled !== true;
    try {
      await postJson('/api/servicenow/live-mode', { liveEnabled });
      if (liveEnabled) {
        const status = await getJson('/api/servicenow/status');
        setServiceNow({ ...status, state: status.connected ? 'connected' : 'offline', liveEnabled: true });
      } else {
        setServiceNow({ state: 'offline', liveEnabled: false, message: 'Live ServiceNow mode is off.' });
      }
    } catch (error) {
      setServiceNow({ state: 'offline', liveEnabled: serviceNow.liveEnabled === true, message: error.message });
    }
  }
  async function toggleJira() {
    const liveEnabled = jira.liveEnabled !== true;
    try {
      await postJson('/api/jira/live-mode', { liveEnabled });
      if (liveEnabled) {
        const status = await getJson('/api/jira/status?refresh=true');
        setJira({ ...status, state: status.connected ? 'connected' : 'offline' });
      } else {
        setJira({ state: 'offline', liveEnabled: false, storyCount: null, message: 'Live Jira mode is off.' });
      }
    } catch (error) {
      setJira({ ...jira, state: 'offline', storyCount: null, message: error.message });
    }
  }
  async function refreshDashboard() {
    const status = await getJson('/api/servicenow/status?refresh=true');
    setServiceNow({
      ...status,
      state: status.liveEnabled === false ? 'offline' : status.connected ? 'connected' : 'offline',
    });
    if (jira.liveEnabled) {
      try {
        const jiraStatus = await getJson('/api/jira/status?refresh=true');
        setJira({ ...jiraStatus, state: jiraStatus.connected ? 'connected' : 'offline' });
      } catch (error) {
        setJira({ ...jira, state: 'offline', storyCount: null, message: error.message });
      }
    }
    return status;
  }
  return <>
    <a className="skip-link" href="#main-content">Skip to content</a>
    <Header crumb={VIEWS[view].crumb} onHome={() => navigate('dashboard')} onOpen={navigate} dark={dark} onTheme={() => setDark(value => !value)} serviceNow={serviceNow} onToggleServiceNow={toggleServiceNow} jira={jira} onToggleJira={toggleJira} />
    <main id="main-content">
      {view === 'hub' && <TicketIntelligence />}
      {view === 'self-service' && <SelfServiceHub />}
      {view === 'incident-response' && <IncidentResponse />}
      {view === 'incident-resolution' && <IncidentResolution />}
      {view === 'incident-rca' && <IncidentRca />}
      {view === 'dashboard' && <Dashboard onOpen={navigate} onRefresh={refreshDashboard} jira={jira} />}
    </main>
    <footer className="app-footer"><span><strong>S3OPS</strong> Workbench <span className="footer-divider">/</span> Intelligence in every operation.</span><span>v1.0</span></footer>
  </>;
}
