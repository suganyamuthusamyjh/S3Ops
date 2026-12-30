export class JiraError extends Error {
  constructor(message, status = 502) {
    super(message);
    this.name = 'JiraError';
    this.status = status;
    this.expose = true;
  }
}

const STATUS_CACHE_MS = 60000;

export function createJiraClient(config, fetchImpl = globalThis.fetch) {
  let liveEnabled = false;
  let statusCache = null;

  const isConfigured = () => config.configured;
  const setLiveEnabled = enabled => {
    liveEnabled = Boolean(enabled);
    statusCache = null;
    return { liveEnabled };
  };

  async function checkConnection({ force = false } = {}) {
    if (!liveEnabled) {
      return {
        configured: isConfigured(),
        connected: false,
        liveEnabled: false,
        state: 'offline',
        storyCount: null,
        message: 'Live Jira mode is off.',
      };
    }
    if (!isConfigured()) {
      return {
        configured: false,
        connected: false,
        liveEnabled: true,
        state: 'offline',
        storyCount: null,
        message: 'Jira URL, email, API token, and board ID must be configured on the server.',
      };
    }
    if (!force && statusCache && Date.now() - statusCache.checkedAt < STATUS_CACHE_MS) return statusCache.value;

    let response;
    try {
      response = await fetchImpl(`${config.backendUrl}/stories/count`, {
        headers: { Accept: 'application/json' },
        signal: AbortSignal.timeout(config.timeoutMs),
      });
    } catch (error) {
      const message = error?.name === 'TimeoutError'
        ? 'Jira backend request timed out.'
        : 'Unable to reach the Jira Python backend. Make sure it is running.';
      throw new JiraError(message, error?.name === 'TimeoutError' ? 504 : 502);
    }

    let body;
    try {
      body = await response.json();
    } catch {
      throw new JiraError('Jira Python backend returned an invalid response.', 502);
    }
    if (!response.ok) {
      throw new JiraError(body?.error || `Jira Python backend returned HTTP ${response.status}.`, response.status);
    }
    if (!body?.configured) {
      return {
        configured: false,
        connected: false,
        liveEnabled: true,
        state: 'offline',
        storyCount: null,
        message: body?.message || 'Jira is not configured in the Python backend.',
      };
    }
    if (body.connected !== true || !Number.isSafeInteger(body.storyCount) || body.storyCount < 0) {
      throw new JiraError('Jira Python backend returned an invalid Story count.', 502);
    }

    const value = {
      ...body,
      liveEnabled: true,
      state: body.connected ? 'connected' : 'offline',
    };
    statusCache = { checkedAt: Date.now(), value };
    return value;
  }

  return { isConfigured, isLiveEnabled: () => liveEnabled, setLiveEnabled, checkConnection };
}
