import { createHash } from 'node:crypto';
import { readFile, mkdir, rename, writeFile } from 'node:fs/promises';
import path from 'node:path';
import { toTaskRow } from '../lib/tasks.js';
import { readField } from '../lib/incidents.js';
import { RETRIEVAL_TASK_COLUMNS, UNMAPPED_TASK_FIELDS } from '../lib/taskFields.js';
import { cleanReconciliationInputs, parseUserList } from '../lib/reconciliation.js';
import { DECISION_WORKBOOKS, runDecision } from '../lib/decision.js';
import { buildOperations, closeTasks, createIncident, isCompleted, KINDS, validateAgentRules } from '../lib/serviceNowAgent.js';

function workflowError(message, status = 500) {
  return Object.assign(new Error(message), { status, expose: true });
}

async function loadPolicy(file, name) {
  let text;
  try {
    text = await readFile(file, 'utf8');
  } catch (error) {
    throw workflowError(`Cannot read ${name} rules (${error.code || 'read error'}).`);
  }
  let rules;
  try {
    rules = JSON.parse(text.match(/```json\s*([\s\S]*?)```/)?.[1] || '');
  } catch {
    throw workflowError(`${name} rules must contain a valid JSON policy block.`);
  }
  return { ...rules, hash: createHash('sha256').update(text).digest('hex') };
}

export async function loadRetrievalRules(file) {
  const rules = await loadPolicy(file, 'Data Retrieval');
  const { schedule: s, selection: f } = rules || {};
  if (rules?.version !== 2 || s?.enabled !== false ||
      f?.start !== '2025-06-01' || f.end !== '2026-08-15' ||
      f.assignmentGroup !== 'FINMGD-REQUEST-R-USA' || f.application !== '1099PRO' ||
      f.state !== 'open' || f.applicationMatch !== 'task-or-parent-short-description' ||
      f.includeSiblingTasks !== true || rules.inputs?.userList !== 'required-four-column-csv' ||
      rules.inputs.activeUsers !== 'active-employee-numbers-from-csv-and-tasks') {
    throw workflowError('Unsupported Data Retrieval policy. Restore the documented monthly 1099PRO policy.');
  }
  return rules;
}

async function loadReconciliationRules(file) {
  const rules = await loadPolicy(file, 'Reconciliation');
  if (rules.version !== 1 || rules.mode !== 'clean-only' || rules.csvIdentifier !== 'user_name' ||
      rules.taskIdentifier !== 'employee_number' || rules.activeUserIdentifier !== 'employee_number' ||
      rules.operation !== 'trim-edges' || rules.preserveCase !== true || rules.preserveDuplicates !== true ||
      rules.lookup !== false) throw workflowError('Unsupported Reconciliation policy. Restore the documented clean-only policy.');
  return rules;
}

async function loadDecisionRules(file) {
  const rules = await loadPolicy(file, 'Decision');
  if (rules.version !== 1 || rules.mode !== 'propose-only' || rules.taskIdentifier !== 'employee_number' ||
      rules.accessIdentifier !== 'user_name' || rules.activeUserIdentifier !== 'employee_number' ||
      rules.comparison !== 'trim-case-insensitive-text' || rules.notFoundComment !== 'User not found in the access list.' ||
      rules.inactiveEvidence !== 'absent-from-complete-active-snapshot' || rules.preserveAccessRows !== true ||
      rules.serviceNowWrites !== false) throw workflowError('Unsupported Decision policy. Restore the documented propose-only rules.');
  return rules;
}

async function loadServiceNowAgentRules(file) {
  const { hash, ...policy } = await loadPolicy(file, 'ServiceNow Agent');
  return { ...validateAgentRules(policy), hash };
}

export function retrievalPeriod(now, rules) {
  const { selection } = rules;
  return {
    key: selection.start.slice(0, 7),
    dueAt: now.toISOString(),
    filters: {
      startDate: selection.start,
      endDate: selection.end,
      group: selection.assignmentGroup,
      application: selection.application,
      state: selection.state,
      groups: [selection.assignmentGroup],
      stateQuery: 'active=true',
    },
  };
}

export async function createRetrievalWorkflow({ serviceNow, rulesFile, stateFile, reconciliationRulesFile = path.join(path.dirname(rulesFile), 'SELF_SERVICE_RECONCILIATION_RULES.md'), decisionRulesFile = path.join(path.dirname(rulesFile), 'SELF_SERVICE_DECISION_RULES.md'), now = () => new Date(), logger = console,
  serviceNowAgentRulesFile = path.join(path.dirname(rulesFile), 'SELF_SERVICE_SERVICENOW_AGENT_RULES.md') }) {
  let state;
  try {
    state = JSON.parse(await readFile(stateFile, 'utf8'));
    if (!state || typeof state.runs !== 'object' || Array.isArray(state.runs) || !state.runs) throw new Error('Invalid run state');
  } catch (error) {
    if (error.code !== 'ENOENT') throw new Error(`Cannot load Data Retrieval run state: ${error.message}`);
    state = { runs: {} };
  }
  state.uploads ??= {};
  let active = null;
  let automationTimer = null;

  async function persist() {
    await mkdir(path.dirname(stateFile), { recursive: true });
    const temporary = `${stateFile}.tmp`;
    await writeFile(temporary, JSON.stringify(state), { mode: 0o600 });
    await rename(temporary, stateFile);
  }

  let interrupted = false;
  for (const run of Object.values(state.runs)) {
    for (const operation of Object.values(run.serviceNowOps || {})) {
      if (operation.status === 'creating') {
        operation.status = 'failed';
        operation.error = 'Incident creation was interrupted by a server restart. Search ServiceNow for an existing incident before retrying.';
        interrupted = true;
      } else if (operation.status === 'closing') {
        operation.status = 'created';
        operation.error = 'Task closing was interrupted by a server restart. Check the list and retry; completed tasks are not repeated.';
        interrupted = true;
      }
    }
    if (run.decision?.status === 'running') {
      run.decision.status = 'failed';
      run.decision.error = 'Decision Agent was interrupted by a server restart. Retry is required.';
      interrupted = true;
    }
    if (run.reconciliation?.status === 'running') {
      run.reconciliation.status = 'failed';
      run.reconciliation.error = 'Reconciliation was interrupted by a server restart. Retry is required.';
      interrupted = true;
    }
    if (run.status !== 'running') continue;
    run.status = 'failed';
    run.error = 'Data Retrieval was interrupted by a server restart. Retry is required.';
    run.finishedAt = now().toISOString();
    interrupted = true;
  }
  if (interrupted) await persist();

  function decisionReady(run) {
    const decision = run?.decision;
    return run?.status === 'completed' && run.reconciliation?.status === 'completed' && decision?.status === 'completed' &&
      decision.userListHash === state.uploads[run.period]?.hash && decision.userListHash === run.userListHash &&
      decision.reconciliationFinishedAt === run.reconciliation.finishedAt && decision.reconciliationRulesHash === run.reconciliation.rulesHash;
  }

  async function status() {
    const rules = await loadRetrievalRules(rulesFile);
    const period = retrievalPeriod(now(), rules);
    const currentRun = state.runs[period.key] || null;
    const policyMatches = currentRun?.rulesHash === rules.hash &&
      JSON.stringify(currentRun.filters) === JSON.stringify(period.filters);
    const latestRun = Object.values(state.runs).sort((a, b) => b.startedAt.localeCompare(a.startedAt))[0] || null;
    return {
      period, currentRun, latestRun,
      retrievalRefreshRequired: Boolean(currentRun && !policyMatches),
      nextRunAt: null,
      serverTimeZone: Intl.DateTimeFormat().resolvedOptions().timeZone,
      scheduled: false,
      due: true,
      rulesFile: path.basename(rulesFile),
      reconciliationRulesFile: path.basename(reconciliationRulesFile),
      decisionRulesFile: path.basename(decisionRulesFile),
      userList: state.uploads[period.key] ? {
        fileName: state.uploads[period.key].fileName, total: state.uploads[period.key].rows.length,
        uploadedAt: state.uploads[period.key].uploadedAt,
      } : null,
      activeUserScope: 'Active ServiceNow users whose employee number matches a CSV User Name or a retrieved task Employee number; not the entire application or company roster.',
      unmappedTaskFields: UNMAPPED_TASK_FIELDS,
      serviceNowAgentRulesFile: path.basename(serviceNowAgentRulesFile),
      serviceNowAgent: decisionReady(currentRun) ? await describeServiceNowAgent(currentRun) : null,
      agents: [
        { name: 'Data Retrieval Agent', status: currentRun?.status || 'scheduled' },
        { name: 'Reconciliation Agent', status: currentRun?.status === 'completed' ? currentRun.reconciliation?.status || 'ready' : 'blocked' },
        { name: 'Decision Agent', status: currentRun?.status === 'completed' && currentRun.reconciliation?.status === 'completed' ? currentRun.decision?.status || 'ready' : 'blocked' },
        { name: 'ServiceNow Agent', status: decisionReady(currentRun) ? 'ready' : 'blocked' },
      ],
    };
  }

  async function execute(trigger) {
    const date = now();
    const rules = await loadRetrievalRules(rulesFile);
    const period = retrievalPeriod(date, rules);
    const previous = state.runs[period.key];
    const upload = state.uploads[period.key];
    if (previous?.status === 'completed' && previous.dataVersion === 2 && upload &&
        previous.rulesHash === rules.hash && previous.userListHash === upload.hash &&
        JSON.stringify(previous.filters) === JSON.stringify(period.filters)) {
      if (previous.reconciliation?.status !== 'completed') await reconcileRun(previous);
      else if (previous.decision?.status !== 'completed') await decideRun(previous);
      return status();
    }
    const run = {
      period: period.key, trigger, status: 'running', startedAt: date.toISOString(),
      finishedAt: null, error: '', rulesHash: rules.hash, filters: period.filters, result: null,
      dataVersion: 2, reconciliation: null,
    };
    if (previous?.dataVersion === 2 && previous.result && previous.rulesHash === rules.hash &&
        JSON.stringify(previous.filters) === JSON.stringify(period.filters) && !previous.result.source.truncated) {
      run.result = previous.result;
    }
    state.runs[period.key] = run;
    try {
      await persist();
      if (!run.result) {
        const result = await serviceNow.searchTasks(period.filters, { expanded: true });
        run.result = {
          total: result.records.length,
          tasks: result.records.map(toTaskRow),
          source: {
            label: `Data Retrieval Agent · ${period.filters.application} · ${period.filters.group} · ${period.filters.startDate} to ${period.filters.endDate}`,
            fetchedAt: result.fetchedAt,
            matched: result.total,
            truncated: result.truncated,
            filters: period.filters,
          },
          columns: RETRIEVAL_TASK_COLUMNS.map(({ sources, ...column }) => column),
        };
        if (result.truncated) throw workflowError('ServiceNow results are incomplete because the record limit was reached. Downstream agents remain blocked.', 502);
      }
      if (!upload) {
        run.status = 'awaiting-input';
        await persist();
        return status();
      }
      const activeUsers = await serviceNow.searchActiveUsers([
        ...run.result.tasks.map(row => row.employee_number),
        ...upload.rows.map(row => row.user_name),
      ]);
      run.activeUsers = activeUsers.records.map(record => ({
        sys_id: readField(record, 'sys_id').value,
        employee_number: readField(record, 'employee_number').value,
        user_name: readField(record, 'user_name').value,
        full_name: readField(record, 'name').display,
        active: readField(record, 'active').value,
      }));
      if (activeUsers.truncated) throw workflowError('The active-user list is incomplete because the record limit was reached. Reconciliation remains blocked.', 502);
      run.userList = upload.rows;
      run.userListHash = upload.hash;
      run.status = 'completed';
      run.finishedAt = now().toISOString();
      await persist();
    } catch (error) {
      run.status = 'failed';
      run.finishedAt = now().toISOString();
      run.error = error.expose ? error.message : 'Data Retrieval failed. Check the server logs before retrying.';
      logger.error('Data Retrieval Agent failed:', error);
      await persist();
      throw workflowError(run.error, error.status || 500);
    }
    await reconcileRun(run);
    return status();
  }

  async function reconcileRun(run) {
    run.decision = null;
    run.reconciliation = { status: 'running', startedAt: now().toISOString(), error: '' };
    try {
      await persist();
      const rules = await loadReconciliationRules(reconciliationRulesFile);
      const cleaned = cleanReconciliationInputs({ tasks: run.result.tasks, users: run.userList, activeUsers: run.activeUsers });
      run.reconciliation = {
        ...run.reconciliation, ...cleaned, rulesHash: rules.hash, status: 'completed', finishedAt: now().toISOString(),
      };
      await persist();
    } catch (error) {
      run.reconciliation.status = 'failed';
      run.reconciliation.error = error.expose ? error.message : 'Reconciliation failed. Check the server logs.';
      logger.error('Reconciliation Agent failed:', error);
      await persist();
      throw workflowError(run.reconciliation.error, error.status || 500);
    }
    await decideRun(run);
  }

  async function decideRun(run) {
    run.decision = { status: 'running', startedAt: now().toISOString(), error: '' };
    try {
      await persist();
      const rules = await loadDecisionRules(decisionRulesFile);
      const result = runDecision(run.reconciliation.datasets, rules);
      run.decision = {
        ...run.decision, ...result, status: 'completed', finishedAt: now().toISOString(),
        rulesHash: rules.hash, userListHash: run.userListHash,
        reconciliationFinishedAt: run.reconciliation.finishedAt, reconciliationRulesHash: run.reconciliation.rulesHash,
      };
      await persist();
    } catch (error) {
      run.decision.status = 'failed';
      run.decision.error = error.expose ? error.message : 'Decision Agent failed. Check the server logs.';
      logger.error('Decision Agent failed:', error);
      await persist();
      throw workflowError(run.decision.error, error.status || 500);
    }
  }

  function uploadUserList(buffer, fileName) {
    if (active) throw workflowError('An agent is running. Wait before replacing the user list.', 409);
    const rows = parseUserList(buffer, fileName);
    active = Promise.resolve().then(async () => {
      const rules = await loadRetrievalRules(rulesFile);
      const period = retrievalPeriod(now(), rules);
      state.uploads[period.key] = { rows, fileName, hash: createHash('sha256').update(buffer).digest('hex'), uploadedAt: now().toISOString() };
      const current = state.runs[period.key];
      if (current?.dataVersion === 2 && current.userListHash !== state.uploads[period.key].hash) {
        current.reconciliation = null;
        current.decision = null;
        current.status = 'awaiting-input';
        current.finishedAt = null;
        current.error = '';
      }
      await persist();
      if (current?.result && current.dataVersion === 2) return execute('csv-upload');
      return status();
    }).finally(() => { active = null; });
    return active;
  }

  function reconcile() {
    if (active) throw workflowError('An agent is already running.', 409);
    active = Promise.resolve().then(async () => {
      const rules = await loadRetrievalRules(rulesFile);
      const period = retrievalPeriod(now(), rules);
      const current = state.runs[period.key];
      if (current?.status !== 'completed' || !current.userList || !current.activeUsers ||
          current.userListHash !== state.uploads[period.key]?.hash) throw workflowError('Complete Data Retrieval and upload the user list first.', 409);
      await reconcileRun(current);
      return status();
    }).finally(() => { active = null; });
    return active;
  }

  async function exportDataset(name) {
    if (!['activeUsers', 'userList', 'tasks'].includes(name)) throw workflowError('Choose a valid reconciliation dataset.', 400);
    const current = (await status()).currentRun;
    if (current?.status !== 'completed' || current.reconciliation?.status !== 'completed' ||
        current.userListHash !== state.uploads[current.period]?.hash) throw workflowError('Complete Reconciliation before exporting.', 409);
    const dataset = current.reconciliation.datasets[name];
    return { generatedAt: current.reconciliation.finishedAt, sheets: [{ name: dataset.title, parts: [{ columns: dataset.columns, rows: dataset.rows }] }] };
  }

  function decide() {
    if (active) throw workflowError('An agent is already running.', 409);
    active = Promise.resolve().then(async () => {
      const current = (await status()).currentRun;
      if (current?.status !== 'completed' || current.reconciliation?.status !== 'completed' ||
          current.userListHash !== state.uploads[current.period]?.hash) throw workflowError('Complete current Data Retrieval and Reconciliation first.', 409);
      await decideRun(current);
      return status();
    }).finally(() => { active = null; });
    return active;
  }

  const operationStatus = saved => saved?.status || 'ready';

  async function describeServiceNowAgent(run) {
    try {
      const rules = await loadServiceNowAgentRules(serviceNowAgentRulesFile);
      const saved = run.serviceNowOps || {};
      return {
        writesEnabled: rules.writesEnabled, assignment: rules.assignment, error: '',
        operations: buildOperations(run.decision, rules).map(operation => ({
          kind: operation.kind, label: operation.label, counts: operation.counts, preview: operation.incident,
          taskNumbers: saved[operation.kind]?.taskNumbers || operation.taskNumbers,
          requireIncidentCompletion: operation.requireIncidentCompletion,
          status: operationStatus(saved[operation.kind]), error: saved[operation.kind]?.error || '',
          incident: saved[operation.kind]?.incident || null, incidentState: saved[operation.kind]?.incidentState || null,
          completed: Boolean(saved[operation.kind]?.incidentState && isCompleted(saved[operation.kind].incidentState, rules)),
          closeResults: saved[operation.kind]?.closeResults || {},
        })),
      };
    } catch (error) {
      return { writesEnabled: false, assignment: null, operations: [], error: error.expose ? error.message : 'Cannot read the ServiceNow Agent rules.' };
    }
  }

  // Every ServiceNow action runs under the shared `active` lock.
  function serviceNowAction(kind, task) {
    if (active) throw workflowError('An agent is already running.', 409);
    if (!KINDS.includes(kind)) throw workflowError('Choose a valid ServiceNow operation.', 400);
    active = Promise.resolve().then(async () => {
      const rules = await loadServiceNowAgentRules(serviceNowAgentRulesFile);
      const current = (await status()).currentRun;
      if (!decisionReady(current)) throw workflowError('Complete Decision Agent using the current Reconciliation inputs first.', 409);
      const operation = buildOperations(current.decision, rules).find(candidate => candidate.kind === kind);
      if (!operation) throw workflowError('There is nothing to process for this case.', 409);
      current.serviceNowOps ??= {};
      await task({ rules, current, operation, saved: current.serviceNowOps[kind] });
      return status();
    }).finally(() => { active = null; });
    return active;
  }

  const requireWrites = rules => {
    if (!rules.writesEnabled) throw workflowError('ServiceNow writes are disabled. Set "writesEnabled": true in the ServiceNow Agent rules file to allow them.', 403);
  };

  function createServiceNowIncident(kind) {
    return serviceNowAction(kind, async ({ rules, current, operation, saved }) => {
      requireWrites(rules);
      if (kind !== 'found') throw workflowError('Case 1 tasks are closed automatically and do not create an incident.', 400);
      if (saved?.incident) throw workflowError(`Incident ${saved.incident.number} was already created for this case.`, 409);
      const record = { status: 'creating', taskNumbers: operation.taskNumbers, error: '', startedAt: now().toISOString(), closeResults: {} };
      current.serviceNowOps[kind] = record;
      await persist();
      try {
        const incident = await createIncident({ operation, client: serviceNow, rules });
        Object.assign(record, { status: 'created', incident: { ...incident, createdAt: now().toISOString(), rulesHash: rules.hash } });
      } catch (error) {
        Object.assign(record, { status: 'failed', error: error.expose ? error.message : 'Incident creation failed. Check the server logs.' });
        logger.error('ServiceNow incident creation failed:', error);
      }
      await persist();
      if (record.status === 'failed') throw workflowError(record.error, 502);
    });
  }

  async function refreshIncident(record) {
    const incidentState = await serviceNow.getIncidentState(record.incident.sysId);
    record.incidentState = { ...incidentState, checkedAt: now().toISOString() };
    await persist();
    return record.incidentState;
  }

  async function closeOperation({ rules, current, operation, saved }) {
    const taskNumbers = saved?.taskNumbers || operation.taskNumbers;
    const record = saved || { taskNumbers, closeResults: {} };
    current.serviceNowOps[operation.kind] = record;
    Object.assign(record, { status: 'closing', error: '' });
    await persist();
    await closeTasks({
      operation: { ...operation, taskNumbers }, incidentNumber: record.incident?.number, client: serviceNow,
      results: record.closeResults, now, onProgress: persist,
    });
    const failed = Object.values(record.closeResults).some(result => result.status === 'failed');
    Object.assign(record, {
      status: failed ? 'failed' : 'closed',
      error: failed ? 'Some tasks could not be closed. S3OPS Agent will retry them on the next automation check.' : '',
      finishedAt: now().toISOString(),
    });
    await persist();
  }

  function automateServiceNow() {
    if (active) return active;
    active = Promise.resolve().then(async () => {
      const rules = await loadServiceNowAgentRules(serviceNowAgentRulesFile);
      const current = (await status()).currentRun;
      if (!rules.writesEnabled || !decisionReady(current)) return status();
      const operations = buildOperations(current.decision, rules);
      current.serviceNowOps ??= {};

      for (const operation of operations) {
        const saved = current.serviceNowOps[operation.kind];
        if (saved?.status === 'closed') continue;
        if (operation.kind === 'notFound') {
          await closeOperation({ rules, current, operation, saved });
          continue;
        }
        if (!saved?.incident) continue;
        const incidentState = await refreshIncident(saved);
        if (isCompleted(incidentState, rules)) {
          await closeOperation({ rules, current, operation, saved });
        }
      }
      return status();
    }).finally(() => { active = null; });
    return active;
  }
  async function exportDecision(name) {
    if (!Object.hasOwn(DECISION_WORKBOOKS, name)) throw workflowError('Choose a valid decision workbook.', 400);
    const current = (await status()).currentRun;
    const decision = current?.decision;
    if (current?.status !== 'completed' || current.reconciliation?.status !== 'completed' || decision?.status !== 'completed' ||
        decision.userListHash !== state.uploads[current.period]?.hash || decision.userListHash !== current.userListHash ||
        decision.reconciliationFinishedAt !== current.reconciliation.finishedAt || decision.reconciliationRulesHash !== current.reconciliation.rulesHash) {
      throw workflowError('Complete Decision Agent using the current Reconciliation inputs before exporting.', 409);
    }
    const workbook = DECISION_WORKBOOKS[name];
    return {
      fileName: workbook.fileName,
      analysis: {
        generatedAt: decision.finishedAt,
        sheets: workbook.sheets.map(sheet => {
          const dataset = decision.datasets[sheet.dataset];
          const selectedColumns = sheet.columns
            ? sheet.columns.map(key => dataset.columns.find(column => column.key === key))
            : dataset.columns;
          return {
            name: sheet.name,
            parts: [{
              columns: selectedColumns,
              rows: dataset.rows,
              mergeOn: sheet.mergeOn,
              mergeColumns: sheet.mergeColumns,
            }],
          };
        }),
      },
    };
  }

  function run(trigger = 'manual') {
    if (active) return active;
    active = Promise.resolve().then(() => execute(trigger)).finally(() => { active = null; });
    return active;
  }

  async function tick() {
    const rules = await loadRetrievalRules(rulesFile);
    if (!rules.schedule.enabled) return;
  }

  function start() {
    if (automationTimer) return;
    const automate = () => automateServiceNow().catch(error => logger.error('ServiceNow automation:', error));
    automationTimer = setInterval(automate, 5000);
    automationTimer.unref();
    void automate();
  }

  function stop() {
    clearInterval(automationTimer);
    automationTimer = null;
  }

  return { status, run, tick, start, stop, uploadUserList, reconcile, exportDataset, decide, exportDecision, createServiceNowIncident, automateServiceNow };
}
