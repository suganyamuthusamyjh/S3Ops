import { existsSync } from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

export const rootDir = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');

export function loadEnvironment(file = path.join(rootDir, '.env')) {
  if (existsSync(file)) process.loadEnvFile(file);
}

export const SERVICENOW_TEST_INCIDENT_URL = 'https://manulifetest.service-now.com/api/now/table/incident/';
export const SERVICENOW_TEST_TASK_URL = 'https://manulifetest.service-now.com/api/now/table/task';

const DEFAULT_TASK_FIELDS = 'number,sys_id,sys_class_name,parent,parent.short_description,short_description,description,opened_at,active,state,priority,assignment_group,assigned_to,due_date,closed_at,sys_updated_on';

function positiveInteger(value, fallback) {
  const parsed = Number.parseInt(value, 10);
  return Number.isFinite(parsed) && parsed > 0 ? parsed : fallback;
}

export function readConfig(env = process.env) {
  return {
    port: positiveInteger(env.PORT, 3001),
    distDir: path.join(rootDir, 'dist'),
    rcaBackendUrl: (env.RCA_BACKEND_URL || 'http://127.0.0.1:8001').replace(/\/+$/, ''),
    servicenow: {
      baseUrl: (env.SERVICENOW_BASE_URL || SERVICENOW_TEST_INCIDENT_URL).trim(),
      username: env.SERVICENOW_USERNAME || '',
      password: env.SERVICENOW_PASSWORD || '',
      fields: env.SERVICENOW_FIELDS || '',
      taskUrl: (env.SERVICENOW_TASK_URL || SERVICENOW_TEST_TASK_URL).trim(),
      taskFields: env.SERVICENOW_TASK_FIELDS || DEFAULT_TASK_FIELDS,
      searchMaxRecords: positiveInteger(env.SERVICENOW_SEARCH_MAX_RECORDS, 5000),
      pageSize: positiveInteger(env.SERVICENOW_PAGE_SIZE, 500),
      timeoutMs: positiveInteger(env.SERVICENOW_TIMEOUT_MS, 60000),
    },
    jira: {
      backendUrl: (env.JIRA_BACKEND_URL || 'http://127.0.0.1:8002').replace(/\/+$/, ''),
      configured: Boolean(env.JIRA_BASE_URL?.trim() && env.JIRA_EMAIL?.trim() && env.JIRA_API_TOKEN && env.JIRA_BOARD_ID?.trim()),
      timeoutMs: positiveInteger(env.JIRA_TIMEOUT_MS, 15000),
    },
  };
}
