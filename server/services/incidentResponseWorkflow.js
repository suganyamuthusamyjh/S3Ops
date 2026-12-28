import * as fs from 'node:fs/promises';
import path from 'node:path';
import { randomUUID } from 'node:crypto';
import { readField } from '../lib/incidents.js';
import { INCIDENT_RESPONSE_GROUP } from './servicenow.js';
import { rootDir } from '../config.js';
import {
  assertMemberName, isWithin, loadCodeAgentRules, prepareIncidentSources, SQL_RETURN_CODE, writeIncidentOverrides,
} from '../lib/incidentOverrides.js';
import {
  INCIDENT_RESPONSE_AGENT_NAMES,
  InvestigationOrchestrator,
  MetadataLoader,
} from './incidentResponseAgents.js';
import { createBedrockInvocation } from '../config/bedrock_config.js';

export const INCIDENT_RESPONSE_INPUTS = {
  codebasePath: path.join(rootDir, 'LCS', 'LCS - codebase'),
  logsPath: path.join(rootDir, 'LCS', 'Logs'),
  assignmentGroup: INCIDENT_RESPONSE_GROUP,
  activeOnly: true,
  priorityIncident: 'INC08841255',
};
export { SQL_RETURN_CODE };
export const NON_SQL_MESSAGE = 'This incident is not related to SQL Exception error. Please look into it.';

const STAGES = [
  ['Input', 'Fetch active incidents opened today for the fixed assignment group.'],
  ['Intent Agent', 'Select COMM incidents and extract each Job Name.'],
  ['Log Analysis Agent', 'Inspect the newest TXT log and its Return Code column.'],
  ['GitHub Agent', 'Locate the PROC or log-header JCL and its failing step.'],
  ['Code Modification Agent', 'Create override JCL and adjust only prior GDG generations reused after the restart boundary.'],
  ['Communication Agent', 'Not implemented in this phase.'],
  ['SNOW Agent', 'Not implemented in this phase. No ticket updates.'],
];

class WorkflowError extends Error {
  constructor(message) {
    super(message);
    this.expose = true;
  }
}

export function extractJobName(description) {
  const fields = [...description.matchAll(/\bJob\s+Name\s*:/gi)];
  if (fields.length !== 1) throw new WorkflowError('Expected exactly one Job Name: field in the short description.');
  const job = description.slice(fields[0].index + fields[0][0].length).trim().split(/\s+/)[0];
  assertMemberName(job, 'Job Name');
  return job;
}

export function analyzeReturnCodes(text) {
  const lines = text.split(/\r\n|\r|\n/).map(line => line.replace(/^%/, ''));
  const matches = [];
  let columns = null;
  let foundHeader = false;
  let rowCount = 0;
  for (let index = 0; index < lines.length; index++) {
    const line = lines[index];
    if (/^Step Name\s+Proc Step\s+Return Code\s+Sequence\b/.test(line)) {
      columns = {
        proc: line.indexOf('Proc Step'),
        code: line.indexOf('Return Code'),
        sequence: line.indexOf('Sequence'),
        bytes: line.indexOf('Bytes Read'),
      };
      if (columns.bytes < columns.sequence) throw new WorkflowError('The log Return Code table has invalid column headers.');
      foundHeader = true;
      continue;
    }
    if (!columns) continue;
    if (!line.trim() || /^-+$/.test(line.trim())) {
      columns = null;
      continue;
    }
    const returnCode = line.slice(columns.code, columns.sequence).trim();
    const sequence = line.slice(columns.sequence, columns.bytes).trim();
    if (!returnCode || !/^\d+$/.test(sequence)) {
      throw new WorkflowError(`The log Return Code table has an invalid row at line ${index + 1}.`);
    }
    rowCount++;
    if (returnCode === SQL_RETURN_CODE) {
      matches.push({
        lineNumber: index + 1,
        stepName: line.slice(0, columns.proc).trim(),
        procStep: line.slice(columns.proc, columns.code).trim(),
        returnCode,
        line: line.trimEnd(),
      });
    }
  }
  if (!foundHeader) throw new WorkflowError('The log is missing a Return Code table header.');
  if (!rowCount) throw new WorkflowError('The log Return Code table has no readable rows.');
  return matches;
}

async function latestLog(logsPath, jobName, io) {
  const root = await io.realpath(logsPath);
  const folder = await io.realpath(path.join(root, jobName));
  if (!isWithin(root, folder)) throw new WorkflowError('The job folder resolves outside the configured log root.');
  const entries = await io.readdir(folder, { withFileTypes: true });
  const files = [];
  for (const entry of entries.filter(item => item.isFile() && /\.txt$/i.test(item.name))) {
    const filePath = await io.realpath(path.join(folder, entry.name));
    if (!isWithin(folder, filePath)) throw new WorkflowError('A log file resolves outside the job folder.');
    const stats = await io.stat(filePath);
    files.push({ filePath, modifiedMs: stats.mtimeMs, modifiedAt: stats.mtime.toISOString() });
  }
  if (!files.length) throw new WorkflowError(`No TXT log files were found for job ${jobName}.`);
  files.sort((a, b) => b.modifiedMs - a.modifiedMs);
  if (files.length > 1 && files[0].modifiedMs === files[1].modifiedMs) {
    throw new WorkflowError(`Multiple TXT logs share the newest modification time for job ${jobName}.`);
  }
  return files[0];
}

export function createIncidentResponseWorkflow({
  serviceNow, inputs = INCIDENT_RESPONSE_INPUTS, io = fs, logger = console,
  metadataWorkbookPath = path.join(rootDir, 'server', 'data', 'incident_metadata.xlsx'),
  rulesFiles = {
    github: path.join(rootDir, 'server', 'context', 'INCIDENT_RESPONSE_GITHUB_RULES.md'),
    codeModification: path.join(rootDir, 'server', 'context', 'INCIDENT_RESPONSE_CODE_MODIFICATION_RULES.md'),
  },
}) {
  let current = null;
  let inFlight = null;
  const orchestrators = new Map();
  const bedrock = createBedrockInvocation();
  const metadata = new MetadataLoader({ workbookPath: metadataWorkbookPath, bedrock });

  function status() {
    return structuredClone({
      inputs,
      rulesFiles: { github: path.basename(rulesFiles.github), codeModification: path.basename(rulesFiles.codeModification) },
      run: current,
      incidentResponseAgents: INCIDENT_RESPONSE_AGENT_NAMES.map(name => ({
        name,
        status: 'configured',
        responsibility: name === 'InvestigationOrchestrator'
          ? 'Coordinates intent resolution, phases, gates and post-resolution agents.'
          : `Incident Response agent: ${name}.`,
      })),
      agents: STAGES.map(([name, description], index) => ({
        name, description,
        status: index < 5 ? (current?.stages[index] || (index === 0 ? 'ready' : 'blocked')) : 'not-implemented',
      })),
    });
  }

  function errorMessage(error) {
    if (!error?.expose && !error?.code) logger.error(error);
    return error?.expose ? error.message
      : error?.code ? `Unable to access incident files (${error.code}). Check log, source and output paths and permissions.`
        : 'Unexpected Incident Response error. Check the server logs.';
  }

  function skipIncident(row, error) {
    row.status = 'failed';
    row.message = errorMessage(error);
  }

  async function execute(filters) {
    let stage = 0;
    try {
      const result = await serviceNow.searchIncidentResponseIncidents(filters);
      if (result.truncated || result.total !== result.records.length) {
        throw new WorkflowError('Incident retrieval is incomplete. No incidents have been handed off.');
      }
      current.fetchedAt = result.fetchedAt;
      current.incidents = result.records.map(record => ({
        sysId: readField(record, 'sys_id').value,
        number: readField(record, 'number').display,
        shortDescription: readField(record, 'short_description').display,
        status: 'pending',
        message: 'Not processed yet.',
        processExplanation: [],
      }));
      const priorityIndex = current.incidents.findIndex(row => row.number === inputs.priorityIncident);
      current.priorityIncidentFound = priorityIndex >= 0;
      if (priorityIndex > 0) {
        const [priority] = current.incidents.splice(priorityIndex, 1);
        current.incidents.unshift(priority);
      }
      current.stages[0] = 'completed';
      const visited = new Set();
      const errors = new Set();
      const beginStage = (index, row, message) => {
        stage = index;
        visited.add(index);
        current.stages[index] = 'running';
        row.currentAgent = STAGES[index][0];
        row.status = 'running';
        row.message = message;
      };
      const explain = (row, agent, decision, title, details) => {
        row.processExplanation.push({ agent, decision, title, details });
      };
      for (const row of current.incidents) {
        try {
          beginStage(1, row, 'Checking COMM intent and Job Name.');
          if (!/COMM/i.test(row.shortDescription)) {
            row.status = 'skipped';
            row.message = 'Short description does not contain COMM.';
            explain(row, 'Intent Agent', 'excluded', 'No COMM application marker',
              'Short description does not contain COMM, so this incident stops before log access.');
            continue;
          }
          row.jobName = extractJobName(row.shortDescription);
          explain(row, 'Intent Agent', 'continue', 'COMM incident selected',
            `Job ${row.jobName} was extracted from the short description.`);
          beginStage(2, row, 'Reading the latest job log.');
          const log = await latestLog(inputs.logsPath, row.jobName, io);
          row.logPath = log.filePath;
          row.logModifiedAt = log.modifiedAt;
          explain(row, 'Log Analysis Agent', 'log-selected', 'Latest TXT log selected',
            `${log.filePath} was selected by modification time (${log.modifiedAt}).`);
          const logText = await io.readFile(log.filePath, 'utf8');
          const matches = analyzeReturnCodes(logText);
          row.evidence = matches;
          row.returnCode = matches.length ? SQL_RETURN_CODE : '';
          if (!matches.length) {
            row.status = 'not-sql';
            row.message = NON_SQL_MESSAGE;
            explain(row, 'Log Analysis Agent', 'stop', 'No exact Return Code match',
              `No row contains the exact Return Code cell ${SQL_RETURN_CODE}. This incident stops; the next incident will be attempted.`);
            continue;
          }
          explain(row, 'Log Analysis Agent', 'continue', 'Exact ABEND row found',
            matches.map(match => `Log line ${match.lineNumber}: Step Name ${match.stepName || '(blank)'}, Proc Step ${match.procStep}, Return Code ${match.returnCode}.`).join(' '));
          row.codebasePath = inputs.codebasePath;
          beginStage(3, row, 'Locating the PROC/JCL and failing source step.');
          const githubRules = await loadCodeAgentRules(rulesFiles.github, 'GitHub Agent', io);
          row.ruleHashes = { github: githubRules.hash };
          const sources = await prepareIncidentSources({
            codebasePath: inputs.codebasePath, evidence: matches, logText, rules: githubRules, io,
          });
          row.sources = sources.map(({ content, fullContent, ...metadata }) => metadata);
          explain(row, 'GitHub Agent', 'continue', 'Restart source and boundary selected',
            sources.map(source => `${source.sourceType} ${source.memberName}, failing statement from source line ${source.startLine}; `
              + `job JCL ${source.jobJclPath}${source.procInvocationLine ? `, PROC invocation at line ${source.procInvocationLine}` : ''}.`)
              .join(' '));
          beginStage(4, row, 'Creating Override Library JCL files.');
          const modificationRules = await loadCodeAgentRules(rulesFiles.codeModification, 'Code Modification Agent', io);
          row.ruleHashes.codeModification = modificationRules.hash;
          row.overrides = await writeIncidentOverrides({ codebasePath: inputs.codebasePath, sources, rules: modificationRules, io });
          row.status = 'override-created';
          row.message = `${row.overrides.length} override file(s) created or reused. Original PROC/JCL and logs are unchanged.`;
          explain(row, 'Code Modification Agent', 'complete', 'Restart-aware GDG override prepared',
            row.overrides.map(output => {
              const changed = output.gdgChanges?.map(item => `${item.base} at line ${item.line} to (0)`).join(', ') || 'none';
              const retained = output.retainedGdgReferences?.map(item => `${item.base} at line ${item.line} kept as (+1) because ${item.reason}`).join(', ') || 'none';
              const parameters = output.resolvedParameterCount
                ? `${output.resolvedParameterCount} PROC symbolic parameter(s) resolved`
                : 'no PROC symbolic parameters required';
              const keywords = output.executionKeywords?.length
                ? `execution keywords carried: ${output.executionKeywords.map(item => `${item.name}=${item.value}`).join(', ')}`
                : 'no invocation execution keywords to carry';
              return `${output.outputPath} (${output.status}); complete job JCL for ${output.jobName}; ${parameters}; ${keywords}; changed to (0): ${changed}; retained as (+1): ${retained}.`;
            }).join(' '));
        } catch (error) {
          skipIncident(row, error);
          row.failedAgent = STAGES[stage][0];
          errors.add(stage);
          explain(row, STAGES[stage][0], 'skip', 'Incident processing skipped',
            `${row.message} Processing continues with the next incident.`);
        }
      }
      for (let index = 1; index < 5; index++) {
        current.stages[index] = errors.has(index) ? 'completed-with-errors' : visited.has(index) ? 'completed' : 'not-applicable';
      }
      current.status = current.incidents.some(row => row.status === 'failed') ? 'completed-with-errors' : 'completed';
    } catch (error) {
      current.error = errorMessage(error);
      current.stages[stage] = 'failed';
      current.status = 'failed';
      for (const row of current.incidents.filter(item => ['pending', 'running'].includes(item.status))) {
        row.status = 'unprocessed';
        row.message = 'Not processed: the workflow stopped after an error.';
      }
    } finally {
      current.finishedAt = new Date().toISOString();
    }
  }

  function start(filters = {}) {
    if (inFlight) return status();
    const DATE = /^\d{4}-\d{2}-\d{2}$/;
    const today = new Date();
    const defaultDate = [
      today.getFullYear(),
      String(today.getMonth() + 1).padStart(2, '0'),
      String(today.getDate()).padStart(2, '0'),
    ].join('-');
    const startDate = String(filters.startDate || defaultDate).trim();
    const endDate = String(filters.endDate || defaultDate).trim();
    if (!DATE.test(startDate) || !DATE.test(endDate)) {
      return {
        ...status(),
        run: null,
        error: 'Choose a valid start date and end date.',
      };
    }
    if (startDate > endDate) {
      return {
        ...status(),
        run: null,
        error: 'The start date must be on or before the end date.',
      };
    }
    current = {
      id: randomUUID(), status: 'running', startedAt: new Date().toISOString(),
      stages: ['running', 'blocked', 'blocked', 'blocked', 'blocked'], incidents: [],
      filters: { startDate, endDate },
    };
    inFlight = execute({ startDate, endDate }).finally(() => { inFlight = null; });
    return status();
  }

  function createOrchestrator(ticket) {
    const orchestrator = new InvestigationOrchestrator({
      metadata, bedrock, serviceNow, logger,
      broadcast: event => {
        if (!current) return;
        current.agentEvents = [...(current.agentEvents || []), { ...event, at: new Date().toISOString() }].slice(-500);
      },
    });
    orchestrators.set(ticket.ticketId || ticket.number || ticket.id, orchestrator);
    return orchestrator;
  }

  async function notifyAgentFeedback(type, ticketId, payload) {
    const orchestrator = orchestrators.get(ticketId);
    if (!orchestrator) throw new WorkflowError(`No active incident investigation found for ${ticketId}.`);
    orchestrator.notifyFeedback(type, ticketId, payload);
    return { accepted: true, ticketId, type };
  }

  return { start, status, createOrchestrator, notifyAgentFeedback };
}
