import test from 'node:test';
import assert from 'node:assert/strict';
import {
  BedrockDiagnosticAgent,
  createInvestigationContext,
  DiagnosticAgent,
  INCIDENT_RESPONSE_AGENT_NAMES,
  InvestigationOrchestrator,
  MetadataLoader,
  ResolutionAgent,
  TriageAgent,
} from '../server/services/incidentResponseAgents.js';

test('all documented Incident Response agent names are exported', () => {
  assert.deepEqual(INCIDENT_RESPONSE_AGENT_NAMES, [
    'InvestigationOrchestrator', 'MetadataLoader', 'TriageAgent', 'IncidentHistoryAgent',
    'ChangeCalendarAgent', 'DiagnosticAgent', 'BedrockDiagnosticAgent', 'LogAnalysisAgent',
    'DBQueryAgent', 'ConfigurationItemAgent', 'SimilarResolutionAgent', 'ScriptExecutionAgent',
    'ResolutionAgent', 'ServiceNowUpdateAgent', 'NotificationAgent', 'KnowledgeBaseAgent',
    'ProblemRecordAgent', 'PostMortemAgent', 'JIRAAgent',
  ]);
});

test('metadata loader resolves exact, intent, and alias pass priorities before fallback', async () => {
  const loader = new MetadataLoader({
    bedrock: async () => ({ intent: 'UNKNOWN', confidence: 0.99 }),
  });
  loader.cache = {
    intents: [{ intent: 'REMOTEORDERING', description: 'Remote ordering' }, { intent: 'DEFAULT' }],
    intentMap: [{ incident_id: 'INC0041234', intent: 'REMOTEORDERING' }],
    aliases: [{ alias: 'remote order', intent: 'REMOTEORDERING' }],
    hypotheses: [], steps: [], resolutions: [], similar: [],
  };
  const context = createInvestigationContext({ ticketId: 'INC0041234', description: 'remote order failure' });
  assert.equal(await loader.resolveEffectiveTicketId(context), 'REMOTEORDERING');

  context.originalTicketId = 'REMOTEORDERING';
  context.ticketId = 'REMOTEORDERING';
  assert.equal(await loader.resolveEffectiveTicketId(context), 'REMOTEORDERING');
});

test('metadata alias matching searches the incident description instead of the ticket number', async () => {
  const loader = new MetadataLoader({ bedrock: async () => ({ intent: 'DEFAULT', confidence: 0.99 }) });
  loader.cache = {
    intents: [{ intent: 'REMOTEORDERING', description: 'Remote ordering issue' }, { intent: 'DEFAULT' }],
    intentMap: [],
    aliases: [{ alias: 'remote order failure', intent: 'REMOTEORDERING' }],
    hypotheses: [], steps: [], resolutions: [], similar: [],
  };
  const context = createInvestigationContext({ ticketId: 'INC1234567', description: 'Remote order failure in checkout' });
  assert.equal(await loader.resolveEffectiveTicketId(context), 'REMOTEORDERING');
});

test('triage and metadata diagnostic broadcast hypothesis-aware payloads', async () => {
  const events = [];
  const loader = new MetadataLoader();
  loader.cache = {
    intents: [{ intent: 'BMQ', sop_code: 'BMQ.docx' }],
    hypotheses: [{ intent: 'BMQ', hypothesis_id: 'BMQ_H1', title: 'Queue backlog', description: '' }],
    steps: [{ intent: 'BMQ', hypothesis_id: 'BMQ_H1', query_type: 'db', query: 'SELECT 1', simulated_result: 'queue clear', status: 'confirmed' }],
    resolutions: [{ intent: 'BMQ', applies_when: 'BMQ_H1', resolution_text: 'Run repair.', script_name: 'repair.bat' }],
    similar: [], aliases: [], intentMap: [],
  };
  const context = createInvestigationContext({ ticketId: 'BMQ', description: 'queue issue' });
  context.ticketId = 'BMQ';
  await new TriageAgent({ metadata: loader, broadcast: event => events.push(event) }).run(context);
  const diagnostic = new DiagnosticAgent({ metadata: loader, broadcast: event => events.push(event) });
  await diagnostic.run(context);
  assert.equal(context.sopCode, 'BMQ.docx');
  assert.equal(context.hypotheses[0].hypothesisId, 'BMQ_H1');
  assert.equal(events.find(event => event.type === 'ai_suggested_steps').source, 'metadata');

  const resolution = new ResolutionAgent({ metadata: loader, broadcast: event => events.push(event) });
  context.confirmedHypothesis = context.hypotheses[0];
  await resolution.run(context);
  assert.deepEqual(context.resolutionSteps, ['Run repair.']);
  assert.equal(context.scriptName, 'repair.bat');
});

test('bedrock fallback returns AI-generated hypotheses and orchestrator exposes context', async () => {
  const events = [];
  const loader = new MetadataLoader();
  loader.cache = { intents: [], hypotheses: [], steps: [], resolutions: [], similar: [], aliases: [], intentMap: [] };
  const bedrock = async () => ({
    hypotheses: [{ title: 'Service timeout', description: 'Timeout hypothesis', confidence: 0.76, steps: ['Check service logs'] }],
  });
  const agent = new BedrockDiagnosticAgent({ bedrock, broadcast: event => events.push(event) });
  const context = createInvestigationContext({ ticketId: 'INC999', description: 'service timeout' });
  await agent.run(context);
  assert.equal(context.fallbackUsed, true);
  assert.equal(context.hypotheses[0].title, 'Service timeout');
  assert.equal(context.hypotheses[0].confidence, 0.76);
  assert.equal(events.find(event => event.type === 'ai_suggested_steps').source, 'bedrock');

  const orchestrator = new InvestigationOrchestrator({ metadata: loader, bedrock, broadcast: () => {} });
  assert.equal(typeof orchestrator.run, 'function');
  assert.equal(typeof orchestrator.notifyFeedback, 'function');
});
