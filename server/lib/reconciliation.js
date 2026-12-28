import { TextDecoder } from 'node:util';
import { normalizeHeader, parseCsv, MAX_UPLOAD_ROWS, UploadError } from './excel.js';
import { RETRIEVAL_TASK_COLUMNS } from './taskFields.js';

export const USER_LIST_COLUMNS = [
  { key: 'user_name', label: 'User Name', type: 'text' },
  { key: 'full_name', label: 'FULL NAME', type: 'text' },
  { key: 'access', label: 'Access', type: 'text' },
  { key: 'user_id', label: 'User ID', type: 'text' },
];

export const ACTIVE_USER_COLUMNS = [
  { key: 'employee_number', label: 'Employee number', type: 'text' },
  { key: 'user_name', label: 'User Name', type: 'text' },
  { key: 'full_name', label: 'FULL NAME', type: 'text' },
  { key: 'sys_id', label: 'ServiceNow User ID', type: 'text' },
  { key: 'active', label: 'Active', type: 'text' },
];

const userListHeaderKey = value => normalizeHeader(value.normalize('NFKC')).replace(/ /g, '');
const removeLeadingBlankLines = text => text.replace(/^(?:[ \t]*(?:\r\n|\r|\n))+/, '');

export function parseUserList(buffer, fileName) {
  if (!/\.csv$/i.test(fileName)) throw new UploadError('Upload a User List CSV file (.csv).');
  let text;
  try {
    text = new TextDecoder('utf-8', { fatal: true }).decode(buffer);
  } catch {
    throw new UploadError('The CSV must be saved with UTF-8 encoding.');
  }
  let source = removeLeadingBlankLines(text.replace(/^\uFEFF/, ''));
  const separatorHint = source.match(/^[ \t]*sep=([,;\t])[ \t]*(?:\r\n|\r|\n|$)/i);
  if (separatorHint) source = removeLeadingBlankLines(source.slice(separatorHint[0].length));
  const matrix = parseCsv(source, { strict: true, delimiter: separatorHint?.[1] });
  const headers = (matrix.shift() || []).map(userListHeaderKey);
  while (headers.length && !headers[headers.length - 1]) headers.pop();
  const expected = USER_LIST_COLUMNS.map(column => userListHeaderKey(column.label));
  const missing = USER_LIST_COLUMNS.filter((column, index) => !headers.includes(expected[index])).map(column => column.label);
  const unexpected = headers.filter(header => !expected.includes(header)).length;
  const issues = [];
  if (missing.length) issues.push(`Missing columns: ${missing.join(', ')}.`);
  if (new Set(headers).size !== headers.length) issues.push('Duplicate headers after normalization.');
  if (unexpected) issues.push(`Unexpected or unnamed columns: ${unexpected}.`);
  if (issues.length) {
    throw new UploadError(`CSV needs these four columns: User Name, FULL NAME, Access, User ID. ${issues.join(' ')} Header matching ignores case, spacing, separators and invisible formatting characters.`);
  }
  if (!matrix.length) throw new UploadError('The CSV contains no user rows.');
  if (matrix.length > MAX_UPLOAD_ROWS) throw new UploadError(`The CSV row limit is ${MAX_UPLOAD_ROWS}.`);
  return matrix.map((cells, index) => {
    if (cells.length < 4 || cells.slice(4).some(value => value.trim())) throw new UploadError(`CSV row ${index + 2} must have four fields; extra trailing columns must be empty.`);
    const row = Object.fromEntries(USER_LIST_COLUMNS.map((column, columnIndex) => [column.key, cells[headers.indexOf(expected[columnIndex])]]));
    if (!row.user_name.trim()) throw new UploadError(`CSV row ${index + 2} has an empty User Name.`);
    if (/[\^,\r\n]/.test(row.user_name)) throw new UploadError(`CSV row ${index + 2} has unsupported characters in User Name.`);
    return row;
  });
}

export function cleanReconciliationInputs({ tasks, users, activeUsers }) {
  let changed = 0;
  const clean = (rows, key) => rows.map(row => {
    const value = String(row[key] ?? '');
    const trimmed = value.trim();
    if (value !== trimmed) changed++;
    return { ...row, [key]: trimmed };
  });
  const datasets = {
    activeUsers: { title: 'Active user list', columns: ACTIVE_USER_COLUMNS, rows: clean(activeUsers, 'employee_number') },
    userList: { title: 'Uploaded user list', columns: USER_LIST_COLUMNS, rows: clean(users, 'user_name') },
    tasks: { title: 'ServiceNow tasks', columns: RETRIEVAL_TASK_COLUMNS.map(({ sources, ...column }) => column), rows: clean(tasks, 'employee_number') },
  };
  return { changedIdentifiers: changed, datasets };
}
