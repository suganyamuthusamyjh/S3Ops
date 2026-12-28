import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { readField } from '../lib/incidents.js';
import { createBedrockInvocation } from '../config/bedrock_config.js';
import { INCIDENT_RESPONSE_GROUP } from './servicenow.js';
import {
  InvestigationOrchestrator,
  KnowledgeBaseAgent,
  MetadataLoader,
} from './incidentResponseAgents.js';

const DEFAULT_GROUP = INCIDENT_RESPONSE_GROUP;
const DEFAULT_WORKBOOK = fileURLToPath(new URL('../data/incident_metadata.xlsx', import.meta.url));
const TICKET_NUMBER = /^[A-Z]{2,5}\d{5,12}$/;
const ALLOWED_FEEDBACK = {
  ai_step_feedback: new Set(['executed', 'confirmed', 'rule_out', 'skipped']),
  resolution_feedback: new Set(['proceed', 'skip']),
  fix_verification_feedback: new Set(['verified', 'failed']),
  problem_record_feedback: new Set(['create', 'skip']),
};

function incidentFromRecord(record) {
  const field = name => readField(record, name);
  return {
    ticketId: field('number').display || field('number').value,
    sysId: field('sys_id').value,
    shortDescription: field('short_description').display || field('short_description').value,
    description: field('short_description').display || field('short_description').value
      || field('description').display || field('description').value,
    details: field('description').display || field('description').value,
    priority: field('priority').display || field('priority').value,
    state: field('incident_state').display || field('state').display || field('incident_state').value || field('state').value,
    assignmentGroup: field('assignment_group').display || field('assignment_group').value,
    assignedTo: field('assigned_to').display || field('assigned_to').value,
    caller: field('caller_id').display || field('caller_id').value,
    openedAt: field('opened_at').display || field('opened_at').value,
    configurationItem: field('cmdb_ci').display || field('cmdb_ci').value,
  };
}

function serviceNowNotConfigured() {
  const error = new Error('ServiceNow incident retrieval is not configured.');
  error.status = 503;
  error.expose = true;
  return error;
}

export function createIncidentResolutionWorkflow({
  serviceNow,
  workbookPath = DEFAULT_WORKBOOK,
  bedrock = createBedrockInvocation(),
  logger = console,
  feedbackTimeoutMs = 600000,
} = {}) {
  const metadata = new MetadataLoader({ workbookPath, bedrock });
  const runs = new Map();
  const keepEvents = 500;

  function publish(run, event) {
    const item = { id: ++run.lastEventId, createdAt: new Date().toISOString(), ...event };
    run.events.push(item);
    if (run.events.length > keepEvents) run.events.splice(0, run.events.length - keepEvents);
    if (item.type === 'ai_suggested_steps') {
      run.stepCount = Array.isArray(item.steps) ? item.steps.length : 0;
      run.stepResponses = new Set();
      run.awaitingFeedback = run.stepCount ? 'ai_step_feedback' : null;
    } else if (item.type === 'resolution_prompt') {
      run.awaitingFeedback = 'resolution_feedback';
    } else if (item.type === 'verification_prompt') {
      run.awaitingFeedback = 'fix_verification_feedback';
    } else if (item.type === 'problem_record_prompt') {
      run.awaitingFeedback = 'problem_record_feedback';
    } else if (item.type === 'investigation_summary_ready') {
      run.summary = item.summary || {
        ticketId: item.ticketId,
        rootCause: item.root_cause,
        confidence: item.confidence,
      };
    }
    for (const listener of run.listeners) {
      try { listener(item); } catch (error) { logger.warn?.('[IncidentResolution] Event listener failed.', error); }
    }
    return item;
  }

  async function listIncidents({ startDate, endDate } = {}) {
    if (!serviceNow || typeof serviceNow.searchIncidentResponseIncidents !== 'function') {
      throw serviceNowNotConfigured();
    }
    const result = await serviceNow.searchIncidentResponseIncidents({ startDate, endDate, includeResolutionFields: true });
    if (result.truncated || result.total !== result.records.length) {
      const error = new Error('Incident retrieval is incomplete. No incidents have been added to the Resolution queue.');
      error.status = 502;
      error.expose = true;
      throw error;
    }
    return {
      assignmentGroup: DEFAULT_GROUP,
      filters: { startDate: startDate || '', endDate: endDate || '' },
      total: result.records.length,
      fetchedAt: result.fetchedAt,
      incidents: result.records.map(incidentFromRecord),
    };
  }

  async function start(ticketId, { startDate, endDate, investigationIssue } = {}) {
    const number = String(ticketId || '').trim().toUpperCase();
    if (!TICKET_NUMBER.test(number)) {
      const error = new Error('Enter a valid incident number.');
      error.status = 400;
      error.expose = true;
      throw error;
    }
    const issue = String(investigationIssue || '').trim();
    if (!issue || issue.length > 2000) {
      const error = new Error('Describe the issue to investigate in 1-2,000 characters.');
      error.status = 400;
      error.expose = true;
      throw error;
    }
    const existing = runs.get(number);
    if (existing?.status === 'running') {
      const error = new Error(`${number} already has an active investigation.`);
      error.status = 409;
      error.expose = true;
      throw error;
    }
    if (!serviceNow || typeof serviceNow.findOpenIncidentForResolution !== 'function') {
      throw serviceNowNotConfigured();
    }
    const record = await serviceNow.findOpenIncidentForResolution({ ticketId: number, startDate, endDate });
    const ticket = { ...incidentFromRecord(record), investigationIssue: issue };
    if (!ticket.description && !ticket.details) {
      const error = new Error(`${number} has no description and cannot be investigated.`);
      error.status = 422;
      error.expose = true;
      throw error;
    }
    const run = {
      ticketId: number,
      ticket,
      assignmentGroup: DEFAULT_GROUP,
      filters: { startDate: startDate || '', endDate: endDate || '' },
      status: 'running',
      startedAt: new Date().toISOString(),
      completedAt: null,
      events: [],
      listeners: new Set(),
      lastEventId: 0,
      stepCount: 0,
      stepResponses: new Set(),
      awaitingFeedback: null,
      summary: null,
      context: null,
      orchestrator: null,
    };
    run.orchestrator = new InvestigationOrchestrator({
      metadata,
      bedrock,
      serviceNow,
      logger,
      diagnosticFeedbackTimeoutMs: feedbackTimeoutMs,
      broadcast: event => publish(run, event),
    });
    runs.set(number, run);
    publish(run, { type: 'ticket_selected', ticket });
    publish(run, { type: 'investigation_started', ticketId: number });
    run.promise = run.orchestrator.run({
      ...ticket,
      ticketId: number,
      servicenowSource: true,
    }).then(context => {
      run.context = context;
      run.status = context.error ? 'failed' : 'completed';
      run.completedAt = new Date().toISOString();
      run.awaitingFeedback = null;
      publish(run, {
        type: 'run_finished',
        status: run.status,
        summary: context.summary || context.partialSummary || null,
        error: context.error || null,
      });
    }).catch(error => {
      run.status = 'failed';
      run.completedAt = new Date().toISOString();
      run.awaitingFeedback = null;
      logger.error?.('[IncidentResolution] Run failed.', { ticketId: number, error });
      publish(run, { type: 'investigation_error', error: { message: error.message, code: error.code || 'WORKFLOW_ERROR' } });
      publish(run, { type: 'run_finished', status: run.status, error: { message: error.message } });
    });
    return { ticketId: number, status: run.status, startedAt: run.startedAt };
  }

  function getRun(ticketId) {
    const run = runs.get(String(ticketId || '').trim().toUpperCase());
    if (!run) {
      const error = new Error('No incident-resolution run exists for this ticket.');
      error.status = 404;
      error.expose = true;
      throw error;
    }
    return run;
  }

  function status(ticketId) {
    const run = getRun(ticketId);
    return {
      ticketId: run.ticketId,
      status: run.status,
      startedAt: run.startedAt,
      completedAt: run.completedAt,
      awaitingFeedback: run.awaitingFeedback,
      summary: run.summary,
      error: run.context?.error || null,
    };
  }

  function getEvents(ticketId) {
    return getRun(ticketId).events;
  }

  function subscribe(ticketId, listener, afterEventId = 0) {
    const run = getRun(ticketId);
    run.listeners.add(listener);
    for (const event of run.events) {
      if (event.id > afterEventId) listener(event);
    }
    return () => run.listeners.delete(listener);
  }

  function notifyAgentFeedback(type, ticketId, payload = {}) {
    const run = getRun(ticketId);
    if (run.status !== 'running') {
      const error = new Error('The investigation is not waiting for analyst feedback.');
      error.status = 409;
      error.expose = true;
      throw error;
    }
    const allowedActions = ALLOWED_FEEDBACK[type];
    if (!allowedActions || !allowedActions.has(payload.action)) {
      const error = new Error(`Unsupported feedback action for "${type}".`);
      error.status = 400;
      error.expose = true;
      throw error;
    }
    if (run.awaitingFeedback !== type) {
      const error = new Error(`This investigation is not currently waiting for ${type}.`);
      error.status = 409;
      error.expose = true;
      throw error;
    }
    if (type === 'ai_step_feedback') {
      if (!Number.isInteger(payload.stepIndex) || payload.stepIndex < 0 || payload.stepIndex >= run.stepCount) {
        const error = new Error('stepIndex does not identify a diagnostic step in this investigation.');
        error.status = 400;
        error.expose = true;
        throw error;
      }
      if (run.stepResponses.has(payload.stepIndex)) {
        const error = new Error('Feedback has already been recorded for this diagnostic step.');
        error.status = 409;
        error.expose = true;
        throw error;
      }
      run.stepResponses.add(payload.stepIndex);
      if (run.stepResponses.size === run.stepCount) run.awaitingFeedback = null;
    } else {
      run.awaitingFeedback = null;
    }
    run.orchestrator.notifyFeedback(type, run.ticketId, payload);
    publish(run, { type: 'analyst_feedback_received', feedbackType: type, stepIndex: payload.stepIndex });
    return { accepted: true, ticketId: run.ticketId, type, stepIndex: payload.stepIndex };
  }

  async function saveKnowledge(ticketId) {
    const run = getRun(ticketId);
    if (!run.context) {
      const error = new Error('Wait for the investigation to complete before saving knowledge.');
      error.status = 409;
      error.expose = true;
      throw error;
    }
    const context = run.context;
    const intent = context.ticketId;
    const agent = new KnowledgeBaseAgent({ metadata, broadcast: event => publish(run, event) });
    const result = await agent.save({
      intent,
      description: context.description,
      hypotheses: context.hypotheses,
      steps: context.diagnosticSteps,
      resolutions: context.resolutionSteps,
    });
    publish(run, { type: 'knowledge_saved', result });
    return result;
  }

  return {
    defaultAssignmentGroup: DEFAULT_GROUP,
    assignmentGroup: DEFAULT_GROUP,
    listIncidents,
    start,
    status,
    getEvents,
    subscribe,
    notifyAgentFeedback,
    saveKnowledge,
  };
}
