import test from 'node:test';
import assert from 'node:assert/strict';
import { readConfig } from '../server/config.js';
import { createJiraClient, JiraError } from '../server/services/jira.js';

const config = {
  backendUrl: 'http://127.0.0.1:8002',
  configured: true,
  timeoutMs: 1000,
};

const json = (body, status = 200) => new Response(JSON.stringify(body), {
  status,
  headers: { 'Content-Type': 'application/json' },
});

test('Jira API config exposes only backend settings and a configured flag to Node', () => {
  const { jira } = readConfig({
    JIRA_BASE_URL: 'https://example.atlassian.net/',
    JIRA_EMAIL: 'user@example.com',
    JIRA_API_TOKEN: 'test-token',
    JIRA_BOARD_ID: ' 42 ',
    JIRA_TIMEOUT_MS: '2500',
  });

  assert.deepEqual(jira, {
    backendUrl: 'http://127.0.0.1:8002',
    configured: true,
    timeoutMs: 2500,
  });
  assert.equal(Object.hasOwn(jira, 'apiToken'), false);
});

test('Jira Story count is off by default and the Node API delegates to Python when enabled', async () => {
  const calls = [];
  const client = createJiraClient(config, async (url, options) => {
    calls.push({ url, options });
    return json({ configured: true, connected: true, storyCount: 7, checkedAt: '2026-12-29T00:00:00Z' });
  });

  assert.equal((await client.checkConnection()).storyCount, null);
  assert.equal(calls.length, 0);

  client.setLiveEnabled(true);
  const status = await client.checkConnection();
  assert.equal(status.storyCount, 7);
  assert.equal(status.connected, true);
  assert.equal(calls.length, 1);
  assert.equal(calls[0].url, 'http://127.0.0.1:8002/stories/count');
  assert.equal(calls[0].options.headers.Authorization, undefined);

  await client.checkConnection();
  assert.equal(calls.length, 1);
  await client.checkConnection({ force: true });
  assert.equal(calls.length, 2);
});

test('Jira status reports missing configuration without making a request', async () => {
  let calls = 0;
  const client = createJiraClient({ ...config, configured: false }, async () => { calls++; });
  client.setLiveEnabled(true);
  const status = await client.checkConnection();

  assert.equal(status.configured, false);
  assert.equal(status.storyCount, null);
  assert.match(status.message, /Jira URL, email, API token, and board ID/);
  assert.equal(calls, 0);
});

test('Jira backend errors are surfaced without exposing arbitrary response bodies', async () => {
  const client = createJiraClient(config, async () => json({ error: 'Jira rejected the configured credentials.' }, 502));
  client.setLiveEnabled(true);

  await assert.rejects(client.checkConnection(), error => {
    assert.ok(error instanceof JiraError);
    assert.match(error.message, /configured credentials/);
    assert.doesNotMatch(error.message, /private server response/);
    assert.equal(error.status, 502);
    return true;
  });
});
