import { existsSync } from 'node:fs';
import path from 'node:path';
import express from 'express';
import { createApiRouter } from './routes/api.js';
import { createDatasetStore } from './services/datasetStore.js';
import { createRcaProxy } from './services/rcaProxy.js';

export function createApp({ serviceNow, jira, retrievalWorkflow, incidentResponseWorkflow, incidentResolutionWorkflow, distDir, baseUrl = '', rcaBackendUrl = '', store = createDatasetStore(), logger = console }) {
  const app = express();
  app.disable('x-powered-by');

  app.use('/api/incident-rca', createRcaProxy({ backendUrl: rcaBackendUrl, logger }));
  app.use('/api', createApiRouter({ serviceNow, jira, retrievalWorkflow, incidentResponseWorkflow, incidentResolutionWorkflow, store, baseUrl }));

  if (distDir && existsSync(path.join(distDir, 'index.html'))) {
    app.use(express.static(distDir));
    app.get(/^(?!\/api(\/|$)).*/, (req, res) => res.sendFile(path.join(distDir, 'index.html')));
  }

  // eslint-disable-next-line no-unused-vars
  app.use((error, req, res, next) => {
    const status = error.status || 500;
    if (status >= 500 && !error.expose) logger.error(error);
    res.status(status).json({ error: error.expose ? error.message : 'Unexpected server error.' });
  });

  return app;
}
