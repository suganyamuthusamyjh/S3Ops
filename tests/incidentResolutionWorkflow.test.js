import test from 'node:test';
import assert from 'node:assert/strict';
import os from 'node:os';
import path from 'node:path';
import { mkdtemp, rm } from 'node:fs/promises';
import ExcelJS from 'exceljs';
import { createIncidentResolutionWorkflow } from '../server/services/incidentResolutionWorkflow.js';

const GROUP = 'MGD-LIFE-LCS-IPCRA-USA';
const TICKET = 'INC0012345';
const field = value => ({ value, display_value: value });

function incidentRecord() {
  return {
    sys_id: field('record-1'),
    number: field(TICKET),
    short_description: field('Order service queue is stalled'),
    description: field('Transactions are waiting in the order queue.'),
    priority: field('2'),
    incident_state: field('In Progress'),
    assignment_group: field(GROUP),
    assigned_to: field('Analyst One'),
    caller_id: field('Caller One'),
    opened_at: field('2026-12-27 10:00:00'),
    active: field('true'),
    cmdb_ci: field('Order Service'),
  };
}

async function createMetadataWorkbook(directory) {
  const file = path.join(directory, 'metadata.xlsx');
  const workbook = new ExcelJS.Workbook();
  const sheets = {
    Intents: ['intent', 'display_name', 'description', 'sub_agent', 'script_name', 'sop_code', 'priority', 'check_change_correlation', 'check_ci', 'ci_name', 'client_name', 'auto_analysis', 'auto_diagnosis', 'auto_resolution', 'sme_approved_by', 'sme_approved_date', 'intent_match_count', 'assignment_group', 'application_name'],
    Intent_Aliases: ['intent', 'alias'],
    Incident_Intent_Map: ['incident_id', 'intent', 'description'],
    Similar_Incidents: ['intent', 'similar_incident_1', 'similar_incident_2', 'similar_incident_3', 'description'],
    Hypotheses: ['intent', 'hypothesis_id', 'hypothesis_number', 'title', 'description', 'agent_type', 'source', 'executed_count', 'confirmed_count', 'ruled_out_count', 'confidence_score'],
    Diagnostic_Steps: ['intent', 'hypothesis_id', 'hypothesis_description', 'query', 'expected_result', 'status', 'query_type', 'execution_target', 'execution_type', 'target_host', 'confirms_when', 'next_if_confirmed', 'next_if_ruled_out', 'log_file'],
    Resolutions: ['intent', 'resolution_number', 'resolution_title', 'resolution_text', 'applies_when', 'script_name', 'execution_target', 'execution_type', 'target_host'],
    KG_Audit_Log: ['timestamp', 'intent', 'record_type', 'hypothesis_id', 'field_changed', 'old_value', 'new_value', 'changed_by', 'change_reason'],
  };
  for (const [name, headers] of Object.entries(sheets)) {
    workbook.addWorksheet(name).addRow(headers);
  }
  workbook.getWorksheet('Intents').addRow(['ORDER', 'Order service', 'Order queue incident', '', '', 'SOP-ORDER', '2', 'false', 'false']);
  workbook.getWorksheet('Incident_Intent_Map').addRow([TICKET, 'ORDER', 'Order service queue is stalled']);
  workbook.getWorksheet('Hypotheses').addRow(['ORDER', 'H1', '1', 'Worker backlog', 'Workers are not draining messages.', 'DB', 'metadata', '', '', '', '0.82']);
  workbook.getWorksheet('Diagnostic_Steps').addRows([
    ['ORDER', 'H1', 'Worker backlog', 'Check the queue depth.', 'Queue depth is above threshold.', 'pending', 'db'],
    ['ORDER', 'H1', 'Worker backlog', 'Check worker health.', 'Workers are unavailable.', 'pending', 'log'],
  ]);
  workbook.getWorksheet('Resolutions').addRow(['ORDER', '1', 'Restart workers', 'Restart the order workers after approval.', 'H1']);
  await workbook.xlsx.writeFile(file);
  return file;
}

function waitForEvent(workflow, ticketId, predicate) {
  return new Promise((resolve, reject) => {
    let unsubscribe;
    let matched = null;
    const timer = setTimeout(() => {
      unsubscribe?.();
      reject(new Error('Timed out waiting for incident-resolution event.'));
    }, 3000);
    const receive = event => {
      if (predicate(event)) {
        matched = event;
        clearTimeout(timer);
        unsubscribe?.();
        resolve(event);
      }
    };
    unsubscribe = workflow.subscribe(ticketId, receive);
    if (matched) unsubscribe();
  });
}

test('Incident Resolution queue and analyst-gated investigation complete end to end', async () => {
  const directory = await mkdtemp(path.join(os.tmpdir(), 's3ops-incident-resolution-'));
  try {
    const workbookPath = await createMetadataWorkbook(directory);
    const updates = [];
    const serviceNow = {
      searchIncidentResponseIncidents: async ({ startDate, endDate, includeResolutionFields }) => {
        assert.equal(startDate, '2026-12-01');
        assert.equal(endDate, '2026-12-28');
        assert.equal(includeResolutionFields, true);
        return { records: [incidentRecord()], total: 1, truncated: false, fetchedAt: '2026-12-28T10:00:00.000Z' };
      },
      findOpenIncidentForResolution: async ({ ticketId, startDate, endDate }) => {
        assert.equal(ticketId, TICKET);
        assert.equal(startDate, '2026-12-01');
        assert.equal(endDate, '2026-12-28');
        return incidentRecord();
      },
      updateIncident: async (ticketId, payload) => {
        updates.push({ ticketId, payload });
        return { number: ticketId, workNotes: true, closeNotes: true };
      },
    };
    const workflow = createIncidentResolutionWorkflow({
      serviceNow, workbookPath, bedrock: null, feedbackTimeoutMs: 2000, logger: { info() {}, warn() {}, error() {} },
    });

    const queue = await workflow.listIncidents({ startDate: '2026-12-01', endDate: '2026-12-28' });
    assert.equal(queue.total, 1);
    assert.equal(queue.assignmentGroup, GROUP);
    assert.equal(queue.incidents[0].ticketId, TICKET);
    assert.equal(queue.incidents[0].description, 'Order service queue is stalled');

    await workflow.start(TICKET, {
      startDate: '2026-12-01',
      endDate: '2026-12-28',
      investigationIssue: 'Diagnose the stalled transactions and identify the likely cause.',
    });
    const diagnosticEvent = waitForEvent(workflow, TICKET, event => event.type === 'ai_suggested_steps');
    const diagnostic = await diagnosticEvent;
    assert.equal(diagnostic.steps.length, 2);
    assert.equal(diagnostic.steps[0].hypothesisId, 'H1');
    assert.equal(diagnostic.steps[0].confidence, 0.82);
    workflow.notifyAgentFeedback('ai_step_feedback', TICKET, { stepIndex: 0, action: 'executed' });
    workflow.notifyAgentFeedback('ai_step_feedback', TICKET, { stepIndex: 1, action: 'confirmed' });

    const resolutionPrompt = await waitForEvent(workflow, TICKET, event => event.type === 'resolution_prompt');
    assert.match(resolutionPrompt.resolutionText, /Restart the order workers/);
    workflow.notifyAgentFeedback('resolution_feedback', TICKET, { action: 'proceed' });

    const finished = await waitForEvent(workflow, TICKET, event => event.type === 'run_finished');
    assert.equal(finished.status, 'completed');
    assert.equal(finished.summary.rootCause, 'Worker backlog');
    assert.equal(finished.summary.problemStatement, 'Diagnose the stalled transactions and identify the likely cause.');
    assert.equal(finished.summary.confidence, 0.82);
    assert.equal(finished.summary.hypotheses[0].status, 'confirmed');
    assert.equal(finished.summary.resolutionActions.length, 1);
    assert.equal(workflow.status(TICKET).status, 'completed');
    assert.equal(updates.length, 1);
    assert.equal(updates[0].ticketId, TICKET);
    assert.match(updates[0].payload.workNotes, /Worker backlog/);
    assert.match(updates[0].payload.workNotes, /Diagnose the stalled transactions/);
    const events = workflow.getEvents(TICKET);
    assert.equal(events.find(event => event.type === 'investigation_tree' && event.nodeType === 'root_cause').confidence, 0.82);
    assert.equal(events.find(event => event.type === 'investigation_tree' && event.nodeType === 'finding').status, 'confirmed');
    assert.ok(events.some(event => event.type === 'evidence_card' && event.severity === 'success'));
    for (const phase of [1, 2, 3, 4]) {
      assert.equal(events.filter(event => event.type === 'phase_bar' && event.phase === phase).at(-1).status, 'complete');
    }
    assert.ok(workflow.getEvents(TICKET).some(event => event.type === 'kb_save_prompt'));

    const saved = await workflow.saveKnowledge(TICKET);
    assert.equal(saved.saved, true);
    const savedWorkbook = new ExcelJS.Workbook();
    await savedWorkbook.xlsx.readFile(workbookPath);
    assert.equal(savedWorkbook.getWorksheet('KG_Audit_Log').rowCount, 2);
  } finally {
    await rm(directory, { recursive: true, force: true });
  }
});

test('Incident Resolution rejects unsupported or out-of-order analyst feedback', async () => {
  const directory = await mkdtemp(path.join(os.tmpdir(), 's3ops-incident-resolution-'));
  try {
    const workbookPath = await createMetadataWorkbook(directory);
    const serviceNow = {
      findOpenIncidentForResolution: async ({ startDate, endDate }) => {
        assert.equal(startDate, '2026-12-01');
        assert.equal(endDate, '2026-12-28');
        return incidentRecord();
      },
    };
    const workflow = createIncidentResolutionWorkflow({
      serviceNow, workbookPath, bedrock: null, feedbackTimeoutMs: 1000, logger: { info() {}, warn() {}, error() {} },
    });
    await assert.rejects(
      workflow.start(TICKET, { startDate: '2026-12-01', endDate: '2026-12-28' }),
      { status: 400 },
    );
    await workflow.start(TICKET, {
      startDate: '2026-12-01',
      endDate: '2026-12-28',
      investigationIssue: 'Investigate the stalled order service.',
    });
    assert.throws(() => workflow.notifyAgentFeedback('resolution_feedback', TICKET, { action: 'proceed' }), /not currently waiting/);
    const diagnostic = await waitForEvent(workflow, TICKET, event => event.type === 'ai_suggested_steps');
    assert.throws(() => workflow.notifyAgentFeedback('ai_step_feedback', TICKET, { stepIndex: 99, action: 'executed' }), /stepIndex/);
    workflow.notifyAgentFeedback('ai_step_feedback', TICKET, { stepIndex: 0, action: 'rule_out' });
    workflow.notifyAgentFeedback('ai_step_feedback', TICKET, { stepIndex: 1, action: 'rule_out' });
    assert.equal(diagnostic.steps.length, 2);
    await waitForEvent(workflow, TICKET, event => event.type === 'investigation_tree' && event.nodeType === 'hypothesis' && event.status === 'ruled-out');
    await waitForEvent(workflow, TICKET, event => event.type === 'resolution_prompt');
    workflow.notifyAgentFeedback('resolution_feedback', TICKET, { action: 'skip' });
    await waitForEvent(workflow, TICKET, event => event.type === 'run_finished');
  } finally {
    await rm(directory, { recursive: true, force: true });
  }
});
