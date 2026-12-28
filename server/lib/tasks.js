import { parseServiceNowDate, readField } from './incidents.js';
import { RETRIEVAL_TASK_COLUMNS } from './taskFields.js';

const display = (record, key) => readField(record, key).display.trim();
const isoDate = (record, key) => parseServiceNowDate(readField(record, key).value)?.toISOString() ?? '';
export function toTaskRow(record) {
  const directRequestedFor = Boolean(readField(record, 'u_requested_for').value);
  return {
    ...Object.fromEntries(RETRIEVAL_TASK_COLUMNS.map(column => [
      column.key,
      column.sources.filter(source => !source.startsWith('u_requested_for.') || directRequestedFor)
        .filter(source => !source.startsWith('request_item.requested_for.') || !directRequestedFor)
        .map(source => readField(record, source).display).find(value => value.trim()) || '',
    ])),
    number: display(record, 'number') || '—',
    opened_at: isoDate(record, 'opened_at'),
    parent: display(record, 'parent'),
    parent_description: display(record, 'parent.short_description'),
    task_type: display(record, 'sys_class_name'),
    short_description: display(record, 'short_description'),
    description: display(record, 'description'),
    active: readField(record, 'active').value === 'true',
    state: display(record, 'state'),
    priority: display(record, 'priority'),
    assignment_group: display(record, 'assignment_group'),
    assigned_to: display(record, 'assigned_to'),
    due_date: isoDate(record, 'due_date'),
    closed_at: isoDate(record, 'closed_at'),
  };
}
