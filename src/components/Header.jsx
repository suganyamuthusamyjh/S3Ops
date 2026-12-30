import { useState } from 'react';
import Icon from './Icon.jsx';

const SERVICE_STATUS = {
  checking: ['Checking…', 'checking'],
  connected: ['On', 'connected'],
  offline: ['Off', 'offline'],
};
const JIRA_STATUS = {
  checking: ['Checking…', 'checking'],
  connected: ['On', 'connected'],
  offline: ['Unavailable', 'offline'],
};

const BUDDY_OPTIONS = [
  { view: 'hub', title: 'Find and analyze incidents', description: 'Search ServiceNow incidents or upload a file.', label: 'Ticket Intelligence' },
  { view: 'incident-response', title: 'Investigate an LCS incident', description: 'Review logs and prepare a restart override.', label: 'Incident Response' },
  { view: 'incident-rca', title: 'Compare root causes', description: 'Compare an incident with resolved incidents.', label: 'Incident RCA' },
  { view: 'self-service', title: 'Review access requests', description: 'Retrieve and review task access proposals.', label: 'Self-Service Hub' },
];

export default function Header({ crumb, onHome, onOpen, dark, onTheme, serviceNow, onToggleServiceNow, jira, onToggleJira }) {
  const [panel, setPanel] = useState(null);
  const [role, setRole] = useState('All Roles');
  const togglePanel = name => setPanel(current => current === name ? null : name);
  const [serviceLabel, serviceClass] = SERVICE_STATUS[serviceNow.state];
  const [jiraLabel, jiraClass] = JIRA_STATUS[jira.state];

  return <>
    <header className="app-header">
      <button className="brand" onClick={onHome} aria-label="S3OPS home">
        <span className="brand-mark"><Icon name="home" size={21} /></span>
        <span className="brand-type"><strong>S3<span>OPS</span></strong><small>WORKBENCH</small></span>
      </button>
      <span className="header-divider" />
      <span className="command-label"><span className="status-dot" />Command Center</span>
      <div className="header-actions">
        <button className="header-pill theme-toggle" onClick={onTheme} aria-label={`Switch to ${dark ? 'light' : 'dark'} theme`}><Icon name={dark ? 'sun' : 'moon'} size={15} /><span>{dark ? 'Light' : 'Dark'}</span></button>
        <span className="header-pill language-label"><Icon name="globe" size={15} />English</span>
        <label className="role-select"><Icon name="users" size={15} /><select aria-label="Role" value={role} onChange={event => setRole(event.target.value)}><option>All Roles</option><option>Operator</option><option>Engineer</option><option>Administrator</option></select></label>
        <button className="notification-button" aria-label="Notifications" aria-expanded={panel === 'notifications'} onClick={() => togglePanel('notifications')}><Icon name="bell" /></button>
        <span className="header-divider" />
        <button
          className={`service-pill ${serviceClass}`}
          type="button"
          role="switch"
          aria-checked={serviceNow.liveEnabled === true || serviceNow.state === 'connected'}
          aria-label="Toggle live ServiceNow mode"
          title={serviceNow.message || 'Toggle live ServiceNow mode'}
          onClick={onToggleServiceNow}
        ><span className="status-dot" />ServiceNow: {serviceNow.liveEnabled === false ? 'Off' : serviceLabel}</button>
        <button
          className={`service-pill ${jiraClass}`}
          type="button"
          role="switch"
          aria-checked={jira.liveEnabled === true}
          aria-label="Toggle live Jira mode"
          title={jira.message || 'Toggle live Jira mode'}
          onClick={onToggleJira}
        ><span className="status-dot" />Jira: {jira.liveEnabled === false ? 'Off' : jiraLabel}</button>
        <button className="buddy-button" onClick={() => togglePanel('buddy')} aria-expanded={panel === 'buddy'}><Icon name="sparkles" size={16} />OPS Buddy</button>
        <span className="avatar" aria-label="Operations user">OP</span>
      </div>
    </header>
    <div className="breadcrumb-bar"><nav aria-label="Breadcrumb"><button onClick={onHome}><Icon name="home" size={14} />Home</button><Icon name="chevron" size={12} /><button onClick={onHome} aria-current={!crumb ? 'page' : undefined}>Dashboard</button>{crumb && <><Icon name="chevron" size={12} /><span aria-current="page">{crumb}</span></>}</nav><span className="workspace-label"><span className="status-dot" />Operations workspace</span></div>
    {panel && <aside className="utility-panel" aria-label={panel === 'buddy' ? 'OPS Buddy guided helper' : 'Notifications'}>
      <div><h2><Icon name={panel === 'buddy' ? 'sparkles' : 'bell'} />{panel === 'buddy' ? 'How can I help?' : 'Notifications'}</h2><button className="icon-button" aria-label="Close panel" onClick={() => setPanel(null)}><Icon name="close" /></button></div>
      {panel === 'buddy'
        ? <>
          <p>Choose what you want to do. OPS Buddy will take you to the right workbench.</p>
          <div className="buddy-options">
            {BUDDY_OPTIONS.map(option => <button key={option.view} className="buddy-option" onClick={() => { setPanel(null); onOpen(option.view); }}>
              <strong>{option.title}</strong><span>{option.description}</span><small>{option.label}</small>
            </button>)}
          </div>
        </>
        : <p>No new notifications.</p>}
    </aside>}
  </>;
}
