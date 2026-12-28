import { ALL_GROUPS, ASSIGNMENT_GROUPS, STATE_FILTERS } from '../data/assignmentGroups.js';
import { readField } from '../lib/incidents.js';
import { RETRIEVAL_TASK_FIELDS } from '../lib/taskFields.js';

export class ServiceNowError extends Error {
  constructor(message, status = 502) {
    super(message);
    this.name = 'ServiceNowError';
    this.status = status;
    this.expose = true;
  }
}

const STATUS_CACHE_MS = 60000;
const ITEM_BATCH = 150;
const DATE = /^\d{4}-\d{2}-\d{2}$/;
const EXTRA_FIELDS = ['close_code', 'incident_state', 'state', 'assigned_to', 'sys_created_on', 'resolved_at', 'closed_at', 'priority'];
export const INCIDENT_RESPONSE_GROUP = 'MGD-LIFE-LCS-IPCRA-USA';
export const INCIDENT_RESPONSE_OPENED_TODAY_QUERY =
  "opened_atONToday@javascript:gs.beginningOfToday()@javascript:gs.endOfToday()";

function isRealDate(text) {
  if (!DATE.test(text)) return false;
  const date = new Date(`${text}T00:00:00Z`);
  return !Number.isNaN(date.getTime()) && date.toISOString().slice(0, 10) === text;
}

// Validates user filters; returns { filters } or { error }. Only whitelisted group names reach the query.
export function validateSearchFilters({ startDate, endDate, group, state = 'all' } = {}, { groups = ASSIGNMENT_GROUPS, states = STATE_FILTERS } = {}) {
  if (!isRealDate(String(startDate || '')) || !isRealDate(String(endDate || ''))) return { error: 'Choose a valid start and end date.' };
  if (startDate > endDate) return { error: 'The start date must be on or before the end date.' };
  if (group !== ALL_GROUPS && !groups.includes(group)) return { error: 'Choose an assignment group from the list.' };
  if (!Object.hasOwn(states, state)) return { error: 'Choose a valid state filter.' };
  return { filters: { startDate, endDate, group, state, stateQuery: states[state].query, groups: group === ALL_GROUPS ? groups : [group] } };
}

export function buildIncidentQuery({ startDate, endDate, groups, state = 'all', stateQuery = STATE_FILTERS[state]?.query }) {
  return [
    `opened_at>=javascript:gs.dateGenerate('${startDate}','00:00:00')`,
    `opened_at<=javascript:gs.dateGenerate('${endDate}','23:59:59')`,
    groups.length === 1 ? `assignment_group.name=${groups[0]}` : `assignment_group.nameIN${groups.join(',')}`,
    stateQuery,
    'ORDERBYDESCopened_at',
  ].filter(Boolean).join('^');
}

export function createServiceNowClient(config, fetchImpl = globalThis.fetch) {
  let statusCache = null;
  let liveEnabled = true;

  const isConfigured = () => Boolean(config.baseUrl && config.username && config.password);
  const isLiveEnabled = () => liveEnabled;
  const setLiveEnabled = enabled => {
    liveEnabled = Boolean(enabled);
    statusCache = null;
    return { liveEnabled };
  };
  const fields = () => (config.fields ? [...new Set([...config.fields.split(',').map(field => field.trim()).filter(Boolean), ...EXTRA_FIELDS])].join(',') : '');

  async function requestPage(params, baseUrl = config.baseUrl) {
    if (!liveEnabled) throw new ServiceNowError('Live ServiceNow mode is off. Turn it on to retrieve or update tickets.', 409);
    if (!isConfigured()) throw new ServiceNowError('ServiceNow credentials are not configured on the server.', 503);

    const url = new URL(baseUrl.replace(/\/+$/, ''));
    for (const [key, value] of Object.entries(params)) {
      if (value !== undefined && value !== '') url.searchParams.set(key, String(value));
    }

    let response;
    try {
      response = await fetchImpl(url, {
        headers: {
          Accept: 'application/json',
          Authorization: `Basic ${Buffer.from(`${config.username}:${config.password}`).toString('base64')}`,
        },
        signal: AbortSignal.timeout(config.timeoutMs),
      });
    } catch (error) {
      if (error?.name === 'TimeoutError') throw new ServiceNowError('ServiceNow request timed out. Try a shorter date range.', 504);
      throw new ServiceNowError('Unable to reach ServiceNow. Check network or VPN access.', 502);
    }

    if (response.status === 401 || response.status === 403) {
      throw new ServiceNowError('ServiceNow rejected the configured credentials.', 502);
    }
    if (!response.ok) throw new ServiceNowError(`ServiceNow returned HTTP ${response.status}.`, 502);

    let body;
    try {
      body = await response.json();
    } catch {
      throw new ServiceNowError('ServiceNow returned an invalid response.', 502);
    }
    if (!Array.isArray(body?.result)) throw new ServiceNowError('ServiceNow response is missing its record list.', 502);
    const total = Number.parseInt(response.headers?.get?.('x-total-count') ?? '', 10);
    return { records: body.result, total: Number.isFinite(total) ? total : null };
  }

  const request = async params => (await requestPage(params)).records;

  async function searchTable(baseUrl, query, fieldList) {
    const records = [];
    let total = null;
    let hasMore = false;
    for (let offset = 0; offset < config.searchMaxRecords; offset += config.pageSize) {
      const limit = Math.min(config.pageSize, config.searchMaxRecords - offset);
      const page = await requestPage({
        sysparm_query: query,
        sysparm_fields: fieldList,
        sysparm_limit: limit,
        sysparm_offset: offset,
        sysparm_display_value: 'all',
        sysparm_exclude_reference_link: 'true',
      }, baseUrl);
      total ??= page.total;
      records.push(...page.records);
      if (page.records.length < limit) break;
    }
    if (total === null && records.length === config.searchMaxRecords) {
      const probe = await requestPage({
        sysparm_query: query,
        sysparm_fields: 'sys_id',
        sysparm_limit: 1,
        sysparm_offset: records.length,
      }, baseUrl);
      hasMore = probe.records.length > 0;
    }
    return {
      records,
      total: total ?? records.length,
      truncated: hasMore || (total ?? records.length) > records.length,
      fetchedAt: new Date().toISOString(),
    };
  }

  const searchIncidents = filters => searchTable(config.baseUrl, buildIncidentQuery(filters), fields());

  async function searchIncidentResponseIncidents({ startDate, endDate, ticketId, includeResolutionFields = false } = {}) {
    if (includeResolutionFields || ticketId !== undefined) {
      if ((startDate && !isRealDate(startDate)) || (endDate && !isRealDate(endDate)) || Boolean(startDate) !== Boolean(endDate)) {
        throw new ServiceNowError('Choose a valid start date and end date.', 400);
      }
      if (startDate && endDate && startDate > endDate) {
        throw new ServiceNowError('The start date must be on or before the end date.', 400);
      }
    }
    const number = ticketId === undefined ? '' : String(ticketId).trim().toUpperCase();
    if (number && !/^[A-Z]{2,5}\d{5,12}$/.test(number)) throw new ServiceNowError('Enter a valid incident number.', 400);
    const records = [];
    const ids = new Set();
    let expectedTotal = null;
    const dateFilters = startDate && endDate
      ? `^opened_at>=javascript:gs.dateGenerate('${startDate}','00:00:00')^opened_at<=javascript:gs.dateGenerate('${endDate}','23:59:59')`
      : `^${INCIDENT_RESPONSE_OPENED_TODAY_QUERY}`;
    const numberFilter = number ? `^number=${number}` : '';
    const resolutionFields = includeResolutionFields
      ? ',description,priority,state,assigned_to,caller_id,cmdb_ci'
      : '';
    for (let offset = 0; ; offset += config.pageSize) {
      const page = await requestPage({
        sysparm_query: `active=true^assignment_group.name=${INCIDENT_RESPONSE_GROUP}${numberFilter}${dateFilters}^ORDERBYsys_id`,
        sysparm_fields: `sys_id,number,short_description,active,assignment_group,incident_state,opened_at${resolutionFields}`,
        sysparm_limit: config.pageSize,
        sysparm_offset: offset,
        sysparm_display_value: 'all',
        sysparm_exclude_reference_link: 'true',
      });
      if (page.total !== null) {
        if (expectedTotal !== null && expectedTotal !== page.total) {
          throw new ServiceNowError('The open incident list changed during retrieval. Reopen Incident Response to retry.', 409);
        }
        expectedTotal = page.total;
      }
      for (const record of page.records) {
        const id = readField(record, 'sys_id').value;
        if (!id || ids.has(id)) throw new ServiceNowError('Incident retrieval returned missing or repeated identifiers. The full list could not be verified.', 502);
        ids.add(id);
        records.push(record);
      }
      if (expectedTotal !== null && records.length > expectedTotal) {
        throw new ServiceNowError('Incident retrieval returned an inconsistent total. Reopen Incident Response to retry.', 502);
      }
      if (page.records.length < config.pageSize) {
        if (expectedTotal !== null && records.length !== expectedTotal) {
          throw new ServiceNowError('Incident retrieval is incomplete. No incidents have been handed off.', 502);
        }
        break;
      }
      if (expectedTotal !== null && records.length === expectedTotal) break;
    }
    return { records, total: records.length, truncated: false, fetchedAt: new Date().toISOString() };
  }

  async function findOpenIncidentForResolution({ ticketId, startDate, endDate } = {}) {
    const number = String(ticketId || '').trim().toUpperCase();
    if (!/^[A-Z]{2,5}\d{5,12}$/.test(number)) throw new ServiceNowError('Enter a valid incident number.', 400);
    const result = await searchIncidentResponseIncidents({
      ticketId: number, startDate, endDate, includeResolutionFields: true,
    });
    if (result.records.length !== 1) {
      throw new ServiceNowError(`${number} is not an open incident in ${INCIDENT_RESPONSE_GROUP} for the selected date range.`, 404);
    }
    return result.records[0];
  }

  async function searchTasks(filters, { expanded = false } = {}) {
    if (!config.taskUrl) throw new ServiceNowError('SERVICENOW_TASK_URL is not configured on the server.', 503);
    const scope = buildIncidentQuery(filters).replace('^ORDERBYDESCopened_at', '');
    const query = `${scope}^sys_class_nameINsc_task,incident_task`;
    const matches = await searchTable(config.taskUrl,
      `${query}^short_descriptionLIKE${filters.application}^ORparent.short_descriptionLIKE${filters.application}^ORDERBYDESCopened_at`,
      config.taskFields);
    const parents = [...new Set(matches.records.map(record => readField(record, 'parent').value).filter(Boolean))];
    const byId = new Map(matches.records.map(record => [readField(record, 'sys_id').value, record]));
    let truncated = matches.truncated;
    for (let index = 0; index < parents.length; index += ITEM_BATCH) {
      const related = await searchTable(config.taskUrl,
        `${query}^parentIN${parents.slice(index, index + ITEM_BATCH).join(',')}^ORDERBYDESCopened_at`, config.taskFields);
      truncated ||= related.truncated;
      for (const record of related.records) byId.set(readField(record, 'sys_id').value, record);
    }
    const allRecords = [...byId.values()].sort((a, b) => readField(b, 'opened_at').value.localeCompare(readField(a, 'opened_at').value));
    const records = allRecords.slice(0, config.searchMaxRecords);
    if (expanded) {
      for (const table of ['sc_task', 'incident_task']) {
        const ids = records.filter(record => readField(record, 'sys_class_name').value === table).map(record => readField(record, 'sys_id').value);
        const details = new Map();
        for (let index = 0; index < ids.length; index += ITEM_BATCH) {
          const page = await searchTable(tableUrl(table), `sys_idIN${ids.slice(index, index + ITEM_BATCH).join(',')}`, RETRIEVAL_TASK_FIELDS);
          if (page.truncated) throw new ServiceNowError('Expanded task fields are incomplete. Retrieval cannot proceed.', 502);
          for (const record of page.records) details.set(readField(record, 'sys_id').value, record);
        }
        for (const record of records.filter(row => readField(row, 'sys_class_name').value === table)) {
          const detail = details.get(readField(record, 'sys_id').value);
          if (!detail) throw new ServiceNowError('A selected task could not be expanded. It may have changed; retry retrieval.', 502);
          Object.assign(record, detail);
        }
      }
    }
    return {
      records,
      total: allRecords.length,
      truncated: truncated || allRecords.length > config.searchMaxRecords,
      fetchedAt: new Date().toISOString(),
    };
  }

  function tableUrl(table) {
    const url = new URL(config.taskUrl || config.baseUrl);
    url.pathname = url.pathname.replace(/\/[^/]+\/?$/, `/${table}`);
    return url.toString();
  }

  async function searchActiveUsers(employeeNumbers) {
    const identifiers = [...new Set(employeeNumbers.map(value => String(value ?? '').trim()).filter(Boolean))];
    if (identifiers.some(value => /[\^,\r\n]/.test(value))) throw new ServiceNowError('An employee identifier contains unsupported query characters.', 400);
    const users = new Map();
    let truncated = false;
    for (let index = 0; index < identifiers.length; index += ITEM_BATCH) {
      const page = await searchTable(tableUrl('sys_user'),
        `active=true^employee_numberIN${identifiers.slice(index, index + ITEM_BATCH).join(',')}^ORDERBYsys_id`,
        'sys_id,employee_number,user_name,name,active');
      truncated ||= page.truncated;
      for (const record of page.records) users.set(readField(record, 'sys_id').value, record);
    }
    return {
      records: [...users.values()].slice(0, config.searchMaxRecords),
      total: users.size,
      truncated: truncated || users.size > config.searchMaxRecords,
      fetchedAt: new Date().toISOString(),
    };
  }

  async function checkConnection({ force = false } = {}) {
    if (!liveEnabled) return { configured: isConfigured(), connected: false, liveEnabled: false, state: 'offline', message: 'Live ServiceNow mode is off.' };
    if (!isConfigured()) {
      return { configured: false, connected: false, liveEnabled: true, state: 'offline', message: 'ServiceNow credentials are not configured on the server.' };
    }
    if (!force && statusCache && Date.now() - statusCache.cachedAt < STATUS_CACHE_MS) return statusCache.value;

    let value;
    try {
      await request({ sysparm_fields: 'sys_id', sysparm_limit: 1 });
      value = { configured: true, connected: true, liveEnabled: true, checkedAt: new Date().toISOString() };
    } catch (error) {
      value = { configured: true, connected: false, liveEnabled: true, checkedAt: new Date().toISOString(), message: error.message };
    }
    statusCache = { value, cachedAt: Date.now() };
    return value;
  }

  async function findIncident(number) {
    const [record] = await request({
      sysparm_query: `number=${number}`,
      sysparm_fields: fields(),
      sysparm_limit: 1,
      sysparm_display_value: 'all',
      sysparm_exclude_reference_link: 'true',
    });
    return record || null;
  }

  async function findConfigurationItems(name) {
    const ciName = String(name || '').trim();
    if (!ciName || ciName.length > 200) throw new ServiceNowError('A configuration item name is required.', 400);
    const page = await requestPage({
      sysparm_query: `name=${safeValue(ciName)}`,
      sysparm_fields: 'sys_id,name,sys_class_name,operational_status,install_status',
      sysparm_limit: 2,
      sysparm_display_value: 'all',
      sysparm_exclude_reference_link: 'true',
    }, tableUrl('cmdb_ci'));
    return {
      records: page.records,
      total: page.total ?? page.records.length,
      truncated: page.total !== null && page.total > page.records.length,
      fetchedAt: new Date().toISOString(),
    };
  }

  async function searchRecentChanges(configurationItemId, limit = 10) {
    const id = safeValue(String(configurationItemId || '').trim());
    if (!id) throw new ServiceNowError('A configuration item identifier is required.', 400);
    const boundedLimit = Math.max(1, Math.min(50, limit));
    const page = await requestPage({
      sysparm_query: `cmdb_ci=${id}^ORDERBYDESCstart_date`,
      sysparm_fields: 'sys_id,number,short_description,state,start_date,end_date,cmdb_ci',
      sysparm_limit: boundedLimit,
      sysparm_display_value: 'all',
      sysparm_exclude_reference_link: 'true',
    }, tableUrl('change_request'));
    return {
      records: page.records,
      total: page.total ?? page.records.length,
      truncated: page.total !== null && page.total > page.records.length,
      fetchedAt: new Date().toISOString(),
    };
  }

  async function sendJson(method, url, body) {
    if (!liveEnabled) throw new ServiceNowError('Live ServiceNow mode is off. Turn it on before writing to ServiceNow.', 409);
    if (!isConfigured()) throw new ServiceNowError('ServiceNow credentials are not configured on the server.', 503);
    let response;
    try {
      response = await fetchImpl(url, {
        method,
        headers: {
          Accept: 'application/json',
          'Content-Type': 'application/json',
          Authorization: `Basic ${Buffer.from(`${config.username}:${config.password}`).toString('base64')}`,
        },
        body: JSON.stringify(body),
        signal: AbortSignal.timeout(config.timeoutMs),
      });
    } catch (error) {
      if (error?.name === 'TimeoutError') throw new ServiceNowError('ServiceNow write timed out. Verify the record before retrying.', 504);
      throw new ServiceNowError('Unable to reach ServiceNow. Check network or VPN access.', 502);
    }
    if (!response.ok) throw new ServiceNowError(`ServiceNow rejected the ${method} request with HTTP ${response.status}.`, 502);
    try {
      return (await response.json())?.result ?? {};
    } catch {
      throw new ServiceNowError('ServiceNow returned an invalid response.', 502);
    }
  }

  async function findSingle(table, query, fieldList, label) {
    const page = await searchTable(tableUrl(table), query, fieldList);
    if (page.records.length !== 1) {
      throw new ServiceNowError(`Expected exactly one ${label} in ServiceNow but found ${page.records.length}.`, 409);
    }
    return page.records[0];
  }

  const safeValue = value => {
    if (/[\^,\r\n]/.test(value)) throw new ServiceNowError('An identifier contains unsupported query characters.', 400);
    return value;
  };

  async function resolveAssignment({ group, user }) {
    const groupRecord = await findSingle('sys_user_group', `name=${safeValue(group)}`, 'sys_id,name', `assignment group "${group}"`);
    const userRecord = await findSingle('sys_user', `user_name=${safeValue(user)}`, 'sys_id,user_name', `user "${user}"`);
    return { groupId: readField(groupRecord, 'sys_id').value, userId: readField(userRecord, 'sys_id').value };
  }

  async function resolveIncidentReferences({ requestedBy, requestedFor }) {
    const [requestedByRecord, requestedForRecord] = await Promise.all([
      findSingle('sys_user', `user_name=${safeValue(requestedBy)}`, 'sys_id,user_name', `requested-by user "${requestedBy}"`),
      findSingle('sys_user', `user_name=${safeValue(requestedFor)}`, 'sys_id,user_name', `requested-for user "${requestedFor}"`),
    ]);
    return {
      requestedById: readField(requestedByRecord, 'sys_id').value,
      requestedForId: readField(requestedForRecord, 'sys_id').value,
    };
  }

  async function findTaskByNumber(number) {
    const record = await findSingle('task', `number=${safeValue(number)}`, 'sys_id,sys_class_name,number,parent,active', `task ${number}`);
    return {
      sysId: readField(record, 'sys_id').value,
      table: readField(record, 'sys_class_name').value,
      parent: readField(record, 'parent').value,
      active: readField(record, 'active').value,
    };
  }

  async function closeTask({ table, sysId, state, comment }) {
    const result = await sendJson('PATCH', `${tableUrl(table)}/${encodeURIComponent(sysId)}`,
      { state, close_notes: comment, work_notes: comment });
    return { number: readField(result, 'number').value, sysId };
  }

  async function createIncident({ shortDescription, description, workNotes, groupId, userId,
    requestedById, requestedForId, category, subcategory, extraFields = {} }) {
    const result = await sendJson('POST', tableUrl('incident'), {
      ...extraFields, short_description: shortDescription, description, caller_id: requestedById,
      u_requested_for: requestedForId, assignment_group: groupId, assigned_to: userId,
      category, subcategory,
      ...(workNotes ? { work_notes: workNotes } : {}),
    });
    return { number: readField(result, 'number').value, sysId: readField(result, 'sys_id').value };
  }

  async function createProblemRecord({ shortDescription, description, firstReportedBy, relatedIncident }) {
    const result = await sendJson('POST', tableUrl('problem'), {
      short_description: shortDescription,
      description: `${description}${relatedIncident ? `\nRelated incident: ${relatedIncident}` : ''}`,
      ...(firstReportedBy ? { first_reported_by: firstReportedBy } : {}),
    });
    return { number: readField(result, 'number').value, sysId: readField(result, 'sys_id').value };
  }

  async function getIncidentState(sysId) {
    const record = await findSingle('incident', `sys_id=${safeValue(sysId)}`, 'sys_id,number,state,incident_state,active,closed_at', `incident ${sysId}`);
    return {
      number: readField(record, 'number').value,
      state: readField(record, 'state').value,
      stateLabel: readField(record, 'state').display,
      active: readField(record, 'active').value,
      closedAt: readField(record, 'closed_at').value,
    };
  }

  async function updateIncident(ticketId, { workNotes, closeNotes }) {
    if (/[\^,\r\n]/.test(String(ticketId || ''))) throw new ServiceNowError('A valid incident number is required.', 400);
    const record = await findSingle('incident', `number=${safeValue(ticketId)}`, 'sys_id,number', `incident ${ticketId}`);
    const sysId = readField(record, 'sys_id').value;
    const journalUrl = tableUrl('sys_journal_field');
    if (workNotes) await sendJson('POST', journalUrl, { element_id: sysId, element: 'work_notes', value: workNotes });
    if (closeNotes) await sendJson('POST', journalUrl, { element_id: sysId, element: 'close_notes', value: closeNotes });
    return { number: ticketId, sysId, workNotes: Boolean(workNotes), closeNotes: Boolean(closeNotes) };
  }
  return {
    isConfigured, isLiveEnabled, setLiveEnabled, searchIncidents, findOpenIncidentForResolution,
    searchIncidentResponseIncidents, searchTasks, searchActiveUsers, findIncident, checkConnection,
    findConfigurationItems, searchRecentChanges,
    resolveAssignment, resolveIncidentReferences, findTaskByNumber, closeTask, createIncident,
    createProblemRecord, getIncidentState, updateIncident,
  };
}
