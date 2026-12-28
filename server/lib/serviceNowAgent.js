const TASK_NUMBER = /^[A-Za-z0-9]+$/;
const PLACEHOLDER = /\{\{\s*([a-z_]+)\s*\}\}/g;
const TASK_FIELDS = ['task_number', 'request', 'parent', 'employee_number', 'requested_for', 'task_short_description',
  'assignment_group', 'assigned_to', 'task_state', 'created'];
const ACCESS_FIELDS = ['user_name', 'full_name', 'access', 'user_id'];
const FOUND_FIELDS = [...TASK_FIELDS, ...ACCESS_FIELDS, 'organization_status', 'status_basis', 'proposed_action', 'review_note'];

export const KINDS = ['notFound', 'found'];

export class AgentRulesError extends Error {
  constructor(message) {
    super(`ServiceNow Agent rules: ${message}`);
    this.status = 500;
    this.expose = true;
  }
}

const isText = value => typeof value === 'string' && value.trim() !== '';

function checkTemplate(value, allowed, where) {
  if (typeof value !== 'string' || !value.trim()) throw new AgentRulesError(`${where} must be non-empty text.`);
  for (const [, name] of value.matchAll(PLACEHOLDER)) {
    if (!allowed.includes(name)) throw new AgentRulesError(`${where} uses unknown placeholder {{${name}}}.`);
  }
}

export function validateAgentRules(rules) {
  if (rules?.version !== 2) throw new AgentRulesError('version must be 2.');
  if (typeof rules.writesEnabled !== 'boolean') throw new AgentRulesError('writesEnabled must be true or false.');
  if (!isText(rules.assignment?.group) || !isText(rules.assignment?.user)) throw new AgentRulesError('assignment needs a group and a user.');
  const incident = rules.incident;
  if (!Number.isInteger(incident?.descriptionLimit) || incident.descriptionLimit < 200) throw new AgentRulesError('incident.descriptionLimit must be a whole number of at least 200.');
  if (!Array.isArray(incident.completionStates) || !incident.completionStates.length || !incident.completionStates.every(isText)) {
    throw new AgentRulesError('incident.completionStates must list the incident state values that count as completed.');
  }
  for (const field of ['requestedBy', 'requestedFor', 'category', 'subcategory']) {
    if (!isText(incident[field])) throw new AgentRulesError(`incident.${field} must be non-empty text.`);
  }
  if (!incident.extraFields || typeof incident.extraFields !== 'object' || Array.isArray(incident.extraFields) ||
      !Object.values(incident.extraFields).every(value => typeof value === 'string')) {
    throw new AgentRulesError('incident.extraFields must map ServiceNow field names to text values.');
  }
  const { notFound, found } = rules;
  for (const [name, section] of [['notFound', notFound], ['found', found]]) {
    if (typeof section?.enabled !== 'boolean') throw new AgentRulesError(`${name}.enabled must be true or false.`);
    if (!/^\d+$/.test(section.closeState ?? '')) throw new AgentRulesError(`${name}.closeState must be a numeric task state.`);
    checkTemplate(section.closeComment, ['incident_number'], `${name}.closeComment`);
    checkTemplate(section.incident?.shortDescription, ['count', 'inactive_count', 'active_count'], `${name}.incident.shortDescription`);
  }
  if (typeof notFound.requireIncidentCompletion !== 'boolean') throw new AgentRulesError('notFound.requireIncidentCompletion must be true or false.');
  checkTemplate(notFound.incident.description, ['count', 'entries'], 'notFound.incident.description');
  checkTemplate(notFound.entryLine, TASK_FIELDS, 'notFound.entryLine');
  checkTemplate(found.incident.description, ['inactive_count', 'active_count', 'inactive_entries', 'active_entries'], 'found.incident.description');
  checkTemplate(found.inactiveLine, FOUND_FIELDS, 'found.inactiveLine');
  checkTemplate(found.activeLine, FOUND_FIELDS, 'found.activeLine');
  return rules;
}

function render(template, values) {
  return template.replace(PLACEHOLDER, (match, name) => values[name] ?? '');
}

function taskValues(row) {
  return {
    task_number: row.number, request: row.request, parent: row.parent, employee_number: row.employee_number,
    requested_for: row.requested_for, task_short_description: row.short_description, assignment_group: row.assignment_group,
    assigned_to: row.assigned_to, task_state: row.state, created: row.created_at,
  };
}

const foundValues = row => ({
  ...taskValues(row), user_name: row.user_name, full_name: row.full_name, access: row.access, user_id: row.user_id,
  organization_status: row.organization_status, status_basis: row.status_basis, proposed_action: row.proposed_action, review_note: row.review_note,
});

const uniqueTasks = rows => [...new Set(rows.map(row => row.number))];

// Builds the operations (one incident each) from the Decision Agent output. Nothing is written here.
export function buildOperations(decision, rules) {
  const { notFound, found } = rules;
  const operations = [];
  const lost = decision.datasets.notFound.rows;
  if (notFound.enabled) {
    const values = { count: String(uniqueTasks(lost).length) };
    operations.push({
      kind: 'notFound', label: 'Case 1: users not found in the access list', taskNumbers: uniqueTasks(lost),
      counts: { tasks: uniqueTasks(lost).length },
      requireIncidentCompletion: notFound.requireIncidentCompletion, closeState: notFound.closeState, closeComment: notFound.closeComment,
      incident: {
        shortDescription: render(notFound.incident.shortDescription, values),
        description: render(notFound.incident.description, { ...values, entries: lost.map(row => render(notFound.entryLine, taskValues(row))).join('\n') }),
      },
    });
  }
  const inactive = decision.datasets.inactive.rows;
  const active = decision.datasets.active.rows;
  if (found.enabled) {
    const values = { inactive_count: String(uniqueTasks(inactive).length), active_count: String(uniqueTasks(active).length) };
    operations.push({
      kind: 'found', label: 'Cases 2 and 3: users found in the access list (inactive and active)',
      taskNumbers: [...new Set([...uniqueTasks(inactive), ...uniqueTasks(active)])],
      counts: { inactive: uniqueTasks(inactive).length, active: uniqueTasks(active).length },
      requireIncidentCompletion: true, closeState: found.closeState, closeComment: found.closeComment,
      incident: {
        shortDescription: render(found.incident.shortDescription, values),
        description: render(found.incident.description, {
          ...values,
          inactive_entries: inactive.map(row => render(found.inactiveLine, foundValues(row))).join('\n') || '(none)',
          active_entries: active.map(row => render(found.activeLine, foundValues(row))).join('\n') || '(none)',
        }),
      },
    });
  }
  return operations.filter(operation => operation.taskNumbers.length);
}

export function expectedPhrase(action, operation) {
  return action === 'create-incident' ? 'CREATE INCIDENT' : `CLOSE ${operation.taskNumbers.length} TASKS`;
}

export function approvalsValid(approvals, phrase) {
  return approvals?.reviewed === true && typeof approvals.phrase === 'string' && approvals.phrase.trim() === phrase;
}

function incidentPayload(operation, rules) {
  const full = operation.incident.description;
  const limit = rules.incident.descriptionLimit;
  const notice = '\n... (list truncated here; the complete list is in the work notes)';
  return {
    shortDescription: operation.incident.shortDescription,
    description: full.length > limit ? `${full.slice(0, limit - notice.length)}${notice}` : full,
    workNotes: full.length > limit ? full : '',
  };
}

export async function createIncident({ operation, client, rules }) {
  const [assignment, references] = await Promise.all([
    client.resolveAssignment({ group: rules.assignment.group, user: rules.assignment.user }),
    client.resolveIncidentReferences({
      requestedBy: rules.incident.requestedBy,
      requestedFor: rules.incident.requestedFor,
    }),
  ]);
  return client.createIncident({
    ...incidentPayload(operation, rules), groupId: assignment.groupId, userId: assignment.userId,
    requestedById: references.requestedById, requestedForId: references.requestedForId,
    category: rules.incident.category,
    subcategory: rules.incident.subcategory, extraFields: rules.incident.extraFields,
  });
}

export const isCompleted = (incident, rules) => rules.incident.completionStates.includes(incident.state);

export async function closeTasks({ operation, incidentNumber, client, results, now = () => new Date(), onProgress = async () => {} }) {
  const comment = render(operation.closeComment, { incident_number: incidentNumber || '' });
  for (const number of operation.taskNumbers) {
    if (results[number]?.status === 'done') continue;
    const record = outcome => {
      results[number] = { ...outcome, at: now().toISOString() };
      return onProgress();
    };
    if (!TASK_NUMBER.test(number)) {
      await record({ status: 'failed', message: 'Task number is not a valid identifier.' });
      continue;
    }
    try {
      const task = await client.findTaskByNumber(number);
      if (task.active === 'false') {
        await record({ status: 'skipped', message: 'Task is already closed.' });
        continue;
      }
      await client.closeTask({ table: task.table, sysId: task.sysId, state: operation.closeState, comment });
      await record({ status: 'done', message: comment });
    } catch (error) {
      await record({ status: 'failed', message: error.expose ? error.message : 'ServiceNow action failed. Check the server logs.' });
    }
  }
  return results;
}
