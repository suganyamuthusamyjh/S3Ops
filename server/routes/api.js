import express, { Router } from 'express';
import { ALL_GROUPS, ASSIGNMENT_GROUPS, REQUEST_GROUPS, REQUEST_STATE_FILTERS, STATE_FILTERS, TASK_APPLICATIONS } from '../data/assignmentGroups.js';
import { describeIncident, fromMappedRow, fromServiceNow, SERVICENOW_FIELD_MAP, toListRow } from '../lib/incidents.js';
import { toTaskRow } from '../lib/tasks.js';
import { autoMapColumns, buildWorkbook, exportFileName, parseIncidentFile } from '../lib/excel.js';
import { runTicketAgent } from '../lib/ticketAgent.js';
import { validateSearchFilters } from '../services/servicenow.js';

export const INCIDENT_NUMBER = /^[A-Z]{2,5}\d{5,12}$/;
const UPLOAD_LIMIT = '25mb';

function datasetResponse(id, dataset) {
  return {
    datasetId: id,
    source: dataset.source,
    total: dataset.incidents.length,
    incidents: dataset.incidents.map(toListRow),
  };
}

export function createApiRouter({ serviceNow, jira, retrievalWorkflow, incidentResponseWorkflow, incidentResolutionWorkflow, store, baseUrl = '' }) {
  const router = Router();

  router.get('/incident-resolution/options', (req, res) => {
    if (!incidentResolutionWorkflow) return res.status(503).json({ error: 'Incident Resolution workflow is not configured.' });
    res.set('Cache-Control', 'no-store');
    res.json({ assignmentGroup: incidentResolutionWorkflow.assignmentGroup });
  });

  router.get('/incident-resolution/incidents', async (req, res, next) => {
    try {
      if (!incidentResolutionWorkflow) return res.status(503).json({ error: 'Incident Resolution workflow is not configured.' });
      const startDate = String(req.query.startDate || '').trim();
      const endDate = String(req.query.endDate || '').trim();
      const datePattern = /^\d{4}-\d{2}-\d{2}$/;
      if (!datePattern.test(startDate) || !datePattern.test(endDate)) {
        return res.status(400).json({ error: 'Choose a valid start date and end date.' });
      }
      if (startDate > endDate) return res.status(400).json({ error: 'The start date must be on or before the end date.' });
      res.set('Cache-Control', 'no-store');
      res.json(await incidentResolutionWorkflow.listIncidents({ startDate, endDate }));
    } catch (error) {
      next(error);
    }
  });

  router.post('/incident-resolution/select', express.json({ limit: '8kb' }), async (req, res, next) => {
    try {
      if (!incidentResolutionWorkflow) return res.status(503).json({ error: 'Incident Resolution workflow is not configured.' });
      const ticketId = String(req.body?.ticketId || '');
      const startDate = String(req.body?.startDate || '').trim();
      const endDate = String(req.body?.endDate || '').trim();
      const datePattern = /^\d{4}-\d{2}-\d{2}$/;
      if (!datePattern.test(startDate) || !datePattern.test(endDate)) {
        return res.status(400).json({ error: 'Choose a valid start date and end date.' });
      }
      if (startDate > endDate) return res.status(400).json({ error: 'The start date must be on or before the end date.' });
      res.set('Cache-Control', 'no-store');
      const investigationIssue = String(req.body?.investigationIssue || '').trim();
      res.status(202).json(await incidentResolutionWorkflow.start(ticketId, { startDate, endDate, investigationIssue }));
    } catch (error) {
      next(error);
    }
  });

  router.get('/incident-resolution/status/:ticketId', (req, res, next) => {
    try {
      if (!incidentResolutionWorkflow) return res.status(503).json({ error: 'Incident Resolution workflow is not configured.' });
      res.set('Cache-Control', 'no-store');
      res.json(incidentResolutionWorkflow.status(req.params.ticketId));
    } catch (error) {
      next(error);
    }
  });

  router.get('/incident-resolution/events', (req, res, next) => {
    if (!incidentResolutionWorkflow) return res.status(503).json({ error: 'Incident Resolution workflow is not configured.' });
    const ticketId = String(req.query.ticketId || '');
    if (!ticketId) return res.status(400).json({ error: 'ticketId is required.' });
    let afterEventId = Number.parseInt(req.get('last-event-id') || req.query.after || '0', 10);
    if (!Number.isSafeInteger(afterEventId) || afterEventId < 0) afterEventId = 0;
    res.status(200).set({
      'Content-Type': 'text/event-stream',
      'Cache-Control': 'no-cache, no-transform',
      Connection: 'keep-alive',
      'X-Accel-Buffering': 'no',
    });
    res.flushHeaders?.();
    const send = event => {
      if (!res.writableEnded) res.write(`id: ${event.id}\ndata: ${JSON.stringify(event)}\n\n`);
    };
    let unsubscribe;
    try {
      unsubscribe = incidentResolutionWorkflow.subscribe(ticketId, send, afterEventId);
    } catch (error) {
      if (!res.headersSent) return next(error);
      res.end();
      return;
    }
    const heartbeat = setInterval(() => {
      if (!res.writableEnded) res.write(': keep-alive\n\n');
    }, 15000);
    res.on('close', () => {
      clearInterval(heartbeat);
      unsubscribe();
    });
  });

  router.post('/incident-resolution/feedback', express.json({ limit: '2kb' }), (req, res, next) => {
    try {
      if (!incidentResolutionWorkflow) return res.status(503).json({ error: 'Incident Resolution workflow is not configured.' });
      const ticketId = String(req.body?.ticketId || '');
      const type = String(req.body?.type || '');
      if (!ticketId || !type) return res.status(400).json({ error: 'ticketId and type are required.' });
      res.set('Cache-Control', 'no-store');
      res.json(incidentResolutionWorkflow.notifyAgentFeedback(type, ticketId, req.body));
    } catch (error) {
      next(error);
    }
  });

  router.post('/incident-resolution/knowledge/save', express.json({ limit: '2kb' }), async (req, res, next) => {
    try {
      if (!incidentResolutionWorkflow) return res.status(503).json({ error: 'Incident Resolution workflow is not configured.' });
      const ticketId = String(req.body?.ticketId || '');
      if (!ticketId) return res.status(400).json({ error: 'ticketId is required.' });
      res.set('Cache-Control', 'no-store');
      res.json(await incidentResolutionWorkflow.saveKnowledge(ticketId));
    } catch (error) {
      next(error);
    }
  });

  router.get('/incident-response/workflow', (req, res) => {
    if (!incidentResponseWorkflow) return res.status(503).json({ error: 'Incident Response workflow is not configured.' });
    res.set('Cache-Control', 'no-store');
    res.json(incidentResponseWorkflow.status());
  });

  router.post('/incident-response/run', express.json({ limit: '2kb' }), (req, res) => {
    if (!incidentResponseWorkflow) return res.status(503).json({ error: 'Incident Response workflow is not configured.' });
    const startDate = String(req.body?.startDate || '').trim();
    const endDate = String(req.body?.endDate || '').trim();
    const datePattern = /^\d{4}-\d{2}-\d{2}$/;
    if (!datePattern.test(startDate) || !datePattern.test(endDate)) {
      return res.status(400).json({ error: 'Choose a valid start date and end date.' });
    }
    if (startDate > endDate) {
      return res.status(400).json({ error: 'The start date must be on or before the end date.' });
    }
    res.set('Cache-Control', 'no-store');
    res.status(202).json(incidentResponseWorkflow.start({ startDate, endDate }));
  });

  router.post('/incident-response/feedback', async (req, res, next) => {
    try {
      if (!incidentResponseWorkflow) return res.status(503).json({ error: 'Incident Response workflow is not configured.' });
      const ticketId = String(req.body?.ticketId || '');
      const type = String(req.body?.type || '');
      if (!ticketId || !type) return res.status(400).json({ error: 'ticketId and type are required.' });
      res.set('Cache-Control', 'no-store');
      res.json(await incidentResponseWorkflow.notifyAgentFeedback(type, ticketId, req.body));
    } catch (error) {
      next(error);
    }
  });

  router.get('/self-service/workflow', async (req, res, next) => {
    try {
      if (!retrievalWorkflow) return res.status(503).json({ error: 'Data Retrieval workflow is not configured.' });
      res.set('Cache-Control', 'no-store');
      res.json(await retrievalWorkflow.status());
    } catch (error) {
      next(error);
    }
  });

  router.post('/self-service/retrieval/run', async (req, res, next) => {
    try {
      if (!retrievalWorkflow) return res.status(503).json({ error: 'Data Retrieval workflow is not configured.' });
      res.set('Cache-Control', 'no-store');
      res.json(await retrievalWorkflow.run());
    } catch (error) {
      next(error);
    }
  });

  router.post('/self-service/user-list', express.raw({ type: () => true, limit: UPLOAD_LIMIT }), async (req, res, next) => {
    try {
      if (!retrievalWorkflow) return res.status(503).json({ error: 'Data Retrieval workflow is not configured.' });
      let fileName;
      try {
        fileName = decodeURIComponent(String(req.get('x-file-name') || '')).replace(/[\\/]/g, '_').slice(0, 200);
      } catch {
        return res.status(400).json({ error: 'The upload filename is invalid.' });
      }
      if (!Buffer.isBuffer(req.body) || !req.body.length) return res.status(400).json({ error: 'Choose a User List CSV file to upload.' });
      res.set('Cache-Control', 'no-store');
      res.json(await retrievalWorkflow.uploadUserList(req.body, fileName));
    } catch (error) {
      next(error);
    }
  });

  router.post('/self-service/reconciliation/run', async (req, res, next) => {
    try {
      if (!retrievalWorkflow) return res.status(503).json({ error: 'Data Retrieval workflow is not configured.' });
      res.set('Cache-Control', 'no-store');
      res.json(await retrievalWorkflow.reconcile());
    } catch (error) {
      next(error);
    }
  });

  router.get('/self-service/reconciliation/export/:dataset', async (req, res, next) => {
    try {
      if (!retrievalWorkflow) return res.status(503).json({ error: 'Data Retrieval workflow is not configured.' });
      const analysis = await retrievalWorkflow.exportDataset(req.params.dataset);
      const buffer = await buildWorkbook(analysis);
      res.set({
        'Content-Type': 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        'Content-Disposition': `attachment; filename="Self_Service_${req.params.dataset}.xlsx"`,
        'Cache-Control': 'no-store',
      });
      res.send(Buffer.from(buffer));
    } catch (error) {
      next(error);
    }
  });

  router.post('/self-service/decision/run', async (req, res, next) => {
    try {
      if (!retrievalWorkflow) return res.status(503).json({ error: 'Decision workflow is not configured.' });
      res.set('Cache-Control', 'no-store');
      res.json(await retrievalWorkflow.decide());
    } catch (error) {
      next(error);
    }
  });

  const serviceNowRoutes = {
    'incident': kind => retrievalWorkflow.createServiceNowIncident(kind),
  };
  for (const [name, action] of Object.entries(serviceNowRoutes)) {
    router.post(`/self-service/servicenow/:kind/${name}`, express.json({ limit: '2kb' }), async (req, res, next) => {
      try {
        if (!retrievalWorkflow) return res.status(503).json({ error: 'Workflow is not configured.' });
        res.set('Cache-Control', 'no-store');
        res.json(await action(req.params.kind, req.body));
      } catch (error) {
        next(error);
      }
    });
  }
  router.post('/self-service/servicenow/automation/run', async (req, res, next) => {
    try {
      if (!retrievalWorkflow) return res.status(503).json({ error: 'Workflow is not configured.' });
      res.set('Cache-Control', 'no-store');
      res.json(await retrievalWorkflow.automateServiceNow());
    } catch (error) {
      next(error);
    }
  });

  router.get('/self-service/decision/export/:workbook', async (req, res, next) => {
    try {
      if (!retrievalWorkflow) return res.status(503).json({ error: 'Decision workflow is not configured.' });
      const { analysis, fileName } = await retrievalWorkflow.exportDecision(req.params.workbook);
      const buffer = await buildWorkbook(analysis);
      res.set({
        'Content-Type': 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        'Content-Disposition': `attachment; filename="${fileName}"`,
        'Cache-Control': 'no-store',
      });
      res.send(Buffer.from(buffer));
    } catch (error) {
      next(error);
    }
  });

  router.get('/health', (req, res) => {
    res.json({ status: 'ok', servicenowConfigured: serviceNow.isConfigured() });
  });

  router.get('/servicenow/status', async (req, res, next) => {
    try {
      res.set('Cache-Control', 'no-store');
      res.json(await serviceNow.checkConnection({ force: req.query.refresh === 'true' }));
    } catch (error) {
      next(error);
    }
  });

  router.post('/servicenow/live-mode', express.json({ limit: '1kb' }), (req, res) => {
    if (typeof req.body?.liveEnabled !== 'boolean') {
      return res.status(400).json({ error: 'liveEnabled must be true or false.' });
    }
    if (!serviceNow.setLiveEnabled) {
      return res.status(503).json({ error: 'ServiceNow live mode is not configurable.' });
    }
    const mode = serviceNow.setLiveEnabled(req.body.liveEnabled);
    res.json({ ...mode, configured: serviceNow.isConfigured(), state: mode.liveEnabled ? 'checking' : 'offline' });
  });

  router.get('/jira/status', async (req, res, next) => {
    if (!jira) return res.status(503).json({ error: 'Jira integration is not configured on the server.' });
    try {
      res.set('Cache-Control', 'no-store');
      res.json(await jira.checkConnection({ force: req.query.refresh === 'true' }));
    } catch (error) {
      next(error);
    }
  });

  router.post('/jira/live-mode', express.json({ limit: '1kb' }), (req, res) => {
    if (typeof req.body?.liveEnabled !== 'boolean') {
      return res.status(400).json({ error: 'liveEnabled must be true or false.' });
    }
    if (!jira?.setLiveEnabled) {
      return res.status(503).json({ error: 'Jira live mode is not configurable.' });
    }
    const mode = jira.setLiveEnabled(req.body.liveEnabled);
    res.json({
      ...mode,
      configured: jira.isConfigured(),
      state: mode.liveEnabled ? 'checking' : 'offline',
      storyCount: null,
    });
  });

  router.get('/assignment-groups', (req, res) => {
    res.json({
      all: ALL_GROUPS,
      groups: ASSIGNMENT_GROUPS,
      states: Object.entries(STATE_FILTERS).map(([value, { label }]) => ({ value, label })),
    });
  });

  router.get('/tasks/options', (req, res) => {
    res.json({
      all: ALL_GROUPS,
      groups: REQUEST_GROUPS,
      applications: TASK_APPLICATIONS,
      states: Object.entries(REQUEST_STATE_FILTERS).map(([value, { label }]) => ({ value, label })),
    });
  });

  router.post('/tasks/search', express.json({ limit: '10kb' }), async (req, res, next) => {
    const { filters, error } = validateSearchFilters(req.body || {}, { groups: REQUEST_GROUPS, states: REQUEST_STATE_FILTERS });
    if (error) {
      res.status(400).json({ error });
      return;
    }
    if (!TASK_APPLICATIONS.includes(req.body?.application)) {
      res.status(400).json({ error: 'Choose an application from the list.' });
      return;
    }
    filters.application = req.body.application;
    try {
      const result = await serviceNow.searchTasks(filters);
      const groupLabel = filters.group === ALL_GROUPS ? `All ${REQUEST_GROUPS.length} groups` : filters.group;
      res.set('Cache-Control', 'no-store');
      res.json({
        total: result.records.length,
        source: {
          type: 'servicenow',
          label: `ServiceNow tasks · ${filters.application} · ${groupLabel} · ${filters.startDate} to ${filters.endDate}`,
          filters: { startDate: filters.startDate, endDate: filters.endDate, group: filters.group, state: filters.state, application: filters.application },
          fetchedAt: result.fetchedAt,
          matched: result.total,
          truncated: result.truncated,
        },
        tasks: result.records.map(toTaskRow),
      });
    } catch (caught) {
      next(caught);
    }
  });

  router.post('/incidents/search', express.json({ limit: '10kb' }), async (req, res, next) => {
    const { filters, error } = validateSearchFilters(req.body || {});
    if (error) {
      res.status(400).json({ error });
      return;
    }
    try {
      const result = await serviceNow.searchIncidents(filters);
      const incidents = result.records.map(fromServiceNow);
      const groupLabel = filters.group === ALL_GROUPS ? `All ${ASSIGNMENT_GROUPS.length} groups` : filters.group;
      const source = {
        type: 'servicenow',
        label: `ServiceNow · ${groupLabel} · ${filters.startDate} to ${filters.endDate}`,
        filters: { startDate: filters.startDate, endDate: filters.endDate, group: filters.group, state: filters.state },
        fieldMapping: SERVICENOW_FIELD_MAP,
        fetchedAt: result.fetchedAt,
        matched: result.total,
        truncated: result.truncated,
      };
      const id = store.save({ incidents, source });
      res.set('Cache-Control', 'no-store');
      res.json(datasetResponse(id, { incidents, source }));
    } catch (caught) {
      next(caught);
    }
  });

  router.post('/incidents/upload', express.raw({ type: () => true, limit: UPLOAD_LIMIT }), async (req, res, next) => {
    let fileName = '';
    try {
      fileName = decodeURIComponent(String(req.get('x-file-name') || '')).replace(/[\\/]/g, '_').slice(0, 200);
    } catch {
      fileName = '';
    }
    if (!Buffer.isBuffer(req.body) || !req.body.length) {
      res.status(400).json({ error: 'Choose an Excel or CSV file to upload.' });
      return;
    }
    try {
      const { headers, rows, sheetName } = await parseIncidentFile(req.body, fileName);
      const mapping = autoMapColumns(headers);
      if (!mapping.short_description && !mapping.description) {
        res.status(400).json({ error: 'Could not find a Short description or Description column. Rename the column and upload again.' });
        return;
      }
      const incidents = rows.map(row => fromMappedRow(row, mapping)).filter(incident => incident.short_description || incident.description);
      const source = {
        type: 'excel',
        label: `${fileName || 'Uploaded file'} (sheet: ${sheetName})`,
        fileName,
        sheetName,
        fieldMapping: mapping,
        unmappedColumns: headers.filter(header => !Object.values(mapping).includes(header)),
        fetchedAt: new Date().toISOString(),
        matched: incidents.length,
        truncated: false,
      };
      const id = store.save({ incidents, source });
      res.json(datasetResponse(id, { incidents, source }));
    } catch (error) {
      next(error);
    }
  });

  router.post('/agent/run', express.json({ limit: '10kb' }), (req, res) => {
    const datasetId = String(req.body?.datasetId || '');
    const dataset = store.get(datasetId);
    if (!dataset) {
      res.status(404).json({ error: 'This incident list has expired. Fetch or upload the incidents again.' });
      return;
    }
    if (!dataset.incidents.length) {
      res.status(400).json({ error: 'There are no incidents to analyse.' });
      return;
    }
    const analysis = runTicketAgent(dataset.incidents, { source: dataset.source });
    store.setAnalysis(datasetId, analysis);
    res.set('Cache-Control', 'no-store');
    res.json({ datasetId, ...analysis });
  });

  router.get('/agent/export/:datasetId', async (req, res, next) => {
    const dataset = store.get(req.params.datasetId);
    if (!dataset?.analysis) {
      res.status(404).json({ error: 'Run the agent before exporting.' });
      return;
    }
    try {
      const buffer = await buildWorkbook(dataset.analysis);
      res.set({
        'Content-Type': 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        'Content-Disposition': `attachment; filename="${exportFileName()}"`,
        'Cache-Control': 'no-store',
      });
      res.send(Buffer.from(buffer));
    } catch (error) {
      next(error);
    }
  });

  router.get('/incidents/:number', async (req, res, next) => {
    const number = req.params.number.trim().toUpperCase();
    if (!INCIDENT_NUMBER.test(number)) {
      res.status(400).json({ error: 'Enter a valid incident number, for example INC08753044.' });
      return;
    }
    try {
      const record = await serviceNow.findIncident(number);
      if (!record) {
        res.status(404).json({ error: `${number} was not found in ServiceNow.` });
        return;
      }
      res.set('Cache-Control', 'no-store');
      res.json({ incident: describeIncident(record, baseUrl) });
    } catch (error) {
      next(error);
    }
  });

  router.use((req, res) => res.status(404).json({ error: 'Not found' }));

  return router;
}
