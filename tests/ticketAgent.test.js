import test from 'node:test';
import assert from 'node:assert/strict';
import ExcelJS from 'exceljs';
import { fromMappedRow, fromServiceNow, MTTR_UPLOAD_COLUMNS, STANDARD_FIELDS } from '../server/lib/incidents.js';
import { autoMapColumns, buildWorkbook, parseCsv, parseIncidentFile } from '../server/lib/excel.js';
import { classifyIncident, runTicketAgent, scoreQuality, scoreResolutionNotes, scoreSlaRisk, SHEET_NAMES } from '../server/lib/ticketAgent.js';

const identity = Object.fromEntries(STANDARD_FIELDS.map(([field]) => [field, field]));
// Canonical calculation fixtures are independent of upload-specific MTTR columns.
const make = (overrides = {}) => {
  const row = { ticket_id: 'INC0000001', priority: '4 - Low', opened_at: '2026-01-05 10:00:00', ...overrides };
  return {
    ...fromMappedRow(row, identity),
    mttr_priority: { value: row.priority, label: 'Priority' },
    mttr_timestamps: {
      created: row.created_at ?? '',
      resolved: String(row.resolved_at ?? '').trim() ? row.resolved_at : row.closed_at ?? '',
    },
  };
};

test('resolution notes follow the Section 3 length bands', () => {
  assert.equal(scoreResolutionNotes(''), 0);
  assert.equal(scoreResolutionNotes('Fixed.'), 10);
  const short = scoreResolutionNotes('Restarted the service.');
  assert.ok(short >= 20 && short <= 39);
  const long = scoreResolutionNotes(`Root cause was an expired certificate on the gateway. ${'Renewed and redeployed the certificate, verified traffic. '.repeat(6)}`);
  assert.ok(long >= 80 && long <= 100);
});

test('an empty ticket is graded Poor', () => {
  const quality = scoreQuality(make());
  assert.equal(quality.d1, 0);
  assert.equal(quality.grade, 'Poor');
});

test('classification uses tier signals and human overrides', () => {
  const batch = classifyIncident(make({ short_description: 'Nightly batch job failed with abend S0C7', ci: 'LifePro-USA' }));
  assert.equal(batch.tier, 1);
  assert.equal(batch.subIntent, 'LifePro-USA - Batch/ETL Job Failure');

  const password = classifyIncident(make({ short_description: 'User forgot password for portal' }));
  assert.equal(password.tier, 0);
  assert.equal(password.label, 'Password Reset');

  const unmatched = classifyIncident(make({ short_description: 'Report shows wrong totals' }));
  assert.equal(unmatched.matched, false);

  const vendor = classifyIncident(make({ short_description: 'Job failed', resolution_notes: 'Escalated to the vendor, a third-party defect' }));
  assert.equal(vendor.tier, 5);
  assert.equal(vendor.label, 'Vendor / Third-Party Escalation');
});

test('SLA risk only flags P3/P4 tickets with urgency language', () => {
  const text = { short_description: 'Production down - customers cannot log in, urgent', priority: '3 - Moderate' };
  assert.equal(scoreSlaRisk(make(text)).level, 'HIGH');
  assert.equal(scoreSlaRisk(make({ ...text, priority: '1 - Critical' })).level, null);
});

test('runTicketAgent produces the 12 sheets and flags chronic issues', () => {
  const incidents = Array.from({ length: 10 }, (_, index) => make({
    ticket_id: `INC000010${index}`,
    short_description: 'Job NIGHTLY_LOAD in the application BILLING is in FAILED state',
    ci: 'Billing',
    resolution_notes: 'Job failed due to connectivity issue, resubmitted the job and it ran to completion.',
    opened_at: `2026-0${1 + (index % 3)}-1${index % 9} 08:00:00`,
  }));
  const analysis = runTicketAgent(incidents, { source: { label: 'test', fieldMapping: identity } });
  assert.deepEqual(analysis.sheets.map(sheet => sheet.name), SHEET_NAMES);
  assert.equal(analysis.summary.total, 10);
  const chronic = analysis.sheets.find(sheet => sheet.name === 'Chronic Issues').parts[0].rows;
  assert.equal(chronic.length, 1);
  assert.equal(chronic[0].occurrences, 10);
  assert.equal(chronic[0].candidate, 'Yes');
});

test('MTTR uses actual creation, supports offsets and Closed fallback, and preserves every row', () => {
  const incidents = [
    make({ created_at: '2026-01-05 08:00:00', resolved_at: '2026-01-06 10:03:04' }),
    make({ created_at: '2026-01-05T08:00:00-05:00', resolved_at: '2026-01-05T14:00:00+01:00' }),
    make({ created_at: '2026-01-05 08:00:00', closed_at: '2026-01-05 09:00:00' }),
    make({ created_at: '01/05/2026 8:00:00 AM', resolved_at: '01/05/2026 9:02:03 AM' }),
    make({ created_at: new Date('2026-01-05T08:00:00Z'), resolved_at: new Date('2026-01-05T08:00:01.900Z') }),
    make({ created_at: 46027, resolved_at: 46028 }),
  ];
  const analysis = runTicketAgent(incidents);
  const mttr = analysis.sheets.at(-1);
  assert.equal(analysis.sheets.length, 12);
  assert.equal(mttr.name, 'MTTR');
  assert.deepEqual(mttr.parts[0].columns.map(column => column.label), ['Incident', 'Priority', 'Created Time', 'Resolved Time', 'MTTR']);
  const rows = mttr.parts[0].rows;
  assert.equal(rows.length, incidents.length);
  assert.deepEqual(rows.map(row => row.mttr), [
    '1d 2h 3m 4s', '0d 0h 0m 0s', '0d 1h 0m 0s', '0d 1h 2m 3s', '0d 0h 0m 1s', '0d 19h 0m 0s',
  ]);
  assert.equal(rows[0].created_at, '2026-01-05T08:00:00.000Z');
  assert.equal(rows[1].created_at, rows[1].resolved_at);
});

test('MTTR counts 24x5 Eastern support time across weekends, holidays, year boundaries and DST', () => {
  const cases = [
    ['overnight support', '2026-01-05T21:00:00-05:00', '2026-01-06T06:00:00-05:00', '0d 9h 0m 0s'],
    ['full support day', '2026-01-05T00:00:00-05:00', '2026-01-06T00:00:00-05:00', '1d 0h 0m 0s'],
    ['ordinary weekend', '2026-01-09T17:00:00-05:00', '2026-01-12T09:00:00-05:00', '0d 16h 0m 0s'],
    ['weekend only', '2026-01-10T00:00:00-05:00', '2026-01-12T00:00:00-05:00', '0d 0h 0m 0s'],
    ['starts on weekend', '2026-01-11T12:00:00-05:00', '2026-01-12T01:00:00-05:00', '0d 1h 0m 0s'],
    ['ends on weekend', '2026-01-09T23:00:00-05:00', '2026-01-10T12:00:00-05:00', '0d 1h 0m 0s'],
    ['UTC Saturday is still Eastern Friday', '2026-01-10T02:00:00Z', '2026-01-10T07:00:00Z', '0d 3h 0m 0s'],
    ['Saturday holiday observed Friday', '2026-07-02T17:00:00-04:00', '2026-07-06T09:00:00-04:00', '0d 16h 0m 0s'],
    ['Sunday holiday observed Monday', '2021-07-02T17:00:00-04:00', '2021-07-06T09:00:00-04:00', '0d 16h 0m 0s'],
    ['New Year observed in prior year', '2021-12-30T17:00:00-05:00', '2022-01-03T09:00:00-05:00', '0d 16h 0m 0s'],
    ['spring DST weekend', '2026-03-06T17:00:00-05:00', '2026-03-09T09:00:00-04:00', '0d 16h 0m 0s'],
    ['fall DST weekend', '2026-10-30T17:00:00-04:00', '2026-11-02T09:00:00-05:00', '0d 16h 0m 0s'],
    ['fractional overlaps summed before truncation', '2026-01-09T23:59:59.600-05:00', '2026-01-12T00:00:00.600-05:00', '0d 0h 0m 1s'],
  ];
  const rows = runTicketAgent(cases.map(([ticket_id, created_at, resolved_at]) => make({ ticket_id, created_at, resolved_at })))
    .sheets.at(-1).parts[0].rows;
  for (const [index, [label, , , expected]] of cases.entries()) assert.equal(rows[index].mttr, expected, label);
});

test('MTTR excludes all 11 nationwide federal holidays, including floating and observed dates', () => {
  const holidays = [
    ['New Year', '2026-01-01'],
    ['Martin Luther King Jr. Day', '2026-01-19'],
    ["Washington's Birthday", '2026-02-16'],
    ['Memorial Day', '2026-05-25'],
    ['Juneteenth', '2026-06-19'],
    ['Independence Day observed', '2026-07-03'],
    ['Labor Day', '2026-09-07'],
    ['Columbus Day', '2026-10-12'],
    ['Veterans Day', '2026-11-11'],
    ['Thanksgiving', '2026-11-26'],
    ['Christmas', '2026-12-25'],
  ];
  const rows = runTicketAgent(holidays.map(([ticket_id, day]) => make({
    ticket_id, created_at: `${day}T08:00:00-05:00`, resolved_at: `${day}T16:00:00-05:00`,
  }))).sheets.at(-1).parts[0].rows;
  for (const [index, [label]] of holidays.entries()) assert.equal(rows[index].mttr, '0d 0h 0m 0s', label);
});

test('MTTR applies holiday introduction dates and reports unsupported historical calendars explicitly', () => {
  const cases = [
    ['2020-06-19T00:00:00-04:00', '1d 0h 0m 0s'],
    ['2021-06-18T00:00:00-04:00', '0d 0h 0m 0s'],
    ['1985-01-21T00:00:00-05:00', '1d 0h 0m 0s'],
    ['1986-01-20T00:00:00-05:00', '0d 0h 0m 0s'],
    ['1977-10-24T00:00:00-04:00', '0d 0h 0m 0s'],
    ['1977-11-11T00:00:00-05:00', '1d 0h 0m 0s'],
    ['1978-11-10T00:00:00-05:00', '0d 0h 0m 0s'],
  ];
  const incidents = cases.map(([day]) => {
    const created = new Date(day);
    return make({ created_at: created, resolved_at: new Date(created.getTime() + 86400000) });
  });
  const rows = runTicketAgent(incidents).sheets.at(-1).parts[0].rows;
  for (const [index, [day, expected]] of cases.entries()) assert.equal(rows[index].mttr, expected, day);
  const old = make({ created_at: '1970-12-31T23:59:59-05:00', resolved_at: '1971-01-02T00:00:00-05:00' });
  assert.equal(runTicketAgent([old]).sheets.at(-1).parts[0].rows[0].mttr,
    'Error: US business calendar supports dates from January 1, 1971 (US Eastern)');
});

test('MTTR reports missing, invalid and reversed timestamps rather than substituting Opened or zero', () => {
  const cases = [
    [{ resolved_at: '2026-01-05 12:00:00' }, 'Error: Missing Created Time'],
    [{ created_at: '2026-01-05 08:00:00' }, 'Error: Missing Resolved Time'],
    [{}, 'Error: Missing Created Time; Missing Resolved Time'],
    [{ created_at: 'bad', resolved_at: '2026-01-05 12:00:00' }, 'Error: Invalid Created Time'],
    [{ created_at: '2026-02-30 08:00:00', resolved_at: '2026-03-05 12:00:00' }, 'Error: Invalid Created Time'],
    [{ created_at: '2026-01-05 08:00:00', resolved_at: '2026-01-05 25:00:00' }, 'Error: Invalid Resolved Time'],
    [{ created_at: '2026-01-05 08:00:00', resolved_at: 'bad', closed_at: '2026-01-05 10:00:00' }, 'Error: Invalid Resolved Time'],
    [{ created_at: '2026-01-05 08:00:00', resolved_at: '2026-01-05 07:59:59' }, 'Error: Resolved Time is before Created Time'],
  ];
  const rows = runTicketAgent(cases.map(([overrides]) => make(overrides))).sheets.at(-1).parts[0].rows;
  assert.deepEqual(rows.map(row => row.mttr), cases.map(([, error]) => error));
  assert.equal(rows[3].created_at, 'bad');
});

test('MTTR reads ServiceNow raw creation values and the existing resolution fallback', () => {
  const incident = fromServiceNow({
    number: 'INC123',
    priority: { value: '4', display_value: 'Low' },
    sys_created_on: { value: '2026-01-05 08:00:00', display_value: '01/05/2026 3:00 AM' },
    opened_at: '2026-01-05 09:00:00',
    closed_at: { value: '2026-01-06 10:03:04', display_value: '01/06/2026 5:03 AM' },
  });
  assert.equal(incident.created_at.toISOString(), '2026-01-05T08:00:00.000Z');
  assert.equal(runTicketAgent([incident]).sheets.at(-1).parts[0].rows[0].mttr, '1d 2h 3m 4s');
  assert.equal(runTicketAgent([incident]).sheets.at(-1).parts[0].rows[0].priority, 'P4');
});

test('upload mapping separates creation from Opened while preserving legacy date aliases', () => {
  const mapping = autoMapColumns(['Number', 'Created Time', 'Opened', 'Resolved Time', 'Closed']);
  assert.equal(mapping.created_at, 'Created Time');
  assert.equal(mapping.opened_at, 'Opened');
  assert.equal(mapping.resolved_at, 'Resolved Time');
  assert.equal(mapping.closed_at, 'Closed');
  const incident = fromMappedRow({
    Number: 'INC1', 'Created Time': '2026-01-05 08:00:00', Opened: '2026-01-05 10:00:00',
    'Resolved Time': '', Closed: '2026-01-05 11:00:00',
  }, mapping);
  assert.equal(incident.opened_at.toISOString(), '2026-01-05T10:00:00.000Z');
  assert.equal(incident.closed_at.toISOString(), '2026-01-05T11:00:00.000Z');
  assert.equal(runTicketAgent([incident]).sheets.at(-1).parts[0].rows[0].mttr,
    'Error: Missing Created Time (Date and Time when Incident was assigned); Missing Resolved Time (Date and Time when Incident was resolved)');
  const legacy = autoMapColumns(['Created', 'Closed']);
  assert.equal(legacy.created_at, 'Created');
  assert.equal(legacy.opened_at, 'Created');
  assert.equal(legacy.resolved_at, 'Closed');
  assert.equal(autoMapColumns(['sys_created_on']).created_at, 'sys_created_on');
  assert.equal(autoMapColumns(['Opened']).created_at, undefined);
  const users = autoMapColumns(['Created by', 'Closed by', 'Resolved by', 'Opened by']);
  assert.deepEqual(users, {});
});

test('upload MTTR uses only assignment/resolution columns while other analyses retain generic dates', () => {
  const generic = {
    Number: 'INC1', 'Short description': 'Password reset request', Severity: '4-low', Created: '2026-06-01 08:00:00',
    Opened: '2026-06-02 09:00:00', Resolved: '2026-06-03 10:00:00', Closed: '2026-06-04 11:00:00',
  };
  const row = {
    ...generic,
    [MTTR_UPLOAD_COLUMNS.mttr_created_at]: '2026-07-02T17:00:00-04:00',
    [MTTR_UPLOAD_COLUMNS.mttr_resolved_at]: '2026-07-06T09:00:00-04:00',
  };
  const mapping = autoMapColumns(Object.keys(row));
  assert.equal(mapping.mttr_created_at, 'Date and Time when Incident was assigned');
  assert.equal(mapping.mttr_resolved_at, 'Date and Time when Incident was resolved');
  const incident = fromMappedRow(row, mapping);
  assert.equal(incident.created_at.toISOString(), '2026-06-01T08:00:00.000Z');
  assert.equal(incident.opened_at.toISOString(), '2026-06-02T09:00:00.000Z');
  assert.equal(incident.resolved_at.toISOString(), '2026-06-03T10:00:00.000Z');
  assert.equal(incident.closed_at.toISOString(), '2026-06-04T11:00:00.000Z');
  const analysis = runTicketAgent([incident]);
  assert.deepEqual(analysis.sheets.at(-1).parts[0].rows[0], {
    ticket_id: 'INC1', priority: 'P4', created_at: '2026-07-02T21:00:00.000Z', resolved_at: '2026-07-06T13:00:00.000Z', mttr: '0d 16h 0m 0s',
  });
  const baseline = runTicketAgent([fromMappedRow(generic, autoMapColumns(Object.keys(generic)))]);
  assert.deepEqual(analysis.sheets.slice(0, 11), baseline.sheets.slice(0, 11));
});

test('dedicated MTTR headers normalize case, punctuation and whitespace without populating generic dates', () => {
  const assigned = '  DATE and TIME when Incident was ASSIGNED: ';
  const resolved = 'Date_and_Time_when_Incident_was_resolved';
  const row = { [assigned]: new Date('2026-01-05T08:00:00Z'), [resolved]: new Date('2026-01-05T09:02:03Z') };
  const mapping = autoMapColumns(Object.keys(row));
  assert.deepEqual(mapping, { mttr_created_at: assigned, mttr_resolved_at: resolved });
  const incident = fromMappedRow(row, mapping);
  assert.equal(incident.created_at, null);
  assert.equal(incident.resolved_at, null);
  assert.equal(runTicketAgent([incident]).sheets.at(-1).parts[0].rows[0].mttr, '0d 1h 2m 3s');
  const serial = fromMappedRow({ [assigned]: 46027, [resolved]: 46028 }, mapping);
  assert.equal(runTicketAgent([serial]).sheets.at(-1).parts[0].rows[0].mttr, '0d 19h 0m 0s');
});

test('upload MTTR reports missing, blank, invalid and reversed required values without generic fallback', () => {
  const assigned = 'Date and Time when Incident was assigned';
  const resolved = 'Date and Time when Incident was resolved';
  const base = {
    Created: '2026-01-05 08:00:00', Resolved: '2026-01-05 09:00:00', Closed: '2026-01-05 10:00:00',
    [assigned]: '2026-01-05 08:00:00', [resolved]: '2026-01-05 09:00:00',
  };
  const cases = [
    ['missing assigned column', assigned, undefined, `Error: Missing Created Time (${assigned})`],
    ['missing resolved column', resolved, undefined, `Error: Missing Resolved Time (${resolved})`],
    ['blank assigned', assigned, ' ', `Error: Missing Created Time (${assigned})`],
    ['blank resolved', resolved, '', `Error: Missing Resolved Time (${resolved})`],
    ['invalid assigned', assigned, 'not a date', `Error: Invalid Created Time (${assigned})`],
    ['invalid resolved', resolved, '2026-02-30 09:00:00', `Error: Invalid Resolved Time (${resolved})`],
    ['resolved before assigned', resolved, '2026-01-05 07:59:59', 'Error: Resolved Time is before Created Time'],
  ];
  for (const [label, field, value, expected] of cases) {
    const row = { ...base, [field]: value };
    if (value === undefined) delete row[field];
    const incident = fromMappedRow(row, autoMapColumns(Object.keys(row)));
    assert.equal(runTicketAgent([incident]).sheets.at(-1).parts[0].rows[0].mttr, expected, label);
  }
});

test('MTTR exports as worksheet 12 with matching timestamps, durations and errors', async () => {
  const analysis = runTicketAgent([
    make({ ticket_id: 'INC1', created_at: '2026-01-05 08:00:00', resolved_at: '2026-01-06 10:03:04' }),
    make({ ticket_id: 'INC2', created_at: 'bad', resolved_at: '2026-01-06 10:03:04' }),
    make({ ticket_id: 'INC3', created_at: '2026-07-02T17:00:00-04:00', resolved_at: '2026-07-06T09:00:00-04:00' }),
  ]);
  const workbook = new ExcelJS.Workbook();
  await workbook.xlsx.load(await buildWorkbook(analysis));
  assert.equal(workbook.worksheets.length, 12);
  const worksheet = workbook.worksheets.at(-1);
  assert.equal(worksheet.name, 'MTTR');
  assert.deepEqual(worksheet.getRow(2).values.slice(1), ['Incident', 'Priority', 'Created Time', 'Resolved Time', 'MTTR']);
  assert.deepEqual(worksheet.getRow(3).values.slice(1), ['INC1', 'P4', '2026-01-05T08:00:00.000Z', '2026-01-06T10:03:04.000Z', '1d 2h 3m 4s']);
  assert.equal(worksheet.getCell('E4').value, 'Error: Invalid Created Time');
  assert.equal(worksheet.getCell('E5').value, '0d 16h 0m 0s');
  assert.equal(worksheet.getCell('A7').value, 'Average MTTR by Priority');
  assert.deepEqual(worksheet.getRow(12).values.slice(1), ['P4', 2, '0d 21h 1m 32s']);
});

test('MTTR extracts Severity priority without changing generic Priority or falling back to it', () => {
  const cases = [
    ['4-low', 'P4'], ['4-mod', 'P4'], ['4', 'P4'], [4, 'P4'], ['3-high', 'P3'], ['P2', 'P2'], ['1-critical', 'P1'],
    ['5-low', 'P5'], ['', 'Error: Missing Priority (Severity)'], ['unknown', 'Error: Invalid Priority (Severity): unknown'],
    ['14-low', 'Error: Invalid Priority (Severity): 14-low'], ['P1/P4', 'Error: Invalid Priority (Severity): P1/P4'],
    [-4, 'Error: Invalid Priority (Severity): -4'], ['4.5', 'Error: Invalid Priority (Severity): 4.5'],
  ];
  const incidentFor = severity => {
    const row = { Severity: severity, Priority: '2', 'Date and Time when Incident was assigned': '2026-01-05 08:00:00',
      'Date and Time when Incident was resolved': '2026-01-05 09:00:00' };
    return fromMappedRow(row, autoMapColumns(Object.keys(row)));
  };
  const incidents = cases.map(([severity]) => incidentFor(severity));
  assert.ok(incidents.every(incident => incident.priority_label === 'P2'));
  const details = runTicketAgent(incidents).sheets.at(-1).parts[0].rows;
  assert.deepEqual(details.map(row => row.priority), cases.map(([, expected]) => expected));
  const missing = fromMappedRow({ Priority: '4' }, autoMapColumns(['Priority']));
  assert.equal(runTicketAgent([missing]).sheets.at(-1).parts[0].rows[0].priority, 'Error: Missing Priority (Severity)');
  const normalized = autoMapColumns([' SEVERITY ', 'Priority']);
  assert.equal(normalized.mttr_priority, ' SEVERITY ');
  assert.equal(normalized.priority, 'Priority');
});

test('MTTR averages P1-P4 independently, counting zeroes and duplicate rows but excluding invalid rows and P5', () => {
  const makeDuration = (priority, hours, overrides = {}) => make({
    priority, created_at: '2026-01-05T05:00:00Z',
    resolved_at: new Date(Date.parse('2026-01-05T05:00:00Z') + hours * 3600000), ...overrides,
  });
  const incidents = [
    makeDuration('1', 2), makeDuration('1', 4),
    makeDuration('2', 0), makeDuration('2', 6),
    makeDuration('3', 1), makeDuration('3', 3),
    makeDuration('4', 5), makeDuration('4', 7),
    makeDuration('1', 100, { created_at: '' }), makeDuration('2', 100, { resolved_at: 'invalid' }),
    makeDuration('3', 100, { resolved_at: '2026-01-04 01:00:00' }),
    makeDuration('5', 100), makeDuration('', 100), makeDuration('14-low', 100),
  ];
  const sheet = runTicketAgent(incidents).sheets.at(-1);
  assert.equal(sheet.parts[0].rows.length, incidents.length);
  assert.deepEqual(sheet.parts[1].rows, [
    { priority: 'P1', count: 2, average: '0d 3h 0m 0s' },
    { priority: 'P2', count: 2, average: '0d 3h 0m 0s' },
    { priority: 'P3', count: 2, average: '0d 2h 0m 0s' },
    { priority: 'P4', count: 2, average: '0d 6h 0m 0s' },
  ]);
  assert.match(sheet.description, /P5 and priority\/MTTR errors are excluded/);
  assert.deepEqual(runTicketAgent([]).sheets.at(-1).parts[1].rows,
    ['P1', 'P2', 'P3', 'P4'].map(priority => ({ priority, count: 0, average: 'N/A' })));
});

test('MTTR averages raw milliseconds before truncating the displayed mean and retains empty priority groups', () => {
  const sheet = runTicketAgent([
    make({ priority: '4', created_at: '2026-01-05T08:00:00Z', resolved_at: '2026-01-05T08:00:01.900Z' }),
    make({ priority: '4', created_at: '2026-01-05T08:00:00Z', resolved_at: '2026-01-05T08:00:02.900Z' }),
  ]).sheets.at(-1);
  assert.deepEqual(sheet.parts[1].rows, [
    { priority: 'P1', count: 0, average: 'N/A' }, { priority: 'P2', count: 0, average: 'N/A' },
    { priority: 'P3', count: 0, average: 'N/A' }, { priority: 'P4', count: 2, average: '0d 0h 0m 2s' },
  ]);
});

test('column auto-mapping recognises common ServiceNow export headers', () => {
  const mapping = autoMapColumns(['Number', 'Short description', 'Close notes', 'Assignment group', 'Opened', 'Resolved by', 'Resolved', 'Configuration item']);
  assert.equal(mapping.ticket_id, 'Number');
  assert.equal(mapping.short_description, 'Short description');
  assert.equal(mapping.resolution_notes, 'Close notes');
  assert.equal(mapping.assignment_group, 'Assignment group');
  assert.equal(mapping.resolved_at, 'Resolved');
  assert.equal(mapping.ci, 'Configuration item');
});

test('CSV parsing handles quotes, embedded commas and newlines', () => {
  assert.deepEqual(parseCsv('a,b\n"x, y","line1\nline2"\n'), [['a', 'b'], ['x, y', 'line1\nline2']]);
});

test('exported workbook round-trips through the upload parser', async () => {
  const analysis = runTicketAgent([make({ short_description: 'Password reset request for SAP user' })], { source: { label: 'test' } });
  const buffer = Buffer.from(await buildWorkbook(analysis));
  const { headers, rows } = await parseIncidentFile(buffer, 'export.xlsx');
  assert.equal(headers[0], 'Metric');
  assert.ok(rows.length > 0);
});
