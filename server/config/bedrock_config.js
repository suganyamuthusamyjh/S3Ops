export const BEDROCK_CONFIG = Object.freeze({
  modelId: process.env.AWS_BEDROCK_MODEL_ID || 'us.anthropic.claude-sonnet-4-20250514-v1:0',
  region: process.env.AWS_REGION || 'us-west-2',
  temperature: 0.1,
  timeoutMs: 30000,
});

export function createBedrockInvocation(env = process.env, fetchImpl = globalThis.fetch) {
  const endpoint = env.AWS_BEDROCK_ENDPOINT?.trim();
  if (!endpoint || typeof fetchImpl !== 'function') return null;
  return async ({ ticketId, description, intents = [], diagnosticFallback = false }) => {
    const prompt = diagnosticFallback
      ? `You are an IT incident diagnostic assistant. Return evidence-based, non-destructive diagnostic guidance. Do not claim to have executed commands or changed systems.\nIncident ID: ${ticketId}\nDescription: ${description}\nGenerate JSON only: {"hypotheses":[{"title":"...","description":"...","confidence":0.0,"steps":["..."]}],"resolution_steps":["..."]}. Set confidence to a number from 0 to 1 based on the evidence in the incident description. Resolution steps must be recommendations requiring analyst approval.`
      : `You are an IT incident classification assistant.\nIncident ID: ${ticketId}\nDescription: ${description}\nKnown Intents:\n${intents.join('\n')}\nRespond with ONLY: {"intent":"<KEY or unknown>","confidence":0.0,"reasoning":"..."}`;
    const controller = new AbortController();
    const timer = setTimeout(() => controller.abort(), BEDROCK_CONFIG.timeoutMs);
    try {
      const headers = { 'content-type': 'application/json' };
      if (env.AWS_BEDROCK_API_KEY) headers.authorization = `Bearer ${env.AWS_BEDROCK_API_KEY}`;
      const response = await fetchImpl(endpoint, {
        method: 'POST', headers, signal: controller.signal,
        body: JSON.stringify({ modelId: BEDROCK_CONFIG.modelId, prompt, temperature: BEDROCK_CONFIG.temperature }),
      });
      if (!response.ok) throw new Error(`AWS Bedrock request failed with HTTP ${response.status}`);
      const payload = await response.json();
      const text = payload.outputText || payload.content?.[0]?.text || payload.completion || '';
      const json = text.match(/\{[\s\S]*\}/)?.[0];
      return json ? JSON.parse(json) : {};
    } finally {
      clearTimeout(timer);
    }
  };
}
