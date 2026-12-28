import test from 'node:test';
import assert from 'node:assert/strict';
import { createApp } from '../server/app.js';
import { readConfig } from '../server/config.js';

async function withApp(options, run) {
  const app = createApp({
    serviceNow: { isConfigured: () => false },
    ...options,
  });
  const server = app.listen(0, '127.0.0.1');
  await new Promise(resolve => server.once('listening', resolve));
  try {
    await run(`http://127.0.0.1:${server.address().port}`);
  } finally {
    await new Promise(resolve => server.close(resolve));
  }
}

test('default configuration uses ServiceNowTest for all ServiceNow traffic', () => {
  const config = readConfig({});
  assert.equal(config.servicenow.baseUrl, 'https://manulifetest.service-now.com/api/now/table/incident/');
  assert.equal(config.servicenow.taskUrl, 'https://manulifetest.service-now.com/api/now/table/task');
  assert.equal(config.rcaBackendUrl, 'http://127.0.0.1:8001');
});

test('Incident RCA proxy preserves method, path, query, JSON body and response status', async () => {
  let received;
  const fetchImpl = async (url, options) => {
    received = { url, options };
    return new Response(JSON.stringify({ workflow_id: 'rca-1', status: 'completed' }), {
      status: 201,
      headers: { 'Content-Type': 'application/json' },
    });
  };

  await withApp({
    rcaBackendUrl: 'http://127.0.0.1:9000',
    logger: { error() {} },
  }, async base => {
    const { createRcaProxy } = await import('../server/services/rcaProxy.js');
    const express = (await import('express')).default;
    const proxyApp = express();
    proxyApp.use('/api/incident-rca', createRcaProxy({
      backendUrl: 'http://127.0.0.1:9000',
      fetchImpl,
      logger: { error() {} },
    }));
    const proxyServer = proxyApp.listen(0, '127.0.0.1');
    await new Promise(resolve => proxyServer.once('listening', resolve));
    try {
      const response = await fetch(`http://127.0.0.1:${proxyServer.address().port}/api/incident-rca/rca/run?source=s3ops`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', 'X-Request-Id': 'request-1' },
        body: JSON.stringify({ incident_id: 'INC12345', extended_search: true }),
      });
      assert.equal(response.status, 201);
      assert.deepEqual(await response.json(), { workflow_id: 'rca-1', status: 'completed' });
    } finally {
      await new Promise(resolve => proxyServer.close(resolve));
    }
  });

  assert.equal(received.url.href, 'http://127.0.0.1:9000/api/rca/run?source=s3ops');
  assert.equal(received.options.method, 'POST');
  assert.equal(received.options.headers['x-request-id'], 'request-1');
  assert.deepEqual(JSON.parse(received.options.body.toString()), { incident_id: 'INC12345', extended_search: true });
});

test('Incident RCA proxy maps the backend health endpoint without the API prefix', async () => {
  let target;
  await withApp({ rcaBackendUrl: '' }, async base => {
    const { createRcaProxy } = await import('../server/services/rcaProxy.js');
    const express = (await import('express')).default;
    const app = express();
    app.use('/api/incident-rca', createRcaProxy({
      backendUrl: 'http://127.0.0.1:9000',
      fetchImpl: async url => {
        target = url.href;
        return new Response(JSON.stringify({ status: 'ok' }), {
          headers: { 'Content-Type': 'application/json' },
        });
      },
    }));
    const server = app.listen(0, '127.0.0.1');
    await new Promise(resolve => server.once('listening', resolve));
    try {
      const response = await fetch(`http://127.0.0.1:${server.address().port}/api/incident-rca/health`);
      assert.equal(response.status, 200);
    } finally {
      await new Promise(resolve => server.close(resolve));
    }
  });
  assert.equal(target, 'http://127.0.0.1:9000/health');
});

test('Incident RCA proxy returns explicit unavailable and upstream errors', async () => {
  await withApp({ rcaBackendUrl: '' }, async base => {
    const response = await fetch(`${base}/api/incident-rca/incidents/INC12345`);
    assert.equal(response.status, 503);
    assert.match((await response.json()).error, /not configured/);
  });

  await withApp({
    rcaBackendUrl: 'http://127.0.0.1:9000',
    logger: { error() {} },
  }, async base => {
    const { createRcaProxy } = await import('../server/services/rcaProxy.js');
    const express = (await import('express')).default;
    const proxyApp = express();
    proxyApp.use('/api/incident-rca', createRcaProxy({
      backendUrl: 'http://127.0.0.1:9000',
      fetchImpl: async () => { throw new Error('offline'); },
      logger: { error() {} },
    }));
    const proxyServer = proxyApp.listen(0, '127.0.0.1');
    await new Promise(resolve => proxyServer.once('listening', resolve));
    try {
      const response = await fetch(`http://127.0.0.1:${proxyServer.address().port}/api/incident-rca/incidents/INC12345`);
      assert.equal(response.status, 502);
      assert.match((await response.json()).error, /unavailable/);
    } finally {
      await new Promise(resolve => proxyServer.close(resolve));
    }
  });
});
