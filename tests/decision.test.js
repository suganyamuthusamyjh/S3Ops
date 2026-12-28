import test from 'node:test';
import assert from 'node:assert/strict';
import { runDecision } from '../server/lib/decision.js';

const rules = { notFoundComment: 'User not found in the access list.' };
const inputs = (tasks, userList, activeUsers = []) => ({ tasks: { rows: tasks }, userList: { rows: userList }, activeUsers: { rows: activeUsers } });
const user = (user_name, access = '1099PRO Read') => ({ user_name, full_name: 'Sample User', access, user_id: '00009' });

test('decisions classify each task by access membership then active status, preserving text keys and all required user fields', () => {
  const raw = inputs(
    [{ number: 'TASK1', employee_number: '00001', request: 'REQ1' }, { number: 'TASK2', employee_number: '00002' }, { number: 'TASK3', employee_number: ' Ab03 ' }, { number: 'TASK4', employee_number: '123' }],
    [user('00002'), user('ab03'), user('00123')],
    [{ employee_number: 'AB03', active: 'true' }],
  );
  const original = structuredClone(raw);
  const result = runDecision(raw, rules);
  assert.deepEqual(result.summary, { tasks: 4, notFound: 2, inactive: 1, active: 1, review: 0 });
  assert.equal(result.datasets.notFound.rows[0].number, 'TASK1');
  assert.equal(result.datasets.notFound.rows[0].request, 'REQ1');
  assert.equal(result.datasets.notFound.rows[0].closure_comment, 'User not found in the access list.');
  assert.equal(result.datasets.notFound.rows[0].access_removal_required, 'No');
  assert.equal(result.datasets.inactive.rows[0].organization_status, 'Inferred inactive');
  assert.match(result.datasets.inactive.rows[0].status_basis, /not HR-confirmed/);
  const active = result.datasets.active.rows[0];
  assert.equal(active.user_name, 'ab03');
  assert.equal(active.employee_number, ' Ab03 ');
  assert.equal(active.full_name, 'Sample User');
  assert.equal(active.user_id, '00009');
  assert.equal(active.access, '1099PRO Read');
  assert.deepEqual(result.datasets.active.columns.slice(0, 4).map(column => column.label), ['User Name', 'Full Name', 'Access', 'User ID']);
  assert.deepEqual(raw, original);
});

test('decisions preserve multiple access entries, duplicates and task links without selecting an arbitrary entitlement', () => {
  const result = runDecision(inputs(
    [{ number: 'TASK1', employee_number: '01' }, { number: 'TASK2', employee_number: '01' }],
    [user('01', 'Read'), user('01', 'Write'), user('01', 'Write'), user('unrelated', 'Admin')],
    [{ employee_number: '01', active: true }],
  ), rules);
  assert.equal(result.summary.active, 2);
  assert.deepEqual(result.datasets.active.rows.map(row => [row.number, row.access]), [
    ['TASK1', 'Read'], ['TASK1', 'Write'], ['TASK1', 'Write'],
    ['TASK2', 'Read'], ['TASK2', 'Write'], ['TASK2', 'Write'],
  ]);
  assert.ok(result.datasets.active.rows.every(row => row.review_note.includes('Confirm which listed entitlement')));
});

test('missing identifiers and unknown access targets require review, never closure or invented removals', () => {
  const result = runDecision(inputs(
    [{ number: 'TASK1', employee_number: ' ' }, { number: 'TASK2', employee_number: '02' }],
    [user('02', ''), user('02', 'Read')],
    [{ employee_number: '02', active: 'true' }],
  ), rules);
  assert.equal(result.summary.review, 2);
  assert.equal(result.datasets.review.rows.length, 3);
  assert.equal(result.datasets.notFound.rows.length, 0);
  assert.equal(result.datasets.active.rows.length, 0);
  assert.ok(result.datasets.review.rows.every(row => row.proposed_action === 'Manual review' && !row.closure_comment));
  assert.throws(() => runDecision(inputs([], [user('')]), rules), /blank User Name/);
  assert.throws(() => runDecision(inputs([], [], [{ employee_number: '01', active: 'false' }]), rules), /invalid active status/);
  assert.throws(() => runDecision({}, rules), /all three/);
});
