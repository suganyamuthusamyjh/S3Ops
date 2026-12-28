import test from 'node:test';
import assert from 'node:assert/strict';
import * as fs from 'node:fs/promises';
import path from 'node:path';
import os from 'node:os';
import { rootDir } from '../server/config.js';
import {
  loadCodeAgentRules, prepareIncidentSources, SQL_RETURN_CODE, writeIncidentOverrides,
} from '../server/lib/incidentOverrides.js';

const row = (stepName = 'PWMD1000', procStep = 'PWMD0235', returnCode = SQL_RETURN_CODE) => ({
  stepName, procStep, returnCode, lineNumber: 27,
});
const githubFile = path.join(rootDir, 'server', 'context', 'INCIDENT_RESPONSE_GITHUB_RULES.md');
const modificationFile = path.join(rootDir, 'server', 'context', 'INCIDENT_RESPONSE_CODE_MODIFICATION_RULES.md');

async function fixture(t) {
  const codebasePath = await fs.mkdtemp(path.join(os.tmpdir(), 's3ops-overrides-'));
  t.after(() => fs.rm(codebasePath, { recursive: true, force: true }));
  await fs.mkdir(path.join(codebasePath, 'PROC'));
  await fs.mkdir(path.join(codebasePath, 'JCL'));
  const jobPath = path.join(codebasePath, 'JCL', 'HEADER$1.jcl');
  await fs.writeFile(jobPath, '//HEADER$1 JOB (1),\'RUN\'\n/*JOBPARM R=1\n');
  const github = await loadCodeAgentRules(githubFile, 'GitHub Agent');
  const modification = await loadCodeAgentRules(modificationFile, 'Code Modification Agent');
  const source = async (type, name, text) => {
    const file = path.join(codebasePath, type, `${name}${type === 'PROC' ? '.prc' : '.jcl'}`);
    await fs.writeFile(file, text);
    if (type === 'PROC') {
      const job = await fs.readFile(jobPath, 'utf8');
      if (!job.toUpperCase().includes(`EXEC ${name.toUpperCase()}`)) {
        await fs.writeFile(jobPath, `${job}//${name} EXEC ${name}\n`);
      }
    }
    return file;
  };
  const prepare = (evidence, logText = '%Job Name: HEADER$1\r', io) => prepareIncidentSources({ codebasePath, evidence, logText, rules: github, io });
  const write = (sources, io) => writeIncidentOverrides({ codebasePath, sources, rules: modification, io });
  return { codebasePath, source, prepare, write };
}

test('PROC override starts at the failing label and changes only prior-generation consumers', async t => {
  const { codebasePath, source, prepare, write } = await fixture(t);
  const original = '//PREVIOUS EXEC PGM=OLD\r\n//PWMD02350 EXEC PGM=PREFIX\r\n'
    + '//CREATED DD DSN=DATA(+1),DISP=(,CATLG,DELETE)\r\n//*PWMD0235 comment\r\n'
    + '//PWMD0235 EXEC PGM=TEST\r\n//DD1 DD DSN=DATA(+1),DISP=SHR\r\n'
    + '//RECREATE DD DSN=DATA(+1),DISP=(,CATLG,DELETE)\r\n'
    + '//OUT DD DSN=NEW.DATA(+1),DISP=(,CATLG,DELETE)\r\n//* comment +1 +10\r\n'
    + '//TAIL DD DSN=DATA(+1),DISP=SHR\r\n';
  const file = await source('PROC', 'PWMD1000', original);
  const outputs = await write(await prepare([row()]));
  assert.equal(outputs.length, 1);
  assert.equal(outputs[0].outputPath, path.join(codebasePath, 'Override Library', 'HEADER$1.jcl'));
  assert.equal(outputs[0].replacementCount, 1);
  assert.equal(outputs[0].startLine, 5);
  assert.deepEqual(outputs[0].gdgChanges.map(item => item.base), ['DATA']);
  assert.deepEqual(outputs[0].retainedGdgReferences.map(item => item.base), ['DATA', 'NEW.DATA', 'DATA']);
  assert.equal(await fs.readFile(outputs[0].outputPath, 'utf8'),
    "//HEADER$1 JOB (1),'RUN'\n/*JOBPARM R=1\n"
    + '//PWMD0235 EXEC PGM=TEST\r\n//DD1 DD DSN=DATA(0),DISP=SHR\r\n'
    + '//RECREATE DD DSN=DATA(+1),DISP=(,CATLG,DELETE)\r\n'
    + '//OUT DD DSN=NEW.DATA(+1),DISP=(,CATLG,DELETE)\r\n//* comment +1 +10\r\n'
    + '//TAIL DD DSN=DATA(+1),DISP=SHR\r\n');
  assert.equal(await fs.readFile(file, 'utf8'), original);
});

test('GDG updates use producer provenance and disposition while preserving JCL columns', async t => {
  const { source, prepare, write } = await fixture(t);
  const fixed = '//DDFIX DD DSN=FIXED.DATA(+1),DISP=SHR,'.padEnd(71) + 'X00000001';
  const fixedExpected = '//DDFIX DD DSN=FIXED.DATA(0),DISP=SHR,'.padEnd(71) + 'X00000001';
  const original = [
    '//PWMD1000 PROC HLQ=TEST',
    '//PREP EXEC PGM=PREP',
    '//P1 DD DSN=REAL.DATA(+1),DISP=(,CATLG,DELETE)',
    '//P2 DD DSN=INPUT.DATA(+1),DISP=(,CATLG,DELETE)',
    '//P3 DD DSN=FIXED.DATA(+1),DISP=(,CATLG,DELETE)',
    '//PWMD0235 EXEC PGM=TEST,PARM=\'DSN=FAKE(+1),X=O\'\'BRIEN\',N=+1',
    "//DD1 DD DSNAME='REAL.DATA(+1)',DISP=SHR",
    "//DD2 DD DSN=&HLQ..DATA(+1),DISP=(NEW,CATLG,DELETE)",
    '//DD3 DD DSN=REAL.DATA(+10)',
    '//DD4 DD DSN=REAL.DATA(+2)',
    '//DD5 DD DSN=REAL.DATA(0)',
    '//DD6 DD DSN=REAL.DATA(-1)',
    '//DD7 DD DSN=REAL.DATA(MEMBER)',
    '//         INDSN=INPUT.DATA(+1),OUTDSN=\'OUTPUT.DATA(+1)\',',
    '//         OTHER=UNRELATED(+1)',
    '//DD8 DD DSN=REAL.DATA(+1),DISP=UNKNOWN',
    '//*COMMENT DD DSN=COMMENT.DATA(+1)',
    fixed,
    '',
  ].join('\n');
  await source('PROC', 'PWMD1000', original);
  const [output] = await write(await prepare([row()]));
  const expected = original.replace("DSNAME='REAL.DATA(+1)'", "DSNAME='REAL.DATA(0)'")
    .replace('DSN=&HLQ..DATA(+1)', 'DSN=&HLQ..DATA(0)')
    .replace('INDSN=INPUT.DATA(+1)', 'INDSN=INPUT.DATA(0)')
    .replace("OUTDSN='OUTPUT.DATA(+1)'", "OUTDSN='OUTPUT.DATA(0)'")
    .replace(fixed, fixedExpected);
  const actualExpected = "//HEADER$1 JOB (1),'RUN'\n/*JOBPARM R=1\n" + expected.slice(expected.indexOf('//PWMD0235'))
    .replace('DSN=&HLQ..DATA(0)', 'DSN=&HLQ..DATA(+1)')
    .replace("OUTDSN='OUTPUT.DATA(0)'", "OUTDSN='OUTPUT.DATA(+1)'")
    .replace('DSN=&HLQ..DATA(+1)', 'DSN=TEST.DATA(+1)');
  assert.equal(await fs.readFile(output.outputPath, 'utf8'), actualExpected);
  assert.equal(output.replacementCount, 3);
  assert.equal(output.retainedGdgReferences.some(item => item.base === '&HLQ..DATA'
    && item.reason === 'new output after restart boundary'), true);
  assert.equal(output.retainedGdgReferences.some(item => item.base === 'REAL.DATA'
    && item.reason === 'dataset role or disposition is ambiguous'), true);
});

test('complete override keeps job controls, resolves PROC parameters and carries invocation keywords', async t => {
  const { codebasePath, source, prepare, write } = await fixture(t);
  await source('PROC', 'PWMD1000', [
    '//PWMD1000 PROC NAME=DEFAULT,DSET=BASE',
    '//PWMD0235 EXEC PGM=TEST,PARM=\'&NAME\'',
    '//IN DD DSN=&DSET..INPUT,DISP=SHR',
    '//NEXT EXEC PGM=NEXT,DPRTY=(2,1)',
  ].join('\n') + '\n');
  await fs.writeFile(path.join(codebasePath, 'JCL', 'HEADER$1.jcl'), [
    "//HEADER$1 JOB (1),'READY',MSGLEVEL=(1,1),",
    '//         MSGCLASS=Z,CLASS=N',
    '/*JOBPARM R=C03C',
    '//RUN EXEC PWMD1000,NAME=OVERRIDE,DPRTY=(15,9)',
    '//DO_NOT_COPY EXEC PGM=OLD',
  ].join('\n') + '\n');
  const [output] = await write(await prepare([row()]));
  assert.equal(output.procInvocationLine, 4);
  assert.equal(output.resolvedParameterCount, 2);
  assert.deepEqual(output.executionKeywords, [{ name: 'DPRTY', value: '(15,9)' }]);
  const actual = await fs.readFile(output.outputPath, 'utf8');
  assert.equal(actual, [
    "//HEADER$1 JOB (1),'READY',MSGLEVEL=(1,1),",
    '//         MSGCLASS=Z,CLASS=N',
    '/*JOBPARM R=C03C',
    "//PWMD0235 EXEC PGM=TEST,PARM='OVERRIDE',DPRTY=(15,9)",
    '//IN DD DSN=BASE.INPUT,DISP=SHR',
    '//NEXT EXEC PGM=NEXT,DPRTY=(2,1)',
    '',
  ].join('\n'));
  assert.doesNotMatch(actual, /EXEC PWMD1000|DO_NOT_COPY/);
});

test('missing/duplicate PROC invocation and unresolved symbols fail instead of producing incomplete JCL', async t => {
  const { codebasePath, source, prepare, write } = await fixture(t);
  await source('PROC', 'PWMD1000', '//PWMD1000 PROC NAME=DEFAULT\n//PWMD0235 EXEC PGM=TEST,PARM=\'&MISSING\'\n');
  await fs.writeFile(path.join(codebasePath, 'JCL', 'HEADER$1.jcl'), "//HEADER$1 JOB (1),'READY'\n//RUN EXEC PGM=OTHER\n");
  await assert.rejects(prepare([row()]), /Expected one PWMD1000 PROC invocation.*found 0/);
  await fs.writeFile(path.join(codebasePath, 'JCL', 'HEADER$1.jcl'),
    "//HEADER$1 JOB (1),'READY'\n//RUN1 EXEC PWMD1000\n//RUN2 EXEC PWMD1000\n");
  await assert.rejects(prepare([row()]), /Expected one PWMD1000 PROC invocation.*found 2/);
  await fs.writeFile(path.join(codebasePath, 'JCL', 'HEADER$1.jcl'),
    "//HEADER$1 JOB (1),'READY'\n//RUN EXEC PWMD1000\n");
  await assert.rejects(write(await prepare([row()])), /Unresolved PROC symbol.*MISSING/);
});

test('in-stream control data is preserved, including DD DATA and custom delimiters containing JCL-like lines', async t => {
  const { source, prepare, write } = await fixture(t);
  const original = '//PRE EXEC PGM=PRE\n//PREOUT DD DSN=REAL.DATA(+1),DISP=(,CATLG,DELETE)\n'
    + '//PWMD0235 EXEC PGM=TEST\n//SYSIN DD *\nDSN=CONTROL.DATA(+1)\n/*\n'
    + '//SYSIN DD DATA,DLM=@@\n//FAKE DD DSN=CONTROL.DATA(+1)\n@@\n'
    + '//SYSIN DD DATA\n//FAKE DD DSN=CONTROL.DATA(+1)\n/*\n'
    + '//SYSIN DD *\nDSN=CONTROL.DATA(+1)\n'
    + '//REAL DD DSN=REAL.DATA(+1),DISP=SHR\n';
  await source('PROC', 'PWMD1000', original);
  const [output] = await write(await prepare([row()]));
  assert.equal(await fs.readFile(output.outputPath, 'utf8'), "//HEADER$1 JOB (1),'RUN'\n/*JOBPARM R=1\n"
    + original.slice(original.indexOf('//PWMD0235'))
    .replace('DSN=REAL.DATA(+1),DISP=SHR', 'DSN=REAL.DATA(0),DISP=SHR'));
  assert.equal(output.replacementCount, 1);
});

test('unsupported record-spanning quotes and unclosed explicit data blocks fail before writing overrides', async t => {
  const { codebasePath, source, prepare, write } = await fixture(t);
  await source('PROC', 'PWMD1000', "//PWMD0235 EXEC PGM=TEST,PARM='UNFINISHED\n");
  await assert.rejects(prepare([row()]), /quoted JCL operand spans records/);
  await source('PROC', 'PWMD1000', '//PWMD0235 EXEC PGM=TEST\n//SYSIN DD DATA,DLM=@@\n');
  await assert.rejects(prepare([row()]), /missing its delimiter/);
  await source('PROC', 'PWMD1000', "//PWMD0235 EXEC PGM=TEST\n//SYSIN DD *,\n// DLM='@@'\n//FAKE DD DSN=CONTROL.DATA(+1)\n@@\n");
  await assert.rejects(prepare([row()]), /in-stream JCL declaration spans records/);
  await assert.rejects(fs.access(path.join(codebasePath, 'Override Library')), { code: 'ENOENT' });
});

test('blank Step Name uses the log-header JCL name and supports dollar signs in failing labels', async t => {
  const { codebasePath, source, prepare, write } = await fixture(t);
  await source('JCL', 'HEADER$1', '//HEAD JOB TEST\n//STEP$020 EXEC PGM=SKIP\n'
    + '//OUT DD DSN=DATA(+1),DISP=(,CATLG,DELETE)\n//STEP$02 EXEC PGM=FAIL\n//DD DD DSN=DATA(+1),DISP=SHR\n');
  const selections = await prepare([row('', 'STEP$02')], '%Job Name: HEADER$1\r');
  assert.equal(selections[0].sourceType, 'JCL');
  const [output] = await write(selections);
  assert.equal(output.outputPath, path.join(codebasePath, 'Override Library', 'HEADER$1.jcl'));
  assert.equal(await fs.readFile(output.outputPath, 'utf8'), '//HEAD JOB TEST\n//STEP$02 EXEC PGM=FAIL\n//DD DD DSN=DATA(0),DISP=SHR\n');
});

test('multiple qualifying rows select the earliest source step per job; nonmatching Return Codes are ignored', async t => {
  const { source, prepare, write } = await fixture(t);
  await source('PROC', 'PWMD1000', '//FIRST EXEC PGM=A\n//DD1 DD DSN=A(+1)\n//SECOND EXEC PGM=B\n//DD2 DD DSN=B(+1)\n');
  await source('PROC', 'OTHER', '//OTHERSTEP EXEC PGM=C\n//DD3 DD DSN=C(+1)\n');
  const allRows = [
    row('MISSING', 'NOTFOUND', 'ABEND (S999)/(9999)'),
    row('PWMD1000', 'SECOND'),
    row('PWMD1000', 'FIRST'),
    row('PWMD1000', 'SECOND'),
    row('OTHER', 'OTHERSTEP'),
  ];
  await assert.rejects(prepare(allRows), /conflict on job output HEADER\$1/);
  const selections = await prepare(allRows.slice(0, -1));
  assert.equal(selections.length, 1);
  const outputs = await write(selections);
  assert.equal(outputs.length, 1);
  assert.equal(await fs.readFile(outputs[0].outputPath, 'utf8'), "//HEADER$1 JOB (1),'RUN'\n/*JOBPARM R=1\n"
    + '//FIRST EXEC PGM=A\n//DD1 DD DSN=A(+1)\n//SECOND EXEC PGM=B\n//DD2 DD DSN=B(+1)\n');
});

test('missing PROC never falls back to JCL; missing or duplicate statements and unsafe names fail explicitly', async t => {
  const { source, prepare } = await fixture(t);
  await source('JCL', 'HEADER', '//PWMD0235 EXEC PGM=TEST\n');
  await assert.rejects(prepare([row('MISSING')], '%Job Name: HEADER\n'), /Expected one PROC source/);
  await source('PROC', 'PWMD1000', '//OTHER EXEC PGM=TEST\n');
  await assert.rejects(prepare([row()]), /Expected one \/\/PWMD0235.*found 0/);
  await source('PROC', 'PWMD1000', '//PWMD0235 EXEC PGM=A\n//PWMD0235 EXEC PGM=B\n');
  await assert.rejects(prepare([row()]), /Expected one \/\/PWMD0235.*found 2/);
  await assert.rejects(prepare([row('', 'PWMD0235')], ''), /Job Name header/);
  await assert.rejects(prepare([row('PWMD1000', '')]), /Failing Proc Step/);
  await assert.rejects(prepare([row('..\\outside')]), /safe member name/);
  await assert.rejects(prepare([row('MISSING', 'STEP', 'ABEND (S888)')]), /No qualifying ABEND/);
});

test('existing identical outputs are reused; conflicts fail before creating any new output', async t => {
  const { codebasePath, source, prepare, write } = await fixture(t);
  await source('PROC', 'PWMD1000', '//PWMD0235 EXEC PGM=TEST\n//DD DD DSN=DATA(+1)\n');
  const selections = await prepare([row()]);
  const [created] = await write(selections);
  const originalStat = await fs.stat(created.outputPath);
  const [reused] = await write(selections);
  assert.equal(reused.status, 'reused');
  assert.equal((await fs.stat(created.outputPath)).mtimeMs, originalStat.mtimeMs);
  await fs.writeFile(created.outputPath, 'Do not overwrite this existing output.');
  await assert.rejects(write(selections), /already exists with different content/);
  assert.equal(await fs.readFile(created.outputPath, 'utf8'), 'Do not overwrite this existing output.');
  await assert.rejects(fs.access(path.join(codebasePath, 'Override Library', 'MISSING.jcl')), { code: 'ENOENT' });
});

test('source and Override Library junctions cannot redirect reads or writes outside the codebase', async t => {
  const { codebasePath, source, prepare, write } = await fixture(t);
  await source('PROC', 'PWMD1000', '//PWMD0235 EXEC PGM=TEST\n');
  const selections = await prepare([row()]);
  const outside = await fs.mkdtemp(path.join(os.tmpdir(), 's3ops-override-outside-'));
  t.after(() => fs.rm(outside, { recursive: true, force: true }));
  await fs.symlink(outside, path.join(codebasePath, 'Override Library'), process.platform === 'win32' ? 'junction' : 'dir');
  await assert.rejects(write(selections), /outside the configured codebase/);
  assert.deepEqual(await fs.readdir(outside), []);
  const otherRoot = await fs.mkdtemp(path.join(os.tmpdir(), 's3ops-source-junction-'));
  t.after(() => fs.rm(otherRoot, { recursive: true, force: true }));
  await fs.symlink(outside, path.join(otherRoot, 'PROC'), process.platform === 'win32' ? 'junction' : 'dir');
  const rules = await loadCodeAgentRules(githubFile, 'GitHub Agent');
  await assert.rejects(prepareIncidentSources({ codebasePath: otherRoot, evidence: [row()], logText: '%Job Name: HEADER$1\n', rules }), /outside the configured codebase/);
});

test('a write failure removes the file newly created for that incident', async t => {
  const { codebasePath, source, prepare, write } = await fixture(t);
  await source('PROC', 'FIRST', '//STEP1 EXEC PGM=FIRST\n');
  const selections = await prepare([row('FIRST', 'STEP1')]);
  const io = { ...fs, open: async (file, flags) => {
    if (path.basename(file) === 'HEADER$1.jcl') throw Object.assign(new Error('denied'), { code: 'EACCES' });
    return fs.open(file, flags);
  } };
  await assert.rejects(write(selections, io), { code: 'EACCES' });
  assert.deepEqual(await fs.readdir(path.join(codebasePath, 'Override Library')), []);
  assert.equal(await fs.readFile(path.join(codebasePath, 'PROC', 'FIRST.prc'), 'utf8'), '//STEP1 EXEC PGM=FIRST\n');
});

test('agent rules are re-read, hashed, and fail closed for missing, invalid or disabled policies', async t => {
  const { codebasePath } = await fixture(t);
  const file = path.join(codebasePath, 'rules.md');
  const text = await fs.readFile(githubFile, 'utf8');
  await fs.writeFile(file, text);
  const first = await loadCodeAgentRules(file, 'GitHub Agent');
  await fs.writeFile(file, `${text}\nAdditional rule documentation.\n`);
  assert.notEqual((await loadCodeAgentRules(file, 'GitHub Agent')).hash, first.hash);
  await fs.writeFile(file, text.replace('"executionEnabled": true', '"executionEnabled": false'));
  await assert.rejects(loadCodeAgentRules(file, 'GitHub Agent'), /Unsupported or disabled/);
  await fs.writeFile(file, '```json\nnot valid JSON\n```');
  await assert.rejects(loadCodeAgentRules(file, 'GitHub Agent'), /valid JSON policy/);
  await assert.rejects(loadCodeAgentRules(path.join(codebasePath, 'missing.md'), 'GitHub Agent'), /Cannot read.*ENOENT/);
  const modification = await fs.readFile(modificationFile, 'utf8');
  await fs.writeFile(file, modification.replace('"restart-provenance-disposition"', '"literal-all"'));
  await assert.rejects(loadCodeAgentRules(file, 'Code Modification Agent'), /Unsupported or disabled/);
});
