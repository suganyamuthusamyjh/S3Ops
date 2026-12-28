import path from 'node:path';
import { createApp } from './app.js';
import { loadEnvironment, readConfig, rootDir } from './config.js';
import { createServiceNowClient } from './services/servicenow.js';
import { createRetrievalWorkflow } from './services/retrievalWorkflow.js';
import { createIncidentResponseWorkflow } from './services/incidentResponseWorkflow.js';
import { createIncidentResolutionWorkflow } from './services/incidentResolutionWorkflow.js';

loadEnvironment();
const config = readConfig();
const serviceNow = createServiceNowClient(config.servicenow);
const incidentResponseWorkflow = createIncidentResponseWorkflow({ serviceNow });
const incidentResolutionWorkflow = createIncidentResolutionWorkflow({ serviceNow });
const retrievalWorkflow = await createRetrievalWorkflow({
  serviceNow,
  rulesFile: path.join(rootDir, 'server', 'context', 'SELF_SERVICE_DATA_RETRIEVAL_RULES.md'),
  stateFile: path.join(rootDir, 'server', 'runtime', 'self-service-retrieval.json'),
});

if (!serviceNow.isConfigured()) {
  console.warn('ServiceNow is not configured. Set SERVICENOW_BASE_URL, SERVICENOW_USERNAME and SERVICENOW_PASSWORD in .env.');
}

const server = createApp({
  serviceNow,
  retrievalWorkflow,
  incidentResponseWorkflow,
  incidentResolutionWorkflow,
  distDir: config.distDir,
  baseUrl: config.servicenow.baseUrl,
  rcaBackendUrl: config.rcaBackendUrl,
}).listen(config.port, '127.0.0.1', () => {
  console.log(`S3OPS API listening on http://127.0.0.1:${config.port}`);
  retrievalWorkflow.start();
});
server.on('close', () => retrievalWorkflow.stop());
