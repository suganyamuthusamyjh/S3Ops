import test from 'node:test';
import assert from 'node:assert/strict';
import * as fs from 'node:fs/promises';
import path from 'node:path';
import os from 'node:os';
import {
  analyzeReturnCodes, createIncidentResponseWorkflow, extractJobName, INCIDENT_RESPONSE_INPUTS, NON_SQL_MESSAGE, SQL_RETURN_CODE,
} from '../server/services/incidentResponseWorkflow.js';

const incident = (number, job, application = 'COMM') => ({
  sys_id: number.toLowerCase(), number: { value: number, display_value: number },
  short_description: { value: `source: LCS Job Name: ${job} FAILED Generation Number: 293 Application Name: ${application} on CA WLA` },
});
const table = (code = SQL_RETURN_CODE, newline = '\r') => [
  '%Job Step Stats:',
  `%${'Step Name'.padEnd(20)}${'Proc Step'.padEnd(20)}${'Return Code'.padEnd(20)}${'Sequence'.padEnd(20)}Bytes Read`,
  `%${'PWMD1000'.padEnd(20)}${'PWMD0235'.padEnd(20)}${code.padEnd(20)}${'11'.padEnd(20)}0`,
  '%',
].join(newline);

async function fixture(t, records, options = {}) {
  const root = await fs.mkdtemp(path.join(os.tmpdir(), 's3ops-incident-'));
  t.after(() => fs.rm(root, { recursive: true, force: true }));
  const codebasePath = path.join(root, 'codebase');
  await fs.mkdir(path.join(codebasePath, 'PROC'), { recursive: true });
  await fs.mkdir(path.join(codebasePath, 'JCL'));
  await fs.writeFile(path.join(codebasePath, 'PROC', 'PWMD1000.prc'), '//PREVIOUS EXEC PGM=OLD\n//PWMD0235 EXEC PGM=TEST\n//DD1 DD DSN=DATA(+1)\n');
  const workflow = createIncidentResponseWorkflow({
    serviceNow: { searchIncidentResponseIncidents: async () => ({ records, total: records.length, truncated: false }) },
    inputs: { ...INCIDENT_RESPONSE_INPUTS, codebasePath, logsPath: root },
    ...options,
  });
  async function log(job, content = table(), file = 'SYSLOG.txt', date = '2026-01-02T00:00:00Z') {
    if (!/^%Job\s+Name:/im.test(content)) content = `%Job Name: ${job}\r${content}`;
    const folder = path.join(root, job);
    await fs.mkdir(folder, { recursive: true });
    const filePath = path.join(folder, file);
    await fs.writeFile(filePath, content);
    await fs.utimes(filePath, new Date(date), new Date(date));
    const proc = content.match(/%(\S+)\s+(\S+)\s+ABEND/i)?.[1];
    if (proc) {
      await fs.writeFile(path.join(codebasePath, 'JCL', `${job}.jcl`),
        `//${job} JOB (1),'TEST'\r/*JOBPARM R=1\r//${proc} EXEC ${proc}\r`);
    }
    return filePath;
  }
  return { workflow, root, log, codebasePath };
}

async function finishWorkflow(workflow) {
  for (let attempt = 0; attempt < 400; attempt++) {
    const snapshot = workflow.status();
    if (snapshot.run.status !== 'running') return snapshot;
    await new Promise(resolve => setTimeout(resolve, 5));
  }
  assert.fail('Incident Response did not finish.');
}

test('job extraction preserves dollar signs and rejects missing, ambiguous, and unsafe job names', () => {
  assert.equal(extractJobName('source: LCS Job Name: PWGW0$02 FAILED Application Name: COMM'), 'PWGW0$02');
  assert.equal(extractJobName('job name: VCOMDR$1 FAILED comm'), 'VCOMDR$1');
  for (const description of ['COMM', 'COMM Job Name:', 'COMM Job Name: X Job Name: Y', 'COMM Job Name: ..\\outside', 'COMM Job Name: C:\\outside', 'COMM Job Name: ..', 'COMM Job Name: CON']) {
    assert.throws(() => extractJobName(description));
  }
});

test('parser matches exact Return Code cells, with real-format percent prefixes and CR/LF variants', () => {
  for (const newline of ['\r', '\n', '\r\n']) {
    const evidence = analyzeReturnCodes(table(SQL_RETURN_CODE, newline));
    assert.equal(evidence.length, 1);
    assert.equal(evidence[0].lineNumber, 3);
    assert.equal(evidence[0].procStep, 'PWMD0235');
    assert.equal(evidence[0].returnCode, SQL_RETURN_CODE);
  }
  for (const code of ['0', 'ABEND (S888)', 'ABEND (9080)', 'ABEND (S888)/(9999)', 'ABEND (s888)/(9080)', `${SQL_RETURN_CODE}X`]) {
    assert.deepEqual(analyzeReturnCodes(`Message mentions ${SQL_RETURN_CODE}\n${table(code, '\n')}`), []);
  }
  assert.deepEqual(analyzeReturnCodes(table('0').replace('PWMD0235'.padEnd(20), SQL_RETURN_CODE.padEnd(20))), []);
  assert.throws(() => analyzeReturnCodes(`Unstructured error ${SQL_RETURN_CODE}`), /missing a Return Code/);
  assert.throws(() => analyzeReturnCodes(table().replace(SQL_RETURN_CODE, ' '.repeat(SQL_RETURN_CODE.length))), /invalid row/);
  assert.throws(() => analyzeReturnCodes(table().split('\r').slice(0, 2).join('\r')), /no readable rows/);
});

test('a marker in an older log cannot qualify an incident whose newest log does not match', async t => {
  const { workflow, log } = await fixture(t, [incident('INC1', 'JOB')]);
  await log('JOB', table(), 'old.txt', '2026-01-01T00:00:00Z');
  await log('JOB', table('0'), 'new.TXT', '2026-01-02T00:00:00Z');
  workflow.start();
  const { run } = await finishWorkflow(workflow);
  assert.equal(run.status, 'completed');
  assert.equal(run.incidents[0].status, 'not-sql');
  assert.equal(path.basename(run.incidents[0].logPath), 'new.TXT');
  assert.deepEqual(run.incidents[0].evidence, []);
  assert.equal(run.incidents[0].processExplanation.at(-1).decision, 'stop');
  assert.match(run.incidents[0].processExplanation.at(-1).details, /next incident/);
});

test('job-folder junctions cannot redirect reads outside the configured log root', async t => {
  const { workflow, root } = await fixture(t, [incident('INC1', 'LINK')]);
  const outside = await fs.mkdtemp(path.join(os.tmpdir(), 's3ops-outside-'));
  t.after(() => fs.rm(outside, { recursive: true, force: true }));
  await fs.writeFile(path.join(outside, 'SYSLOG.txt'), table());
  await fs.symlink(outside, path.join(root, 'LINK'), process.platform === 'win32' ? 'junction' : 'dir');
  workflow.start();
  const { run } = await finishWorkflow(workflow);
  assert.equal(run.status, 'completed-with-errors');
  assert.equal(run.incidents[0].status, 'failed');
  assert.match(run.incidents[0].message, /outside the configured log root/);
  assert.equal(run.incidents[0].logPath, undefined);
  assert.equal(run.incidents[0].processExplanation.at(-1).decision, 'skip');
  assert.equal(await fs.readFile(path.join(outside, 'SYSLOG.txt'), 'utf8'), table());
});

test('workflow filters COMM case-insensitively and uses newest file modification time rather than filename', async t => {
  const { workflow, log, codebasePath } = await fixture(t, [
    { sys_id: 'skip', number: 'INC0', short_description: 'Other application without job information' },
    incident('INC1', 'PWMD0$02', 'comm'),
    incident('INC2', 'VCOMDR$1'),
    incident('INC3', 'PWVD0$01'),
  ]);
  await log('PWMD0$02', table('0'), 'ZZZ-old.txt', '2026-01-01T00:00:00Z');
  const newest = await log('PWMD0$02', table(), 'AAA-new.txt');
  await log('VCOMDR$1', `Outside table: ${SQL_RETURN_CODE}\r${table('0')}`);
  await log('PWVD0$01');
  assert.equal(workflow.start().run.status, 'running');
  const result = await finishWorkflow(workflow);
  assert.equal(result.run.status, 'completed');
  assert.deepEqual(result.run.incidents.map(row => row.status), ['skipped', 'override-created', 'not-sql', 'override-created']);
  const handoff = result.run.incidents[1];
  assert.equal(path.basename(handoff.logPath), path.basename(newest));
  assert.equal(handoff.codebasePath, codebasePath);
  assert.equal(handoff.evidence[0].procStep, 'PWMD0235');
  assert.equal(result.run.incidents[2].message, NON_SQL_MESSAGE);
  assert.deepEqual(result.agents.map(agent => agent.status), ['completed', 'completed', 'completed', 'completed', 'completed', 'not-implemented', 'not-implemented']);
});

test('the priority incident is attempted first without dropping other fetched incidents or changing their relative order', async t => {
  for (const missingLog of [false, true]) {
    await t.test(missingLog ? 'priority log error' : 'priority success', async sub => {
      const attempts = [];
      const records = [
        incident('INC0000001', 'OTHER_A'),
        incident('INC08841255', 'PRIORITY'),
        incident('INC0000002', 'OTHER_B'),
      ];
      const { workflow, log } = await fixture(sub, records, { io: {
        ...fs,
        realpath: async file => {
          const name = path.basename(file);
          if (['OTHER_A', 'PRIORITY', 'OTHER_B'].includes(name)) attempts.push(name);
          return fs.realpath(file);
        },
      } });
      await log('OTHER_A');
      await log('OTHER_B');
      if (!missingLog) await log('PRIORITY');
      workflow.start();
      const { run } = await finishWorkflow(workflow);
      assert.equal(run.priorityIncidentFound, true);
      assert.deepEqual(run.incidents.map(row => row.number), ['INC08841255', 'INC0000001', 'INC0000002']);
      assert.deepEqual(attempts, ['PRIORITY', 'OTHER_A', 'OTHER_B']);
      assert.equal(run.incidents[0].status, missingLog ? 'failed' : 'override-created');
      assert.ok(run.incidents.slice(1).every(row => row.status === 'override-created'));
      assert.equal(run.status, missingLog ? 'completed-with-errors' : 'completed');
      assert.deepEqual(records.map(row => row.number.value), ['INC0000001', 'INC08841255', 'INC0000002']);
    });
  }
});

test('an absent priority incident leaves the retrieved list and remaining processing order intact', async t => {
  const { workflow, log } = await fixture(t, [incident('INC1', 'FIRST'), incident('INC2', 'SECOND')]);
  await log('FIRST');
  await log('SECOND');
  workflow.start();
  const { run } = await finishWorkflow(workflow);
  assert.equal(run.priorityIncidentFound, false);
  assert.equal(run.status, 'completed');
  assert.deepEqual(run.incidents.map(row => row.number), ['INC1', 'INC2']);
  assert.ok(run.incidents.every(row => row.status === 'override-created'));
});

test('missing log skips only that incident and later incidents still create overrides', async t => {
  const { workflow, log } = await fixture(t, [incident('INC1', 'FIRST'), incident('INC2', 'MISSING'), incident('INC3', 'LATER')]);
  await log('FIRST');
  await log('LATER');
  workflow.start();
  const { run } = await finishWorkflow(workflow);
  assert.equal(run.status, 'completed-with-errors');
  assert.equal(run.error, undefined);
  assert.match(run.incidents[1].message, /ENOENT/);
  assert.deepEqual(run.incidents.map(row => row.status), ['override-created', 'failed', 'override-created']);
  assert.equal(path.basename(run.incidents[2].logPath), 'SYSLOG.txt');
  assert.deepEqual(run.stages, ['completed', 'completed', 'completed-with-errors', 'completed', 'completed']);
});

test('invalid intent skips only that incident without inventing a job name or blocking later logs', async t => {
  const { workflow, log } = await fixture(t, [
    { number: 'INC1', sys_id: '1', short_description: 'COMM failure, job unspecified' },
    incident('INC2', 'LATER'),
  ]);
  await log('LATER');
  workflow.start();
  const { run } = await finishWorkflow(workflow);
  assert.equal(run.status, 'completed-with-errors');
  assert.match(run.incidents[0].message, /Job Name/);
  assert.equal(run.incidents[0].jobName, undefined);
  assert.deepEqual(run.incidents.map(row => row.status), ['failed', 'override-created']);
  assert.deepEqual(run.stages, ['completed', 'completed-with-errors', 'completed', 'completed', 'completed']);
});

test('log errors remain visible, are not classified as non-SQL, and do not block later incidents', async t => {
  for (const scenario of ['tie', 'empty', 'unreadable', 'header', 'unexpected']) {
    await t.test(scenario, async sub => {
      const logged = [];
      const { workflow, log, root } = await fixture(sub, [incident('INC1', 'JOB'), incident('INC2', 'LATER')], {
        logger: { error: error => logged.push(error) },
        io: {
          ...fs,
          readFile: async (...args) => {
            if (path.basename(path.dirname(args[0])) === 'JOB') {
              if (scenario === 'unreadable') throw Object.assign(new Error('denied'), { code: 'EACCES' });
              if (scenario === 'unexpected') throw new Error('Unexpected read error');
            }
            return fs.readFile(...args);
          },
        },
      });
      if (scenario === 'empty') {
        await fs.mkdir(path.join(root, 'JOB'));
      } else {
        await log('JOB', scenario === 'header' ? 'No return table' : table());
        if (scenario === 'tie') await log('JOB', table('0'), 'same-time.txt');
      }
      await log('LATER');
      workflow.start();
      const { run } = await finishWorkflow(workflow);
      assert.equal(run.status, 'completed-with-errors');
      assert.deepEqual(run.incidents.map(row => row.status), ['failed', 'override-created']);
      assert.notEqual(run.incidents[0].message, NON_SQL_MESSAGE);
      assert.match(run.incidents[0].message, {
        tie: /newest modification time/, empty: /No TXT/, unreadable: /EACCES/,
        header: /missing a Return Code/, unexpected: /Unexpected Incident Response error/,
      }[scenario]);
      if (scenario === 'unexpected') assert.equal(logged[0].message, 'Unexpected read error');
    });
  }
});

test('source lookup and output conflicts skip their incidents, and the final incident still creates an override', async t => {
  const { workflow, log, codebasePath } = await fixture(t, [
    incident('INC1', 'BADSRC'), incident('INC2', 'BADOUT'), incident('INC3', 'LAST'),
  ]);
  await log('BADSRC', table().replace('PWMD1000'.padEnd(20), 'MISSING'.padEnd(20)));
  await log('BADOUT', table().replace('PWMD1000'.padEnd(20), 'CONFLICT'.padEnd(20)));
  await log('LAST');
  await fs.writeFile(path.join(codebasePath, 'PROC', 'CONFLICT.prc'), '//PWMD0235 EXEC PGM=TEST\n');
  await fs.mkdir(path.join(codebasePath, 'Override Library'));
  await fs.writeFile(path.join(codebasePath, 'Override Library', 'BADOUT.jcl'), 'Existing output must stay unchanged.');
  workflow.start();
  const { run } = await finishWorkflow(workflow);
  assert.equal(run.status, 'completed-with-errors');
  assert.deepEqual(run.incidents.map(item => item.status), ['failed', 'failed', 'override-created']);
  assert.equal(run.incidents[0].failedAgent, 'GitHub Agent');
  assert.equal(run.incidents[1].failedAgent, 'Code Modification Agent', run.incidents[1].message);
  assert.match(run.incidents[1].message, /not overwritten/);
  assert.equal(await fs.readFile(path.join(codebasePath, 'Override Library', 'BADOUT.jcl'), 'utf8'), 'Existing output must stay unchanged.');
  const output = run.incidents[2].overrides[0];
  assert.equal(await fs.readFile(output.outputPath, 'utf8'), "//LAST JOB (1),'TEST'\r/*JOBPARM R=1\r"
    + '//PWMD0235 EXEC PGM=TEST\n//DD1 DD DSN=DATA(+1)\n');
  assert.equal(run.incidents[2].sources[0].content, undefined);
  assert.equal(run.incidents[2].sources[0].fullContent, undefined);
  assert.equal(run.incidents[2].processExplanation.some(item => item.agent === 'Log Analysis Agent'
    && item.title === 'Exact ABEND row found'), true);
  assert.equal(run.incidents[2].processExplanation.at(-1).decision, 'complete');
  assert.deepEqual(run.stages, ['completed', 'completed', 'completed', 'completed-with-errors', 'completed-with-errors']);
});

test('a transient policy-loading error skips the incident and the next incident re-reads the rules', async t => {
  let reads = 0;
  const { workflow, log } = await fixture(t, [incident('INC1', 'FIRST'), incident('INC2', 'LAST')], { io: {
    ...fs,
    readFile: async (...args) => {
      if (path.basename(args[0]) === 'INCIDENT_RESPONSE_GITHUB_RULES.md' && ++reads === 1) return '```json\nnull\n```';
      return fs.readFile(...args);
    },
  } });
  await log('FIRST');
  await log('LAST');
  workflow.start();
  const { run } = await finishWorkflow(workflow);
  assert.equal(reads, 2);
  assert.deepEqual(run.incidents.map(item => item.status), ['failed', 'override-created']);
  assert.equal(run.incidents[0].failedAgent, 'GitHub Agent');
  assert.match(run.incidents[0].message, /Unsupported or disabled/);
});

test('no incidents or no COMM matches completes without touching the log root', async t => {
  for (const records of [[], [{ number: 'INC1', short_description: 'Unrelated application' }]]) {
    const { workflow } = await fixture(t, records, { io: {} });
    assert.equal(workflow.status().run, null);
    workflow.start();
    const { run, agents } = await finishWorkflow(workflow);
    assert.equal(run.status, 'completed');
    assert.equal(agents[3].status, 'not-applicable');
  }
});

test('overlapping starts share one run, status is isolated, and retrieval errors remain explicit', async () => {
  let release;
  let calls = 0;
  const pending = new Promise(resolve => { release = resolve; });
  const workflow = createIncidentResponseWorkflow({
    serviceNow: { searchIncidentResponseIncidents: async () => { calls++; return pending; } },
  });
  const first = workflow.start();
  const second = workflow.start();
  assert.equal(first.run.id, second.run.id);
  first.run.status = 'tampered';
  assert.equal(workflow.status().run.status, 'running');
  assert.equal(calls, 1);
  release({ records: [], total: 1, truncated: true });
  const failed = await finishWorkflow(workflow);
  assert.equal(failed.run.status, 'failed');
  assert.match(failed.run.error, /incomplete/);
  assert.equal(failed.agents[0].status, 'failed');
});
