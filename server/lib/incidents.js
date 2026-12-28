// Canonical incident model shared by the ServiceNow and Excel sources.
export const MTTR_UPLOAD_COLUMNS = {
  mttr_created_at: 'Date and Time when Incident was assigned',
  mttr_resolved_at: 'Date and Time when Incident was resolved',
  mttr_priority: 'Severity',
};

export const STANDARD_FIELDS = [
  ['ticket_id', 'Ticket ID'],
  ['short_description', 'Short Description'],
  ['description', 'Description'],
  ['resolution_notes', 'Resolution Notes'],
  ['work_notes', 'Work Notes'],
  ['priority', 'Priority'],
  ['state', 'State'],
  ['assignment_group', 'Assignment Group'],
  ['assigned_to', 'Assigned To'],
  ['category', 'Category'],
  ['subcategory', 'Subcategory'],
  ['opened_at', 'Opened'],
  ['created_at', 'Created'],
  ['resolved_at', 'Resolved'],
  ['closed_at', 'Closed'],
  ['ci', 'Configuration Item'],
  ['resolution_code', 'Resolution Code'],
  ['root_cause', 'Root Cause'],
];

export const SERVICENOW_FIELD_MAP = {
  ticket_id: 'number',
  short_description: 'short_description',
  description: 'description',
  resolution_notes: 'close_notes',
  work_notes: 'work_notes',
  priority: 'priority',
  state: 'incident_state',
  assignment_group: 'assignment_group',
  assigned_to: 'assigned_to',
  category: 'category',
  subcategory: 'subcategory',
  opened_at: 'opened_at',
  created_at: 'sys_created_on',
  resolved_at: 'resolved_at',
  closed_at: 'closed_at',
  ci: 'cmdb_ci',
  resolution_code: 'close_code',
  root_cause: 'u_root_cause',
};

// ServiceNow returns either plain strings or { value, display_value } objects when sysparm_display_value=all.
export function readField(record, key) {
  const raw = record?.[key];
  if (raw === null || raw === undefined) return { value: '', display: '' };
  if (typeof raw === 'object') {
    const value = String(raw.value ?? '');
    return { value, display: String(raw.display_value ?? value) };
  }
  return { value: String(raw), display: String(raw) };
}

const displayOf = (record, key) => readField(record, key).display.trim();

export function parseServiceNowDate(value) {
  if (!value) return null;
  const text = String(value).trim();
  const iso = /[zZ]|[+-]\d\d:?\d\d$/.test(text) ? text : `${text.replace(' ', 'T')}Z`;
  const date = new Date(iso);
  return Number.isNaN(date.getTime()) ? null : date;
}

export function parseLooseDate(value) {
  if (value instanceof Date) return Number.isNaN(value.getTime()) ? null : value;
  if (typeof value === 'number' && Number.isFinite(value)) {
    // Excel serial date (days since 1899-12-30).
    return value > 20000 && value < 80000 ? new Date(Math.round((value - 25569) * 86400000)) : null;
  }
  const text = String(value ?? '').trim();
  if (!text) return null;
  const iso = text.match(/^(\d{4})-(\d{1,2})-(\d{1,2})(?:[ T](\d{1,2}):(\d{2})(?::(\d{2}))?)?/);
  if (iso) {
    const [, y, m, d, hh = 0, mm = 0, ss = 0] = iso;
    return new Date(Date.UTC(+y, +m - 1, +d, +hh, +mm, +ss));
  }
  const dmy = text.match(/^(\d{1,2})[/.-](\d{1,2})[/.-](\d{4})(?:[ T](\d{1,2}):(\d{2})(?::(\d{2}))?\s*(AM|PM)?)?/i);
  if (dmy) {
    const [, a, b, y, hh = 0, mm = 0, ss = 0, meridiem] = dmy;
    let hour = Number(hh);
    if (meridiem) hour = (hour % 12) + (meridiem.toUpperCase() === 'PM' ? 12 : 0);
    // Prefer month/day (US) unless the first part cannot be a month.
    const [month, day] = Number(a) > 12 ? [b, a] : [a, b];
    return new Date(Date.UTC(+y, +month - 1, +day, hour, +mm, +ss));
  }
  const parsed = new Date(text);
  return Number.isNaN(parsed.getTime()) ? null : parsed;
}

// MTTR requires strict calendar validation and must preserve explicit timezone offsets.
export function parseIncidentTimestamp(value) {
  if (value instanceof Date) return Number.isFinite(value.getTime()) ? value : null;
  if (typeof value === 'number') {
    return Number.isFinite(value) && value > 20000 && value < 80000
      ? new Date(Math.round((value - 25569) * 86400000)) : null;
  }
  const text = String(value ?? '').trim();
  const iso = text.match(/^(\d{4})-(\d{1,2})-(\d{1,2})(?:[ T](\d{1,2}):(\d{2})(?::(\d{2})(\.\d{1,3})?)?(Z|[+-]\d{2}:?\d{2})?)?$/i);
  const local = iso ? null : text.match(/^(\d{1,2})[/.-](\d{1,2})[/.-](\d{4})(?:[ T](\d{1,2}):(\d{2})(?::(\d{2}))?\s*(AM|PM)?)?$/i);
  if (!iso && !local) return null;
  let year, month, day, hour, minute, second;
  let milliseconds = 0;
  let offset = 0;
  if (iso) {
    const [, y, m, d, hh = '0', mm = '0', ss = '0', fraction = '0', zone = 'Z'] = iso;
    [year, month, day, hour, minute, second] = [y, m, d, hh, mm, ss].map(Number);
    milliseconds = Math.round(Number(fraction) * 1000);
    if (zone.toUpperCase() !== 'Z') {
      const digits = zone.slice(1).replace(':', '');
      const offsetHours = Number(digits.slice(0, 2));
      const offsetMinutes = Number(digits.slice(2));
      if (offsetHours > 23 || offsetMinutes > 59) return null;
      offset = (offsetHours * 60 + offsetMinutes) * (zone[0] === '+' ? 1 : -1);
    }
  } else {
    const [, a, b, y, hh = '0', mm = '0', ss = '0', meridiem] = local;
    [year, month, day, hour, minute, second] = [y, Number(a) > 12 ? b : a, Number(a) > 12 ? a : b, hh, mm, ss].map(Number);
    if (meridiem) {
      if (hour < 1 || hour > 12) return null;
      hour = (hour % 12) + (meridiem.toUpperCase() === 'PM' ? 12 : 0);
    }
  }
  const date = new Date(Date.UTC(year, month - 1, day, hour, minute, second, milliseconds));
  if (date.getUTCFullYear() !== year || date.getUTCMonth() !== month - 1 || date.getUTCDate() !== day
    || date.getUTCHours() !== hour || date.getUTCMinutes() !== minute || date.getUTCSeconds() !== second) return null;
  return new Date(date.getTime() - offset * 60000);
}

export function priorityNumber(value) {
  const match = String(value ?? '').match(/[1-5]/);
  return match ? Number(match[0]) : null;
}

function finalize(incident) {
  const priority = priorityNumber(incident.priority);
  return { ...incident, priority_num: priority, priority_label: priority ? `P${priority}` : incident.priority || 'Unknown' };
}

export function fromServiceNow(record) {
  const incident = { sys_id: readField(record, 'sys_id').value };
  for (const [field, source] of Object.entries(SERVICENOW_FIELD_MAP)) incident[field] = displayOf(record, source);
  if (!incident.state) incident.state = displayOf(record, 'state');
  const cause = displayOf(record, 'u_cause_what_caused_the_symptoms');
  incident.root_cause = [incident.root_cause, cause].filter(Boolean).join(' — ');
  incident.root_cause_category = displayOf(record, 'u_itil_root_cause_category');
  incident.opened_at = parseServiceNowDate(readField(record, 'opened_at').value);
  incident.resolved_at = parseServiceNowDate(readField(record, 'resolved_at').value || readField(record, 'closed_at').value);
  incident.created_at = parseIncidentTimestamp(readField(record, 'sys_created_on').value);
  incident.closed_at = parseServiceNowDate(readField(record, 'closed_at').value);
  incident.mttr_priority = { value: readField(record, 'priority').value, label: 'Priority' };
  incident.mttr_timestamps = {
    created: readField(record, 'sys_created_on').value,
    resolved: readField(record, 'resolved_at').value.trim() || readField(record, 'closed_at').value,
  };
  return finalize(incident);
}

export function fromMappedRow(row, mapping) {
  const incident = { sys_id: '' };
  for (const [field] of STANDARD_FIELDS) {
    const column = mapping[field];
    const raw = column ? row[column] : '';
    incident[field] = field === 'created_at' ? parseIncidentTimestamp(raw)
      : field === 'opened_at' || field === 'resolved_at' || field === 'closed_at' ? parseLooseDate(raw) : String(raw ?? '').trim();
  }
  incident.mttr_priority = { value: mapping.mttr_priority ? row[mapping.mttr_priority] ?? '' : '', label: 'Severity' };
  incident.mttr_timestamps = {
    created: mapping.mttr_created_at ? row[mapping.mttr_created_at] ?? '' : '',
    resolved: mapping.mttr_resolved_at ? row[mapping.mttr_resolved_at] ?? '' : '',
    labels: { created: MTTR_UPLOAD_COLUMNS.mttr_created_at, resolved: MTTR_UPLOAD_COLUMNS.mttr_resolved_at },
  };
  incident.root_cause_category = '';
  return finalize(incident);
}

const truncate = (text, length) => (text.length > length ? `${text.slice(0, length - 1).trimEnd()}…` : text);

// Lightweight row used by the incident list grid.
export function toListRow(incident) {
  return {
    ticket_id: incident.ticket_id || '—',
    opened_at: incident.opened_at ? incident.opened_at.toISOString() : '',
    priority: incident.priority_label,
    state: incident.state,
    assignment_group: incident.assignment_group,
    category: incident.category,
    ci: incident.ci,
    short_description: truncate(incident.short_description || '', 200),
    resolved_at: incident.resolved_at ? incident.resolved_at.toISOString() : '',
  };
}

export function describeIncident(record, baseUrl = '') {
  const incident = fromServiceNow(record);
  let url = null;
  try {
    if (baseUrl && incident.sys_id) url = `${new URL(baseUrl).origin}/nav_to.do?uri=incident.do?sys_id=${encodeURIComponent(incident.sys_id)}`;
  } catch {
    url = null;
  }
  const or = value => value || '—';
  return {
    number: or(incident.ticket_id),
    state: or(incident.state),
    summary: or(incident.short_description),
    priority: incident.priority_label,
    category: [incident.category, incident.subcategory].filter(Boolean).join(' / ') || '—',
    group: or(incident.assignment_group),
    ci: or(incident.ci),
    opened: incident.opened_at?.toISOString() ?? null,
    resolved: incident.resolved_at?.toISOString() ?? null,
    resolutionCode: or(incident.resolution_code),
    rootCauseCategory: or(incident.root_cause_category),
    rootCause: or(incident.root_cause),
    closeNotes: incident.resolution_notes ? truncate(incident.resolution_notes, 2000) : '—',
    url,
  };
}
