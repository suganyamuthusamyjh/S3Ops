const userField = field => [`u_requested_for.${field}`, `request_item.requested_for.${field}`];

export const RETRIEVAL_TASK_COLUMNS = [
  ['number', 'Number', ['number']],
  ['active', 'Active (Task)', ['active']],
  ['state', 'State', ['state']],
  ['associated_release', 'Associated Release', []],
  ['requested_for', 'Requested for', ['u_requested_for', 'request_item.requested_for']],
  ['contact_center_employee', 'Contact Center Employee', userField('u_contact_center_employee')],
  ['employee_number', 'Employee number', userField('employee_number')],
  ['user_location', 'Location', userField('location')],
  ['country', 'Country', userField('country')],
  ['assignment_group', 'Assignment group', ['assignment_group']],
  ['pay_country', 'Pay Country', userField('pay_country')],
  ['user_name', 'User ID', userField('user_name')],
  ['item', 'Item', ['cat_item']],
  ['item_active', 'Active (Item)', ['cat_item.active']],
  ['vendor_template_id', 'Vendor Template ID', ['cat_item.u_vendor_template_id']],
  ['item_name', 'Name', ['cat_item.name']],
  ['item_short_description', 'Short description (Item)', ['cat_item.short_description']],
  ['user_active', 'Active (Requested for)', userField('active')],
  ['title', 'Title', userField('title')],
  ['short_description', 'Short description (Task)', ['short_description']],
  ['assigned_to', 'Assigned to', ['assigned_to']],
  ['sd_validation_task', 'SD Validation Task', ['u_sd_validation_task']],
  ['closed_at', 'Closed', ['closed_at']],
  ['created_at', 'Created', ['sys_created_on']],
  ['orch_flow_for_task', 'Orch flow for Task', []],
  ['notification_on_success', 'Notification on Success', ['u_notification_on_success']],
  ['notification_on_failure', 'Notification on Failure', ['u_notification_on_failure']],
  ['need_orchestration', 'Need Orchestration?', ['u_need_orchestration']],
  ['need_orchestration_on_item', 'Need Orchestration on ITEM', ['u_need_orchestration_on_item']],
  ['orchestration_result', 'Orchestration Result', ['u_orchestration_result1']],
  ['last_updated', 'Last Updated', ['sys_updated_on']],
  ['updated_by', 'Updated by', ['sys_updated_by']],
  ['request', 'Request', ['request']],
  ['opened_by', 'Opened by', ['opened_by']],
].map(([key, label, sources]) => ({ key, label, sources, type: 'text' }));

export const RETRIEVAL_TASK_FIELDS = [...new Set([
  'sys_id', 'sys_class_name', 'parent', 'parent.short_description', 'opened_at',
  ...RETRIEVAL_TASK_COLUMNS.flatMap(column => column.sources),
])].join(',');

export const UNMAPPED_TASK_FIELDS = RETRIEVAL_TASK_COLUMNS.filter(column => !column.sources.length).map(column => column.label);
