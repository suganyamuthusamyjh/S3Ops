import { useState } from 'react';
import Icon from './Icon.jsx';

const SERVICE_STATUS = {
  checking: ['Checking…', 'checking'],
  connected: ['On', 'connected'],
  offline: ['Off', 'offline'],
};

export default function Header({ crumb, onHome, dark, onTheme, serviceNow }) {
  const [panel, setPanel] = useState(null);
  const [role, setRole] = useState('All Roles');
  const togglePanel = name => setPanel(current => current === name ? null : name);
  const [serviceLabel, serviceClass] = SERVICE_STATUS[serviceNow.state];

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
        <span className={`service-pill ${serviceClass}`} role="status" title={serviceNow.message || 'ServiceNow connection status'}><span className="status-dot" />ServiceNow: {serviceLabel}</span>
        <button className="buddy-button" onClick={() => togglePanel('buddy')} aria-expanded={panel === 'buddy'}><Icon name="sparkles" size={16} />OPS Buddy</button>
        <span className="avatar" aria-label="Operations user">OP</span>
      </div>
    </header>
    <div className="breadcrumb-bar"><nav aria-label="Breadcrumb"><button onClick={onHome}><Icon name="home" size={14} />Home</button><Icon name="chevron" size={12} /><button onClick={onHome} aria-current={!crumb ? 'page' : undefined}>Dashboard</button>{crumb && <><Icon name="chevron" size={12} /><span aria-current="page">{crumb}</span></>}</nav><span className="workspace-label"><span className="status-dot" />Operations workspace</span></div>
    {panel && <aside className="utility-panel" aria-label={panel === 'buddy' ? 'OPS Buddy' : 'Notifications'}>
      <div><h2><Icon name={panel === 'buddy' ? 'sparkles' : 'bell'} />{panel === 'buddy' ? 'Your operations companion' : 'Notifications'}</h2><button className="icon-button" aria-label="Close panel" onClick={() => setPanel(null)}><Icon name="close" /></button></div>
      <p>{panel === 'buddy' ? 'Start with Ticket Intelligence Hub or Self-Service Hub to explore live ServiceNow data. AI chat is not connected.' : 'No new notifications.'}</p>
    </aside>}
  </>;
}
