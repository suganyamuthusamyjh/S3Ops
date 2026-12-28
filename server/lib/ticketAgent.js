// Ticket Intelligence Agent: deterministic implementation of TICKET_INTELLIGENCE_HUB_CONTEXT.md.
// Produces the 12 analysis sheets (Section 5) from canonical incidents (see incidents.js).

import { parseIncidentTimestamp } from './incidents.js';
import { businessElapsedTime } from './businessCalendar.js';

export const AGENT_DEFAULTS = { costPerHour: 45, handleTimeHours: 0.5 };

export const TIERS = [
  { id: 0, label: 'Tier 0 - Self-Service', rate: 0.92, fill: '#E4DFEC' },
  { id: 1, label: 'Tier 1 - Full Automation', rate: 0.8, fill: '#C6EFCE' },
  { id: 2, label: 'Tier 2 - AI-Assisted', rate: 0.45, fill: '#FFEB9C' },
  { id: 3, label: 'Tier 3 Prevention - Observability', rate: 0.5, fill: '#DDEBF7' },
  { id: 4, label: 'Tier 4 - Code Fix Required', rate: 0.3, fill: '#FCE4D6' },
  { id: 5, label: 'Tier 5 - Human Required', rate: 0.2, fill: '#FFC7CE' },
];

export const GRADE_COLORS = { Excellent: '#22c55e', Good: '#3b82f6', 'Needs Improvement': '#f59e0b', Poor: '#ef4444' };

export const SHEET_NAMES = [
  'Executive Summary', 'Quality Scorecard', 'Automation Opportunities', 'Intent Taxonomy', 'Domain Rollup',
  'Monthly Trend', 'Resolution Playbook', 'Per L2 Group Detail', 'Chronic Issues', 'SLA Risk Tickets', 'Column Coverage', 'MTTR',
];

const DIMENSIONS = [
  ['d1', 'Resolution Notes', 0.25],
  ['d2', 'Work Notes', 0.2],
  ['d3', 'CI Populated', 0.15],
  ['d4', 'Short Desc Clarity', 0.15],
  ['d5', 'Priority Alignment', 0.1],
  ['d6', 'Root Cause Doc', 0.1],
  ['d7', 'Resolution Code', 0.05],
];

// Bounded gap used in place of ".*" so patterns never scan across whole notes.
const G = '[^.\\n]{0,40}';
const rx = source => new RegExp(source.replaceAll('~', G), 'i');

// Section 4.2 signal tables: [tier, sub-intent, fallback domain, pattern].
const SIGNALS = [
  [0, 'Password Reset', 'Identity & Access', rx("password reset|reset (?:the |my |user'?s? )?password|forgot(?:ten)? password|password (?:has )?expired")],
  [0, 'Account Unlock', 'Identity & Access', rx('account (?:is |got )?locked|unlock(?:ed)? (?:the |user )?account|account disabled|locked out')],
  [0, 'MFA / Authenticator Reset', 'Identity & Access', rx('\\bmfa\\b~reset|authenticator reset|okta reset|\\b2fa\\b')],
  [0, 'Card / PIN Self-Service', 'Identity & Access', rx('\\bpin reset|card activation|card pin|activate card')],
  [0, 'How-To / Knowledge Query', 'Service Requests & Knowledge', rx('\\bhow to\\b|\\bhow do i\\b|where can i find|what is the process')],
  [0, 'Stale Data / Cache Refresh', 'Data & Reporting', rx('stale data|dashboard not refreshing|data not updated|cache clear|clear(?:ed)? (?:the )?cache')],
  [0, 'Known Issue Status Check', 'Service Requests & Knowledge', rx('known issue|status update|when will it be fixed')],
  [0, 'Self-Service Data Query', 'Data & Reporting', rx('data reconciliation|balance mismatch|statement query')],
  [1, 'Certificate / SSL Renewal', 'Infrastructure', rx('certificate (?:has )?expired|ssl (?:cert\\w* )?expired|cert(?:ificate)? renewal|tls certificate')],
  [1, 'Duplicate Incident', 'Service Management', rx('duplicate (?:of |incident|ticket)|same issue as|already reported|parent (?:ticket|incident)')],
  [1, 'Maintenance Window Auto-Close', 'Infrastructure', rx('maintenance window|\\bpatching\\b|patch schedule|planned activity')],
  [1, 'Batch/ETL Job Failure', 'Batch & Data Pipelines', rx('batch~fail|\\bjob~(?:ended not-?ok|abend|fail)|control-?m|\\bjob~stall|\\bdag~fail')],
  [1, 'Service Restart', 'Application & Integration', rx('service~\\bdown\\b|service restart|restart(?:ed)?~(?:fix|resolv)')],
  [1, 'DB Connection Pool', 'Database', rx('connection pool|pool exhausted|\\bdb\\b~timeout|ora-12519')],
  [1, 'Pub/Sub Backlog', 'Application & Integration', rx('pubsub~unacked|subscription~backlog|message~backlog')],
  [1, 'Alert Auto-Acknowledgment', 'Monitoring & Alerts', rx('monitoring alert|false positive|no action (?:required|needed)|auto-?acknowledge')],
  [1, 'Access Provisioning', 'Identity & Access', rx('access provisioning|\\bnew user\\b|onboarding|user created')],
  [3, 'Memory Leak / OOM', 'Infrastructure', rx('memory~leak|\\boom\\b|out of memory|heap~full')],
  [3, 'Disk Space Exhaustion', 'Infrastructure', rx('disk~(?:full|space)|storage~capacity|file ?system~full')],
  [3, 'CPU Saturation', 'Infrastructure', rx('\\bcpu~(?:high|saturation|100%|spike)')],
  [3, 'Recurring Latency Spike', 'Application & Integration', rx('latency~spike|response~time~degraded|slow~response~recurring')],
  [3, 'Certificate Expiry Warning', 'Infrastructure', rx('cert(?:ificate)?~expir(?:ing|y|es)|ssl~expir(?:ing|y|es)')],
  [3, 'Capacity Threshold Breach', 'Infrastructure', rx('capacity~(?:threshold|breach)|resource~limit')],
  [3, 'Queue Depth Growth', 'Application & Integration', rx('queue~depth|backlog~growing|queue~build-?up')],
  [3, 'Predictable Recurring Failure', 'Batch & Data Pipelines', rx('recurring~fail|same~time~every|daily~fail|weekly~fail')],
  [3, 'Monitoring Gap', 'Monitoring & Alerts', rx('no~alert~fired|no monitoring|not~detected~until|missed~by~monitoring')],
  [4, 'Null Pointer Exception', 'Code Defects', rx('nullpointerexception|\\bnpe\\b|null~pointer|null~reference')],
  [4, 'Unhandled Exception', 'Code Defects', rx('unhandled~exception|uncaught~exception|exception~not~caught')],
  [4, 'Post-Deployment Regression', 'Code Defects', rx('\\bregression\\b|worked~before~deploy|broke~after~release|introduced~in~version')],
  [4, 'Infinite Loop', 'Code Defects', rx('infinite~loop|loop~not~terminat|process~hung~loop')],
  [4, 'Race Condition', 'Code Defects', rx('race~condition|concurrency~issue|thread~conflict')],
  [4, 'Type Mismatch', 'Code Defects', rx('type~mismatch|classcastexception|invalid~cast')],
  [4, 'Hardcoded Configuration', 'Code Defects', rx('hard-?coded|config~in~code')],
  [4, 'Integer Overflow', 'Code Defects', rx('integer~overflow|arithmetic~overflow|value~exceeds~max')],
  [4, 'Missing Input Validation', 'Code Defects', rx('missing~validation|no~input~check|validation~not~implemented')],
  [4, 'Business Logic Error', 'Code Defects', rx('logic~error|wrong~calculation|incorrect~result|business~logic~bug')],
  [2, 'DB Connectivity Error', 'Database', rx('\\bdb\\b~connect|database~connect|connection~fail|\\bjdbc\\b')],
  [2, 'Data Pipeline Failure', 'Batch & Data Pipelines', rx('\\betl\\b~fail|data~pipeline|airflow|\\bdag~error')],
  [2, 'Order Processing Failure', 'Application & Integration', rx('\\border~(?:fail|stuck|error)')],
  [2, 'API / Gateway Error', 'Application & Integration', rx('\\bapi\\b~(?:error|fail)|gateway~error|\\b5xx\\b|\\b50[23]\\b')],
  [2, 'Performance / Latency', 'Application & Integration', rx('performance~slow|latency~high|response~time~high|\\bslowness\\b')],
  [2, 'Data Freshness Issue', 'Data & Reporting', rx('data~missing|data~stale|freshness|out-of-date')],
  [2, 'Access / Login Issue', 'Identity & Access', rx('access~issue|cannot~log ?in|unable to log ?in|permission~denied')],
  [2, 'Shipping Label Error', 'Application & Integration', rx('shipping~label|label~(?:error|fail)')],
  [2, 'Loyalty Program Issue', 'Application & Integration', rx('loyalty~(?:fail|error|missing)')],
  [5, 'Security Incident', 'Security & Compliance', rx('security~breach|unauthori[sz]ed|\\bfraud\\b|brute force')],
  [5, 'Finance System Issue', 'Finance', rx('financ\\w*~(?:adjust|auth)|\\bgl\\b~error|\\bsap\\b~journal')],
  [5, 'Hardware Failure', 'Infrastructure', rx('hardware~fail|physical~damage|\\bpsu\\b~fail|\\bswitch~fail')],
  [5, 'Vendor Escalation', 'Vendor Management', rx('vendor~escalat|third[- ]party|external~vendor')],
  [5, 'Feature Request', 'Service Requests & Knowledge', rx('new feature|enhancement request|feature request')],
  [5, 'Customer Escalation', 'Service Management', rx('customer~(?:complaint|escalat)|executive~escalat')],
];
// Specific signals first; generic AI-assisted and human signals last.
const SIGNAL_ORDER = [0, 1, 3, 4, 2, 5];
const ORDERED_SIGNALS = SIGNAL_ORDER.flatMap(tier => SIGNALS.filter(signal => signal[0] === tier));

const HUMAN_OVERRIDES = [
  ['Vendor / Third-Party Escalation', [/vendor/i, /third[- ]party/i]],
  ['Physical Hardware Issue', [/hardware/i, /physical/i]],
  ['Business Decision Required', [/business decision/i, /management approval/i]],
  ['Legal / Compliance Review', [/\blegal\b/i, /compliance/i, /\baudit\b/i]],
];

// Symptom vocabulary for tickets without a Section 4.2 signal.
const SYMPTOMS = [
  ['Job / Batch Failure', /\b(job|batch|cycle|abend|schedul)/i],
  ['Access Issue', /\b(access|login|log in|logon|password|permission|unlock|locked)/i],
  ['Performance Issue', /\b(slow|latency|performance|timeout|timed out|hang|hung|freez)/i],
  ['Data / Report Issue', /\b(data|report|file|missing|incorrect|mismatch|discrepan|wrong)/i],
  ['Alert / Monitoring', /\b(alert|monitor|threshold|dynatrace|splunk|moogsoft)/i],
  ['Error / Failure', /\b(error|fail|failure|exception|issue|not working|unable|cannot|can't|down)/i],
  ['Service Request', /\b(request|please|need|install|update|change|create|add|remove)/i],
];

const DETERMINISTIC_FIX = /\b(restart|re-?start|re-?run|reran|re-?trigger|re-?submit|re-?process|cleared|clear(?:ed)? (?:the )?cache|unlock|reset|bounce|recycl|kill(?:ed)? (?:the )?(?:job|process))/i;

const ROOT_STRONG = /root cause|caused by|\brca\b|underlying|because|due to|originating/i;
const ROOT_WEAK = /\b(reason|why|trigger|led to|result of)\b/i;
const ACTION_WORDS = /restart|re-trigger|\bfix|resolved|executed|applied|\bran\b/i;
const CONFIRM_WORDS = /verified|confirmed|working|success|completed/i;
const INVESTIGATION_WORDS = /check|verify|investigat|analy[sz]|review|\blog|query/i;
const TIMESTAMP = /\b\d{1,2}:\d{2}\b|\b\d{4}-\d{2}-\d{2}\b/;
const FINDING_WORDS = /found|discovered|identified|noticed|observed/i;
const NON_INFORMATIVE = /^(n\/?a|na|none|resolved per user|resolved|fixed|done|closed|ok|completed|-+|\.)\.?$/i;
const PLACEHOLDER = /^(unknown|n\/?a|na|tbd|none|null|-+)$/i;
const VAGUE_TITLE = /^(issue|problem|help|help needed|system issue|user called|error|test|na|n\/a|query|request|incident)\.?$/i;
const SYSTEM_WORDS = /\b(service|system|app|application|db|database|api|batch|job|server)\b/i;
const ERROR_WORDS = /error|fail|timeout|slow|miss|unavail|down|alert|stall/i;
const HIGH_URGENCY = /\b(critical|p1|outage|offline|down|breach|production down|revenue impacted|customers cannot|business critical)\b/i;
const LOW_URGENCY = /\b(minor|cosmetic|low|informational|request|enhancement)\b/i;

const SLA_PHRASES = [
  [30, ['production down', 'revenue impacted', 'customers cannot', 'business critical', 'critical failure', 'complete outage', 'all users affected', 'finance team cannot', 'month-end', 'board escalation']],
  [20, ['urgent', 'asap', 'immediately', 'escalating', 'waiting since', 'repeat failure']],
  [15, ['multiple users', 'all stores', 'entire team', 'widespread']],
].flatMap(([points, list]) => list.map(phrase => ({ points, phrase, pattern: new RegExp(`\\b${phrase}\\b`, 'i') })));

const round = (value, digits = 1) => Math.round(value * 10 ** digits) / 10 ** digits;
const ratio = (part, whole) => (whole ? part / whole : 0);
const truncate = (text, length) => (text && text.length > length ? `${text.slice(0, length - 1).trimEnd()}…` : text || '');
const band = (min, max, bonus, maxBonus) => min + Math.round((max - min) * Math.min(1, bonus / maxBonus));
const meaningful = value => Boolean(value) && value.trim().length >= 3 && !PLACEHOLDER.test(value.trim());
const titleCase = text => text.toLowerCase().replace(/\b[a-z]/g, letter => letter.toUpperCase());

function countBy(items, keyOf) {
  const counts = new Map();
  for (const item of items) {
    const key = keyOf(item);
    if (key) counts.set(key, (counts.get(key) || 0) + 1);
  }
  return counts;
}

function mostCommon(items, keyOf, fallback = '') {
  let best = fallback;
  let bestCount = 0;
  for (const [key, count] of countBy(items, keyOf)) {
    if (count > bestCount) [best, bestCount] = [key, count];
  }
  return best;
}

function groupBy(items, keyOf) {
  const groups = new Map();
  for (const item of items) {
    const key = keyOf(item);
    if (!groups.has(key)) groups.set(key, []);
    groups.get(key).push(item);
  }
  return groups;
}

// ---------- Section 3: quality dimensions ----------

export function scoreResolutionNotes(text) {
  const notes = (text || '').trim();
  if (!notes) return 0;
  if (NON_INFORMATIVE.test(notes)) return 10;
  const bonus = [ROOT_STRONG, ACTION_WORDS, CONFIRM_WORDS].filter(pattern => pattern.test(notes)).length;
  if (notes.length >= 300) return band(80, 100, bonus, 3);
  if (notes.length >= 150) return band(60, 79, bonus, 3);
  if (notes.length >= 60) return band(40, 59, bonus, 3);
  return band(20, 39, bonus, 3);
}

export function scoreWorkNotes(text) {
  const notes = (text || '').trim();
  if (!notes) return 0;
  const bonus = (INVESTIGATION_WORDS.test(notes) ? 25 : 0) + (TIMESTAMP.test(notes) ? 20 : 0) + (FINDING_WORDS.test(notes) ? 15 : 0);
  if (notes.length >= 500) return band(80, 100, bonus, 60);
  if (notes.length >= 200) return band(60, 79, bonus, 60);
  if (notes.length >= 80) return band(40, 59, bonus, 60);
  return band(10, 39, bonus, 60);
}

export function scoreCi(value) {
  const ci = (value || '').trim();
  if (!ci) return 0;
  if (PLACEHOLDER.test(ci)) return 20;
  return ci.length < 3 ? 30 : 100;
}

export function scoreShortDescription(text) {
  const title = (text || '').trim();
  if (!title) return 0;
  if (VAGUE_TITLE.test(title)) return 10;
  const words = title.split(/\s+/).length;
  const hasSystem = /\b[A-Z]{2,}\b/.test(title) || SYSTEM_WORDS.test(title);
  const hasError = ERROR_WORDS.test(title);
  const bonus = (hasSystem ? 30 : 0) + (hasError ? 30 : 0);
  if (words >= 8 && words <= 20 && hasSystem && hasError) return 100;
  if (words >= 5 && words <= 30 && (hasSystem || hasError)) return band(60, 79, bonus, 60);
  return band(40, 59, bonus, 60);
}

export function scorePriorityAlignment(text, priority) {
  if (HIGH_URGENCY.test(text)) {
    if (priority === 1) return 100;
    if (priority === 2) return 80;
    if (priority >= 3) return 30;
  } else if (LOW_URGENCY.test(text)) {
    if (priority >= 3) return 90;
    if (priority === 1 || priority === 2) return 50;
  }
  return 70;
}

export function scoreRootCause(text, rootCauseField) {
  if (meaningful(rootCauseField) || ROOT_STRONG.test(text)) return 100;
  return ROOT_WEAK.test(text) ? 60 : 0;
}

export function scoreResolutionCode(value) {
  const code = (value || '').trim();
  if (!code) return 0;
  return PLACEHOLDER.test(code) ? 30 : 100;
}

export const gradeOf = score => (score >= 85 ? 'Excellent' : score >= 70 ? 'Good' : score >= 50 ? 'Needs Improvement' : 'Poor');

export function scoreQuality(incident) {
  const primary = `${incident.short_description} ${incident.description}`;
  const everything = `${primary} ${incident.resolution_notes} ${incident.work_notes}`;
  const scores = {
    d1: scoreResolutionNotes(incident.resolution_notes),
    d2: scoreWorkNotes(incident.work_notes),
    d3: scoreCi(incident.ci),
    d4: scoreShortDescription(incident.short_description),
    d5: scorePriorityAlignment(primary, incident.priority_num),
    d6: scoreRootCause(everything, incident.root_cause),
    d7: scoreResolutionCode(incident.resolution_code),
  };
  const overall = Math.round(DIMENSIONS.reduce((sum, [key, , weight]) => sum + scores[key] * weight, 0));
  return { ...scores, overall, grade: gradeOf(overall) };
}

// ---------- Section 4.2: classification ----------

function systemOf(incident) {
  if (meaningful(incident.ci)) return incident.ci.trim();
  const prefix = (incident.short_description || '').match(/^\s*\[?([^:|\]–-]{2,40}?)\]?\s*(?::|\||–| - )/);
  return prefix && !/^(re|fw|fwd|inc\d*)$/i.test(prefix[1].trim()) ? prefix[1].trim() : '';
}

export function classifyIncident(incident) {
  const primary = `${incident.short_description} ${incident.description}`;
  const secondary = `${incident.resolution_notes} ${incident.work_notes}`;
  const everything = `${primary} ${secondary}`;
  const system = systemOf(incident);
  const category = incident.category && !PLACEHOLDER.test(incident.category) ? titleCase(incident.category) : '';

  const override = HUMAN_OVERRIDES.find(([, patterns]) => patterns.every(pattern => pattern.test(everything)));
  const signal = ORDERED_SIGNALS.find(([, , , pattern]) => pattern.test(primary)) || ORDERED_SIGNALS.find(([, , , pattern]) => pattern.test(secondary));

  let tier = null;
  let label;
  let fallbackDomain = 'General Application Support';
  if (override) {
    [tier, label, fallbackDomain] = [5, override[0], 'Human Review'];
  } else if (signal) {
    [tier, label, fallbackDomain] = [signal[0], signal[1], signal[2]];
  } else {
    label = (SYMPTOMS.find(([, pattern]) => pattern.test(incident.short_description || '')) || ['General Issue'])[0];
  }
  return {
    tier,
    matched: tier !== null,
    label,
    system,
    subIntent: system ? `${system} - ${label}` : label,
    domain: category || fallbackDomain,
    symptom: incident.subcategory || incident.category || label,
  };
}

// ---------- Section 4.6: SLA risk ----------

export function scoreSlaRisk(incident) {
  const text = `${incident.short_description} ${incident.description}`;
  const phrases = [];
  let score = 0;
  let high = 0;
  for (const { points, phrase, pattern } of SLA_PHRASES) {
    if (!pattern.test(text)) continue;
    score += points;
    phrases.push(phrase);
    if (points === 30) high += 1;
  }
  score = Math.min(100, score);
  const lowPriority = incident.priority_num >= 3;
  const level = lowPriority && score >= 70 ? 'HIGH' : lowPriority && score >= 50 ? 'MEDIUM' : null;
  return { score, phrases, level, high };
}

// ---------- Helpers for playbook text ----------

const ACTION_SENTENCE = /\b(check|verif|validat|review|investigat|analy|monitor|restart|re-?run|reran|re-?trigger|clear|reset|unlock|updat|correct|fix|appl|execut|re-?process|re-?submit|confirm|escalat|raised|ran\b|run\b|deploy|reboot|kill|cancel|releas|install|grant|added|remov|reach|contact|inform|advis|provid)/i;

function sentencesOf(text) {
  return (text || '')
    .split(/(?<=[.!?])\s+|\n+/)
    .map(sentence => sentence.replace(/\s+/g, ' ').trim())
    .filter(sentence => sentence.length >= 15 && sentence.length <= 220);
}

function stageOf(sentence) {
  if (/\b(check|verif|validat|review|investigat|analy|monitor|observ|found|identif)/i.test(sentence)) return 0;
  if (/\b(confirm|inform|advis|contact|reach|close|closing|working (?:fine|as expected)|resolved)/i.test(sentence)) return 2;
  return 1;
}

function diagnosisSteps(tickets, system) {
  const frequency = new Map();
  for (const ticket of tickets) {
    for (const sentence of new Set(sentencesOf(ticket.incident.resolution_notes))) {
      if (!ACTION_SENTENCE.test(sentence)) continue;
      const key = sentence.toLowerCase().replace(/\b[a-z]*\d[\w-]*\b/g, '#').replace(/[^a-z# ]/g, '').slice(0, 80);
      const entry = frequency.get(key) || { sentence, count: 0 };
      entry.count += 1;
      frequency.set(key, entry);
    }
  }
  const picked = [...frequency.values()].sort((a, b) => b.count - a.count).slice(0, 6).map(entry => entry.sentence);
  const target = system || 'the affected application';
  const fallback = [
    `Check ${target} logs and monitoring for the reported symptom`,
    `Verify recent changes, deployments or job runs affecting ${target}`,
    'Apply the standard fix documented in prior resolutions for this issue',
    'Confirm with the requester that the service is restored and document the root cause',
  ];
  for (const step of fallback) {
    if (picked.length >= 4) break;
    picked.push(step);
  }
  return picked
    .map((step, index) => ({ step, index, stage: stageOf(step) }))
    .sort((a, b) => a.stage - b.stage || a.index - b.index)
    .map(({ step }, index) => `${index + 1}. ${step.charAt(0).toUpperCase()}${step.slice(1).replace(/[.;,\s]+$/, '')}`)
    .join('\n');
}

function bestResolutions(tickets, count, length = 500) {
  const seen = new Set();
  const notes = [];
  for (const ticket of [...tickets].sort((a, b) => b.quality.d1 - a.quality.d1 || b.incident.resolution_notes.length - a.incident.resolution_notes.length)) {
    const note = ticket.incident.resolution_notes.trim();
    const key = note.toLowerCase().slice(0, 120);
    if (!note || seen.has(key)) continue;
    seen.add(key);
    notes.push(truncate(note.replace(/\s+/g, ' '), length));
    if (notes.length === count) break;
  }
  return notes;
}

function suggestedRootCause(tickets) {
  const field = mostCommon(tickets, ticket => (meaningful(ticket.incident.root_cause) ? truncate(ticket.incident.root_cause, 200) : ''));
  if (field) return field;
  const sentence = mostCommon(
    tickets.flatMap(ticket => sentencesOf(`${ticket.incident.resolution_notes} ${ticket.incident.work_notes}`).filter(text => ROOT_STRONG.test(text))),
    text => text,
  );
  if (sentence) return truncate(sentence, 200);
  const category = mostCommon(tickets, ticket => (meaningful(ticket.incident.root_cause_category) ? ticket.incident.root_cause_category : ''));
  return category ? `Root cause category: ${category}` : 'Not documented — no root cause language found in the ticket notes';
}

const slug = text => text.toLowerCase().replace(/[^a-z0-9]+/g, '_').replace(/^_|_$/g, '').slice(0, 40) || 'issue';

function automationUseCase(tier, label, system) {
  const target = system ? ` on ${system}` : '';
  return [
    [`Self-service portal / virtual agent flow lets users resolve "${label}"${target} without a ticket`, `selfservice_${slug(label)}`],
    [`Detect "${label}"${target}, execute the standard fix automatically and close the ticket`, `auto_${slug(label)}.py`],
    [`AI triage retrieves similar tickets and proposes the fix for "${label}"${target}; engineer confirms`, `ai_assist_${slug(label)}`],
    [`Proactive alerting detects the precursor of "${label}"${target} before a ticket is raised`, `monitor_${slug(label)}`],
    [`Raise a defect and generate a code fix for "${label}"${target}; developer reviews and deploys`, `defect_${slug(label)}`],
    [`Triage assist and smart routing for "${label}"${target}; resolution needs human judgement`, 'triage_assist'],
  ][tier];
}

function recommendedAction(tier, system, group, candidate) {
  const target = system || group || 'the affected application';
  const action = [
    `Publish a self-service flow and knowledge article for ${target}`,
    `Automate the standard fix for ${target} and remove the trigger permanently`,
    `Build an AI-assisted runbook for ${target} from the documented resolutions`,
    `Add proactive monitoring and alerting on ${target} to prevent recurrence`,
    `Raise a code defect for ${target} and fix the underlying logic`,
    `Review with ${group || 'the owning team'} to agree a permanent fix`,
  ][tier];
  return candidate === 'Yes' ? `Raise a Problem Record. ${action}` : action;
}

// ---------- Sheet scaffolding ----------

const col = (key, label, type = 'text') => ({ key, label, type });
const part = (title, columns, rows) => ({ title, columns, rows });
const sheet = (name, description, parts) => ({ name, description, parts });

function monthKey(date) {
  return `${date.getUTCFullYear()}-${String(date.getUTCMonth() + 1).padStart(2, '0')}`;
}

function monthLabel(key) {
  const [year, month] = key.split('-');
  return `${new Date(Date.UTC(+year, +month - 1, 1)).toLocaleString('en-US', { month: 'short', timeZone: 'UTC' })}'${year.slice(2)}`;
}

function formatMttrDuration(milliseconds) {
  const seconds = Math.floor(milliseconds / 1000);
  return `${Math.floor(seconds / 86400)}d ${Math.floor(seconds / 3600) % 24}h ${Math.floor(seconds / 60) % 60}m ${seconds % 60}s`;
}

function mttrPriority(incident) {
  const text = String(incident.mttr_priority?.value ?? incident.priority ?? '').trim();
  const field = incident.mttr_priority?.label === 'Severity' ? 'Priority (Severity)' : 'Priority';
  if (!text) return `Error: Missing ${field}`;
  const numbers = text.match(/\d+(?:\.\d+)?/g) || [];
  const value = Number(numbers[0]);
  if (numbers.length !== 1 || !Number.isInteger(value) || value < 1 || value > 5 || /(?:^|\s)-\s*\d/.test(text)) {
    return `Error: Invalid ${field}: ${text}`;
  }
  return `P${value}`;
}

function mttrRow(incident) {
  const created = incident.mttr_timestamps?.created ?? incident.created_at;
  const resolved = incident.mttr_timestamps?.resolved ?? incident.resolved_at ?? incident.closed_at;
  const createdDate = parseIncidentTimestamp(created);
  const resolvedDate = parseIncidentTimestamp(resolved);
  const errors = [];
  for (const [key, label, raw, date] of [['created', 'Created Time', created, createdDate], ['resolved', 'Resolved Time', resolved, resolvedDate]]) {
    const sourceLabel = incident.mttr_timestamps?.labels?.[key];
    const field = sourceLabel ? `${label} (${sourceLabel})` : label;
    if (!String(raw ?? '').trim()) errors.push(`Missing ${field}`);
    else if (!date) errors.push(`Invalid ${field}`);
  }
  let mttr;
  let milliseconds;
  if (errors.length) mttr = `Error: ${errors.join('; ')}`;
  else if (resolvedDate < createdDate) mttr = 'Error: Resolved Time is before Created Time';
  else {
    const duration = businessElapsedTime(createdDate, resolvedDate);
    if (duration.error) mttr = `Error: ${duration.error}`;
    else {
      milliseconds = duration.milliseconds;
      mttr = formatMttrDuration(milliseconds);
    }
  }
  return {
    row: {
      ticket_id: incident.ticket_id,
      priority: mttrPriority(incident),
      created_at: createdDate ? createdDate.toISOString() : String(created ?? ''),
      resolved_at: resolvedDate ? resolvedDate.toISOString() : String(resolved ?? ''),
      mttr,
    },
    milliseconds,
  };
}

export function monthsOfData(incidents) {
  const times = incidents.map(incident => incident.opened_at?.getTime()).filter(Number.isFinite);
  if (!times.length) return 1;
  const days = (Math.max(...times) - Math.min(...times)) / 86400000;
  return Math.max(1, round(days / 30.4375, 1));
}

// ---------- Main entry ----------

export function runTicketAgent(incidents, { source = {}, costPerHour = AGENT_DEFAULTS.costPerHour, handleTimeHours = AGENT_DEFAULTS.handleTimeHours, generatedAt = new Date().toISOString() } = {}) {
  const total = incidents.length;
  const months = monthsOfData(incidents);
  const tickets = incidents.map(incident => ({ incident, quality: scoreQuality(incident), ...classifyIncident(incident), sla: scoreSlaRisk(incident) }));

  // Section 4.4 step 6: tier for sub-intents discovered from client vocabulary (no 4.2 signal).
  for (const group of groupBy(tickets.filter(ticket => !ticket.matched), ticket => ticket.subIntent).values()) {
    const deterministic = ratio(group.filter(ticket => DETERMINISTIC_FIX.test(ticket.incident.resolution_notes)).length, group.length);
    const tier = group.length >= 3 && deterministic >= 0.6 ? 1 : group.length >= 3 ? 2 : 5;
    for (const ticket of group) ticket.tier = tier;
  }

  const roi = (count, tier) => {
    const monthlyAvg = count / months;
    const deflectable = monthlyAvg * TIERS[tier].rate;
    const hours = deflectable * handleTimeHours;
    const cost = hours * costPerHour;
    return { monthlyAvg, deflectable, hours, cost, annual: cost * 12 };
  };

  const subIntents = [...groupBy(tickets, ticket => ticket.subIntent)].map(([name, items]) => {
    const tier = items[0].tier;
    return {
      name,
      items,
      tier,
      label: items[0].label,
      system: items[0].system,
      domain: mostCommon(items, ticket => ticket.domain),
      count: items.length,
      symptom: mostCommon(items, ticket => ticket.symptom, '—'),
      priority: mostCommon(items, ticket => ticket.incident.priority_label, '—'),
      ci: mostCommon(items, ticket => (meaningful(ticket.incident.ci) ? ticket.incident.ci : ''), '—'),
      resolutionCode: mostCommon(items, ticket => ticket.incident.resolution_code, '—'),
      ...roi(items.length, tier),
    };
  });

  // ----- Sheet 2: Quality Scorecard -----
  const qualityRows = tickets
    .map(ticket => ({
      ticket_id: ticket.incident.ticket_id,
      priority: ticket.incident.priority_label,
      state: ticket.incident.state,
      assignment_group: ticket.incident.assignment_group,
      short_description: truncate(ticket.incident.short_description, 120),
      overall: ticket.quality.overall,
      grade: ticket.quality.grade,
      ...Object.fromEntries(DIMENSIONS.map(([key]) => [key, ticket.quality[key]])),
    }))
    .sort((a, b) => a.overall - b.overall);

  const dimensionAverages = DIMENSIONS.map(([key, label]) => [label, total ? tickets.reduce((sum, ticket) => sum + ticket.quality[key], 0) / total : 0]);
  const sortedDimensions = [...dimensionAverages].sort((a, b) => a[1] - b[1]);
  const averageQuality = total ? round(tickets.reduce((sum, ticket) => sum + ticket.quality.overall, 0) / total, 1) : 0;

  // ----- Sheet 3: Automation Opportunities -----
  const byAnnual = [...subIntents].sort((a, b) => b.annual - a.annual || b.count - a.count);
  const rank = new Map(byAnnual.map((item, index) => [item.name, index + 1]));
  const automationRows = [...subIntents]
    .sort((a, b) => a.tier - b.tier || b.annual - a.annual || b.count - a.count)
    .map(item => {
      const [useCase, action] = automationUseCase(item.tier, item.label, item.system);
      return {
        _fill: TIERS[item.tier].fill,
        rank: rank.get(item.name),
        domain: item.domain,
        sub_intent: item.name,
        tier: TIERS[item.tier].label,
        deflection: TIERS[item.tier].rate,
        tickets: item.count,
        share: ratio(item.count, total),
        monthly_avg: round(item.monthlyAvg, 2),
        deflectable: round(item.deflectable, 2),
        hours: round(item.hours, 2),
        cost: round(item.cost, 2),
        annual: round(item.annual, 2),
        use_case: useCase,
        action,
      };
    });

  // ----- Sheet 4: Intent Taxonomy -----
  const taxonomyRows = [...groupBy(tickets, ticket => `${ticket.domain}\u0000${ticket.incident.assignment_group}\u0000${ticket.subIntent}`).values()]
    .map(items => ({
      domain: items[0].domain,
      assignment_group: items[0].incident.assignment_group || '—',
      sub_intent: items[0].subIntent,
      tickets: items.length,
      share: ratio(items.length, total),
      monthly_avg: round(items.length / months, 2),
      priority: mostCommon(items, ticket => ticket.incident.priority_label, '—'),
      symptom: mostCommon(items, ticket => ticket.symptom, '—'),
      tier: TIERS[items[0].tier].label,
      _fill: TIERS[items[0].tier].fill,
    }))
    .sort((a, b) => a.domain.localeCompare(b.domain) || b.tickets - a.tickets);

  // ----- Sheet 5: Domain Rollup -----
  const domainRows = [...groupBy(subIntents, item => `${item.domain}\u0000${item.tier}`).values()]
    .map(items => {
      const sum = key => items.reduce((value, item) => value + item[key], 0);
      const monthlyAvg = sum('monthlyAvg');
      const deflectable = sum('deflectable');
      const cost = sum('cost');
      return {
        domain: items[0].domain,
        tier: TIERS[items[0].tier].label,
        sub_intents: items.length,
        tickets: items.reduce((value, item) => value + item.count, 0),
        monthly_avg: round(monthlyAvg, 2),
        deflectable: round(deflectable, 2),
        hours: round(sum('hours'), 2),
        cost: round(cost, 2),
        annual: round(cost * 12, 2),
        domain_deflectable: ratio(deflectable, monthlyAvg),
        _fill: TIERS[items[0].tier].fill,
        _tier: items[0].tier,
      };
    })
    .sort((a, b) => a.domain.localeCompare(b.domain) || a._tier - b._tier)
    .map(({ _tier, ...row }) => row);

  // ----- Sheet 6: Monthly Trend -----
  const monthKeys = [...new Set(tickets.filter(ticket => ticket.incident.opened_at).map(ticket => monthKey(ticket.incident.opened_at)))].sort();
  const trendRows = subIntents
    .map(item => {
      const row = { domain: item.domain, sub_intent: item.name };
      for (const key of monthKeys) row[`m_${key}`] = 0;
      for (const ticket of item.items) if (ticket.incident.opened_at) row[`m_${monthKey(ticket.incident.opened_at)}`] += 1;
      row.total = item.count;
      row.monthly_avg = round(item.monthlyAvg, 2);
      return row;
    })
    .sort((a, b) => b.total - a.total);

  // ----- Sheet 7: Resolution Playbook -----
  const playbookRows = [...subIntents]
    .sort((a, b) => b.count - a.count)
    .map(item => {
      const samples = bestResolutions(item.items, 3);
      return {
        domain: item.domain,
        sub_intent: item.name,
        tickets: item.count,
        symptom: item.symptom,
        application: item.ci,
        steps: diagnosisSteps(item.items, item.system),
        sample_1: samples[0] || '—',
        sample_2: samples[1] || '—',
        sample_3: samples[2] || '—',
        resolution_code: item.resolutionCode,
      };
    });

  // ----- Sheet 8: Per L2 Group Detail -----
  const l2Rows = [...groupBy(tickets, ticket => `${ticket.incident.assignment_group}\u0000${ticket.subIntent}`).values()]
    .map(items => ({
      domain: mostCommon(items, ticket => ticket.domain),
      assignment_group: items[0].incident.assignment_group || '—',
      sub_intent: items[0].subIntent,
      tickets: items.length,
      monthly_avg: round(items.length / months, 2),
      symptom: mostCommon(items, ticket => ticket.symptom, '—'),
      resolution_code: mostCommon(items, ticket => ticket.incident.resolution_code, '—'),
      sample: bestResolutions(items, 1, 300)[0] || '—',
    }))
    .sort((a, b) => a.assignment_group.localeCompare(b.assignment_group) || b.tickets - a.tickets);

  // ----- Sheet 9: Chronic Issues (Section 4.5) -----
  const chronicRows = [...groupBy(tickets, ticket => `${ticket.subIntent}\u0000${meaningful(ticket.incident.ci) ? ticket.incident.ci : ticket.incident.assignment_group}`).values()]
    .filter(items => items.length >= 5)
    .map(items => {
      const application = meaningful(items[0].incident.ci) ? items[0].incident.ci : items[0].incident.assignment_group || '—';
      const candidate = items.length >= 10 ? 'Yes' : 'Consider';
      const hours = items.length * handleTimeHours;
      return {
        sub_intent: items[0].subIntent,
        application,
        occurrences: items.length,
        monthly_avg: round(items.length / months, 2),
        hours: round(hours, 2),
        cost: round(hours * costPerHour, 2),
        root_cause: suggestedRootCause(items),
        candidate,
        action: recommendedAction(items[0].tier, items[0].system, mostCommon(items, ticket => ticket.incident.assignment_group), candidate),
      };
    })
    .sort((a, b) => b.occurrences - a.occurrences);

  // ----- Sheet 10: SLA Risk Tickets (Section 4.6) -----
  const slaRows = tickets
    .filter(ticket => ticket.sla.level)
    .map(ticket => {
      const current = ticket.incident.priority_num;
      const recommended = ticket.sla.level === 'HIGH' ? (ticket.sla.score >= 90 ? 1 : 2) : Math.max(1, current - 1);
      return {
        ticket_id: ticket.incident.ticket_id,
        priority: ticket.incident.priority_label,
        score: ticket.sla.score,
        level: ticket.sla.level,
        short_description: truncate(ticket.incident.short_description, 160),
        phrases: ticket.sla.phrases.map(phrase => `"${phrase}"`).join(', '),
        recommended: `P${recommended}`,
        justification: `Contains ${ticket.sla.phrases.length} urgency phrase${ticket.sla.phrases.length === 1 ? '' : 's'} (${ticket.sla.high} high-urgency) indicating more business impact than ${ticket.incident.priority_label} reflects`,
        _fill: ticket.sla.level === 'HIGH' ? '#FFC7CE' : '#FFEB9C',
      };
    })
    .sort((a, b) => b.score - a.score);

  // ----- Sheet 11: Column Coverage -----
  const mapping = source.fieldMapping || {};
  const coverageFields = [
    ['ticket_id', 'Ticket ID', 'tickets cannot be traced back to the source'],
    ['short_description', 'Short Description', 'intent classification relies on the title'],
    ['description', 'Description', 'classification and SLA risk detection lose context'],
    ['resolution_notes', 'Resolution Notes', 'automation scripts and playbooks cannot be derived from history'],
    ['work_notes', 'Work Notes', 'there is no investigation trail to learn diagnosis steps from'],
    ['priority', 'Priority', 'priority alignment and SLA risk cannot be assessed'],
    ['state', 'State', 'ticket lifecycle cannot be filtered'],
    ['assignment_group', 'Assignment Group', 'domain and L2 group analysis is limited'],
    ['assigned_to', 'Assigned To', 'agent-level coaching is not possible'],
    ['category', 'Category', 'domains fall back to signal-based groupings'],
    ['opened_at', 'Opened', 'monthly trends and ROI months cannot be derived'],
    ['resolved_at', 'Resolved', 'resolution times cannot be measured'],
    ['ci', 'CI / Application', 'chronic issues cannot be tied to applications'],
    ['resolution_code', 'Resolution Code', 'resolution outcomes cannot be categorised'],
  ];
  const coverageRow = (label, column, count, consequence) => {
    const coverage = ratio(count, total);
    const pct = round(coverage * 100, 1);
    const impact = coverage >= 0.9 ? `Excellent — ${label} is well populated`
      : coverage >= 0.7 ? 'Good — sufficient for analysis'
        : coverage >= 0.4 ? `Gap — ${round(100 - pct, 1)}% of tickets have no ${label.toLowerCase()}; ${consequence}`
          : `Critical gap — only ${pct}% populated; ${consequence}`;
    return { dimension: label, column: column || '(not mapped)', count, coverage, impact };
  };
  const coverageRows = coverageFields.map(([field, label, consequence]) => {
    const count = incidents.filter(incident => (incident[field] instanceof Date ? true : Boolean(String(incident[field] ?? '').trim()))).length;
    return coverageRow(label, mapping[field], count, consequence);
  });
  const rootCauseCount = tickets.filter(ticket => ticket.quality.d6 > 0).length;
  coverageRows.push(coverageRow('Root Cause', '(derived from resolution and work notes)', rootCauseCount, 'this is the primary barrier to building reliable automation'));

  // ----- Sheet 1: Executive Summary -----
  const tierStats = TIERS.map(tier => {
    const items = subIntents.filter(item => item.tier === tier.id);
    const sum = key => items.reduce((value, item) => value + item[key], 0);
    const tierTickets = items.reduce((value, item) => value + item.count, 0);
    const monthlyAvg = sum('monthlyAvg');
    return { tier, items, tickets: tierTickets, monthlyAvg, deflectable: sum('deflectable'), hours: sum('hours'), cost: sum('cost'), annual: sum('annual') };
  });
  const headline = tierStats.slice(0, 3);
  const combined = key => round(headline.reduce((value, stat) => value + stat[key], 0), 2);
  const monthlyTickets = total / months;
  const observabilityAnnual = tierStats[3].annual;
  const codeFixAnnual = tierStats[4].annual;
  const headlineAnnual = combined('annual');
  const coverage = ratio(combined('deflectable'), monthlyTickets);
  const money = value => `$${Math.round(value).toLocaleString('en-US')}`;
  const pctText = value => `${round(value * 100, 1)}%`;
  const dates = incidents.map(incident => incident.opened_at).filter(Boolean).sort((a, b) => a - b);
  const domains = new Set(subIntents.map(item => item.domain));
  const grades = ['Excellent', 'Good', 'Needs Improvement', 'Poor'];

  const metricColumns = [col('metric', 'Metric'), col('value', 'Value')];
  const executive = [
    part('Overall Metrics', metricColumns, [
      ['Source', source.label || 'Uploaded data'],
      ['Total tickets analyzed', total.toLocaleString('en-US')],
      ['Date range covered', dates.length ? `${dates[0].toISOString().slice(0, 10)} to ${dates.at(-1).toISOString().slice(0, 10)}` : 'N/A'],
      ['Months of data', String(months)],
      ['Average quality score', `${averageQuality}/100`],
      ['Quality grade', gradeOf(averageQuality)],
      ['Weakest quality dimension', total ? `${sortedDimensions[0][0]} (${round(sortedDimensions[0][1], 1)})` : 'N/A'],
      ['Strongest quality dimension', total ? `${sortedDimensions.at(-1)[0]} (${round(sortedDimensions.at(-1)[1], 1)})` : 'N/A'],
      ['Unique intent domains identified', String(domains.size)],
      ['Total sub-intents identified', String(subIntents.length)],
      ['Number of chronic issues identified', String(chronicRows.length)],
      ['Number of SLA risk tickets flagged', String(slaRows.length)],
      ['Root cause documented', pctText(ratio(rootCauseCount, total))],
      ['Assumptions', `$${costPerHour}/hr engineer cost, ${handleTimeHours * 60}-min average handle time`],
    ].map(([metric, value]) => ({ metric, value }))),
    part('Automation Tier Breakdown', [
      col('tier', 'Automation Tier'), col('sub_intents', '# Sub-Intents', 'integer'), col('tickets', 'Total Tickets', 'integer'),
      col('monthly_avg', 'Monthly Avg Volume', 'number'), col('deflectable', 'Monthly Deflectable', 'number'), col('hours', 'Monthly Hours Saved', 'number'),
      col('cost', 'Monthly Cost Saved ($)', 'currency'), col('share', '% of Total (Tickets)', 'percent'), col('deflect_share', '% Deflectable', 'percent'),
    ], [
      ...tierStats.map(stat => ({
        _fill: stat.tier.fill,
        tier: stat.tier.label,
        sub_intents: stat.items.length,
        tickets: stat.tickets,
        monthly_avg: round(stat.monthlyAvg, 2),
        deflectable: round(stat.deflectable, 2),
        hours: round(stat.hours, 2),
        cost: round(stat.cost, 2),
        share: ratio(stat.tickets, total),
        deflect_share: ratio(stat.deflectable, monthlyTickets),
      })),
      {
        _bold: true,
        tier: 'COMBINED (T0+T1+T2)',
        sub_intents: headline.reduce((value, stat) => value + stat.items.length, 0),
        tickets: headline.reduce((value, stat) => value + stat.tickets, 0),
        monthly_avg: combined('monthlyAvg'),
        deflectable: combined('deflectable'),
        hours: combined('hours'),
        cost: combined('cost'),
        share: ratio(headline.reduce((value, stat) => value + stat.tickets, 0), total),
        deflect_share: coverage,
      },
    ]),
    part('Combined ROI Headline', metricColumns, [
      ['Total Monthly Tickets Addressable (Tier 0 + Tier 1 + Tier 2)', `${round(combined('deflectable'), 1)} tickets/month`],
      ['% of Monthly Volume Addressable (T0+T1+T2)', pctText(coverage)],
      ['Monthly Engineer Hours Saved', `${round(combined('hours'), 1)} hours/month`],
      [`Monthly Cost Savings Estimate (USD @ $${costPerHour}/hr)`, `${money(combined('cost'))}/month`],
      ['Annual Cost Savings Estimate (USD) — T0+T1+T2', `${money(headlineAnnual)}/year`],
      ['Additional Savings via Observability (Tier 3 Prevention)', `${money(observabilityAnnual)}/year`],
      ['Additional Savings via Code Fixes (Tier 4)', `${money(codeFixAnnual)}/year`],
      ['Total Addressable Savings (all tiers)', `${money(tierStats.reduce((value, stat) => value + stat.annual, 0))}/year`],
      ['Headline', `Based on ${round(monthlyTickets, 1)} tickets/month, ${pctText(ratio(tierStats[0].tickets, total))} Tier 0 (self-service deflection), ${pctText(ratio(tierStats[1].tickets, total))} Tier 1 (fully automatable), and ${pctText(ratio(tierStats[2].tickets, total))} Tier 2 (AI-assisted), the estimated annual savings at $${costPerHour}/hr and ${handleTimeHours * 60}-min average handle time is ${money(headlineAnnual)}/year. An additional ${money(observabilityAnnual)}/year is achievable via observability improvements (Tier 3 Prevention), and ${money(codeFixAnnual)}/year by resolving ${tierStats[4].items.length} code defect pattern${tierStats[4].items.length === 1 ? '' : 's'} (Tier 4). Adjust the hourly cost and handle time for your specific number.`],
    ].map(([metric, value]) => ({ metric, value }))),
    part('Quality Grade Distribution', [col('grade', 'Grade', 'grade'), col('tickets', 'Tickets', 'integer'), col('share', '% of Tickets', 'percent')],
      grades.map(grade => {
        const count = tickets.filter(ticket => ticket.quality.grade === grade).length;
        return { grade, tickets: count, share: ratio(count, total) };
      })),
  ];

  const mttrRecords = incidents.map(mttrRow);
  const mttrAverages = ['P1', 'P2', 'P3', 'P4'].map(priority => {
    const included = mttrRecords.filter(record => record.row.priority === priority && Number.isFinite(record.milliseconds));
    const sum = included.reduce((total, record) => total + record.milliseconds, 0);
    return {
      priority,
      count: included.length,
      average: included.length ? formatMttrDuration(sum / included.length) : 'N/A',
    };
  });

  const sheets = [
    sheet('Executive Summary', 'Overall metrics, the 6-tier automation breakdown and the combined ROI headline.', executive),
    sheet('Quality Scorecard', 'One row per ticket scored on the 7 quality dimensions (weights 25/20/15/15/10/10/5), worst first.', [part(null, [
      col('ticket_id', 'Ticket ID'), col('priority', 'Priority'), col('state', 'State'), col('assignment_group', 'Assignment Group'),
      col('short_description', 'Short Description', 'longtext'), col('overall', 'Overall Score', 'integer'), col('grade', 'Grade', 'grade'),
      col('d1', 'Dim 1: Resolution Notes Score', 'integer'), col('d2', 'Dim 2: Work Notes Score', 'integer'), col('d3', 'Dim 3: CI Populated Score', 'integer'),
      col('d4', 'Dim 4: Short Desc Clarity Score', 'integer'), col('d5', 'Dim 5: Priority Alignment Score', 'integer'), col('d6', 'Dim 6: Root Cause Doc Score', 'integer'),
      col('d7', 'Dim 7: Resolution Code Score', 'integer'),
    ], qualityRows)]),
    sheet('Automation Opportunities', `One row per sub-intent with ROI: monthly avg = tickets / ${months} months; deflectable = avg × tier rate; hours = deflectable × ${handleTimeHours}; cost = hours × $${costPerHour}; annual = cost × 12.`, [part(null, [
      col('rank', 'ROI Priority Rank', 'integer'), col('domain', 'Intent Domain'), col('sub_intent', 'Sub-Intent'), col('tier', 'Automation Tier'),
      col('deflection', 'Est. Deflection %', 'percent'), col('tickets', 'Total Tickets', 'integer'), col('share', '% of All Tickets', 'percent'),
      col('monthly_avg', 'Monthly Avg Tickets', 'number'), col('deflectable', 'Monthly Tickets Deflectable', 'number'), col('hours', 'Monthly Hours Saved', 'number'),
      col('cost', 'Monthly Cost Saved ($)', 'currency'), col('annual', 'Annual Cost Saved ($)', 'currency'), col('use_case', 'Automation Use Case', 'longtext'),
      col('action', 'Automation Script / Action'),
    ], automationRows)]),
    sheet('Intent Taxonomy', 'Domain › Assignment Group › Sub-Intent discovered from the ticket text (client vocabulary).', [part(null, [
      col('domain', 'Intent Domain'), col('assignment_group', 'Assignment Group'), col('sub_intent', 'Sub-Intent'), col('tickets', 'Ticket Count', 'integer'),
      col('share', '% of Total', 'percent'), col('monthly_avg', 'Monthly Avg', 'number'), col('priority', 'Predominant Priority'), col('symptom', 'Primary Symptom'),
      col('tier', 'Automation Tier'),
    ], taxonomyRows)]),
    sheet('Domain Rollup', 'Sub-intent ROI aggregated by domain and automation tier.', [part(null, [
      col('domain', 'Intent Domain'), col('tier', 'Automation Tier'), col('sub_intents', '# Sub-Intents', 'integer'), col('tickets', 'Total Tickets', 'integer'),
      col('monthly_avg', 'Monthly Avg', 'number'), col('deflectable', 'Monthly Deflectable', 'number'), col('hours', 'Monthly Hours Saved', 'number'),
      col('cost', 'Monthly Cost Saved ($)', 'currency'), col('annual', 'Annual Cost Saved ($)', 'currency'), col('domain_deflectable', '% of Domain Deflectable', 'percent'),
    ], domainRows)]),
    sheet('Monthly Trend', 'Ticket volume per sub-intent by month opened.', [part(null, [
      col('domain', 'Domain'), col('sub_intent', 'Sub-Intent'),
      ...monthKeys.map(key => ({ ...col(`m_${key}`, monthLabel(key), 'integer'), heat: true })),
      col('total', 'TOTAL', 'integer'), col('monthly_avg', 'Monthly Avg', 'number'),
    ], trendRows)]),
    sheet('Resolution Playbook', 'Diagnosis steps synthesised from the most frequent actions in the resolution notes, plus the 3 best resolution examples.', [part(null, [
      col('domain', 'Intent Domain'), col('sub_intent', 'Sub-Intent'), col('tickets', 'Ticket Count', 'integer'), col('symptom', 'Primary Symptom'),
      col('application', 'Affected Application'), col('steps', 'Diagnosis Steps', 'longtext'), col('sample_1', 'Resolution Sample 1', 'longtext'),
      col('sample_2', 'Resolution Sample 2', 'longtext'), col('sample_3', 'Resolution Sample 3', 'longtext'), col('resolution_code', 'Top Resolution Code'),
    ], playbookRows)]),
    sheet('Per L2 Group Detail', 'Sub-intents handled by each assignment group.', [part(null, [
      col('domain', 'Intent Domain'), col('assignment_group', 'Assignment Group'), col('sub_intent', 'Sub-Intent'), col('tickets', 'Ticket Count', 'integer'),
      col('monthly_avg', 'Monthly Avg', 'number'), col('symptom', 'Primary Symptom'), col('resolution_code', 'Top Resolution Code'),
      col('sample', 'Sample Resolution', 'longtext'),
    ], l2Rows)]),
    sheet('Chronic Issues', `Same sub-intent + application recurring 5+ times (10+ = problem record candidate). Hours = occurrences × ${handleTimeHours}; cost = hours × $${costPerHour}.`, [part(null, [
      col('sub_intent', 'Sub-Intent'), col('application', 'Application / CI'), col('occurrences', 'Occurrences', 'integer'), col('monthly_avg', 'Monthly Avg', 'number'),
      col('hours', 'Total Hours Wasted', 'number'), col('cost', 'Total Cost Wasted ($)', 'currency'), col('root_cause', 'Suggested Root Cause', 'longtext'),
      col('candidate', 'Problem Record Candidate'), col('action', 'Recommended Action', 'longtext'),
    ], chronicRows)]),
    sheet('SLA Risk Tickets', 'P3/P4 tickets whose urgency language scores 50+ (MEDIUM) or 70+ (HIGH).', [part(null, [
      col('ticket_id', 'Ticket ID'), col('priority', 'Current Priority'), col('score', 'Risk Score', 'integer'), col('level', 'Risk Level'),
      col('short_description', 'Short Description', 'longtext'), col('phrases', 'Urgency Phrases Found', 'longtext'), col('recommended', 'Recommended Priority'),
      col('justification', 'Justification', 'longtext'),
    ], slaRows)]),
    sheet('Column Coverage', 'Data quality audit of every field the analysis relies on.', [part(null, [
      col('dimension', 'Quality Dimension'), col('column', 'Mapped Column'), col('count', 'Non-Null Count', 'integer'), col('coverage', 'Coverage %', 'percent'),
      col('impact', 'Impact', 'longtext'),
    ], coverageRows)]),
    sheet('MTTR', 'Business time from Created Time to Resolved Time: 24-hour Monday-Friday support in America/New_York, excluding US federal holidays and observed dates. Excel uses only "Date and Time when Incident was assigned", "Date and Time when Incident was resolved", and Severity for Priority. ServiceNow uses raw priority, record creation and resolution, falling back to Closed. No additional leave exclusions. Displayed timestamps are UTC. One duration day = 24 counted hours. Averages cover all analyzed rows, counting duplicates and valid zero durations; P5 and priority/MTTR errors are excluded. Empty P1-P4 groups show N/A.', [
      part('Incident MTTR', [
        col('ticket_id', 'Incident'), col('priority', 'Priority'), col('created_at', 'Created Time'), col('resolved_at', 'Resolved Time'), col('mttr', 'MTTR'),
      ], mttrRecords.map(record => record.row)),
      part('Average MTTR by Priority', [
        col('priority', 'Priority'), col('count', 'Incident Count', 'integer'), col('average', 'Average MTTR'),
      ], mttrAverages),
    ]),
  ];

  return {
    generatedAt,
    source,
    assumptions: { costPerHour, handleTimeHours, months },
    summary: {
      total,
      months,
      averageQuality,
      grade: gradeOf(averageQuality),
      subIntents: subIntents.length,
      chronic: chronicRows.length,
      slaRisk: slaRows.length,
      annualSavings: headlineAnnual,
      automationCoverage: coverage,
    },
    sheets,
  };
}
