import test from 'node:test';
import assert from 'node:assert/strict';
import { createServiceNowClient, validateSearchFilters } from '../server/services/servicenow.js';
import { ALL_GROUPS, ASSIGNMENT_GROUPS, REQUEST_GROUPS, REQUEST_STATE_FILTERS } from '../server/data/assignmentGroups.js';

const config = {
  baseUrl: 'https://example.service-now.com/api/now/table/incident/',
  username: 'user',
  password: 'secret',
  fields: 'number,sys_id',
  pageSize: 2,
  searchMaxRecords: 3,
  timeoutMs: 1000,
};

const json = (body, status = 200, headers = {}) => new Response(JSON.stringify(body), { status, headers: { 'Content-Type': 'application/json', ...headers } });
const filters = group => validateSearchFilters({ startDate: '2026-01-01', endDate: '2026-01-31', group, state: 'resolved' }).filters;

test('validateSearchFilters rejects bad dates, unknown groups and states', () => {
  assert.match(validateSearchFilters({ startDate: '2026-02-30', endDate: '2026-03-01', group: ASSIGNMENT_GROUPS[0] }).error, /valid start/);
  assert.match(validateSearchFilters({ startDate: '2026-03-02', endDate: '2026-03-01', group: ASSIGNMENT_GROUPS[0] }).error, /on or before/);
  assert.match(validateSearchFilters({ startDate: '2026-03-01', endDate: '2026-03-01', group: 'X^ORnumber!=1' }).error, /assignment group/);
  assert.match(validateSearchFilters({ startDate: '2026-03-01', endDate: '2026-03-01', group: ASSIGNMENT_GROUPS[0], state: 'bogus' }).error, /state/);
  assert.equal(validateSearchFilters({ startDate: '2026-03-01', endDate: '2026-03-01', group: ALL_GROUPS }).filters.groups.length, ASSIGNMENT_GROUPS.length);
});

test('searchIncidents pages with auth, filtered query and caps at the max records', async () => {
  const calls = [];
  const client = createServiceNowClient(config, async (url, options) => {
    calls.push({ url, options });
    return json({ result: [{ n: calls.length }, { n: calls.length }].slice(0, Number(url.searchParams.get('sysparm_limit'))) }, 200, { 'X-Total-Count': '7' });
  });

  const result = await client.searchIncidents(filters('LIFE-ARIC-N'));
  assert.equal(result.records.length, 3);
  assert.equal(result.total, 7);
  assert.equal(result.truncated, true);
  assert.equal(calls.length, 2);

  const { searchParams } = calls[1].url;
  assert.equal(calls[1].url.pathname, '/api/now/table/incident');
  assert.equal(searchParams.get('sysparm_offset'), '2');
  assert.equal(searchParams.get('sysparm_limit'), '1');
  assert.equal(searchParams.get('sysparm_query'), "opened_at>=javascript:gs.dateGenerate('2026-01-01','00:00:00')^opened_at<=javascript:gs.dateGenerate('2026-01-31','23:59:59')^assignment_group.name=LIFE-ARIC-N^incident_stateIN6,7^ORDERBYDESCopened_at");
  assert.match(searchParams.get('sysparm_fields'), /^number,sys_id,.*close_code/);
  for (const field of ['sys_created_on', 'resolved_at', 'closed_at', 'priority']) {
    assert.ok(searchParams.get('sysparm_fields').split(',').includes(field));
  }
  assert.equal(calls[0].options.headers.Authorization, `Basic ${Buffer.from('user:secret').toString('base64')}`);
});

test('unrestricted incident searches still request all fields', async () => {
  let url;
  const client = createServiceNowClient({ ...config, fields: '' }, async requestUrl => {
    url = requestUrl;
    return json({ result: [] });
  });
  await client.searchIncidents(filters('LIFE-ARIC-N'));
  assert.equal(url.searchParams.has('sysparm_fields'), false);
});

test('"All of the above" queries every whitelisted group', async () => {
  let query = '';
  const client = createServiceNowClient(config, async url => { query = url.searchParams.get('sysparm_query'); return json({ result: [] }); });
  const result = await client.searchIncidents(filters(ALL_GROUPS));
  assert.equal(result.truncated, false);
  assert.ok(query.includes(`assignment_group.nameIN${ASSIGNMENT_GROUPS.join(',')}`));
});

test('Incident Response retrieves all active group incidents opened today beyond the general search cap', async () => {
  const calls = [];
  const records = Array.from({ length: 5 }, (_, index) => ({ sys_id: `id${index}`, number: `INC${index}` }));
  const client = createServiceNowClient(config, async url => {
    calls.push(url);
    const offset = Number(url.searchParams.get('sysparm_offset'));
    return json({ result: records.slice(offset, offset + config.pageSize) }, 200, { 'X-Total-Count': '5' });
  });
  const result = await client.searchIncidentResponseIncidents();
  assert.deepEqual(result.records, records);
  assert.equal(result.truncated, false);
  assert.equal(calls.length, 3);
  for (const url of calls) {
    assert.equal(url.searchParams.get('sysparm_query'), "active=true^assignment_group.name=MGD-LIFE-LCS-IPCRA-USA^opened_atONToday@javascript:gs.beginningOfToday()@javascript:gs.endOfToday()^ORDERBYsys_id");
    assert.match(url.searchParams.get('sysparm_fields'), /short_description/);
    assert.equal(url.searchParams.get('sysparm_display_value'), 'all');
  }
});

test('Incident Response uses the selected opened-date range', async () => {
  let query;
  const client = createServiceNowClient(config, async url => {
    query = url.searchParams.get('sysparm_query');
    return json({ result: [] });
  });
  await client.searchIncidentResponseIncidents({ startDate: '2026-12-01', endDate: '2026-12-24' });
  assert.equal(query, "active=true^assignment_group.name=MGD-LIFE-LCS-IPCRA-USA^opened_at>=javascript:gs.dateGenerate('2026-12-01','00:00:00')^opened_at<=javascript:gs.dateGenerate('2026-12-24','23:59:59')^ORDERBYsys_id");
});

test('Incident Resolution reuses the Incident Response scope and adds ticket-specific resolution fields', async () => {
  let requestUrl;
  const client = createServiceNowClient(config, async url => {
    requestUrl = url;
    return json({ result: [{ sys_id: 'incident-1', number: 'INC1234567' }] }, 200, { 'X-Total-Count': '1' });
  });
  const result = await client.searchIncidentResponseIncidents({
    startDate: '2026-12-01',
    endDate: '2026-12-28',
    ticketId: 'inc1234567',
    includeResolutionFields: true,
  });
  assert.equal(result.records.length, 1);
  assert.equal(requestUrl.searchParams.get('sysparm_query'),
    "active=true^assignment_group.name=MGD-LIFE-LCS-IPCRA-USA^number=INC1234567^opened_at>=javascript:gs.dateGenerate('2026-12-01','00:00:00')^opened_at<=javascript:gs.dateGenerate('2026-12-28','23:59:59')^ORDERBYsys_id");
  assert.match(requestUrl.searchParams.get('sysparm_fields'), /description,priority,state,assigned_to,caller_id,cmdb_ci$/);
});

test('Incident Response probes for exhaustion without total counts, including empty results', async () => {
  const offsets = [];
  const client = createServiceNowClient(config, async url => {
    const offset = Number(url.searchParams.get('sysparm_offset'));
    offsets.push(offset);
    return json({ result: offset < 4 ? [{ sys_id: `id${offset}` }, { sys_id: `id${offset + 1}` }] : [] });
  });
  assert.equal((await client.searchIncidentResponseIncidents()).total, 4);
  assert.deepEqual(offsets, [0, 2, 4]);
  const empty = createServiceNowClient(config, async () => json({ result: [] }));
  assert.equal((await empty.searchIncidentResponseIncidents()).total, 0);
});

test('Incident Response rejects truncated, changing, or non-progressing retrieval and upstream failures', async () => {
  const cases = [
    () => json({ result: [{ sys_id: 'a' }] }, 200, { 'X-Total-Count': '5' }),
    () => json({ result: [{ sys_id: 'a' }, { sys_id: 'b' }] }),
    () => json({ result: [{ number: 'INC1' }] }),
    () => json({ error: 'denied' }, 403),
  ];
  for (const fetchImpl of cases) {
    const client = createServiceNowClient(config, fetchImpl);
    await assert.rejects(client.searchIncidentResponseIncidents(), { status: 502 });
  }
  let page = 0;
  const changed = createServiceNowClient(config, async () => {
    page++;
    return json({ result: [{ sys_id: `${page}a` }, { sys_id: `${page}b` }] }, 200, { 'X-Total-Count': String(page === 1 ? 5 : 6) });
  });
  await assert.rejects(changed.searchIncidentResponseIncidents(), { status: 409 });
});

test('live ServiceNow toggle blocks and restores live API calls', async () => {
  let calls = 0;
  const client = createServiceNowClient(config, async url => {
    calls++;
    return json({ result: [] });
  });
  assert.deepEqual(client.setLiveEnabled(false), { liveEnabled: false });
  assert.equal((await client.checkConnection()).liveEnabled, false);
  await assert.rejects(client.searchIncidentResponseIncidents(), { status: 409 });
  assert.equal(calls, 0);
  client.setLiveEnabled(true);
  assert.equal((await client.searchIncidentResponseIncidents()).total, 0);
  assert.ok(calls > 0);
});

test('forced ServiceNow status check bypasses the cached connection result', async () => {
  let calls = 0;
  const client = createServiceNowClient(config, async () => {
    calls++;
    return json({ result: [] });
  });
  await client.checkConnection();
  await client.checkConnection();
  assert.equal(calls, 1);
  await client.checkConnection({ force: true });
  assert.equal(calls, 2);
});

test('maps rejected credentials to a safe error', async () => {
  const client = createServiceNowClient(config, async () => json({ error: 'nope' }, 401));
  await assert.rejects(client.searchIncidents(filters('LIFE-ARIC-N')), error => {
    assert.equal(error.status, 502);
    assert.match(error.message, /rejected the configured credentials/);
    assert.doesNotMatch(error.message, /secret|user/);
    return true;
  });
});

test('reports an unconfigured client without calling ServiceNow', async () => {
  let called = false;
  const client = createServiceNowClient({ ...config, password: '' }, async () => { called = true; });
  assert.equal((await client.checkConnection()).configured, false);
  await assert.rejects(client.searchIncidents(filters('LIFE-ARIC-N')), { status: 503 });
  assert.equal(called, false);
});

test('incident creation sends requested-by, requested-for and classification fields', async () => {
  const calls = [];
  const client = createServiceNowClient({
    ...config, taskUrl: 'https://example.service-now.com/api/now/table/task',
  }, async (url, options) => {
    calls.push({ url, options });
    if (options.method === 'POST') return json({ result: { number: 'INC1', sys_id: 'incident1' } });
    const query = url.searchParams.get('sysparm_query');
    const records = [{ sys_id: query.includes('svcSNOWUSAutomation') ? 'requester1' : 'requested1', user_name: query.split('=')[1] }];
    return json({ result: records });
  });

  const references = await client.resolveIncidentReferences({
    requestedBy: 'svcSNOWUSAutomation', requestedFor: 'sethian',
  });
  assert.deepEqual(references, { requestedById: 'requester1', requestedForId: 'requested1' });
  await client.createIncident({
    shortDescription: 'Short', description: 'Description', workNotes: '', groupId: 'group1', userId: 'user1',
    requestedById: references.requestedById, requestedForId: references.requestedForId,
    category: 'Authentication Access',
    subcategory: 'Business Application',
  });
  const body = JSON.parse(calls.find(call => call.options.method === 'POST').options.body);
  assert.equal(body.caller_id, 'requester1');
  assert.equal(body.u_requested_for, 'requested1');
  assert.equal(body.assignment_group, 'group1');
  assert.equal(body.assigned_to, 'user1');
  assert.equal(body.category, 'Authentication Access');
  assert.equal(body.subcategory, 'Business Application');
  assert.equal('cmdb_ci' in body, false);
  assert.equal(body.short_description, 'Short');
  assert.equal(body.description, 'Description');
});

test('searchTasks matches application descriptions and includes nonmatching sibling tasks without duplicates', async () => {
  const calls = [];
  const task = (id, parent, description) => ({ sys_id: id, number: `TASK${id}`, parent, short_description: description, opened_at: '2026-01-05 10:00:00' });
  const first = task('a', 'ritm1', '1099PRO access');
  const second = { ...task('b', 'inc1', 'Investigate failure'), 'parent.short_description': '1099pro unavailable' };
  const client = createServiceNowClient({ ...config, taskUrl: 'https://example.service-now.com/api/now/table/task', taskFields: 'number,sys_id,parent,short_description', pageSize: 10, searchMaxRecords: 10 }, async url => {
    calls.push(url);
    return json({ result: url.searchParams.get('sysparm_query').includes('short_descriptionLIKE')
      ? [first, second, task('d', '', '1099PRO standalone task')]
      : [first, second, task('c', 'inc1', 'Verify fix')] });
  });
  const { filters: taskFilters } = validateSearchFilters({ startDate: '2026-01-01', endDate: '2026-01-31', group: ALL_GROUPS, state: 'open' }, { groups: REQUEST_GROUPS, states: REQUEST_STATE_FILTERS });
  const result = await client.searchTasks({ ...taskFilters, application: '1099PRO' });
  assert.equal(calls.length, 2);
  assert.equal(calls[0].pathname, '/api/now/table/task');
  assert.match(calls[0].searchParams.get('sysparm_query'), /assignment_group.nameINLIFE-CLNTSRV-IPCRA,FINMGD-REQUEST-R-USA\^active=true\^sys_class_nameINsc_task,incident_task\^short_descriptionLIKE1099PRO\^ORparent.short_descriptionLIKE1099PRO/);
  assert.match(calls[1].searchParams.get('sysparm_query'), /\^parentINritm1,inc1\^ORDERBYDESCopened_at$/);
  assert.deepEqual(result.records.map(record => record.sys_id), ['a', 'b', 'd', 'c']);
  assert.equal(result.records.find(record => record.sys_id === 'c').short_description, 'Verify fix');
  assert.equal(result.truncated, false);
});

test('searchTasks reports incomplete results and avoids related lookups when nothing matches', async () => {
  let calls = 0;
  const client = createServiceNowClient({ ...config, taskUrl: 'https://example.service-now.com/api/now/table/task' }, async () => {
    calls++;
    return json({ result: [] });
  });
  const taskFilters = { ...filters(ASSIGNMENT_GROUPS[0]), application: '1099PRO' };
  assert.equal((await client.searchTasks(taskFilters)).records.length, 0);
  assert.equal(calls, 1);
  const capped = createServiceNowClient({ ...config, taskUrl: 'https://example.service-now.com/api/now/table/task' }, async url =>
    json({ result: Array.from({ length: Number(url.searchParams.get('sysparm_limit')) }, (_, i) => ({ sys_id: `${url.searchParams.get('sysparm_offset')}-${i}` })) }, 200, { 'X-Total-Count': '20' }));
  assert.equal((await capped.searchTasks(taskFilters)).truncated, true);
});

test('ServiceNow malformed success payload fails instead of producing an empty successful retrieval', async () => {
  const client = createServiceNowClient(config, async () => json({ error: 'Unexpected payload' }));
  await assert.rejects(client.searchIncidents(filters('LIFE-ARIC-N')), /missing its record list/);
});

test('record limits detect incomplete retrieval without a total-count header, but allow an exact fit', async () => {
  for (const available of [3, 4]) {
    const client = createServiceNowClient(config, async url => {
      const offset = Number(url.searchParams.get('sysparm_offset'));
      const count = Math.max(0, Math.min(Number(url.searchParams.get('sysparm_limit')), available - offset));
      return json({ result: Array.from({ length: count }, (_, index) => ({ sys_id: String(offset + index) })) });
    });

    const result = await client.searchIncidents(filters('LIFE-ARIC-N'));
    assert.equal(result.records.length, 3);
    assert.equal(result.truncated, available > 3);
  }
});

test('expanded retrieval reads catalog fields from sc_task rather than silently relying on base task fields', async () => {
  const calls = [];
  const client = createServiceNowClient({ ...config, taskUrl: 'https://example.service-now.com/api/now/table/task' }, async url => {
    calls.push(url);
    if (url.pathname.endsWith('/sc_task')) return json({ result: [{ sys_id: 'a', 'request_item.requested_for.employee_number': ' 0001 ', 'cat_item.active': 'true' }] });
    return json({ result: [{ sys_id: 'a', number: 'TASK1', sys_class_name: 'sc_task', parent: '', short_description: '1099PRO' }] });
  });
  const result = await client.searchTasks({ ...filters(ASSIGNMENT_GROUPS[0]), application: '1099PRO' }, { expanded: true });
  assert.equal(result.records[0]['request_item.requested_for.employee_number'], ' 0001 ');
  assert.equal(calls.length, 2);
  assert.equal(calls[1].searchParams.get('sysparm_query'), 'sys_idINa');
  assert.match(calls[1].searchParams.get('sysparm_fields'), /u_requested_for.employee_number/);
  assert.match(calls[1].searchParams.get('sysparm_fields'), /u_orchestration_result1/);
});

test('active-user retrieval scopes by trimmed employee numbers, pages, and rejects query separators', async () => {
  const calls = [];
  const client = createServiceNowClient({ ...config, taskUrl: 'https://example.service-now.com/api/now/table/task' }, async url => {
    calls.push(url);
    const offset = Number(url.searchParams.get('sysparm_offset'));
    return json({ result: [{ sys_id: 'a', employee_number: '001', active: 'true' }, { sys_id: 'b', employee_number: '002', active: 'true' }, { sys_id: 'c', employee_number: '003', active: 'true' }].slice(offset, offset + Number(url.searchParams.get('sysparm_limit'))) }, 200, { 'X-Total-Count': '3' });
  });
  const result = await client.searchActiveUsers([' 001 ', '001', '002', '003', '', undefined]);
  assert.equal(result.records.length, 3);
  assert.equal(result.truncated, false);
  assert.equal(calls[0].pathname, '/api/now/table/sys_user');
  assert.equal(calls[0].searchParams.get('sysparm_query'), 'active=true^employee_numberIN001,002,003^ORDERBYsys_id');
  await assert.rejects(client.searchActiveUsers(['001^ORactive=false']), /unsupported query/);
  assert.equal((await client.searchActiveUsers([])).records.length, 0);
});

test('Incident Resolution uses Incident Response retrieval and retains CMDB/change lookups', async () => {
  const calls = [];
  const client = createServiceNowClient(config, async url => {
    calls.push(url);
    const table = url.pathname.split('/').pop();
    const result = table === 'cmdb_ci'
      ? [{ sys_id: 'ci-1', name: 'Order Service' }]
      : table === 'change_request'
        ? [{ number: 'CHG0012345', short_description: 'Order service deployment' }]
        : [{ sys_id: 'incident-1', number: 'INC1234567' }];
    return json({ result }, 200, { 'X-Total-Count': '1' });
  });
  const scope = { startDate: '2026-12-01', endDate: '2026-12-28' };
  const incidents = await client.searchIncidentResponseIncidents({ ...scope, includeResolutionFields: true });
  assert.equal(incidents.records.length, 1);
  assert.match(calls[0].searchParams.get('sysparm_query'), /^active=true\^assignment_group\.name=MGD-LIFE-LCS-IPCRA-USA\^opened_at>=/);
  assert.match(calls[0].searchParams.get('sysparm_fields'), /description,priority,state,assigned_to,caller_id,cmdb_ci$/);

  const incident = await client.findOpenIncidentForResolution({ ...scope, ticketId: 'INC1234567' });
  assert.equal(incident.number, 'INC1234567');
  assert.match(calls[1].searchParams.get('sysparm_query'), /^active=true\^assignment_group\.name=MGD-LIFE-LCS-IPCRA-USA\^number=INC1234567\^opened_at>=/);

  const ci = await client.findConfigurationItems('Order Service');
  assert.equal(calls[2].pathname, '/api/now/table/cmdb_ci');
  assert.equal(calls[2].searchParams.get('sysparm_query'), 'name=Order Service');
  assert.equal(ci.records[0].sys_id, 'ci-1');

  const changes = await client.searchRecentChanges('ci-1');
  assert.equal(calls[3].pathname, '/api/now/table/change_request');
  assert.equal(calls[3].searchParams.get('sysparm_query'), 'cmdb_ci=ci-1^ORDERBYDESCstart_date');
  assert.equal(changes.records[0].number, 'CHG0012345');
  await assert.rejects(client.searchRecentChanges('ci-1^ORnumber!=x'), /unsupported query characters/i);
});
