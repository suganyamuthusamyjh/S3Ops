const MAX_REQUEST_BYTES = 1024 * 1024;
const FORWARDED_REQUEST_HEADERS = [
  'accept',
  'content-type',
  'x-request-id',
];

export function createRcaProxy({ backendUrl, timeoutMs = 120_000, fetchImpl = globalThis.fetch, logger = console }) {
  return async function rcaProxy(req, res) {
    if (!backendUrl) {
      res.status(503).json({ error: 'Incident RCA backend is not configured. Set RCA_BACKEND_URL on the server.' });
      return;
    }

    let body;
    if (!['GET', 'HEAD'].includes(req.method)) {
      const chunks = [];
      let size = 0;
      for await (const chunk of req) {
        size += chunk.length;
        if (size > MAX_REQUEST_BYTES) {
          res.status(413).json({ error: 'Incident RCA request is too large.' });
          return;
        }
        chunks.push(chunk);
      }
      body = Buffer.concat(chunks);
    }

    let target;
    try {
      const prefix = '/api/incident-rca';
      const relativeRequest = req.originalUrl?.startsWith(prefix)
        ? req.originalUrl.slice(prefix.length) || '/'
        : req.url;
      const backendPath = relativeRequest.split('?')[0] === '/health'
        ? relativeRequest
        : `/api${relativeRequest}`;
      target = new URL(backendPath, `${backendUrl}/`);
    } catch {
      res.status(500).json({ error: 'Incident RCA backend URL is invalid.' });
      return;
    }

    const headers = {};
    for (const header of FORWARDED_REQUEST_HEADERS) {
      if (req.headers[header] !== undefined) headers[header] = req.headers[header];
    }

    try {
      const response = await fetchImpl(target, {
        method: req.method,
        headers,
        body,
        signal: AbortSignal.timeout(timeoutMs),
      });
      const responseBody = Buffer.from(await response.arrayBuffer());
      res.status(response.status);
      const contentType = response.headers.get('content-type');
      if (contentType) res.set('Content-Type', contentType);
      res.set('Cache-Control', 'no-store');
      res.send(responseBody);
    } catch (error) {
      if (error?.name === 'TimeoutError') {
        res.status(504).json({ error: 'Incident RCA backend timed out. Retry the operation.' });
        return;
      }
      logger.error('Incident RCA backend request failed:', error);
      res.status(502).json({ error: 'Incident RCA backend is unavailable. Make sure the RCA service is running.' });
    }
  };
}
