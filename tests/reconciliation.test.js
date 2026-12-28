import test from 'node:test';
import assert from 'node:assert/strict';
import ExcelJS from 'exceljs';
import { parseUserList, cleanReconciliationInputs } from '../server/lib/reconciliation.js';
import { toTaskRow } from '../server/lib/tasks.js';
import { buildWorkbook } from '../server/lib/excel.js';

test('CSV parses quoted four-column inputs in any order and preserves raw text, duplicates and leading zeroes', () => {
  const rows = parseUserList(Buffer.from('\uFEFFAccess;User ID;FULL NAME;User Name\r\nRead;0009;"Doe; Jane";" 00123 "\r\nRead;0009;"Doe; Jane";" 00123 "\r\n'), 'Users.CSV');
  assert.equal(rows.length, 2);
  assert.deepEqual(rows[0], { user_name: ' 00123 ', full_name: 'Doe; Jane', access: 'Read', user_id: '0009' });
  assert.deepEqual(rows[0], rows[1]);
});

test('CSV maps normalized headers without changing user values', () => {
  for (const headers of [
    'User Name,FULL NAME,Access,User ID',
    ' username ,Full_Name,ACCESS,user-id',
    'USER.NAME,full-name, access ,UserID',
    'User\u00a0Name,FULL\u200b NAME,\uFEFFAccess,User\tID',
    '\uFF35\uFF53\uFF45\uFF52 \uFF2E\uFF41\uFF4D\uFF45,FULL NAME,Access,User ID',
    '"User\nName",FULL NAME,Access,User ID',
  ]) {
    const rows = parseUserList(Buffer.from(`${headers}\n 00123 , Sample User ,Read,0009\n`), 'users.csv');
    assert.deepEqual(rows, [{ user_name: ' 00123 ', full_name: ' Sample User ', access: 'Read', user_id: '0009' }]);
  }
});

test('CSV accepts Excel separator hints, blank leading lines, CR-only lines and empty trailing columns', () => {
  for (const source of [
    '\uFEFF\r\nsep=;\r\nUser Name;FULL NAME;Access;User ID;;\r\n00123;Sample;Read;0009;;\r\n',
    'sep=,\n\nUser Name,FULL NAME,Access,User ID\n00123,Sample,Read,0009,,\n',
    '\rUser Name\tFULL NAME\tAccess\tUser ID\r00123\tSample\tRead\t0009\r',
    'User Name,FULL NAME,Access,User ID,,\n00123,Sample,Read,0009\n',
  ]) {
    assert.deepEqual(parseUserList(Buffer.from(source), 'users.csv'), [
      { user_name: '00123', full_name: 'Sample', access: 'Read', user_id: '0009' },
    ]);
  }
});

test('CSV rejects malformed/ambiguous inputs instead of silently losing rows or identifiers', () => {
  for (const [file, text, expected] of [
    ['users.xlsx', 'User Name,FULL NAME,Access,User ID\n1,A,R,1', /\.csv/],
    ['users.csv', 'User Name,FULL NAME,User Name,User ID\n1,A,R,1', /Duplicate headers/],
    ['users.csv', 'User Name,FULL NAME,Access,User ID,User_ID\n1,A,R,1,2', /Duplicate/],
    ['users.csv', 'User Name,FULL NAME,Access,User ID,Other\n1,A,R,1,X', /Unexpected/],
    ['users.csv', 'User Name,FULL NAME,Access,User ID,\n1,A,R,1,extra', /four fields/],
    ['users.csv', 'User Name,FULL NAME,Access,User ID', /no user rows/],
    ['users.csv', 'User Name,FULL NAME,Access,User ID\n1,A,R', /four fields/],
    ['users.csv', 'User Name,FULL NAME,Access,User ID\n1,"A,R,1', /unclosed/],
    ['users.csv', 'User Name,FULL NAME,Access,User ID\n1,"A"oops,R,1', /closing quote/],
    ['users.csv', 'User Name,FULL NAME,Access,User ID\n ,A,R,1', /empty User Name/],
    ['users.csv', 'User Name,FULL NAME,Access,User ID\n1^ORactive=true,A,R,1', /unsupported characters/],
  ]) assert.throws(() => parseUserList(Buffer.from(text), file), expected);
  assert.throws(() => parseUserList(Buffer.from([0xff, 0xff]), 'users.csv'), /UTF-8/);
});

test('cleaning trims only identifier edges, keeps raw inputs, casing, internal whitespace, duplicates and blank employee numbers', () => {
  const raw = {
    users: [{ user_name: ' 00 Ab 12 \t', full_name: ' Jane Doe ', access: ' Read ', user_id: '001' }, { user_name: ' 00 Ab 12 \t' }],
    tasks: [{ employee_number: ' 001 ', short_description: ' Keep spaces ' }, { employee_number: '' }],
    activeUsers: [{ employee_number: '\t001 ', user_name: ' Jane ' }],
  };
  const snapshot = structuredClone(raw);
  const cleaned = cleanReconciliationInputs(raw);
  assert.deepEqual(raw, snapshot);
  assert.equal(cleaned.changedIdentifiers, 4);
  assert.equal(cleaned.datasets.userList.rows[0].user_name, '00 Ab 12');
  assert.equal(cleaned.datasets.userList.rows[0].full_name, ' Jane Doe ');
  assert.equal(cleaned.datasets.userList.rows[0].access, ' Read ');
  assert.equal(cleaned.datasets.userList.rows.length, 2);
  assert.equal(cleaned.datasets.tasks.rows[0].short_description, ' Keep spaces ');
  assert.equal(cleaned.datasets.tasks.rows[1].employee_number, '');
  assert.equal(cleaned.datasets.activeUsers.rows[0].user_name, ' Jane ');
});

test('task mapping retains repeated labels separately and selects one requested-for reference consistently', () => {
  const task = toTaskRow({
    number: 'TASK1', active: 'true', u_requested_for: 'direct',
    'u_requested_for.employee_number': ' 0001 ', 'request_item.requested_for.employee_number': '999',
    'cat_item.active': 'false', 'u_requested_for.active': 'true', 'cat_item.short_description': 'Catalog',
    short_description: 'Task description',
  });
  assert.equal(task.employee_number, ' 0001 ');
  assert.equal(task.active, true);
  assert.equal(task.item_active, 'false');
  assert.equal(task.user_active, 'true');
  assert.equal(task.item_short_description, 'Catalog');
  assert.equal(task.short_description, 'Task description');
  assert.equal(task.associated_release, '');
  assert.equal(task.orch_flow_for_task, '');
  const directMissingEmployee = toTaskRow({ u_requested_for: 'direct', 'request_item.requested_for.employee_number': 'other-person' });
  assert.equal(directMissingEmployee.employee_number, '');
  const fallback = toTaskRow({ u_requested_for: '', 'request_item.requested_for.employee_number': ' 0002 ' });
  assert.equal(fallback.employee_number, ' 0002 ');
});

test('Excel export preserves identifier text and treats CSV formula-looking text as strings', async () => {
  const cleaned = cleanReconciliationInputs({ tasks: [], activeUsers: [], users: [{ user_name: ' 00123 ', full_name: '=1+1', access: '+READ', user_id: '0001' }] });
  const part = cleaned.datasets.userList;
  const buffer = await buildWorkbook({ sheets: [{ name: part.title, parts: [{ columns: part.columns, rows: part.rows }] }] });
  const workbook = new ExcelJS.Workbook();
  await workbook.xlsx.load(buffer);
  const sheet = workbook.worksheets[0];
  assert.equal(sheet.getCell('A2').value, '00123');
  assert.equal(sheet.getCell('B2').value, '=1+1');
  assert.equal(sheet.getCell('D2').value, '0001');
  assert.equal(sheet.getCell('B2').type, ExcelJS.ValueType.String);
});
