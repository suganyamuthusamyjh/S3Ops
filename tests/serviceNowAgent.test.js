import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import test from 'node:test';
import { approvalsValid, buildOperations, closeTasks, createIncident, expectedPhrase, isCompleted, validateAgentRules } from '../server/lib/serviceNowAgent.js';

const markdown = readFileSync(new URL('../server/context/SELF_SERVICE_SERVICENOW_AGENT_RULES.md', import.meta.url), 'utf8');
const shipped = () => JSON.parse(markdown.match(/```json\s*([\s\S]*?)```/)[1]);

const task = number => ({ number, request: 'REQ1', parent: 'RITM1', employee_number: 'E1', requested_for: 'A B' });
const access = { user_name: 'E1', full_name: 'A B', access: 'App Admin', user_id: 'ab1' };
const decision = {
  datasets: {
    notFound: { rows: [task('SCTASK1')] },
    inactive: { rows: [{ ...task('SCTASK2'), ...access }] },
    active: { rows: [{ ...task('SCTASK3'), ...access }, { ...task('SCTASK3'), ...access }] },
  },
};

test('the shipped rules file is valid', () => {
  assert.equal(validateAgentRules(shipped()).version, 2);
});

test('unknown placeholders are rejected', () => {
  const rules = shipped();
  rules.notFound.entryLine = '{{nope}}';
  assert.throws(() => validateAgentRules(rules), /unknown placeholder/);
});

test('one operation per case with de-duplicated tasks', () => {
  const operations = buildOperations(decision, validateAgentRules(shipped()));
  assert.deepEqual(operations.map(operation => operation.kind), ['notFound', 'found']);
  assert.deepEqual(operations[1].taskNumbers, ['SCTASK2', 'SCTASK3']);
  assert.match(operations[1].incident.description, /SCTASK2/);
});

test('approvals need the review flag and the exact phrase', () => {
  const phrase = expectedPhrase('close-tasks', { taskNumbers: ['A', 'B'] });
  assert.equal(phrase, 'CLOSE 2 TASKS');
  assert.equal(approvalsValid({ reviewed: true, phrase }, phrase), true);
  assert.equal(approvalsValid({ reviewed: false, phrase }, phrase), false);
  assert.equal(approvalsValid({ reviewed: true, phrase: 'close' }, phrase), false);
});

test('long descriptions are truncated with the full text in work notes', async () => {
  const rules = validateAgentRules(shipped());
  rules.incident.descriptionLimit = 200;
  const operation = { incident: { shortDescription: 's', description: 'x'.repeat(500) } };
  let payload;
  const client = {
    resolveAssignment: async () => ({ groupId: 'g', userId: 'u' }),
    resolveIncidentReferences: async values => {
      assert.deepEqual(values, { requestedBy: 'svcSNOWUSAutomation', requestedFor: 'sethian' });
      return { requestedById: 'requester', requestedForId: 'requested' };
    },
    createIncident: async args => { payload = args; return { number: 'INC1' }; },
  };
  await createIncident({ operation, client, rules });
  assert.equal(payload.description.length <= 200, true);
  assert.equal(payload.workNotes.length, 500);
  assert.equal(payload.groupId, 'g');
  assert.equal(payload.requestedById, 'requester');
  assert.equal(payload.requestedForId, 'requested');
  assert.equal(payload.category, 'Authentication Access');
  assert.equal(payload.subcategory, 'Business Application');
});

test('completion follows the configured states', () => {
  const rules = validateAgentRules(shipped());
  assert.equal(isCompleted({ state: rules.incident.completionStates[0] }, rules), true);
  assert.equal(isCompleted({ state: '1' }, rules), false);
});

test('closing skips finished tasks, records failures and is repeatable', async () => {
  const closed = [];
  const client = {
    findTaskByNumber: async number => {
      if (number === 'T3') throw new Error('boom');
      return { sysId: number, table: 'sc_task', active: number === 'T2' ? 'false' : 'true' };
    },
    closeTask: async args => { closed.push(args.sysId); },
  };
  const operation = { taskNumbers: ['T1', 'T2', 'T3'], closeState: '3', closeComment: 'done {{incident_number}}' };
  const results = {};
  await closeTasks({ operation, incidentNumber: 'INC1', client, results });
  assert.deepEqual(closed, ['T1']);
  assert.equal(results.T2.status, 'skipped');
  assert.equal(results.T3.status, 'failed');
  await closeTasks({ operation, incidentNumber: 'INC1', client, results });
  assert.deepEqual(closed, ['T1']);
});
