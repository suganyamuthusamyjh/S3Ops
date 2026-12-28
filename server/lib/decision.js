import { USER_LIST_COLUMNS } from './reconciliation.js';

export class DecisionError extends Error {
  constructor(message) {
    super(message);
    this.status = 409;
    this.expose = true;
  }
}

const taskColumns = [
  ['number', 'Task Number'], ['request', 'Request'], ['parent', 'Parent Incident / RITM'],
  ['employee_number', 'Employee number'], ['requested_for', 'Requested for'],
  ['short_description', 'Task Short Description'], ['assignment_group', 'Assignment group'],
  ['assigned_to', 'Assigned to'], ['state', 'Task State'], ['created_at', 'Created'],
].map(([key, label]) => ({ key, label, type: 'text' }));
const actionColumns = [
  ['proposed_action', 'Proposed Action'], ['closure_comment', 'Closure Comment'],
  ['access_removal_required', 'Access Removal Required'], ['review_note', 'Review Note'],
].map(([key, label]) => ({ key, label, type: 'text' }));
const foundColumns = [
  ...USER_LIST_COLUMNS.map(column => ({ ...column, label: column.key === 'full_name' ? 'Full Name' : column.label })),
  ...taskColumns,
  { key: 'organization_status', label: 'Organization Status', type: 'text' },
  { key: 'status_basis', label: 'Status Basis', type: 'text' },
  ...actionColumns,
];

export const DECISION_WORKBOOKS = {
  notFound: {
    fileName: 'Self_Service_User_Not_Found.xlsx',
    sheets: [{ dataset: 'notFound', name: 'Not Found in Access List', columns: ['employee_number', 'requested_for'] }],
  },
  found: {
    fileName: 'Self_Service_Found_Users.xlsx',
    sheets: [
      { dataset: 'inactive', name: 'Inactive Users', mergeOn: ['user_name', 'number', 'request'], mergeColumns: ['user_name', 'number', 'request'] },
      { dataset: 'active', name: 'Active Users Access Removal', mergeOn: ['user_name', 'number', 'request'], mergeColumns: ['user_name', 'number', 'request'] },
    ],
  },
};

const identifier = value => String(value ?? '').trim().toLowerCase();
const pick = (row, columns) => Object.fromEntries(columns.map(column => [column.key, row[column.key] ?? '']));

export function runDecision(datasets, rules) {
  if (!['tasks', 'userList', 'activeUsers'].every(key => Array.isArray(datasets?.[key]?.rows))) {
    throw new DecisionError('Decision Agent requires all three completed Reconciliation datasets.');
  }
  const accessByEmployee = new Map();
  for (const user of datasets.userList.rows) {
    const key = identifier(user.user_name);
    if (!key) throw new DecisionError('The monthly access list has a blank User Name. Reconcile a valid CSV first.');
    if (!accessByEmployee.has(key)) accessByEmployee.set(key, []);
    accessByEmployee.get(key).push(user);
  }
  const activeEmployees = new Set();
  for (const user of datasets.activeUsers.rows) {
    const key = identifier(user.employee_number);
    if (!key || !['true', '1'].includes(String(user.active).trim().toLowerCase())) {
      throw new DecisionError('The active-user snapshot has a missing Employee number or an invalid active status. Refresh Data Retrieval.');
    }
    activeEmployees.add(key);
  }
  const outputs = {
    notFound: { title: 'User Not Found in Access List', columns: [...taskColumns, ...actionColumns], rows: [] },
    inactive: { title: 'User Found in Access List and Inactive in the Organization', columns: foundColumns, rows: [] },
    active: { title: 'User Found in Access List and Active in the Organization', columns: foundColumns, rows: [] },
    review: { title: 'Needs Review', columns: [...taskColumns, ...USER_LIST_COLUMNS, ...actionColumns], rows: [] },
  };
  const summary = { tasks: datasets.tasks.rows.length, notFound: 0, inactive: 0, active: 0, review: 0 };
  for (const task of datasets.tasks.rows) {
    const base = pick(task, taskColumns);
    const key = identifier(task.employee_number);
    if (!key) {
      summary.review++;
      outputs.review.rows.push({ ...base, proposed_action: 'Manual review', review_note: 'Task Employee number is blank. Do not close the request or remove access.' });
      continue;
    }
    const accessRows = accessByEmployee.get(key) || [];
    if (!accessRows.length) {
      summary.notFound++;
      outputs.notFound.rows.push({
        ...base, proposed_action: 'Close request (proposed)', closure_comment: rules.notFoundComment,
        access_removal_required: 'No', review_note: 'No ServiceNow update has been performed.',
      });
      continue;
    }
    const active = activeEmployees.has(key);
    if (active && accessRows.some(user => !String(user.access ?? '').trim())) {
      summary.review++;
      for (const user of accessRows) outputs.review.rows.push({
        ...base, ...pick(user, USER_LIST_COLUMNS), proposed_action: 'Manual review',
        review_note: 'A matched access-list row has no Access value. Confirm the entitlement before any removal.',
      });
      continue;
    }
    const output = active ? 'active' : 'inactive';
    summary[output]++;
    for (const user of accessRows) outputs[output].rows.push({
      ...base, ...pick(user, USER_LIST_COLUMNS),
      organization_status: active ? 'Active' : 'Inferred inactive',
      status_basis: active ? 'Employee number present in the active-user snapshot.' : 'Employee number absent from the complete scoped active-user snapshot; not HR-confirmed.',
      proposed_action: active ? 'Remove listed access (proposed)' : 'Prepare inactive-user list',
      closure_comment: '', access_removal_required: active ? 'Yes (proposed only)' : 'Not specified by this rule',
      review_note: active && accessRows.length > 1
        ? 'Multiple access-list entries match this task. Confirm which listed entitlement the request targets before removal.'
        : 'No access changes or ServiceNow updates have been performed.',
    });
  }
  return { summary, datasets: outputs };
}
