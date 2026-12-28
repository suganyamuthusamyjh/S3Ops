export const categories = [
  { name: 'All', count: 29 },
  { name: 'Ops & Incident', count: 9 },
  { name: 'Intelligence', count: 6 },
  { name: 'Knowledge', count: 5 },
  { name: 'Dev & Security', count: 5 },
  { name: 'Platform', count: 2 },
];

export const workbenches = [
  ['Ticket Intelligence Hub', 'Quality Analysis and Automation Opportunity Scoring', '#8B5CF6', 'Intelligence', 'ticket'],
  ['Observability Intelligence', 'Log Analysis, Golden Signals and Alert Gap Detection', '#3B82F6', 'Intelligence', 'activity'],
  ['Knowledge Intelligence', 'RAG Powered Knowledge Base and KT Pack Generator', '#22C55E', 'Knowledge', 'book'],
  ['Incident Response', 'Investigate and Resolve P1-P4 Incidents with AI', '#EF4444', 'Ops & Incident', 'siren'],
  ['Incident Resolution', 'Guided incident investigation, analyst gates and resolution workflow', '#DC2626', 'Ops & Incident', 'siren'],
  ['Incident RCA', 'Root Cause Analysis Using Similar Resolved ServiceNow Incidents', '#0EA5E9', 'Ops & Incident', 'search'],
  ['Self-Service Hub', 'Business User Self-Service and Automation', '#F97316', 'Ops & Incident', 'headphones'],
  ['Problem RCA', 'Root Cause Analysis for Recurring Problems', '#14B8A6', 'Ops & Incident', 'search'],
  ['Change Assistant', 'AI Guided Change Management and Risk Assessment', '#06B6D4', 'Ops & Incident', 'shuffle'],
  ['Security Vulnerability Fix', 'SAST, DAST and Vulnerability Remediation', '#6366F1', 'Dev & Security', 'shield'],
  ['Code Logic Analyzer', 'Code Analysis and Logic Debugging', '#8B5CF6', 'Dev & Security', 'code'],
  ['Settings Center', 'Configure Integrations, RBAC and Branding', '#9CA3AF', 'Platform', 'settings'],
  ['Proactive Intelligence', 'Predict and Prevent Incidents Before They Happen', '#EAB308', 'Intelligence', 'sparkles'],
  ['Batch Pulse', 'AI Powered Batch Monitoring, Log Analysis and RCA', '#F97316', 'Ops & Incident', 'activity'],
  ['Code Reuse Intelligence', 'Search Organization Repositories Before Generating New Code', '#22C55E', 'Knowledge', 'code'],
  ['OPS Intelligence', 'OPS Maturity Scoring and Improvement Recommendations', '#3B82F6', 'Intelligence', 'chart'],
  ['Runbook Studio', 'AI Powered Runbook Authoring and Automation Studio', '#14B8A6', 'Knowledge', 'book'],
  ['Capacity Intelligence', 'Capacity Planning and Resource Optimization', '#6366F1', 'Intelligence', 'layers'],
  ['Knowledge Decay Detector', 'Detect and Remediate Stale Knowledge Base Articles', '#EAB308', 'Knowledge', 'clock'],
  ['EIP Engine', 'AI Platform Engine for Model Management and Pipelines', '#EC4899', 'Platform', 'cpu'],
  ['War Room', 'Major Incident War Room and Crisis Command Center', '#EF4444', 'Ops & Incident', 'siren'],
  ['System Health Command', 'Real-Time System Health Monitoring and Command Center', '#EC4899', 'Intelligence', 'heart'],
  ['Release Intelligence', 'AI Powered Deployment Risk Scoring and Release Readiness', '#06B6D4', 'Dev & Security', 'rocket'],
  ['Automation Orchestration Hub', 'Automate Operational Workflows Across Systems', '#F97316', 'Ops & Incident', 'workflow'],
  ['OPS Lifecycle Command', 'Stage-Gated Journey from Ticket Intake to Autonomous Operations', '#3B82F6', 'Dev & Security', 'workflow'],
  ['Alert/Event Management', 'Validate Observability Alerts and Identify False Positives', '#EAB308', 'Ops & Incident', 'bell'],
  ['L3 Code Intelligence Workbench', 'AI Governed Bug Fixes, Tech Upgrade Pipelines and L3 Engineering Support', '#8B5CF6', 'Dev & Security', 'code'],
  ['OPS Monitor Studio', 'Define, Track and Alert on Real-Time Operational Monitoring', '#14B8A6', 'Intelligence', 'monitor'],
  ['Approval Index', 'Governance and Review Workflow for AI Generated Artifacts', '#22C55E', 'Knowledge', 'check'],
].map(([name, description, color, category, icon]) => ({ name, description, color, category, icon }));

export function filterWorkbenches(items, query, category) {
  const search = query.trim().toLowerCase();
  return items.filter(item =>
    (category === 'All' || item.category === category) &&
    `${item.name} ${item.description}`.toLowerCase().includes(search),
  );
}

export const HUB_NAME = 'Ticket Intelligence Hub';
export const SELF_SERVICE_NAME = 'Self-Service Hub';
export const INCIDENT_RESPONSE_NAME = 'Incident Response';
export const INCIDENT_RESOLUTION_NAME = 'Incident Resolution';
export const INCIDENT_RCA_NAME = 'Incident RCA';

// Workbenches that can be opened, mapped to their app view.
export const ENABLED_WORKBENCHES = {
  [HUB_NAME]: 'hub',
  [SELF_SERVICE_NAME]: 'self-service',
  [INCIDENT_RESPONSE_NAME]: 'incident-response',
  [INCIDENT_RESOLUTION_NAME]: 'incident-resolution',
  [INCIDENT_RCA_NAME]: 'incident-rca',
};
