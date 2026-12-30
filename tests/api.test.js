import test from 'node:test';
import assert from 'node:assert/strict';
import ExcelJS from 'exceljs';
import { createApp } from '../server/app.js';
import { createIncidentResponseWorkflow } from '../server/services/incidentResponseWorkflow.js';

async function withServer(serviceNow, run, dependencies = {}) {
  const server = createApp({ serviceNow, baseUrl: 'https://example.service-now.com/api/now/table/incident', ...dependencies }).listen(0, '127.0.0.1');
  await new Promise(resolve => server.once('listening', resolve));
  try {
    await run(`http://127.0.0.1:${server.address().port}`);
  } finally {
    server.close();
  }
}

test('ServiceNow status endpoint supports a forced dashboard refresh', async () => {
  let receivedOptions;
  const serviceNow = {
    checkConnection: async options => {
      receivedOptions = options;
      return { configured: true, connected: true };
    },
    isConfigured: () => true,
  };
  await withServer(serviceNow, async base => {
    const response = await fetch(`${base}/api/servicenow/status?refresh=true`);
    assert.equal(response.headers.get('cache-control'), 'no-store');
    assert.deepEqual(await response.json(), { configured: true, connected: true });
    assert.deepEqual(receivedOptions, { force: true });
  });
});

test('Jira status and live-mode endpoints control board count retrieval', async () => {
  const calls = [];
  let liveEnabled = false;
  const jira = {
    isConfigured: () => true,
    setLiveEnabled: enabled => { liveEnabled = enabled; return { liveEnabled }; },
    checkConnection: async options => {
      calls.push(options);
      return { configured: true, connected: liveEnabled, liveEnabled, storyCount: liveEnabled ? 12 : null };
    },
  };
  await withServer({}, async base => {
    const initial = await fetch(`${base}/api/jira/status`);
    assert.equal(initial.headers.get('cache-control'), 'no-store');
    assert.deepEqual(await initial.json(), { configured: true, connected: false, liveEnabled: false, storyCount: null });
    assert.deepEqual(calls, [{ force: false }]);

    const enabled = await fetch(`${base}/api/jira/live-mode`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ liveEnabled: true }),
    });
    assert.equal((await enabled.json()).state, 'checking');
    const refreshed = await fetch(`${base}/api/jira/status?refresh=true`);
    assert.equal((await refreshed.json()).storyCount, 12);
    assert.deepEqual(calls[1], { force: true });

    const invalid = await fetch(`${base}/api/jira/live-mode`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ liveEnabled: 'yes' }),
    });
    assert.equal(invalid.status, 400);
  }, { jira });
});

test('Incident Response status never starts retrieval; POST starts once and exposes failure details', async () => {
  let release;
  let calls = 0;
  let receivedFilters;
  const pending = new Promise(resolve => { release = resolve; });
  const serviceNow = {
    searchIncidentResponseIncidents: async filters => { calls++; receivedFilters = filters; return pending; },
  };
  const incidentResponseWorkflow = createIncidentResponseWorkflow({ serviceNow });
  await withServer(serviceNow, async base => {
    const url = `${base}/api/incident-response`;
    const initial = await fetch(`${url}/workflow`);
    assert.equal(initial.headers.get('cache-control'), 'no-store');
    assert.equal((await initial.json()).run, null);
    assert.equal(calls, 0);

    const first = await fetch(`${url}/run`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ startDate: '2026-12-01', endDate: '2026-12-24' }),
    });
    assert.equal(first.status, 202);
    const started = await first.json();
    assert.equal(started.run.status, 'running');
    assert.match(started.inputs.logsPath, /[\\/]LCS[\\/]Logs$/);
    assert.equal(started.inputs.priorityIncident, 'INC08841255');
    assert.deepEqual(receivedFilters, { startDate: '2026-12-01', endDate: '2026-12-24' });
    const duplicate = await (await fetch(`${url}/run`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ startDate: '2026-12-01', endDate: '2026-12-24' }),
    })).json();
    assert.equal(duplicate.run.id, started.run.id);
    assert.equal(calls, 1);
    release({ records: [
      { number: 'INC1234568', sys_id: 'b', short_description: 'Unrelated application' },
      { number: 'INC08841255', sys_id: 'a', short_description: 'COMM failure, no job field' },
    ], total: 2 });
    let completed;
    for (let attempt = 0; attempt < 100; attempt++) {
      completed = await (await fetch(`${url}/workflow`)).json();
      if (completed.run.status !== 'running') break;
      await new Promise(resolve => setTimeout(resolve, 5));
    }
    assert.equal(completed.run.status, 'completed-with-errors');
    assert.equal(completed.run.error, undefined);
    assert.equal(completed.run.priorityIncidentFound, true);
    assert.deepEqual(completed.run.incidents.map(row => row.number), ['INC08841255', 'INC1234568']);
    assert.match(completed.run.incidents[0].message, /Job Name/);
    assert.equal(completed.run.incidents[0].status, 'failed');
    assert.equal(completed.run.incidents[1].status, 'skipped');
    assert.equal(completed.agents.length, 7);
    assert.equal(calls, 1);
  }, { incidentResponseWorkflow });
});

test('Incident Response endpoints report unavailable workflow rather than empty success', async () => {
  await withServer({}, async base => {
    for (const [route, method] of [['workflow', 'GET'], ['run', 'POST']]) {
      const response = await fetch(`${base}/api/incident-response/${route}`, { method });
      assert.equal(response.status, 503);
      assert.match((await response.json()).error, /not configured/);
    }
  });
});

test('Incident Resolution API exposes queue, selection, event stream, status and analyst feedback', async () => {
  const calls = [];
  const ticketId = 'INC0012345';
  const incidentResolutionWorkflow = {
    assignmentGroup: 'MGD-LIFE-LCS-IPCRA-USA',
    listIncidents: async filters => { calls.push(['queue', filters]); return { incidents: [{ ticketId }], total: 1 }; },
    start: async (number, options) => { calls.push(['start', number, options]); return { ticketId: number, status: 'running' }; },
    status: number => ({ ticketId: number, status: 'running' }),
    subscribe: (number, listener) => {
      listener({ id: 1, type: 'investigation_started', ticketId: number });
      return () => {};
    },
    notifyAgentFeedback: (type, number, payload) => {
      calls.push(['feedback', type, number, payload.action]);
      return { accepted: true, ticketId: number, type };
    },
    saveKnowledge: async number => { calls.push(['save', number]); return { saved: true, ticketId: number }; },
  };
  await withServer({}, async base => {
    const options = await fetch(`${base}/api/incident-resolution/options`);
    assert.equal((await options.json()).assignmentGroup, 'MGD-LIFE-LCS-IPCRA-USA');

    const queueResponse = await fetch(`${base}/api/incident-resolution/incidents?startDate=2026-12-01&endDate=2026-12-28`);
    assert.equal(queueResponse.status, 200);
    assert.equal((await queueResponse.json()).incidents[0].ticketId, ticketId);
    assert.deepEqual(calls[0], ['queue', { startDate: '2026-12-01', endDate: '2026-12-28' }]);

    const started = await fetch(`${base}/api/incident-resolution/select`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        ticketId,
        startDate: '2026-12-01',
        endDate: '2026-12-28',
        investigationIssue: 'Diagnose the reported service outage.',
      }),
    });
    assert.equal(started.status, 202);
    assert.deepEqual(calls[1], ['start', ticketId, {
      startDate: '2026-12-01',
      endDate: '2026-12-28',
      investigationIssue: 'Diagnose the reported service outage.',
    }]);

    const status = await fetch(`${base}/api/incident-resolution/status/${ticketId}`);
    assert.equal((await status.json()).status, 'running');

    const stream = await fetch(`${base}/api/incident-resolution/events?ticketId=${ticketId}`);
    assert.match(stream.headers.get('content-type'), /text\/event-stream/);
    const reader = stream.body.getReader();
    const firstEvent = await reader.read();
    assert.match(new TextDecoder().decode(firstEvent.value), /investigation_started/);
    await reader.cancel();

    const feedback = await fetch(`${base}/api/incident-resolution/feedback`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ ticketId, type: 'resolution_feedback', action: 'skip' }),
    });
    assert.equal((await feedback.json()).accepted, true);

    const saved = await fetch(`${base}/api/incident-resolution/knowledge/save`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ ticketId }),
    });
    assert.equal((await saved.json()).saved, true);
    assert.deepEqual(calls.slice(-2), [
      ['feedback', 'resolution_feedback', ticketId, 'skip'],
      ['save', ticketId],
    ]);
  }, { incidentResolutionWorkflow });
});

test('incident lookup validates, finds, and reports missing incidents', async () => {
  const lookups = [];
  const serviceNow = {
    isConfigured: () => true,
    findIncident: async number => {
      lookups.push(number);
      return number === 'INC0001234' ? { number: 'INC0001234', sys_id: 'abc', incident_state: { value: '7', display_value: 'Closed' } } : null;
    },
  };

  await withServer(serviceNow, async base => {
    const invalid = await fetch(`${base}/api/incidents/${encodeURIComponent('INC1^ORnumber!=x')}`);
    assert.equal(invalid.status, 400);

    const found = await fetch(`${base}/api/incidents/inc0001234`);
    assert.equal(found.status, 200);
    const { incident } = await found.json();
    assert.equal(incident.number, 'INC0001234');
    assert.equal(incident.state, 'Closed');
    assert.equal(incident.url, 'https://example.service-now.com/nav_to.do?uri=incident.do?sys_id=abc');

    assert.equal((await fetch(`${base}/api/incidents/INC9999999`)).status, 404);
  });

  assert.deepEqual(lookups, ['INC0001234', 'INC9999999']);
});

const snRecord = (number, shortDescription) => ({
  number: { value: number, display_value: number },
  sys_id: { value: number.toLowerCase(), display_value: number.toLowerCase() },
  short_description: { value: shortDescription, display_value: shortDescription },
  close_notes: { value: 'Restarted the job and it ran to completion.', display_value: 'Restarted the job and it ran to completion.' },
  priority: { value: '4', display_value: '4 - Low' },
  opened_at: { value: '2026-01-10 08:00:00', display_value: '01-10-2026 03:00:00' },
  sys_created_on: { value: '2026-01-10 07:00:00', display_value: '01-10-2026 02:00:00' },
  resolved_at: { value: '2026-01-11 09:03:04', display_value: '01-11-2026 04:03:04' },
  assignment_group: { value: 'g', display_value: 'LIFE-ARIC-N' },
});

test('search validates filters, then run and export the agent workbook', async () => {
  const searches = [];
  const serviceNow = {
    isConfigured: () => true,
    searchIncidents: async filters => {
      searches.push(filters);
      return { records: [
        snRecord('INC0000001', 'Job X is in FAILED state'),
        { ...snRecord('INC0000002', 'Job Y is in FAILED state'), sys_created_on: '2026-07-02 21:00:00', resolved_at: '2026-07-06 13:00:00' },
      ], total: 2, truncated: false, fetchedAt: new Date().toISOString() };
    },
  };
  await withServer(serviceNow, async base => {
    const post = (path, body) => fetch(`${base}${path}`, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body) });

    assert.equal((await post('/api/incidents/search', { startDate: '2026-01-01', endDate: '2026-01-31', group: 'Not a group' })).status, 400);
    assert.equal((await fetch(`${base}/api/agent/export/unknown`)).status, 404);

    const search = await post('/api/incidents/search', { startDate: '2026-01-01', endDate: '2026-01-31', group: 'LIFE-ARIC-N', state: 'all' });
    assert.equal(search.status, 200);
    const dataset = await search.json();
    assert.equal(dataset.total, 2);
    assert.equal(dataset.incidents[0].ticket_id, 'INC0000001');
    assert.equal(dataset.incidents[0].priority, 'P4');

    const run = await post('/api/agent/run', { datasetId: dataset.datasetId });
    assert.equal(run.status, 200);
    const analysis = await run.json();
    assert.equal(analysis.sheets.length, 12);
    assert.equal(analysis.sheets.at(-1).name, 'MTTR');
    assert.deepEqual(analysis.sheets.at(-1).parts[0].rows.map(row => row.mttr), ['0d 0h 0m 0s', '0d 16h 0m 0s']);
    assert.deepEqual(analysis.sheets.at(-1).parts[0].rows.map(row => row.priority), ['P4', 'P4']);
    assert.deepEqual(analysis.sheets.at(-1).parts[1].rows, [
      { priority: 'P1', count: 0, average: 'N/A' }, { priority: 'P2', count: 0, average: 'N/A' },
      { priority: 'P3', count: 0, average: 'N/A' }, { priority: 'P4', count: 2, average: '0d 8h 0m 0s' },
    ]);
    assert.equal(analysis.summary.total, 2);

    const exported = await fetch(`${base}/api/agent/export/${dataset.datasetId}`);
    assert.equal(exported.status, 200);
    assert.match(exported.headers.get('content-type'), /spreadsheetml/);
    assert.match(exported.headers.get('content-disposition'), /Ticket_Intelligence_Analysis_\d{8}\.xlsx/);
    const workbook = new ExcelJS.Workbook();
    await workbook.xlsx.load(Buffer.from(await exported.arrayBuffer()));
    assert.equal(workbook.worksheets.length, 12);
    assert.equal(workbook.worksheets.at(-1).name, 'MTTR');
    assert.equal(workbook.getWorksheet('MTTR').getCell('B3').value, 'P4');
    assert.equal(workbook.getWorksheet('MTTR').getCell('E3').value, '0d 0h 0m 0s');
    assert.equal(workbook.getWorksheet('MTTR').getCell('E4').value, '0d 16h 0m 0s');
    assert.deepEqual(workbook.getWorksheet('MTTR').getRow(11).values.slice(1), ['P4', 2, '0d 8h 0m 0s']);

    assert.equal((await post('/api/agent/run', { datasetId: 'expired' })).status, 404);
  });
  assert.equal(searches.length, 1);
  assert.deepEqual(searches[0].groups, ['LIFE-ARIC-N']);
});

test('upload maps CSV columns and rejects files without descriptions', async () => {
  await withServer({ isConfigured: () => true }, async base => {
    const upload = (body, name) => fetch(`${base}/api/incidents/upload`, { method: 'POST', headers: { 'Content-Type': 'application/octet-stream', 'X-File-Name': encodeURIComponent(name) }, body });

    const ok = await upload('Number,Short description,Priority,Opened,Extra\nINC1,"Login fails, error 500",2 - High,2026-02-01 09:30:00,x\n', 'incidents.csv');
    assert.equal(ok.status, 200);
    const dataset = await ok.json();
    assert.equal(dataset.total, 1);
    assert.equal(dataset.incidents[0].short_description, 'Login fails, error 500');
    assert.equal(dataset.incidents[0].priority, 'P2');
    assert.equal(dataset.source.fieldMapping.ticket_id, 'Number');
    assert.deepEqual(dataset.source.unmappedColumns, ['Extra']);

    assert.equal((await upload('Number,Owner\nINC1,me\n', 'bad.csv')).status, 400);
    assert.equal((await upload('', 'empty.csv')).status, 400);
  });
});

test('XLSX upload MTTR uses assignment/resolution columns and exports identical values and errors', async () => {
  const assigned = 'Date and Time when Incident was assigned';
  const resolved = 'Date and Time when Incident was resolved';
  const input = new ExcelJS.Workbook();
  const worksheet = input.addWorksheet('Incidents');
  worksheet.addRow(['Number', 'Short description', 'Created', 'Opened', 'Resolved', 'Closed', assigned, resolved, 'Priority', 'Severity']);
  const generic = ['2026-01-05 08:00:00', '2026-01-05 09:00:00', '2026-01-06 10:00:00', '2026-01-07 11:00:00'];
  worksheet.addRow(['INC1', 'Synthetic valid incident', ...generic, new Date('2026-07-02T21:00:00Z'), new Date('2026-07-06T13:00:00Z'), '2', '4-low']);
  worksheet.addRow(['INC2', 'Synthetic blank resolution', ...generic, new Date('2026-07-02T21:00:00Z'), '', '2', '3-high']);
  worksheet.addRow(['INC3', 'Synthetic invalid assignment', ...generic, 'not a date', new Date('2026-07-06T13:00:00Z'), '2', '4-mod']);
  await withServer({ isConfigured: () => true }, async base => {
    const upload = await fetch(`${base}/api/incidents/upload`, {
      method: 'POST', headers: { 'Content-Type': 'application/octet-stream', 'X-File-Name': 'mttr.xlsx' },
      body: Buffer.from(await input.xlsx.writeBuffer()),
    });
    assert.equal(upload.status, 200);
    const dataset = await upload.json();
    assert.equal(dataset.total, 3);
    assert.equal(dataset.source.fieldMapping.mttr_created_at, assigned);
    assert.equal(dataset.source.fieldMapping.mttr_resolved_at, resolved);
    assert.equal(dataset.source.fieldMapping.mttr_priority, 'Severity');
    assert.deepEqual(dataset.source.unmappedColumns, []);
    assert.equal(dataset.incidents[0].opened_at, '2026-01-05T09:00:00.000Z');
    assert.equal(dataset.incidents[0].resolved_at, '2026-01-06T10:00:00.000Z');
    assert.equal(dataset.incidents[0].priority, 'P2');
    const run = await fetch(`${base}/api/agent/run`, {
      method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ datasetId: dataset.datasetId }),
    });
    assert.equal(run.status, 200);
    const analysis = await run.json();
    const sheet = analysis.sheets.at(-1);
    const expected = [
      '0d 16h 0m 0s',
      `Error: Missing Resolved Time (${resolved})`,
      `Error: Invalid Created Time (${assigned})`,
    ];
    assert.equal(sheet.name, 'MTTR');
    assert.equal(sheet.parts[0].rows[0].created_at, '2026-07-02T21:00:00.000Z');
    assert.equal(sheet.parts[0].rows[0].resolved_at, '2026-07-06T13:00:00.000Z');
    assert.deepEqual(sheet.parts[0].rows.map(row => row.mttr), expected);
    assert.deepEqual(sheet.parts[0].rows.map(row => row.priority), ['P4', 'P3', 'P4']);
    assert.deepEqual(sheet.parts[1].rows, [
      { priority: 'P1', count: 0, average: 'N/A' }, { priority: 'P2', count: 0, average: 'N/A' },
      { priority: 'P3', count: 0, average: 'N/A' }, { priority: 'P4', count: 1, average: '0d 16h 0m 0s' },
    ]);
    const exported = await fetch(`${base}/api/agent/export/${dataset.datasetId}`);
    assert.equal(exported.status, 200);
    const output = new ExcelJS.Workbook();
    await output.xlsx.load(Buffer.from(await exported.arrayBuffer()));
    assert.equal(output.worksheets.length, 12);
    const mttr = output.worksheets.at(-1);
    assert.equal(mttr.name, 'MTTR');
    assert.deepEqual(mttr.getRow(2).values.slice(1), ['Incident', 'Priority', 'Created Time', 'Resolved Time', 'MTTR']);
    assert.equal(mttr.getCell('B3').value, 'P4');
    assert.equal(mttr.getCell('C3').value, '2026-07-02T21:00:00.000Z');
    assert.equal(mttr.getCell('D3').value, '2026-07-06T13:00:00.000Z');
    for (const [index, duration] of expected.entries()) assert.equal(mttr.getCell(index + 3, 5).value, duration);
    assert.equal(mttr.getCell('A7').value, 'Average MTTR by Priority');
    assert.deepEqual(mttr.getRow(8).values.slice(1), ['Priority', 'Incident Count', 'Average MTTR']);
    assert.deepEqual(mttr.getRow(12).values.slice(1), ['P4', 1, '0d 16h 0m 0s']);
  });
});

test('CSV MTTR follows dedicated headers and does not fall back when they are absent', async () => {
  const cases = [
    [
      'Number,Short description,Created,Resolved,Date and Time when Incident was assigned,Date and Time when Incident was resolved,Severity\nINC1,Synthetic CSV,2026-01-01 08:00:00,2026-01-02 09:00:00,2026-01-05 08:00:00,2026-01-05 09:02:03,4-mod\n',
      '0d 1h 2m 3s',
    ],
    [
      'Number,Short description,Created,Resolved\nINC1,Synthetic legacy CSV,2026-01-05 08:00:00,2026-01-05 09:02:03\n',
      'Error: Missing Created Time (Date and Time when Incident was assigned); Missing Resolved Time (Date and Time when Incident was resolved)',
    ],
  ];
  await withServer({ isConfigured: () => true }, async base => {
    for (const [body, expected] of cases) {
      const upload = await fetch(`${base}/api/incidents/upload`, {
        method: 'POST', headers: { 'Content-Type': 'application/octet-stream', 'X-File-Name': 'mttr.csv' }, body,
      });
      assert.equal(upload.status, 200);
      const dataset = await upload.json();
      const run = await fetch(`${base}/api/agent/run`, {
        method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ datasetId: dataset.datasetId }),
      });
      assert.equal(run.status, 200);
      const analysis = await run.json();
      assert.equal(analysis.sheets.at(-1).parts[0].rows[0].mttr, expected);
      if (expected.startsWith('Error:')) {
        assert.equal(analysis.sheets.at(-1).parts[0].rows[0].priority, 'Error: Missing Priority (Severity)');
        assert.ok(analysis.sheets.at(-1).parts[1].rows.every(row => row.count === 0 && row.average === 'N/A'));
      } else {
        assert.equal(analysis.sheets.at(-1).parts[0].rows[0].priority, 'P4');
        assert.deepEqual(analysis.sheets.at(-1).parts[1].rows[3], { priority: 'P4', count: 1, average: '0d 1h 2m 3s' });
      }
    }
  });
});

test('task search validates groups and application and returns task grid rows', async () => {
  const searched = [];
  const serviceNow = {
    isConfigured: () => true,
    searchTasks: async filters => {
      searched.push(filters);
      return { records: [{ number: 'TASK1', parent: { value: 'inc1', display_value: 'INC1' }, opened_at: { value: '2026-01-05 10:00:00' }, state: { value: '3', display_value: 'Closed Complete' }, active: 'false', assignment_group: 'LIFE-CLNTSRV-IPCRA', short_description: 'Verify fix' }], total: 1, truncated: false, fetchedAt: '2026-01-31T00:00:00.000Z' };
    },
  };
  await withServer(serviceNow, async base => {
    const post = body => fetch(`${base}/api/tasks/search`, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body) });
    assert.equal((await post({ startDate: '2026-01-01', endDate: '2026-01-31', group: 'LIFE-ARIC-N' })).status, 400);
    const valid = { startDate: '2026-01-01', endDate: '2026-01-31', group: 'All of the above', state: 'closed' };
    assert.equal((await post(valid)).status, 400);
    assert.equal((await post({ ...valid, application: '1099PRO^ORactive=true' })).status, 400);
    const options = await (await fetch(`${base}/api/tasks/options`)).json();
    assert.deepEqual(options.applications, ['1099PRO']);
    const response = await post({ ...valid, application: '1099PRO' });
    assert.equal(response.status, 200);
    const body = await response.json();
    assert.equal(body.total, 1);
    assert.deepEqual({ number: body.tasks[0].number, state: body.tasks[0].state, group: body.tasks[0].assignment_group, parent: body.tasks[0].parent, opened: body.tasks[0].opened_at, active: body.tasks[0].active },
      { number: 'TASK1', state: 'Closed Complete', group: 'LIFE-CLNTSRV-IPCRA', parent: 'INC1', opened: '2026-01-05T10:00:00.000Z', active: false });
  });
  assert.deepEqual(searched[0].groups, ['LIFE-CLNTSRV-IPCRA', 'FINMGD-REQUEST-R-USA']);
  assert.equal(searched[0].stateQuery, 'active=false');
  assert.equal(searched[0].application, '1099PRO');
});
