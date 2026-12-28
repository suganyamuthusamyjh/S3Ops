import test from 'node:test';
import assert from 'node:assert/strict';
import { categories, ENABLED_WORKBENCHES, filterWorkbenches, workbenches } from '../src/data/workbenches.js';

test('Incident Resolution and Incident RCA are enabled workbenches', () => {
  const rca = workbenches.find(item => item.name === 'Incident RCA');
  assert.equal(workbenches.length, 29);
  assert.equal(rca.category, 'Ops & Incident');
  assert.equal(ENABLED_WORKBENCHES['Incident RCA'], 'incident-rca');
  assert.equal(ENABLED_WORKBENCHES['Incident Resolution'], 'incident-resolution');
  assert.equal(categories.find(item => item.name === 'All').count, 29);
  assert.equal(categories.find(item => item.name === 'Ops & Incident').count, 9);
});

test('search finds a workbench by case-insensitive title or subtitle', () => {
  assert.equal(filterWorkbenches(workbenches, '  TICKET INTELLIGENCE ', 'All')[0].name, 'Ticket Intelligence Hub');
  assert.equal(filterWorkbenches(workbenches, 'RAG Powered', 'All')[0].name, 'Knowledge Intelligence');
});

test('category and search filters are combined', () => {
  const results = filterWorkbenches(workbenches, 'code', 'Dev & Security');
  assert.ok(results.length > 0);
  assert.ok(results.every(item => item.category === 'Dev & Security' && `${item.name} ${item.description}`.toLowerCase().includes('code')));
  assert.deepEqual(filterWorkbenches(workbenches, 'Ticket Intelligence', 'Knowledge'), []);
});

test('empty search shows category results and unknown searches show none', () => {
  assert.deepEqual(filterWorkbenches(workbenches, ' ', 'All'), workbenches);
  assert.deepEqual(filterWorkbenches(workbenches, 'not-a-workbench', 'All'), []);
});
