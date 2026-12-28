import { randomUUID } from 'node:crypto';

// Short-lived in-memory store so incidents fetched once can be analysed and exported without re-sending them.
export function createDatasetStore({ ttlMs = 2 * 60 * 60 * 1000, maxEntries = 12, now = () => Date.now() } = {}) {
  const entries = new Map();

  function prune() {
    for (const [id, entry] of entries) if (now() - entry.touchedAt > ttlMs) entries.delete(id);
    while (entries.size > maxEntries) entries.delete(entries.keys().next().value);
  }

  return {
    save(dataset) {
      prune();
      const id = randomUUID();
      entries.set(id, { ...dataset, id, touchedAt: now() });
      prune();
      return id;
    },
    get(id) {
      prune();
      const entry = entries.get(id);
      if (entry) entry.touchedAt = now();
      return entry || null;
    },
    setAnalysis(id, analysis) {
      const entry = entries.get(id);
      if (entry) entry.analysis = analysis;
    },
  };
}
