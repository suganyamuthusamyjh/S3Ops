import test from 'node:test';
import assert from 'node:assert/strict';
import { mkdtemp, copyFile, readFile, writeFile, rm } from 'node:fs/promises';
import os from 'node:os';
import path from 'node:path';
import { createApp } from '../server/app.js';
import { createRetrievalWorkflow, loadRetrievalRules, retrievalPeriod } from '../server/services/retrievalWorkflow.js';
import ExcelJS from 'exceljs';

const policyFile = new URL('../server/context/SELF_SERVICE_DATA_RETRIEVAL_RULES.md', import.meta.url);
const emptyResult = () => ({ records: [], total: 0, truncated: false, fetchedAt: new Date().toISOString() });
const userCsv = Buffer.from('User Name,FULL NAME,Access,User ID\n 00123 , Sample User ,Read,00123\n');

async function fixture(t, searchTasks = async () => emptyResult()) {
  const dir = await mkdtemp(path.join(os.tmpdir(), 's3ops-retrieval-'));
  t.after(() => rm(dir, { recursive: true, force: true }));
  const rulesFile = path.join(dir, 'rules.md');
  const stateFile = path.join(dir, 'state.json');
  await copyFile(policyFile, rulesFile);
  const reconciliationRulesFile = path.join(dir, 'SELF_SERVICE_RECONCILIATION_RULES.md');
  await copyFile(new URL('../server/context/SELF_SERVICE_RECONCILIATION_RULES.md', import.meta.url), reconciliationRulesFile);
  const decisionRulesFile = path.join(dir, 'SELF_SERVICE_DECISION_RULES.md');
  await copyFile(new URL('../server/context/SELF_SERVICE_DECISION_RULES.md', import.meta.url), decisionRulesFile);
  const serviceNowAgentRulesFile = path.join(dir, 'SELF_SERVICE_SERVICENOW_AGENT_RULES.md');
  await copyFile(new URL('../server/context/SELF_SERVICE_SERVICENOW_AGENT_RULES.md', import.meta.url), serviceNowAgentRulesFile);
  let date = new Date(2026, 10, 5, 9);
  const errors = [];
  const options = { serviceNow: { searchTasks, searchActiveUsers: async () => emptyResult() }, rulesFile, stateFile, serviceNowAgentRulesFile, now: () => new Date(date), logger: { error: (...args) => errors.push(args) } };
  const workflow = await createRetrievalWorkflow(options);
  return { workflow, options, rulesFile, reconciliationRulesFile, decisionRulesFile, stateFile, errors, setDate: value => { date = value; } };
}

test('manual test policy always uses November 1-15 regardless of the current date', async () => {
  const rules = await loadRetrievalRules(policyFile);
  for (const date of [new Date(2026, 0, 1), new Date(2026, 10, 30), new Date(2027, 5, 15)]) {
    const period = retrievalPeriod(date, rules);
    assert.equal(period.key, '2026-11');
    assert.equal(period.filters.startDate, '2025-06-01');
    assert.equal(period.filters.endDate, '2026-08-15');
  }
  assert.equal(rules.schedule.enabled, false);
});

test('manual retrieval persists the fixed test window and never schedules another fetch', async t => {
  const calls = [];
  const f = await fixture(t, async filters => {
    calls.push(filters);
    return { ...emptyResult(), records: [{ number: 'TASK1', parent: 'RITM1', active: 'true', short_description: '1099PRO' }] };
  });
  await f.workflow.uploadUserList(userCsv, 'users.csv');
  f.setDate(new Date(2026, 10, 5, 8, 59));
  await f.workflow.tick();
  assert.equal(calls.length, 0);
  await f.workflow.run();
  assert.equal(calls.length, 1);
  assert.deepEqual(calls[0], {
    startDate: '2025-06-01', endDate: '2026-08-15', group: 'FINMGD-REQUEST-R-USA',
    application: '1099PRO', state: 'open', groups: ['FINMGD-REQUEST-R-USA'], stateQuery: 'active=true',
  });
  const state = await f.workflow.status();
  assert.equal(state.currentRun.status, 'completed');
  assert.equal(state.latestRun.result.tasks[0].number, 'TASK1');
  assert.equal(state.agents[1].status, 'completed');
  assert.equal(state.agents[2].status, 'completed');
  assert.match(state.currentRun.rulesHash, /^[a-f0-9]{64}$/);
  assert.equal(state.scheduled, false);
  assert.equal(state.nextRunAt, null);
  await f.workflow.tick();
  const restarted = await createRetrievalWorkflow(f.options);
  await restarted.tick();
  await restarted.run();
  assert.equal(calls.length, 1);
  assert.equal((await restarted.status()).currentRun.result.total, 1);
  f.setDate(new Date(2026, 11, 4, 9));
  await restarted.uploadUserList(userCsv, 'users.csv');
  await restarted.tick();
  assert.equal(calls.length, 1);
  assert.equal((await restarted.status()).currentRun.filters.startDate, '2025-06-01');
  assert.equal((await restarted.status()).currentRun.filters.endDate, '2026-08-15');
});

test('changed retrieval rules refresh a completed period instead of reusing its task snapshot', async t => {
  const calls = [];
  const f = await fixture(t, async filters => {
    calls.push(filters);
    return emptyResult();
  });
  await f.workflow.uploadUserList(userCsv, 'users.csv');
  await f.workflow.run();
  assert.equal(calls.length, 1);

  const state = JSON.parse(await readFile(f.stateFile, 'utf8'));
  const completed = state.runs['2026-11'];
  completed.rulesHash = 'old-policy-hash';
  completed.filters = { ...completed.filters, startDate: '2026-10-01', endDate: '2026-11-05' };
  await writeFile(f.stateFile, JSON.stringify(state));

  const restarted = await createRetrievalWorkflow(f.options);
  assert.equal((await restarted.status()).retrievalRefreshRequired, true);
  await restarted.run();
  assert.equal(calls.length, 2);
  assert.equal(calls[1].startDate, '2025-06-01');
  assert.equal(calls[1].endDate, '2026-08-15');
  assert.equal((await restarted.status()).retrievalRefreshRequired, false);
});

test('concurrent manual/scheduled runs share a single retrieval; running state is observable', async t => {
  let release;
  const waiting = new Promise(resolve => { release = resolve; });
  let entered;
  const ready = new Promise(resolve => { entered = resolve; });
  let calls = 0;
  const { workflow } = await fixture(t, async () => {
    calls++;
    entered();
    await waiting;
    return emptyResult();
  });
  const first = workflow.run();
  const second = workflow.run();
  assert.equal(first, second);
  await ready;
  assert.equal((await workflow.status()).currentRun.status, 'running');
  await workflow.tick();
  release();
  await first;
  assert.equal(calls, 1);
  assert.equal((await workflow.status()).currentRun.result.total, 0);
});

test('failed retrieval blocks downstream stages and reloads Markdown on manual retry', async t => {
  let fail = true;
  let calls = 0;
  const f = await fixture(t, async () => {
    calls++;
    if (fail) throw Object.assign(new Error('ServiceNow unavailable.'), { expose: true, status: 502 });
    return emptyResult();
  });
  await assert.rejects(f.workflow.run(), /ServiceNow unavailable/);
  const failed = await f.workflow.status();
  assert.equal(failed.currentRun.status, 'failed');
  assert.equal(failed.agents[1].status, 'blocked');
  await f.workflow.tick();
  assert.equal(calls, 1);
  const original = await readFile(f.rulesFile, 'utf8');
  await writeFile(f.rulesFile, original.replace('"application": "1099PRO"', '"application": "OTHER"'));
  await assert.rejects(f.workflow.run(), /Unsupported Data Retrieval policy/);
  assert.equal(calls, 1);
  await writeFile(f.rulesFile, `${original}\nPolicy verified for retry.\n`);
  fail = false;
  f.setDate(new Date(2026, 10, 5, 9, 15));
  await f.workflow.run();
  const retried = await f.workflow.status();
  assert.equal(retried.currentRun.status, 'awaiting-input');
  assert.notEqual(retried.currentRun.rulesHash, failed.currentRun.rulesHash);
  assert.equal(calls, 2);
  assert.ok(f.errors.length);
});

test('truncated tasks persist as failed partial data and cannot enable reconciliation', async t => {
  const f = await fixture(t, async () => ({ ...emptyResult(), records: [{ number: 'TASK1' }], truncated: true }));
  await assert.rejects(f.workflow.run(), /incomplete/);
  const state = await f.workflow.status();
  assert.equal(state.currentRun.status, 'failed');
  assert.equal(state.currentRun.result.tasks.length, 1);
  assert.equal(state.agents[1].status, 'blocked');
  const persisted = JSON.parse(await readFile(f.stateFile, 'utf8'));
  assert.equal(persisted.runs['2026-11'].status, 'failed');
});

test('restart marks interrupted runs failed and rejects corrupt persistent state', async t => {
  const f = await fixture(t);
  await writeFile(f.stateFile, JSON.stringify({ runs: { '2026-11': {
    period: '2026-11', status: 'running', startedAt: new Date().toISOString(),
  } } }));
  const restarted = await createRetrievalWorkflow(f.options);
  const status = await restarted.status();
  assert.equal(status.currentRun.status, 'failed');
  assert.match(status.currentRun.error, /interrupted/);
  await writeFile(f.stateFile, 'invalid');
  await assert.rejects(createRetrievalWorkflow(f.options), /Cannot load Data Retrieval run state/);
  await writeFile(f.rulesFile, '# No JSON policy');
  await assert.rejects(loadRetrievalRules(f.rulesFile), /valid JSON/);
});

test('workflow endpoints accept CSV only in retrieval, enforce order and export the three cleaned inputs', async t => {
  let filters;
  const f = await fixture(t, async selected => { filters = selected; return emptyResult(); });
  const server = createApp({ serviceNow: {}, retrievalWorkflow: f.workflow }).listen(0, '127.0.0.1');
  await new Promise(resolve => server.once('listening', resolve));
  t.after(() => new Promise(resolve => { server.close(resolve); server.closeAllConnections(); }));
  const base = `http://127.0.0.1:${server.address().port}/api/self-service`;
  const initial = await (await fetch(`${base}/workflow`)).json();
  assert.equal(initial.currentRun, null);
  assert.equal(initial.agents.length, 4);
  const response = await fetch(`${base}/retrieval/run`, {
    method: 'POST', headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ group: 'OTHER', application: 'OTHER', state: 'all' }),
  });
  assert.equal(response.status, 200);
  assert.equal(filters.group, 'FINMGD-REQUEST-R-USA');
  assert.equal(filters.state, 'open');
  assert.equal((await response.json()).currentRun.status, 'awaiting-input');
  assert.equal((await fetch(`${base}/reconciliation/run`, { method: 'POST' })).status, 409);
  assert.equal((await fetch(`${base}/decision/run`, { method: 'POST' })).status, 409);
  assert.equal((await fetch(`${base}/decision/export/found`)).status, 409);
  const uploaded = await fetch(`${base}/user-list`, {
    method: 'POST', headers: { 'X-File-Name': 'users.csv' },
    body: Buffer.from('sep=;\r\nUser_Name;FULL\u00a0NAME;ACCESS;UserID;\r\n 00123 ; Sample User ;Read;00123;\r\n'),
  });
  assert.equal(uploaded.status, 200);
  const state = await uploaded.json();
  assert.equal(state.currentRun.status, 'completed');
  assert.equal(state.currentRun.reconciliation.status, 'completed');
  assert.equal(state.currentRun.reconciliation.datasets.userList.rows[0].user_name, '00123');
  for (const [dataset, columns] of [['activeUsers', 5], ['userList', 4], ['tasks', 34]]) {
    const exported = await fetch(`${base}/reconciliation/export/${dataset}`);
    assert.equal(exported.status, 200);
    assert.match(exported.headers.get('content-disposition'), /\.xlsx/);
    const workbook = new ExcelJS.Workbook();
    await workbook.xlsx.load(Buffer.from(await exported.arrayBuffer()));
    assert.equal(workbook.worksheets.length, 1);
    assert.equal(workbook.worksheets[0].getRow(1).cellCount, columns);
    if (dataset === 'userList') assert.equal(workbook.worksheets[0].getCell('A2').value, '00123');
  }
  assert.equal((await fetch(`${base}/reconciliation/export/unknown`)).status, 400);
  assert.equal((await fetch(`${base}/decision/run`, { method: 'POST' })).status, 200);
  for (const [key, count] of [['notFound', 1], ['found', 2]]) {
    const exported = await fetch(`${base}/decision/export/${key}`);
    assert.equal(exported.status, 200);
    const workbook = new ExcelJS.Workbook();
    await workbook.xlsx.load(Buffer.from(await exported.arrayBuffer()));
    assert.equal(workbook.worksheets.length, count);
    assert.ok(workbook.worksheets.every(sheet => sheet.actualRowCount === 1 && sheet.getRow(1).cellCount > 0));
  }
  assert.equal((await fetch(`${base}/servicenow/run`, { method: 'POST' })).status, 404);
});

test('CSV replacement refreshes active users, automatically cleans and preserves raw snapshots', async t => {
  let fetches = 0;
  const f = await fixture(t, async () => {
    fetches++;
    return { ...emptyResult(), records: [{ number: 'TASK1', u_requested_for: 'user1', 'u_requested_for.employee_number': ' 00123 ' }] };
  });
  const identifiers = [];
  f.options.serviceNow.searchActiveUsers = async ids => {
    identifiers.push(ids);
    return { ...emptyResult(), records: [{ sys_id: 'user1', employee_number: ' 00123 ', user_name: 'jdoe', name: 'Jane Doe', active: 'true' }] };
  };
  await f.workflow.run();
  assert.equal((await f.workflow.status()).currentRun.status, 'awaiting-input');
  await f.workflow.tick();
  assert.equal(fetches, 1);
  await f.workflow.uploadUserList(userCsv, 'users.csv');
  let state = await f.workflow.status();
  assert.deepEqual(identifiers[0], [' 00123 ', ' 00123 ']);
  assert.equal(state.currentRun.result.tasks[0].employee_number, ' 00123 ');
  assert.equal(state.currentRun.reconciliation.datasets.tasks.rows[0].employee_number, '00123');
  assert.equal(state.currentRun.userList[0].user_name, ' 00123 ');
  assert.equal(state.currentRun.reconciliation.changedIdentifiers, 3);
  const firstHash = state.currentRun.reconciliation.rulesHash;
  await writeFile(f.reconciliationRulesFile, `${await readFile(f.reconciliationRulesFile, 'utf8')}\nReviewed.\n`);
  const next = Buffer.from('User Name,FULL NAME,Access,User ID\n 00456 ,Another,Read,456\n');
  await f.workflow.uploadUserList(next, 'replacement.csv');
  state = await f.workflow.status();
  assert.equal(fetches, 1);
  assert.equal(identifiers.length, 2);
  assert.equal(state.currentRun.reconciliation.datasets.userList.rows[0].user_name, '00456');
  assert.notEqual(state.currentRun.reconciliation.rulesHash, firstHash);
  const restarted = await createRetrievalWorkflow(f.options);
  await restarted.tick();
  assert.equal(fetches, 1);
  assert.equal((await restarted.status()).currentRun.reconciliation.status, 'completed');
});

test('active-user truncation and invalid cleaning rules fail the correct stage and block exports', async t => {
  const f = await fixture(t);
  await f.workflow.run();
  f.options.serviceNow.searchActiveUsers = async () => ({ ...emptyResult(), truncated: true });
  await assert.rejects(f.workflow.uploadUserList(userCsv, 'users.csv'), /active-user list is incomplete/);
  assert.equal((await f.workflow.status()).agents[1].status, 'blocked');
  await assert.rejects(f.workflow.exportDataset('tasks'), { status: 409 });
  f.options.serviceNow.searchActiveUsers = async () => emptyResult();
  await writeFile(f.reconciliationRulesFile, '# Missing policy');
  await assert.rejects(f.workflow.run(), /valid JSON policy/);
  let state = await f.workflow.status();
  assert.equal(state.currentRun.status, 'completed');
  assert.equal(state.currentRun.reconciliation.status, 'failed');
  await assert.rejects(f.workflow.exportDataset('userList'), { status: 409 });
  await copyFile(new URL('../server/context/SELF_SERVICE_RECONCILIATION_RULES.md', import.meta.url), f.reconciliationRulesFile);
  await f.workflow.reconcile();
  state = await f.workflow.status();
  assert.equal(state.currentRun.reconciliation.status, 'completed');
  assert.equal(state.agents[2].status, 'completed');
});

test('superseded CSV snapshots cannot be exported or reconciled after a restart', async t => {
  const f = await fixture(t);
  await f.workflow.run();
  await f.workflow.uploadUserList(userCsv, 'users.csv');
  const persisted = JSON.parse(await readFile(f.stateFile, 'utf8'));
  persisted.uploads['2026-11'].hash = 'replacement-upload-not-yet-processed';
  await writeFile(f.stateFile, JSON.stringify(persisted));
  const restarted = await createRetrievalWorkflow(f.options);
  await assert.rejects(restarted.exportDataset('userList'), { status: 409 });
  await assert.rejects(restarted.reconcile(), { status: 409 });
  await assert.rejects(restarted.decide(), { status: 409 });
  await assert.rejects(restarted.exportDecision('found'), { status: 409 });
  await restarted.run();
  assert.equal((await restarted.status()).currentRun.reconciliation.status, 'completed');
});

test('Decision Agent exports precisely one case-1 sheet and two found-user sheets with current user values', async t => {
  const f = await fixture(t, async () => ({
    ...emptyResult(),
    records: ['00001', '00002', '00003'].map((employee, index) => ({
      number: `TASK${index + 1}`, request: `REQ${index + 1}`, u_requested_for: 'user',
      'u_requested_for.employee_number': employee,
    })),
  }));
  f.options.serviceNow.searchActiveUsers = async () => ({
    ...emptyResult(), records: [{ sys_id: 'user3', employee_number: '00003', name: 'Active User', active: 'true' }],
  });
  await f.workflow.run();
  await f.workflow.uploadUserList(Buffer.from('User Name,FULL NAME,Access,User ID\n00002,Inactive User,Read,00008\n00003,=1+1,Write,00009\n00003,=1+1,Admin,00010\n'), 'users.csv');
  const state = await f.workflow.status();
  assert.deepEqual(state.currentRun.decision.summary, { tasks: 3, notFound: 1, inactive: 1, active: 1, review: 0 });
  assert.equal(state.agents[2].status, 'completed');
  assert.equal(state.agents[3].status, 'ready');
  const server = createApp({ serviceNow: {}, retrievalWorkflow: f.workflow }).listen(0, '127.0.0.1');
  await new Promise(resolve => server.once('listening', resolve));
  t.after(() => new Promise(resolve => { server.close(resolve); server.closeAllConnections(); }));
  const base = `http://127.0.0.1:${server.address().port}/api/self-service/decision`;
  for (const [key, names] of [['notFound', ['Not Found in Access List']], ['found', ['Inactive Users', 'Active Users Access Removal']]]) {
    const response = await fetch(`${base}/export/${key}`);
    assert.equal(response.status, 200);
    const workbook = new ExcelJS.Workbook();
    await workbook.xlsx.load(Buffer.from(await response.arrayBuffer()));
    assert.deepEqual(workbook.worksheets.map(sheet => sheet.name), names);
    if (key === 'notFound') {
      assert.equal(workbook.worksheets[0].actualRowCount, 2);
      assert.deepEqual(workbook.worksheets[0].getRow(1).values.slice(1), ['Employee number', 'Requested for']);
      assert.deepEqual(workbook.worksheets[0].getRow(2).values.slice(1), ['00001', 'user']);
    } else {
      assert.equal(workbook.worksheets[0].actualRowCount, 2);
      assert.equal(workbook.worksheets[1].actualRowCount, 3);
      const sheet = workbook.worksheets[1];
      assert.deepEqual(sheet.getRow(1).values.slice(1, 5), ['User Name', 'Full Name', 'Access', 'User ID']);
      assert.deepEqual(sheet.getRow(2).values.slice(1, 5), ['00003', '=1+1', 'Write', '00009']);
      assert.deepEqual(sheet.getRow(3).values.slice(1, 5), ['00003', '=1+1', 'Admin', '00010']);
      assert.equal(sheet.getCell('B2').type, ExcelJS.ValueType.String);
      assert.deepEqual(sheet.model.merges, ['A2:A3', 'E2:E3', 'F2:F3']);
    }
  }
  assert.equal((await fetch(`${base}/export/unknown`)).status, 400);
  const restarted = await createRetrievalWorkflow(f.options);
  assert.deepEqual((await restarted.status()).currentRun.decision.summary, state.currentRun.decision.summary);
  await f.workflow.uploadUserList(Buffer.from('User Name,FULL NAME,Access,User ID\n00001,Another,Read,00010\n'), 'replacement.csv');
  assert.equal((await f.workflow.status()).currentRun.decision.summary.notFound, 2);
});

test('Decision policy errors fail only Decision and retries re-read rules; re-cleaning invalidates old decisions', async t => {
  const f = await fixture(t);
  await f.workflow.run();
  const original = await readFile(f.decisionRulesFile, 'utf8');
  await writeFile(f.decisionRulesFile, original.replace('"serviceNowWrites": false', '"serviceNowWrites": true'));
  await assert.rejects(f.workflow.uploadUserList(userCsv, 'users.csv'), /Unsupported Decision policy/);
  let state = await f.workflow.status();
  assert.equal(state.currentRun.status, 'completed');
  assert.equal(state.currentRun.reconciliation.status, 'completed');
  assert.equal(state.currentRun.decision.status, 'failed');
  await assert.rejects(f.workflow.exportDecision('found'), { status: 409 });
  await writeFile(f.decisionRulesFile, original);
  await f.workflow.decide();
  state = await f.workflow.status();
  const oldHash = state.currentRun.decision.rulesHash;
  await writeFile(f.decisionRulesFile, `${original}\nRules reviewed.\n`);
  await f.workflow.decide();
  assert.notEqual((await f.workflow.status()).currentRun.decision.rulesHash, oldHash);
  await writeFile(f.reconciliationRulesFile, '# Missing policy');
  await assert.rejects(f.workflow.reconcile(), /valid JSON/);
  assert.equal((await f.workflow.status()).currentRun.decision, null);
  await assert.rejects(f.workflow.exportDecision('notFound'), { status: 409 });
});

test('interrupted Decision Agent fails on restart without losing completed inputs and can retry', async t => {
  const f = await fixture(t);
  await f.workflow.run();
  await f.workflow.uploadUserList(userCsv, 'users.csv');
  const persisted = JSON.parse(await readFile(f.stateFile, 'utf8'));
  persisted.runs['2026-11'].decision.status = 'running';
  await writeFile(f.stateFile, JSON.stringify(persisted));
  const restarted = await createRetrievalWorkflow(f.options);
  const state = await restarted.status();
  assert.equal(state.currentRun.status, 'completed');
  assert.equal(state.currentRun.reconciliation.status, 'completed');
  assert.equal(state.currentRun.decision.status, 'failed');
  assert.match(state.currentRun.decision.error, /interrupted/);
  await assert.rejects(restarted.exportDecision('found'), { status: 409 });
  await restarted.decide();
  assert.equal((await restarted.status()).currentRun.decision.status, 'completed');
});

test('ServiceNow automation closes Case 1 and waits for one Found-users incident before closing its tasks', async t => {
  const closed = [];
  let incidentState = '1';
  const f = await fixture(t, async () => ({
    ...emptyResult(),
    records: ['00001', '00002', '00003'].map((employee, index) => ({
      number: `TASK${index + 1}`, request: `REQ${index + 1}`, u_requested_for: `User ${index + 1}`,
      'u_requested_for.employee_number': employee,
    })),
  }));
  f.options.serviceNow.searchActiveUsers = async () => ({
    ...emptyResult(), records: [{ sys_id: 'active3', employee_number: '00003', active: 'true' }],
  });
  f.options.serviceNow.resolveAssignment = async () => ({ groupId: 'group1', userId: 'user1' });
  f.options.serviceNow.resolveIncidentReferences = async () => ({
    requestedById: 'requester1', requestedForId: 'requested1',
  });
  f.options.serviceNow.createIncident = async () => ({ number: 'INC0001', sysId: 'incident1' });
  f.options.serviceNow.getIncidentState = async () => ({ state: incidentState, stateLabel: incidentState === '6' ? 'Resolved' : 'New' });
  f.options.serviceNow.findTaskByNumber = async number => ({ sysId: number, table: 'sc_task', active: 'true' });
  f.options.serviceNow.closeTask = async ({ sysId }) => { closed.push(sysId); };

  await f.workflow.run();
  await f.workflow.uploadUserList(Buffer.from('User Name,FULL NAME,Access,User ID\n00002,Inactive User,Read,00002\n00003,Active User,Write,00003\n'), 'users.csv');
  await f.workflow.automateServiceNow();
  let state = await f.workflow.status();
  assert.equal(state.serviceNowAgent.operations.find(operation => operation.kind === 'notFound').status, 'closed');
  assert.deepEqual(closed, ['TASK1']);
  await assert.rejects(f.workflow.createServiceNowIncident('notFound'), /closed automatically/);

  await f.workflow.createServiceNowIncident('found');
  await f.workflow.automateServiceNow();
  state = await f.workflow.status();
  assert.equal(state.serviceNowAgent.operations.find(operation => operation.kind === 'found').incident.number, 'INC0001');
  assert.deepEqual(closed, ['TASK1']);

  incidentState = '6';
  await f.workflow.automateServiceNow();
  state = await f.workflow.status();
  const found = state.serviceNowAgent.operations.find(operation => operation.kind === 'found');
  assert.equal(found.status, 'closed');
  assert.deepEqual(closed, ['TASK1', 'TASK2', 'TASK3']);
  assert.ok(Object.values(found.closeResults).every(result => result.status === 'done'));
});
