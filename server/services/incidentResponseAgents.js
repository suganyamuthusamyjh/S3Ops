import { randomUUID } from 'node:crypto';
import path from 'node:path';
import { promisify } from 'node:util';
import { execFile } from 'node:child_process';
import * as fs from 'node:fs/promises';
import ExcelJS from 'exceljs';

const execFileAsync = promisify(execFile);

export const INCIDENT_RESPONSE_AGENT_NAMES = [
  'InvestigationOrchestrator',
  'MetadataLoader',
  'TriageAgent',
  'IncidentHistoryAgent',
  'ChangeCalendarAgent',
  'DiagnosticAgent',
  'BedrockDiagnosticAgent',
  'LogAnalysisAgent',
  'DBQueryAgent',
  'ConfigurationItemAgent',
  'SimilarResolutionAgent',
  'ScriptExecutionAgent',
  'ResolutionAgent',
  'ServiceNowUpdateAgent',
  'NotificationAgent',
  'KnowledgeBaseAgent',
  'ProblemRecordAgent',
  'PostMortemAgent',
  'JIRAAgent',
];

function readAgentField(record, name) {
  const field = record?.[name];
  if (field && typeof field === 'object') return String(field.display_value ?? field.value ?? '');
  return String(field ?? '');
}

export class AgentError extends Error {
  constructor(message, agent, code = 'AGENT_ERROR') {
    super(message);
    this.name = 'AgentError';
    this.agent = agent;
    this.code = code;
  }
}

export function createLogger(logger = console) {
  return {
    info: (agent, message, fields = {}) => logger.info?.(`[IncidentResponse:${agent}] ${message}`, fields),
    warn: (agent, message, fields = {}) => logger.warn?.(`[IncidentResponse:${agent}] ${message}`, fields),
    error: (agent, message, fields = {}) => logger.error?.(`[IncidentResponse:${agent}] ${message}`, fields),
  };
}

export function createInvestigationContext(ticket = {}) {
  const investigationIssue = String(ticket.investigationIssue || '').trim();
  const incidentDescription = [ticket.description, ...(investigationIssue ? [ticket.details] : [])]
    .map(value => String(value || '').trim())
    .filter(Boolean);
  return {
    originalTicketId: ticket.ticketId || ticket.number || ticket.id || '',
    ticketId: ticket.ticketId || ticket.number || ticket.id || '',
    description: [
      ...incidentDescription,
      ...(investigationIssue ? [`Analyst investigation request: ${investigationIssue}`] : []),
    ].join('\n\n'),
    investigationIssue,
    priority: ticket.priority || '',
    servicenowSource: Boolean(ticket.servicenowSource),
    hypotheses: [],
    diagnosticSteps: [],
    confirmedHypothesis: null,
    sopCode: '',
    similarIncidents: [],
    configurationItemName: ticket.configurationItem || ticket.cmdb_ci || '',
    configurationItem: null,
    resolutionSteps: [],
    scriptName: '',
    scriptOutput: null,
    promptProblemRecord: false,
    problemRecordConfirmed: false,
    fixVerified: null,
    fallbackUsed: false,
  };
}

function normalizedConfidence(value) {
  const raw = String(value ?? '').trim();
  if (!raw) return null;
  const numeric = Number(raw.replace(/%$/, ''));
  if (!Number.isFinite(numeric)) return null;
  return Math.max(0, Math.min(1, raw.endsWith('%') || numeric > 1 ? numeric / 100 : numeric));
}

export class MetadataLoader {
  constructor({ workbookPath, bedrock, env = process.env } = {}) {
    this.workbookPath = workbookPath;
    this.bedrock = bedrock;
    this.env = env;
  }

  async reload() {
    if (!this.workbookPath) return { intents: [], hypotheses: [], steps: [], resolutions: [], aliases: [], similar: [] };
    const workbook = new ExcelJS.Workbook();
    try {
      await workbook.xlsx.readFile(this.workbookPath);
    } catch (error) {
      if (error.code === 'ENOENT') {
        this.cache = { intents: [], hypotheses: [], steps: [], resolutions: [], aliases: [], similar: [] };
        return this.cache;
      }
      throw error;
    }
    const sheet = name => workbook.getWorksheet(name);
    const rows = (name) => {
      const worksheet = sheet(name);
      if (!worksheet) return [];
      const headers = [];
      worksheet.getRow(1).eachCell((cell, col) => headers[col] = String(cell.value ?? '').trim());
      const result = [];
      for (let rowNumber = 2; rowNumber <= worksheet.rowCount; rowNumber++) {
        const row = worksheet.getRow(rowNumber);
        const values = {};
        for (let col = 1; col < headers.length; col++) {
          const header = headers[col];
          if (!header) continue;
          const cell = row.getCell(col);
          const value = cell.text || (cell.value == null ? '' : String(cell.value));
          values[header] = String(value).trim();
        }
        if (Object.values(values).some(Boolean)) result.push(values);
      }
      return result;
    };
    this.cache = {
      intents: rows('Intents'),
      intentMap: rows('Incident_Intent_Map'),
      aliases: rows('Intent_Aliases'),
      hypotheses: rows('Hypotheses'),
      steps: rows('Diagnostic_Steps'),
      resolutions: rows('Resolutions'),
      similar: rows('Similar_Incidents'),
    };
    return this.cache;
  }

  async ensureLoaded() {
    if (!this.cache) await this.reload();
  }

  async resolveEffectiveTicketId(context) {
    await this.ensureLoaded();
    const raw = context.originalTicketId || context.ticketId || '';
    const upper = raw.toUpperCase();
    const map = this.cache?.intentMap || [];
    const exact = map.find(row => String(row.incident_id || row.ticket_id || row.incident || '').toUpperCase() === upper);
    if (exact) return String(exact.intent || exact.intent_key || '').trim();
    const intents = this.cache?.intents || [];
    const intentKeys = intents.map(row => String(row.intent || row.intent_key || row.key || '').toUpperCase()).filter(Boolean);
    if (intentKeys.includes(upper)) return upper;
    const description = String(context.description || '').toUpperCase();
    for (const row of this.cache?.aliases || []) {
      const alias = String(row.alias || row.phrase || '').toUpperCase();
      if (alias && description.includes(alias)) return String(row.intent || row.intent_key || '').trim();
    }
    for (const key of intentKeys.filter(key => key !== 'DEFAULT')) {
      if (description.includes(key)) return key;
    }
    if (!await this.hasSpecificMetadata(raw, context.description)) {
      const classified = await this.classifyIntentWithBedrock(raw, context.description);
      if (classified) return classified;
    }
    return '';
  }

  async hasSpecificMetadata(ticketId, description) {
    await this.ensureLoaded();
    const key = String(ticketId || '').toUpperCase();
    if (!(this.cache?.intents || []).some(row =>
      String(row.intent || row.intent_key || '').toUpperCase() === key)) return false;
    return [
      this.cache?.hypotheses,
      this.cache?.steps,
      this.cache?.resolutions,
    ].some(rows => rows.some(row => String(row.intent || row.intent_key || '').toUpperCase() === key));
  }

  async classifyIntentWithBedrock(ticketId, description) {
    await this.ensureLoaded();
    if (!this.bedrock) return '';
    const intents = (this.cache?.intents || [])
      .filter(row => String(row.intent || row.intent_key || '').toUpperCase() !== 'DEFAULT')
      .map(row => `${row.intent || row.intent_key}: ${row.display_name || ''} ${row.description || ''}`.trim());
    const result = await this.bedrock({
      ticketId, description, intents,
      modelId: this.env.AWS_BEDROCK_MODEL_ID || 'us.anthropic.claude-sonnet-4-20250514-v1:0',
      region: this.env.AWS_REGION || 'us-west-2',
      temperature: 0.1,
    });
    if (!result || Number(result.confidence) < 0.70) return '';
    const valid = (this.cache?.intents || []).some(row =>
      String(row.intent || row.intent_key || '').toUpperCase() === String(result.intent || '').toUpperCase());
    return valid ? String(result.intent).toUpperCase() : '';
  }

  getIntent(intent) {
    return (this.cache?.intents || []).find(row =>
      String(row.intent || row.intent_key || '').toUpperCase() === String(intent || '').toUpperCase());
  }

  getSop(intent) { return this.getIntent(intent)?.sop_code || ''; }
  getSimilarIncidents(intent) {
    const ticket = String(intent || '').toUpperCase();
    return (this.cache?.similar || []).filter(row =>
      String(row.intent || row.intent_key || '').toUpperCase() === ticket)
      .flatMap(row => [
        row.similar_incident_1,
        row.similar_incident_2,
        row.similar_incident_3,
      ])
      .map(value => String(value || '').trim())
      .filter(Boolean)
      .slice(0, 3);
  }
  getHypotheses(intent) {
    return (this.cache?.hypotheses || []).filter(row =>
      String(row.intent || row.intent_key || '').toUpperCase() === String(intent || '').toUpperCase())
      .map(row => ({
        hypothesisId: row.hypothesis_id,
        title: row.title || row.hypothesis,
        description: row.description || '',
        confidence: normalizedConfidence(row.confidence_score),
        status: 'pending',
      }));
  }
  getDiagnosticSteps(intent) {
    return (this.cache?.steps || []).filter(row =>
      String(row.intent || row.intent_key || '').toUpperCase() === String(intent || '').toUpperCase())
      .map(row => ({ hypothesisId: row.hypothesis_id, queryType: row.query_type || row.type || 'db', query: row.query || '', simulatedResult: row.expected_result || row.simulated_result || '', status: row.status || 'pending' }));
  }
  getResolutionForHypothesis(intent, hypothesisId) {
    const rows = (this.cache?.resolutions || []).filter(row =>
      String(row.intent || row.intent_key || '').toUpperCase() === String(intent || '').toUpperCase());
    if (hypothesisId) {
      const match = rows.find(row => String(row.applies_when || '').includes(hypothesisId));
      if (match) return { text: match.resolution_text || match.text || '', scriptName: match.script_name || '' };
    }
    return rows.length ? { text: rows[0].resolution_text || rows[0].text || '', scriptName: rows[0].script_name || '' } : { text: '', scriptName: '' };
  }
  getScriptForHypothesis(intent, hypothesisId) {
    return this.getResolutionForHypothesis(intent, hypothesisId).scriptName || '';
  }
}

export class TriageAgent {
  constructor({ metadata, broadcast = () => {}, logger = console } = {}) {
    this.metadata = metadata; this.broadcast = broadcast; this.logger = logger;
  }
  async run(context) {
    if (!context.originalTicketId || !context.description) throw new AgentError('Ticket ID and description are required.', 'TriageAgent');
    const intent = context.ticketId;
    context.sopCode = this.metadata?.getSop(intent) || '';
    context.similarIncidents = (this.metadata?.getSimilarIncidents(intent) || []).filter(id => id !== context.originalTicketId);
    this.broadcast({ type: 'evidence_card', title: context.sopCode ? `SOP Code Found: ${context.sopCode}` : 'SOP Warning', content: context.sopCode ? `${context.sopCode}.docx` : 'No existing SOP found - AI (Bedrock) will generate diagnostic hypotheses' });
    if (context.similarIncidents.length) this.broadcast({ type: 'evidence_card', title: 'Similar Incidents', content: context.similarIncidents.join(', ') });
    return context;
  }
}

export class IncidentHistoryAgent {
  async run(context) {
    context.incidentHistory = { intent: context.ticketId, similarIncidentIds: [...(context.similarIncidents || [])] };
    return context;
  }
}

export class ChangeCalendarAgent {
  constructor({ serviceNow, broadcast = () => {} } = {}) { this.serviceNow = serviceNow; this.broadcast = broadcast; }
  async run(context) {
    const ciId = context.configurationItem?.sysId;
    if (!ciId || typeof this.serviceNow?.searchRecentChanges !== 'function') {
      context.changeCorrelation = { checked: false, changes: [], reason: 'A linked configuration item or ServiceNow change lookup is unavailable.' };
      return context;
    }
    try {
      const result = await this.serviceNow.searchRecentChanges(ciId);
      context.changeCorrelation = {
        checked: true,
        changes: result.records.map(record => ({
          number: readAgentField(record, 'number'),
          description: readAgentField(record, 'short_description'),
          state: readAgentField(record, 'state'),
          startDate: readAgentField(record, 'start_date'),
          endDate: readAgentField(record, 'end_date'),
        })),
        truncated: result.truncated,
      };
      this.broadcast({
        type: 'evidence_card',
        title: 'Related ServiceNow changes',
        content: context.changeCorrelation.changes.length
          ? `${context.changeCorrelation.changes.map(change => `${change.number}: ${change.description}`).join('\n')}${result.truncated ? '\nAdditional related changes were not shown.' : ''}`
          : 'No change requests are linked to the configuration item.',
      });
    } catch (error) {
      context.changeCorrelation = { checked: false, changes: [], reason: error.message };
      this.broadcast({ type: 'agent_log', agent: 'ChangeCalendarAgent', error: error.message, summary: 'Change lookup failed.' });
    }
    return context;
  }
}

export class DiagnosticAgent {
  constructor({ metadata, broadcast = () => {}, feedbackTimeoutMs = 600000 } = {}) {
    this.metadata = metadata; this.broadcast = broadcast; this.feedbackTimeoutMs = feedbackTimeoutMs;
    this.feedback = new Map(); this.waiters = new Map();
  }
  async run(context) {
    this.broadcast({ type: 'phase_bar', phase: 2, percent: 0, status: 'in-progress' });
    context.hypotheses = this.metadata.getHypotheses(context.ticketId);
    context.diagnosticSteps = this.metadata.getDiagnosticSteps(context.ticketId);
    if (!context.diagnosticSteps.length) {
      this.broadcast({ type: 'agent_log', agent: 'DiagnosticAgent', summary: 'No diagnostic steps are configured for this intent.' });
    }
    for (const hypothesis of context.hypotheses) this.broadcast({
      type: 'investigation_tree',
      nodeType: 'hypothesis',
      nodeId: hypothesis.hypothesisId,
      hypothesisId: hypothesis.hypothesisId,
      title: hypothesis.title,
      description: hypothesis.description,
      confidence: hypothesis.confidence,
      status: hypothesis.status,
    });
    this.broadcast({ type: 'ai_suggested_steps', source: 'metadata', steps: context.diagnosticSteps.map((step, stepIndex) => ({
      hypothesisId: step.hypothesisId,
      stepIndex, hypothesisTitle: context.hypotheses.find(h => h.hypothesisId === step.hypothesisId)?.title || step.hypothesisId,
      hypothesisDescription: context.hypotheses.find(h => h.hypothesisId === step.hypothesisId)?.description || '',
      confidence: context.hypotheses.find(h => h.hypothesisId === step.hypothesisId)?.confidence ?? null,
      queryType: step.queryType,
      query: step.query, simulatedResult: step.simulatedResult, initialStatus: step.status,
    })) });
    return context;
  }
  notifyStepFeedback(ticketId, feedback) {
    if (!Number.isInteger(feedback?.stepIndex) || feedback.stepIndex < 0) return;
    let responses = this.feedback.get(ticketId);
    if (!responses) {
      responses = new Map();
      this.feedback.set(ticketId, responses);
    }
    responses.set(feedback.stepIndex, feedback);
    const waiter = this.waiters.get(ticketId);
    if (waiter && responses.size >= waiter.expected) {
      waiter.resolve([...responses.values()]);
    }
  }
  async waitForFeedback(ticketId, expected = 1) {
    if (expected === 0) return [];
    const responses = this.feedback.get(ticketId);
    if (responses?.size >= expected) return [...responses.values()];
    return new Promise(resolve => {
      const timer = setTimeout(() => {
        this.waiters.delete(ticketId);
        resolve({ timeout: true, responses: [...(this.feedback.get(ticketId)?.values() || [])] });
      }, this.feedbackTimeoutMs);
      this.waiters.set(ticketId, {
        expected,
        resolve: value => {
          clearTimeout(timer);
          this.waiters.delete(ticketId);
          this.feedback.delete(ticketId);
          resolve(value);
        },
      });
    });
  }
  finalizePhase2(context) { context.phase2Complete = true; this.broadcast({ type: 'phase_bar', phase: 2, percent: 100, status: 'complete' }); }
}

export class BedrockDiagnosticAgent {
  constructor({ bedrock, broadcast = () => {} } = {}) { this.bedrock = bedrock; this.broadcast = broadcast; }
  async run(context) {
    if (!this.bedrock) throw new AgentError('Bedrock is not configured. Set AWS_BEDROCK_ENDPOINT to enable metadata fallback.', 'BedrockDiagnosticAgent', 'BEDROCK_NOT_CONFIGURED');
    context.fallbackUsed = true;
    this.broadcast({ type: 'phase_bar', phase: 2, percent: 0, status: 'in-progress' });
    const result = await this.bedrock({ ticketId: context.originalTicketId, description: context.description, diagnosticFallback: true });
    const hypotheses = Array.isArray(result?.hypotheses) ? result.hypotheses : [];
    if (!hypotheses.length) throw new AgentError('Bedrock did not return any diagnostic hypotheses.', 'BedrockDiagnosticAgent', 'BEDROCK_EMPTY_RESPONSE');
    context.hypotheses = hypotheses.map((item, index) => ({
      hypothesisId: item.hypothesisId || `AI_H${index + 1}`,
      title: item.title || `Hypothesis ${index + 1}`,
      description: item.description || '',
      confidence: normalizedConfidence(item.confidence),
      status: 'pending',
    }));
    context.diagnosticSteps = hypotheses.flatMap((item, index) => (item.steps || []).map(step => ({ hypothesisId: context.hypotheses[index].hypothesisId, queryType: 'log', query: step, simulatedResult: '', status: 'pending' })));
    context.fallbackResolutionSteps = Array.isArray(result.resolution_steps) ? result.resolution_steps.map(step => String(step).trim()).filter(Boolean) : [];
    for (const hypothesis of context.hypotheses) this.broadcast({
      type: 'investigation_tree',
      nodeType: 'hypothesis',
      nodeId: hypothesis.hypothesisId,
      hypothesisId: hypothesis.hypothesisId,
      title: hypothesis.title,
      description: hypothesis.description,
      confidence: hypothesis.confidence,
      status: hypothesis.status,
    });
    this.broadcast({ type: 'ai_suggested_steps', source: 'bedrock', steps: context.diagnosticSteps.map((step, stepIndex) => ({
      hypothesisId: step.hypothesisId,
      stepIndex,
      hypothesisTitle: context.hypotheses.find(h => h.hypothesisId === step.hypothesisId)?.title || '',
      hypothesisDescription: context.hypotheses.find(h => h.hypothesisId === step.hypothesisId)?.description || '',
      confidence: context.hypotheses.find(h => h.hypothesisId === step.hypothesisId)?.confidence ?? null,
      queryType: step.queryType,
      query: step.query,
      simulatedResult: step.simulatedResult,
      initialStatus: 'pending',
    })) });
    return context;
  }
}

export class LogAnalysisAgent {
  constructor({ broadcast = () => {} } = {}) { this.broadcast = broadcast; }
  async run(context) {
    context.logAnalysis = context.diagnosticSteps.filter(step => step.queryType === 'log').map(step => ({ ...step, result: step.simulatedResult }));
    this.broadcast({ type: 'agent_log', agent: 'LogAnalysisAgent', summary: `Recorded ${context.logAnalysis.length} analyst-reviewed log step(s). S3OPS did not execute remote log commands.` });
    return context;
  }
}

export class DBQueryAgent {
  constructor({ broadcast = () => {} } = {}) { this.broadcast = broadcast; }
  async run(context) {
    context.dbAnalysis = context.diagnosticSteps.filter(step => step.queryType !== 'log').map(step => ({ ...step, result: step.simulatedResult }));
    this.broadcast({ type: 'agent_log', agent: 'DBQueryAgent', summary: `Recorded ${context.dbAnalysis.length} analyst-reviewed database step(s). S3OPS did not execute database queries.` });
    return context;
  }
}

export class ConfigurationItemAgent {
  constructor({ metadata, serviceNow, broadcast = () => {} } = {}) {
    this.metadata = metadata;
    this.serviceNow = serviceNow;
    this.broadcast = broadcast;
  }
  async run(context) {
    const configuredName = this.metadata?.getIntent(context.ticketId)?.ci_name;
    const name = String(context.configurationItemName || configuredName || '').trim();
    if (!name || typeof this.serviceNow?.findConfigurationItems !== 'function') {
      context.configurationItem = { checked: false, name, reason: 'No linked configuration item or ServiceNow CMDB lookup is available.' };
      return context;
    }
    try {
      const result = await this.serviceNow.findConfigurationItems(name);
      if (result.truncated || result.records.length !== 1) {
        context.configurationItem = {
          checked: false,
          name,
          reason: result.truncated
            ? 'CMDB lookup returned multiple matching items.'
            : result.records.length ? `CMDB lookup returned ${result.records.length} matching items.` : 'No matching CMDB item was found.',
        };
      } else {
        const record = result.records[0];
        context.configurationItem = {
          checked: true,
          name: readAgentField(record, 'name'),
          sysId: readAgentField(record, 'sys_id'),
          className: readAgentField(record, 'sys_class_name'),
          operationalStatus: readAgentField(record, 'operational_status'),
          installStatus: readAgentField(record, 'install_status'),
        };
      }
      this.broadcast({
        type: 'evidence_card',
        title: 'Configuration item',
        content: context.configurationItem.checked
          ? `${context.configurationItem.name} (${context.configurationItem.className || 'CMDB item'})`
          : context.configurationItem.reason,
      });
    } catch (error) {
      context.configurationItem = { checked: false, name, reason: error.message };
      this.broadcast({ type: 'agent_log', agent: 'ConfigurationItemAgent', error: error.message, summary: 'CMDB lookup failed.' });
    }
    return context;
  }
}

export class SimilarResolutionAgent {
  constructor({ metadata } = {}) { this.metadata = metadata; }
  async run(context) {
    context.similarResolutions = (context.similarIncidents || []).map(ticketId => ({
      ticketId,
      resolution: 'Resolution details are not present in the configured knowledge workbook.',
    }));
    return context;
  }
}

export class ScriptExecutionAgent {
  constructor({ scriptsRoot, broadcast = () => {}, io = fs } = {}) {
    this.scriptsRoot = scriptsRoot || path.resolve(process.cwd(), 'server', 'data', 'mock_scripts');
    this.broadcast = broadcast;
    this.io = io;
  }
  async run(context) {
    if (!context.scriptName) return context;
    if (!context.resolutionApproved) {
      throw new AgentError('Script execution requires explicit analyst approval.', 'ScriptExecutionAgent', 'SCRIPT_NOT_APPROVED');
    }
    if (path.extname(context.scriptName).toLowerCase() !== '.bat') {
      throw new AgentError('Only approved .bat scripts can be run by this agent.', 'ScriptExecutionAgent', 'UNSUPPORTED_SCRIPT_TYPE');
    }
    const scriptPath = path.resolve(this.scriptsRoot, context.scriptName);
    const root = path.resolve(this.scriptsRoot);
    if (scriptPath === root || !scriptPath.startsWith(`${root}${path.sep}`)) {
      throw new AgentError('Script path resolves outside the approved mock-script directory.', 'ScriptExecutionAgent', 'UNSAFE_SCRIPT_PATH');
    }
    let realScriptPath;
    let realRoot;
    try {
      [realScriptPath, realRoot] = await Promise.all([this.io.realpath(scriptPath), this.io.realpath(root)]);
    } catch (error) {
      if (error.code === 'ENOENT') throw new AgentError(`Approved script "${context.scriptName}" was not found.`, 'ScriptExecutionAgent', 'SCRIPT_NOT_FOUND');
      throw error;
    }
    if (!realScriptPath.startsWith(`${realRoot}${path.sep}`)) {
      throw new AgentError('Script path resolves outside the approved mock-script directory.', 'ScriptExecutionAgent', 'UNSAFE_SCRIPT_PATH');
    }
    if (process.platform !== 'win32') throw new AgentError('Batch script execution is only supported on Windows.', 'ScriptExecutionAgent', 'PLATFORM_UNSUPPORTED');
    try {
      const { stdout, stderr } = await execFileAsync('cmd.exe', ['/d', '/c', realScriptPath], { timeout: 300000, windowsHide: true });
      context.scriptOutput = { exitCode: 0, stdout: String(stdout || ''), stderr: String(stderr || '') };
    } catch (error) {
      context.scriptOutput = { exitCode: Number.isInteger(error.code) ? error.code : 1, stdout: String(error.stdout || ''), stderr: String(error.stderr || error.message || '') };
      this.broadcast({ type: 'agent_log', agent: 'ScriptExecutionAgent', scriptName: context.scriptName, output: context.scriptOutput });
      throw new AgentError(`Script execution failed: ${context.scriptOutput.stderr}`, 'ScriptExecutionAgent', 'SCRIPT_EXECUTION_FAILED');
    }
    this.broadcast({ type: 'agent_log', agent: 'ScriptExecutionAgent', scriptName: context.scriptName, output: context.scriptOutput });
    return context;
  }
}

export class ResolutionAgent {
  constructor({ metadata, broadcast = () => {} } = {}) { this.metadata = metadata; this.broadcast = broadcast; }
  async run(context) {
    const hypothesisId = context.confirmedHypothesis?.hypothesisId || '';
    const proposed = context.fallbackUsed
      ? { text: (context.fallbackResolutionSteps || []).join('\n'), scriptName: '' }
      : this.metadata.getResolutionForHypothesis(context.ticketId, hypothesisId);
    context.resolutionSteps = proposed.text ? String(proposed.text).split(/\n+/).map(text => text.trim()).filter(Boolean) : [];
    context.scriptName = context.scriptName || proposed.scriptName || '';
    const text = String(proposed.text || '').toLowerCase();
    const temporaryKeywords = ['temporary', 'workaround', 'interim', 'mitigation', 'rollback', 'exception'];
    const temporary = temporaryKeywords.some(keyword => text.includes(keyword));
    context.promptProblemRecord = temporary;
    this.broadcast({ type: 'investigation_chat_message', message: context.resolutionSteps.join('\n') || 'No resolution steps available.' });
    context.resolutionSteps.forEach((action, index) => this.broadcast({
      type: 'investigation_tree',
      nodeType: 'action',
      nodeId: `action-${index}`,
      parentId: hypothesisId || null,
      title: action,
      status: 'complete',
    }));
    return context;
  }
}

export class ServiceNowUpdateAgent {
  constructor({ serviceNow, broadcast = () => {}, logger = console } = {}) { this.serviceNow = serviceNow; this.broadcast = broadcast; this.logger = logger; }
  async run(context) {
    if (!context.resolutionApproved) {
      context.servicenowUpdate = { skipped: true, reason: 'The analyst did not approve the proposed resolution.' };
      return context;
    }
    if (!context.servicenowSource) { context.servicenowUpdate = { skipped: true, reason: 'Ticket was not sourced from live ServiceNow.' }; return context; }
    const workNotes = [
      ...(context.investigationIssue ? [`Investigation request: ${context.investigationIssue}`] : []),
      `Triage: SOP ${context.sopCode || 'not found'}; Similar incidents: ${context.similarIncidents.join(', ') || 'none'}.`,
      `Diagnostic: ${context.confirmedHypothesis?.title || 'No confirmed root cause'}.`,
      `Resolution: ${context.resolutionSteps.join(' ') || 'No resolution steps applied'}.`,
      `Script result: ${context.scriptOutput ? `exit code ${context.scriptOutput.exitCode}` : 'not run'}.`,
    ].join('\n');
    const closeNotes = `Root cause: ${context.confirmedHypothesis?.title || 'Pending analyst review'}. Actions taken: ${context.resolutionSteps.join(' ') || 'none'}.`;
    const update = typeof this.serviceNow?.updateIncident === 'function'
      ? await this.serviceNow.updateIncident(context.originalTicketId, { workNotes, closeNotes })
      : { demo: true };
    context.servicenowUpdate = { workNotes, closeNotes, result: update };
    this.broadcast({ type: 'evidence_card', title: update.demo ? 'ServiceNow Work Notes Preview' : 'ServiceNow Work Notes', content: workNotes });
    this.broadcast({ type: 'evidence_card', title: update.demo ? 'ServiceNow Close Notes Preview' : 'ServiceNow Close Notes', content: closeNotes });
    return context;
  }
}

export class NotificationAgent {
  constructor({ broadcast = () => {} } = {}) { this.broadcast = broadcast; }
  async run(context) {
    this.broadcast({ type: 'investigation_chat_message', message: 'Investigation complete.' });
    context.notificationSent = true;
    return context;
  }
}

export class KnowledgeBaseAgent {
  constructor({ metadata, broadcast = () => {} } = {}) {
    this.metadata = metadata;
    this.broadcast = broadcast;
    this.writeQueue = Promise.resolve();
  }
  async run(context) {
    this.broadcast({ type: 'kb_save_prompt', hypotheses: context.hypotheses, steps: context.diagnosticSteps, resolutionSteps: context.resolutionSteps });
    context.knowledgeBasePrompted = true;
    return context;
  }
  async save({ intent, description = '', hypotheses = [], steps = [], resolutions = [] }) {
    if (!this.metadata?.workbookPath) throw new AgentError('Knowledge-base workbook is not configured.', 'KnowledgeBaseAgent', 'KB_NOT_CONFIGURED');
    const key = String(intent || '').trim().toUpperCase();
    if (!/^[A-Z0-9_-]{1,80}$/.test(key)) throw new AgentError('A valid intent key is required to save knowledge.', 'KnowledgeBaseAgent', 'INVALID_INTENT');
    const write = async () => {
      const workbook = new ExcelJS.Workbook();
      await workbook.xlsx.readFile(this.metadata.workbookPath);
      const addRecord = (sheetName, values) => {
        const worksheet = workbook.getWorksheet(sheetName);
        if (!worksheet) throw new AgentError(`${sheetName} sheet is missing.`, 'KnowledgeBaseAgent', 'KB_SHEET_MISSING');
        const headers = worksheet.getRow(1).values.slice(1).map(value => String(value || '').trim());
        worksheet.addRow(headers.map(header => values[header] ?? ''));
      };
      const hasIntent = (workbook.getWorksheet('Intents')?.getColumn(1).values || [])
        .slice(2).some(value => String(value || '').trim().toUpperCase() === key);
      if (!hasIntent) {
        addRecord('Intents', {
          intent: key, display_name: key, description: String(description).slice(0, 1000),
          priority: '3', auto_analysis: 'false', auto_diagnosis: 'false', auto_resolution: 'false',
        });
      }
      const readKeys = (sheetName, columns) => {
        const worksheet = workbook.getWorksheet(sheetName);
        if (!worksheet) return new Set();
        const headers = worksheet.getRow(1).values.slice(1).map(value => String(value || '').trim());
        const indexes = columns.map(column => headers.indexOf(column) + 1);
        if (indexes.some(index => index === 0)) {
          throw new AgentError(`${sheetName} sheet is missing a required column.`, 'KnowledgeBaseAgent', 'KB_COLUMN_MISSING');
        }
        const keys = new Set();
        for (let rowNumber = 2; rowNumber <= worksheet.rowCount; rowNumber++) {
          keys.add(indexes.map(index => String(worksheet.getRow(rowNumber).getCell(index).text || '').trim()).join('\u001f'));
        }
        return keys;
      };
      const existingHypotheses = readKeys('Hypotheses', ['intent', 'hypothesis_id']);
      const existingSteps = readKeys('Diagnostic_Steps', ['intent', 'hypothesis_id', 'query']);
      const existingResolutions = readKeys('Resolutions', ['intent', 'resolution_text']);
      for (const [index, hypothesis] of hypotheses.entries()) {
        const hypothesisId = String(hypothesis.hypothesisId || `AI_H${index + 1}`).slice(0, 100);
        const hypothesisKey = [key, hypothesisId].join('\u001f');
        if (existingHypotheses.has(hypothesisKey)) continue;
        addRecord('Hypotheses', {
          intent: key, hypothesis_id: hypothesisId, title: String(hypothesis.title || '').slice(0, 500),
          description: String(hypothesis.description || '').slice(0, 2000), agent_type: 'AI',
          source: 'Analyst reviewed', confidence_score: '0',
        });
        existingHypotheses.add(hypothesisKey);
      }
      for (const step of steps) {
        const stepKey = [key, String(step.hypothesisId || ''), String(step.query || '')].join('\u001f');
        if (existingSteps.has(stepKey)) continue;
        addRecord('Diagnostic_Steps', {
          intent: key, hypothesis_id: String(step.hypothesisId || '').slice(0, 100),
          hypothesis_description: String(hypotheses.find(item => item.hypothesisId === step.hypothesisId)?.description || '').slice(0, 2000),
          query: String(step.query || '').slice(0, 4000), expected_result: String(step.simulatedResult || '').slice(0, 2000),
          status: 'pending', query_type: String(step.queryType || 'log').slice(0, 50),
        });
        existingSteps.add(stepKey);
      }
      for (const [index, resolution] of resolutions.entries()) {
        const resolutionKey = [key, String(resolution || '')].join('\u001f');
        if (existingResolutions.has(resolutionKey)) continue;
        addRecord('Resolutions', {
          intent: key, resolution_number: String(index + 1), resolution_title: 'Analyst-reviewed resolution',
          resolution_text: String(resolution || '').slice(0, 4000), applies_when: '',
        });
        existingResolutions.add(resolutionKey);
      }
      const audit = workbook.getWorksheet('KG_Audit_Log');
      if (audit) {
        addRecord('KG_Audit_Log', {
          timestamp: new Date().toISOString(), intent: key, record_type: 'Analyst reviewed',
          field_changed: 'knowledge', new_value: `Saved ${hypotheses.length} hypotheses, ${steps.length} steps, ${resolutions.length} resolutions`,
          changed_by: 'S3OPS analyst', change_reason: 'Incident Resolution review',
        });
      }
      await workbook.xlsx.writeFile(this.metadata.workbookPath);
      await this.metadata.reload();
      return { saved: true, intent: key, hypotheses: hypotheses.length, steps: steps.length, resolutions: resolutions.length };
    };
    const operation = this.writeQueue.then(write, write);
    this.writeQueue = operation.catch(() => {});
    return operation;
  }
}

export class ProblemRecordAgent {
  constructor({ serviceNow, broadcast = () => {} } = {}) { this.serviceNow = serviceNow; this.broadcast = broadcast; }
  async run(context) {
    if (!context.problemRecordConfirmed) return context;
    if (!context.servicenowSource || typeof this.serviceNow?.createProblemRecord !== 'function') {
      context.problemRecord = { ticketId: context.originalTicketId, status: 'not_configured' };
      this.broadcast({ type: 'evidence_card', title: 'Problem Record', content: 'ServiceNow Problem Record creation is unavailable for this run.' });
      return context;
    }
    const record = await this.serviceNow.createProblemRecord({
      shortDescription: `Recurring issue: ${context.confirmedHypothesis?.title || context.originalTicketId}`,
      description: `Root cause: ${context.confirmedHypothesis?.description || context.confirmedHypothesis?.title || 'Analyst review required'}\nRelated incident: ${context.originalTicketId}`,
      relatedIncident: context.originalTicketId,
    });
    context.problemRecord = { ...record, status: 'created' };
    this.broadcast({ type: 'evidence_card', title: 'Problem Record', content: `Created ServiceNow problem ${record.number || record.sysId}.` });
    return context;
  }
}

export class PostMortemAgent {
  constructor({ broadcast = () => {} } = {}) { this.broadcast = broadcast; }
  async run(context) {
    context.postMortem = {
      ticketId: context.originalTicketId,
      timeline: [{ phase: 'investigation', description: 'Incident investigation completed.' }],
      rootCause: context.confirmedHypothesis?.title || 'Pending analyst review',
      resolution: context.resolutionSteps,
    };
    this.broadcast({ type: 'investigation_chat_message', message: `Post-mortem report generated for ${context.originalTicketId}.` });
    return context;
  }
}

export class JIRAAgent {
  constructor({ broadcast = () => {} } = {}) { this.broadcast = broadcast; }
  async run(context) {
    if (!context.problemRecordConfirmed) return context;
    context.jiraIssue = { summary: `Permanent fix for ${context.originalTicketId}`, status: 'not_configured', problemRecord: true };
    this.broadcast({ type: 'evidence_card', title: 'JIRA Issue proposal', content: 'JIRA is not configured; no external issue was created.' });
    return context;
  }
}

export class ScriptExecutionAgentAlias extends ScriptExecutionAgent {}

export class InvestigationOrchestrator {
  constructor({ metadata, broadcast = () => {}, bedrock, serviceNow, logger = console, diagnosticFeedbackTimeoutMs = 600000 } = {}) {
    this.metadata = metadata;
    this.broadcast = broadcast;
    this.logger = createLogger(logger);
    this.feedbackWaiters = new Map();
    this.feedbackInbox = new Map();
    this.triage = new TriageAgent({ metadata, broadcast, logger });
    this.incidentHistory = new IncidentHistoryAgent();
    this.changeCalendar = new ChangeCalendarAgent({ serviceNow, broadcast });
    this.diagnostic = new DiagnosticAgent({ metadata, broadcast, feedbackTimeoutMs: diagnosticFeedbackTimeoutMs });
    this.bedrockDiagnostic = new BedrockDiagnosticAgent({ bedrock, broadcast });
    this.log = new LogAnalysisAgent({ broadcast });
    this.db = new DBQueryAgent({ broadcast });
    this.ci = new ConfigurationItemAgent({ metadata, serviceNow, broadcast });
    this.similarResolution = new SimilarResolutionAgent({ metadata });
    this.script = new ScriptExecutionAgent({ broadcast });
    this.resolution = new ResolutionAgent({ metadata, broadcast });
    this.serviceNowUpdate = new ServiceNowUpdateAgent({ serviceNow, broadcast, logger });
    this.notification = new NotificationAgent({ broadcast });
    this.knowledgeBase = new KnowledgeBaseAgent({ metadata, broadcast });
    this.problemRecord = new ProblemRecordAgent({ serviceNow, broadcast });
    this.postMortem = new PostMortemAgent({ broadcast });
    this.jira = new JIRAAgent({ broadcast });
  }

  notifyFeedback(type, ticketId, payload) {
    if (type === 'ai_step_feedback') {
      this.diagnostic.notifyStepFeedback(ticketId, payload);
      return;
    }
    const key = `${ticketId}:${type}`;
    const waiter = this.feedbackWaiters.get(key);
    if (waiter) {
      clearTimeout(waiter.timer);
      waiter.resolve(payload);
      this.feedbackWaiters.delete(key);
    } else {
      this.feedbackInbox.set(key, payload);
    }
  }

  waitForFeedback(type, ticketId, timeoutMs = 300000) {
    const key = `${ticketId}:${type}`;
    if (this.feedbackInbox.has(key)) {
      const payload = this.feedbackInbox.get(key);
      this.feedbackInbox.delete(key);
      return Promise.resolve(payload);
    }
    if (this.feedbackWaiters.has(key)) return this.feedbackWaiters.get(key).promise;
    let resolve;
    const promise = new Promise(done => { resolve = done; });
    const timer = setTimeout(() => { this.feedbackWaiters.delete(key); resolve({ timeout: true }); }, timeoutMs);
    this.feedbackWaiters.set(key, { promise, resolve, timer });
    return promise;
  }

  async run(ticket) {
    const context = createInvestigationContext(ticket);
    let activePhase = 1;
    try {
      this.broadcast({ type: 'phase_bar', phase: 1, percent: 0, status: 'in-progress' });
      const intent = await this.metadata.resolveEffectiveTicketId(context);
      context.ticketId = intent || context.originalTicketId;
      if (intent) context.ticketId = intent;
      const specific = intent ? await this.metadata.hasSpecificMetadata(intent, context.description) : false;
      await this.triage.run(context);
      await this.incidentHistory.run(context);
      const intentRecord = this.metadata.getIntent(context.ticketId);
      const checkChange = intentRecord && ['yes', 'true', '1'].includes(String(intentRecord.check_change_correlation).toLowerCase().trim());
      const checkCi = intentRecord && ['yes', 'true', '1'].includes(String(intentRecord.check_ci).toLowerCase().trim());
      if (checkChange || checkCi) await this.ci.run(context);
      if (checkChange) await this.changeCalendar.run(context);
      this.broadcast({ type: 'phase_bar', phase: 1, percent: 100, status: 'complete' });
      activePhase = 2;
      if (specific) {
        await this.diagnostic.run(context);
        const feedback = await this.diagnostic.waitForFeedback(context.originalTicketId, context.diagnosticSteps.length);
        if (feedback?.timeout) {
          this.broadcast({ type: 'investigation_chat_message', message: 'Some diagnostic steps were not reviewed before the feedback timeout.' });
          feedback.responses.forEach(response => this.applyStepFeedback(context, response));
        } else {
          feedback.forEach(response => this.applyStepFeedback(context, response));
        }
        const routing = intentRecord?.sub_agent || intentRecord?.routing || '';
        if (String(routing).toLowerCase() === 'log') await this.log.run(context);
        if (String(routing).toLowerCase() === 'db') await this.db.run(context);
        this.diagnostic.finalizePhase2(context);
      } else {
        await this.bedrockDiagnostic.run(context);
        const feedback = await this.diagnostic.waitForFeedback(context.originalTicketId, context.diagnosticSteps.length);
        if (feedback?.timeout) {
          this.broadcast({ type: 'investigation_chat_message', message: 'Some diagnostic steps were not reviewed before the feedback timeout.' });
          feedback.responses.forEach(response => this.applyStepFeedback(context, response));
        } else {
          feedback.forEach(response => this.applyStepFeedback(context, response));
        }
        this.diagnostic.finalizePhase2(context);
      }
      activePhase = 3;
      this.broadcast({ type: 'phase_bar', phase: 3, percent: 0, status: 'in-progress' });
      await this.similarResolution.run(context);
      const proposed = context.fallbackUsed
        ? { text: (context.fallbackResolutionSteps || []).join('\n'), scriptName: '' }
        : this.metadata.getResolutionForHypothesis(context.ticketId, context.confirmedHypothesis?.hypothesisId);
      context.scriptName = proposed.scriptName || '';
      this.broadcast({ type: 'resolution_prompt', resolutionText: proposed.text, scriptName: context.scriptName, isTemporaryFix: false, resolutionType: 'Permanent Resolution' });
      const resolutionFeedback = await this.waitForFeedback('resolution_feedback', context.originalTicketId);
      context.resolutionApproved = resolutionFeedback.action === 'proceed';
      if (context.resolutionApproved) {
        await this.script.run(context);
        await this.resolution.run(context);
        if (context.scriptName) {
          this.broadcast({ type: 'verification_prompt', ticketId: context.originalTicketId, scriptName: context.scriptName });
          const verification = await this.waitForFeedback('fix_verification_feedback', context.originalTicketId);
          context.fixVerified = verification.timeout !== true && verification.action === 'verified';
        } else context.fixVerified = true;
        if (context.promptProblemRecord) {
          this.broadcast({ type: 'problem_record_prompt', ticketId: context.originalTicketId });
          const feedback = await this.waitForFeedback('problem_record_feedback', context.originalTicketId);
          context.problemRecordConfirmed = feedback.action === 'create';
        }
      } else {
        context.resolutionSkipped = true;
      }
      this.broadcast({ type: 'phase_bar', phase: 3, percent: 100, status: 'complete' });
      activePhase = 4;
      this.broadcast({ type: 'phase_bar', phase: 4, percent: 0, status: 'in-progress' });
      await this.serviceNowUpdate.run(context);
      await this.notification.run(context);
      await this.problemRecord.run(context);
      await this.postMortem.run(context);
      await this.jira.run(context);
      await this.knowledgeBase.run(context);
      this.broadcast({ type: 'phase_bar', phase: 4, percent: 100, status: 'complete' });
      context.summary = {
        ticketId: context.originalTicketId,
        problemStatement: context.investigationIssue || context.description,
        rootCause: context.confirmedHypothesis?.title || 'Pending analyst review',
        rootCauseDescription: context.confirmedHypothesis?.description || '',
        confidence: context.confirmedHypothesis?.confidence ?? null,
        hypotheses: context.hypotheses.map(hypothesis => ({
          hypothesisId: hypothesis.hypothesisId,
          title: hypothesis.title,
          description: hypothesis.description,
          status: hypothesis.status || 'pending',
          confidence: hypothesis.confidence ?? null,
          steps: context.diagnosticSteps.filter(step => step.hypothesisId === hypothesis.hypothesisId).map(step => ({
            query: step.query,
            queryType: step.queryType,
            result: step.simulatedResult,
            status: step.status || 'pending',
          })),
        })),
        keyEvidence: context.diagnosticSteps
          .filter(step => ['confirmed', 'in-progress'].includes(step.status))
          .map(step => ({
            hypothesisId: step.hypothesisId,
            query: step.query,
            result: step.simulatedResult || '',
            status: step.status,
          })),
        resolutionActions: [...context.resolutionSteps],
        fixVerified: context.fixVerified,
        scriptOutput: context.scriptOutput,
        postMortem: context.postMortem || null,
      };
      this.broadcast({
        type: 'investigation_summary_ready',
        ticketId: context.originalTicketId,
        root_cause: context.summary.rootCause,
        confidence: context.summary.confidence,
        summary: context.summary,
      });
      this.logger.info('InvestigationOrchestrator', 'Investigation completed.', { ticketId: context.originalTicketId });
      return context;
    } catch (error) {
      this.broadcast({ type: 'phase_bar', phase: activePhase, percent: 0, status: 'error' });
      this.logger.error('InvestigationOrchestrator', error.message, { ticketId: context.originalTicketId, code: error.code });
      this.broadcast({ type: 'investigation_chat_message', message: `Investigation stopped with an error: ${error.message}` });
      context.error = { message: error.message, code: error.code || 'ORCHESTRATOR_ERROR' };
      this.broadcast({ type: 'investigation_error', error: context.error });
      return context;
    }
  }

  applyStepFeedback(context, feedback) {
    const step = context.diagnosticSteps[feedback.stepIndex];
    if (!step) return;
    const status = {
      executed: 'in-progress',
      confirmed: 'confirmed',
      rule_out: 'ruled-out',
      skipped: 'skipped',
    }[feedback.action] || 'pending';
    step.status = status;
    step.feedbackAction = feedback.action;
    const hypothesis = context.hypotheses.find(item => item.hypothesisId === step.hypothesisId);
    if (hypothesis) {
      const relatedSteps = context.diagnosticSteps.filter(item => item.hypothesisId === hypothesis.hypothesisId);
      if (feedback.action === 'confirmed') {
        hypothesis.status = 'confirmed';
        context.confirmedHypothesis = hypothesis;
      } else if (hypothesis.status !== 'confirmed') {
        const allRuledOut = relatedSteps.length > 0 && relatedSteps.every(item => item.status === 'ruled-out');
        hypothesis.status = allRuledOut ? 'ruled-out'
          : relatedSteps.some(item => item.status === 'in-progress' || item.status === 'confirmed') ? 'in-progress'
            : 'pending';
      }
    }
    this.broadcast({
      type: 'investigation_tree',
      nodeType: 'step',
      nodeId: `step-${feedback.stepIndex}`,
      parentId: step.hypothesisId,
      hypothesisId: step.hypothesisId,
      stepIndex: feedback.stepIndex,
      title: step.query,
      description: step.simulatedResult || '',
      status,
    });
    if (feedback.action === 'confirmed') this.broadcast({
      type: 'investigation_tree',
      nodeType: 'finding',
      nodeId: `finding-${feedback.stepIndex}`,
      parentId: step.hypothesisId,
      title: 'Confirmed finding',
      description: step.simulatedResult || step.query,
      status: 'confirmed',
    });
    if (hypothesis) this.broadcast({
      type: 'investigation_tree',
      nodeType: 'hypothesis',
      nodeId: hypothesis.hypothesisId,
      hypothesisId: hypothesis.hypothesisId,
      title: hypothesis.title,
      description: hypothesis.description,
      confidence: hypothesis.confidence,
      status: hypothesis.status,
    });
    if (feedback.action === 'confirmed' && hypothesis) this.broadcast({
      type: 'investigation_tree',
      nodeType: 'root_cause',
      nodeId: 'root-cause',
      parentId: hypothesis.hypothesisId,
      title: hypothesis.title,
      description: hypothesis.description,
      confidence: hypothesis.confidence,
      status: 'confirmed',
    });
    this.broadcast({
      type: 'evidence_card',
      title: 'Diagnostic Step Result',
      severity: feedback.action === 'confirmed' ? 'success' : feedback.action === 'rule_out' ? 'warning' : 'info',
      content: feedback.action === 'skipped' ? 'Step skipped.' : step.simulatedResult || 'Analyst marked this step as executed.',
      confidence: hypothesis?.confidence ?? null,
    });
  }
}
