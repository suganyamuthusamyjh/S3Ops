import * as fs from 'node:fs/promises';
import path from 'node:path';
import { createHash } from 'node:crypto';

export const SQL_RETURN_CODE = 'ABEND (S888)/(9080)';

const fail = message => Object.assign(new Error(message), { expose: true });
const hash = text => createHash('sha256').update(text).digest('hex');

export function assertMemberName(name, label) {
  if (typeof name !== 'string' || !name || /[<>:"/\\|?*\x00-\x20]/.test(name)
    || name.includes('..') || /[. ]$/.test(name)
    || /^(?:CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(?:\.|$)/i.test(name)) {
    throw fail(`${label} is missing or is not a safe member name.`);
  }
}

export function isWithin(parent, child) {
  const relative = path.relative(parent, child);
  return relative !== '' && !relative.startsWith(`..${path.sep}`) && relative !== '..' && !path.isAbsolute(relative);
}

export async function loadCodeAgentRules(file, agent, io = fs) {
  let text;
  try {
    text = await io.readFile(file, 'utf8');
  } catch (error) {
    throw fail(`Cannot read ${agent} rules (${error.code || 'read error'}).`);
  }
  let policy;
  try {
    const blocks = [...text.matchAll(/```json\s*([\s\S]*?)```/g)];
    if (blocks.length !== 1) throw new Error('Expected one JSON policy.');
    policy = JSON.parse(blocks[0][1]);
  } catch {
    throw fail(`${agent} rules must contain exactly one valid JSON policy block.`);
  }
  const common = policy?.version === (agent === 'Code Modification Agent' ? 5 : 2) && policy.executionEnabled === true
    && policy.requiredReturnCode === SQL_RETURN_CODE
    && policy.onIncidentError === 'skip-incident-and-continue';
  const supported = agent === 'GitHub Agent'
    ? policy?.mode === 'local-proc-jcl' && policy.procDirectory === 'PROC' && policy.procExtension === '.prc'
      && policy.jclDirectory === 'JCL' && policy.jclExtension === '.jcl'
      && policy.fallback === 'log-header-job-name-only-when-step-name-empty'
      && policy.multipleMatches === 'earliest-source-step-per-member'
    : agent === 'Code Modification Agent'
      && policy?.outputDirectory === 'Override Library' && policy.outputExtension === '.jcl'
      && policy.copyThrough === 'end-of-source-file'
      && policy.replacement?.search === '(+1)' && policy.replacement.value === '(0)'
      && policy.replacement.mode === 'restart-provenance-disposition'
      && Array.isArray(policy.replacement.operands) && policy.replacement.operands.length > 0
      && policy.replacement.operands.every(name => ['DSN', 'DSNAME', 'INDSN', 'OUTDSN'].includes(name))
      && policy.replacement.newOutput === 'keep-plus-one'
      && policy.replacement.unknownRole === 'retain-and-report'
      && policy.replacement.restartBoundary === 'earliest-failing-step'
      && policy.assembly?.jobPreamble === 'copy-through-before-proc-invocation'
      && policy.assembly.inlinedTail === 'failing-step-through-source-eof'
      && policy.assembly.parameters === 'resolve-proc-defaults-then-job-invocation'
      && policy.assembly.outputName === 'log-header-job-name'
      && policy.existingOutput === 'reuse-identical-otherwise-error';
  if (!common || !supported) throw fail(`Unsupported or disabled ${agent} policy. Check its Markdown rules.`);
  return { ...policy, hash: hash(text) };
}

function logHeaderJobName(text) {
  const names = text.split(/\r\n|\r|\n/)
    .map(line => line.match(/^%?Job\s+Name\s*:\s*(\S+)\s*$/i)?.[1]).filter(Boolean);
  if (names.length !== 1) throw fail('Expected exactly one Job Name header in the log for JCL fallback.');
  assertMemberName(names[0], 'Log-header Job Name');
  return names[0];
}

async function sourceFile(root, memberName, type, rules, io) {
  const directory = await io.realpath(path.join(root, type === 'PROC' ? rules.procDirectory : rules.jclDirectory));
  if (!isWithin(root, directory)) throw fail(`${type} directory resolves outside the configured codebase.`);
  const extension = type === 'PROC' ? rules.procExtension : rules.jclExtension;
  const expected = `${memberName}${extension}`.toUpperCase();
  const matches = (await io.readdir(directory, { withFileTypes: true }))
    .filter(entry => entry.isFile() && entry.name.toUpperCase() === expected);
  if (matches.length !== 1) throw fail(`Expected one ${type} source for ${memberName}, found ${matches.length}.`);
  const file = await io.realpath(path.join(directory, matches[0].name));
  if (!isWithin(directory, file)) throw fail(`${type} source resolves outside its source directory.`);
  return file;
}

function stepPosition(text, step) {
  const escaped = step.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
  const matches = [...text.matchAll(new RegExp(`^(?:\\uFEFF)?//${escaped}(?=[\\t \\r\\n]|$)`, 'gmi'))];
  if (matches.length !== 1) throw fail(`Expected one //${step} statement in the selected source, found ${matches.length}.`);
  return matches[0].index;
}

function sourceOffsetAtLine(text, line) {
  let offset = 0;
  for (let current = 1; current < line; current++) {
    const lf = text.indexOf('\n', offset);
    const cr = text.indexOf('\r', offset);
    const separators = [lf, cr].filter(index => index >= 0);
    if (!separators.length) return text.length;
    const next = Math.min(...separators);
    offset = next + (text[next] === '\r' && text[next + 1] === '\n' ? 2 : 1);
  }
  return offset;
}

function splitJclOperands(text) {
  const tokens = [];
  let start = 0;
  let depth = 0;
  let quote = false;
  for (let index = 0; index < text.length; index++) {
    const char = text[index];
    if (char === "'") {
      if (quote && text[index + 1] === "'") { index++; continue; }
      quote = !quote;
    } else if (!quote && char === '(') depth++;
    else if (!quote && char === ')') depth--;
    else if (!quote && depth === 0 && char === ',') {
      tokens.push(text.slice(start, index).trim());
      start = index + 1;
    }
  }
  if (quote || depth !== 0) throw fail('PROC parameters contain unsupported or unbalanced quoted/nested syntax.');
  tokens.push(text.slice(start).trim());
  return tokens.filter(Boolean);
}

function keywordMap(tokens) {
  const values = new Map();
  for (const token of tokens) {
    const equal = token.indexOf('=');
    if (equal < 1) throw fail(`Unsupported PROC parameter token "${token}".`);
    const name = token.slice(0, equal).trim().toUpperCase();
    if (!/^[A-Z][A-Z0-9]*$/.test(name) || values.has(name)) {
      throw fail(`PROC parameter ${name || token} is invalid or duplicated.`);
    }
    values.set(name, token.slice(equal + 1).trim());
  }
  return values;
}

function logicalJclStatements(records) {
  return logicalStatements(records);
}

function jobContext({ root, jobName, procName, rules, ioText = null, io }) {
  return (async () => {
    const jobPath = await sourceFile(root, jobName, 'JCL', rules, io);
    const jobText = ioText ?? await io.readFile(jobPath, 'utf8');
    const records = sourceRecords(jobText);
    const statements = logicalJclStatements(records);
    if (!statements.some(statement => statement.command === 'JOB')) {
      throw fail(`Job JCL ${jobName} is missing a JOB card.`);
    }
    const invocation = statements.find(statement => {
      if (statement.command !== 'EXEC') return false;
      const text = statement.records.map(record => record.body.slice(0, 71)).join(' ');
      return new RegExp(`^//${statement.label}\\s+EXEC\\s+(?:PROC=)?${procName}(?=[\\s,]|$)`, 'i').test(text);
    });
    const matches = statements.filter(statement => {
      if (statement.command !== 'EXEC') return false;
      const text = statement.records.map(record => record.body.slice(0, 71)).join(' ');
      return new RegExp(`^//${statement.label}\\s+EXEC\\s+(?:PROC=)?${procName}(?=[\\s,]|$)`, 'i').test(text);
    });
    if (!invocation || matches.length !== 1) {
      throw fail(`Expected one ${procName} PROC invocation in job ${jobName}, found ${matches.length}.`);
    }
    const invocationOffset = sourceOffsetAtLine(jobText, invocation.records[0].line);
    const invocationText = invocation.records.map(record => record.body.slice(0, 71)).join(' ')
      .replace(new RegExp(`^//${invocation.label}\\s+EXEC\\s+(?:PROC=)?${procName}\\s*`, 'i'), '');
    const invocationValues = keywordMap(splitJclOperands(invocationText.replace(/^,/, '')));
    return {
      jobName, jobPath, jobText,
      preamble: jobText.slice(0, invocationOffset),
      invocationLine: invocation.records[0].line,
      invocationValues,
    };
  })();
}

const PROC_EXECUTION_KEYWORDS = new Set([
  'ACCT', 'ADDRSPC', 'COND', 'DPRTY', 'MEMLIMIT', 'PERFORM', 'REGION', 'ROLL', 'SYSTCPD', 'TIME',
]);

function procDefaults(text, procName) {
  const declaration = logicalJclStatements(sourceRecords(text)).find(statement =>
    statement.command === 'PROC' && statement.label.toUpperCase() === procName.toUpperCase());
  if (!declaration) return new Map();
  const declarationText = declaration.records.map(record => record.body.slice(0, 71)).join(' ')
    .replace(new RegExp(`^//${declaration.label}\\s+PROC\\s*`, 'i'), '');
  return keywordMap(splitJclOperands(declarationText.replace(/^,/, '')));
}

function resolvedInvocation(source) {
  const executionKeywords = [...source.invocationValues.entries()]
    .filter(([name]) => PROC_EXECUTION_KEYWORDS.has(name));
  const invocationSymbols = [...source.invocationValues.entries()]
    .filter(([name]) => !PROC_EXECUTION_KEYWORDS.has(name));
  const symbols = new Map(source.procDefaults);
  for (const [name, value] of invocationSymbols) symbols.set(name, value);
  return { symbols, executionKeywords };
}

export async function prepareIncidentSources({ codebasePath, evidence, logText, rules, io = fs }) {
  const matches = evidence.filter(row => row.returnCode === rules.requiredReturnCode);
  if (!matches.length) throw fail('No qualifying ABEND Return Code rows are available for source lookup.');
  const root = await io.realpath(codebasePath);
  const jobName = logHeaderJobName(logText);
  const groups = new Map();
  for (const row of matches) {
    const type = row.stepName ? 'PROC' : 'JCL';
    const memberName = row.stepName || logHeaderJobName(logText);
    assertMemberName(memberName, `${type} name`);
    assertMemberName(row.procStep, 'Failing Proc Step');
    const key = `${type}:${memberName.toUpperCase()}`;
    if (!groups.has(key)) {
      const sourcePath = await sourceFile(root, memberName, type, rules, io);
      groups.set(key, { memberName, sourceType: type, sourcePath, text: await io.readFile(sourcePath, 'utf8'), failingSteps: [] });
    }
    const group = groups.get(key);
    const position = stepPosition(group.text, row.procStep);
    group.failingSteps.push({ procStep: row.procStep, logLine: row.lineNumber, position });
  }
  const sources = [];
  for (const group of groups.values()) {
    const start = Math.min(...group.failingSteps.map(step => step.position));
    const prepared = {
      memberName: group.memberName, sourceType: group.sourceType, sourcePath: group.sourcePath,
      jobName,
      sourceSha256: hash(group.text),
      returnCode: rules.requiredReturnCode,
      startLine: group.text.slice(0, start).split(/\r\n|\r|\n/).length,
      failingSteps: group.failingSteps.map(({ procStep, logLine }) => ({ procStep, logLine })),
      content: group.text.slice(start),
      fullContent: group.text,
    };
    if (group.sourceType === 'PROC') {
      const context = await jobContext({ root, jobName, procName: group.memberName, rules, io });
      prepared.jobJclPath = context.jobPath;
      prepared.jobPreamble = context.preamble;
      prepared.procInvocationLine = context.invocationLine;
      prepared.invocationValues = context.invocationValues;
      prepared.procDefaults = procDefaults(group.text, group.memberName);
      const { symbols, executionKeywords } = resolvedInvocation(prepared);
      prepared.resolvedSymbols = symbols;
      prepared.executionKeywords = executionKeywords;
    } else {
      const records = sourceRecords(group.text);
      const job = logicalJclStatements(records).find(statement => statement.command === 'JOB');
      const firstExec = logicalJclStatements(records).find(statement => statement.command === 'EXEC');
      if (!job || !firstExec) throw fail(`Job JCL ${jobName} is missing a JOB card or executable step.`);
      prepared.jobJclPath = group.sourcePath;
      prepared.jobPreamble = group.text.slice(0, sourceOffsetAtLine(group.text, firstExec.records[0].line));
      prepared.procInvocationLine = null;
      prepared.invocationValues = new Map();
      prepared.procDefaults = new Map();
      prepared.resolvedSymbols = new Map();
      prepared.executionKeywords = [];
    }
    sources.push(prepared);
  }
  const outputNames = new Set();
  for (const source of sources) {
    const key = source.jobName.toUpperCase();
    if (outputNames.has(key)) throw fail(`Multiple PROC/JCL selections conflict on job output ${source.jobName}.`);
    outputNames.add(key);
  }
  return sources;
}

function sourceRecords(text) {
  const records = [];
  let offset = 0;
  for (const match of text.matchAll(/([^\r\n]*)(\r\n|\r|\n|$)/g)) {
    if (!match[0]) continue;
    if (match.index !== offset) throw fail('Unable to parse JCL line endings safely.');
    records.push({ body: match[1], eol: match[2], line: records.length + 1 });
    offset += match[0].length;
  }
  return records;
}

function logicalStatements(records) {
  const statements = [];
  let stream = null;
  let pending = null;
  const flush = () => {
    if (pending) {
      const text = pending.records.map(record => record.body.slice(0, 71)).join(' ');
      let quoted = false;
      for (let index = 0; index < text.length; index++) {
        if (text[index] !== "'") continue;
        if (quoted && text[index + 1] === "'") { index++; continue; }
        quoted = !quoted;
      }
      if (quoted) throw fail('A quoted JCL operand spans records; GDG adjustment requires review before override creation.');
      statements.push(pending);
    }
    pending = null;
  };
  for (const record of records) {
    const field = record.body.slice(0, 71);
    if (stream) {
      if (record.body.startsWith(stream.delimiter)) {
        stream = null;
        flush();
        continue;
      }
      if (!stream.explicit && !field.startsWith('//')) continue;
      if (!stream.explicit) stream = null;
      else continue;
    }
    if (!field.startsWith('//')) {
      flush();
      continue;
    }
    if (field.startsWith('//*')) {
      flush();
      continue;
    }
    const start = field.match(/^\/\/([^\s]{1,8})\s+([A-Z]+)\b/i);
    const continuation = /^\/\/\s/.test(field) && !/^\/\/\s*$/.test(field);
    if (start) {
      flush();
      pending = { command: start[2].toUpperCase(), label: start[1].toUpperCase(), records: [record] };
    } else if (continuation && pending) {
      pending.records.push(record);
    } else {
      flush();
    }
    if (!pending) continue;
    const combined = pending.records.map(item => item.body.slice(0, 71)).join(' ');
    if (pending.command === 'DD' && /(?:^|[,\s])(?:\*|DATA)(?=,|\s|$)/i.test(combined)) {
      if (/,\s*$/.test(pending.records.at(-1).body.slice(0, 71))) {
        throw fail('An in-stream JCL declaration spans records; GDG adjustment requires review.');
      }
      const delimiter = combined.match(/\bDLM=(?:'([^']{2})'|([^\s,]{2}))(?=,|\s|$)/i);
      if (/\bDLM=/i.test(combined) && !delimiter) {
        throw fail('Unsupported in-stream JCL delimiter; GDG adjustment requires review.');
      }
      stream = { delimiter: delimiter?.[1] || delimiter?.[2] || '/*', explicit: Boolean(delimiter) };
      flush();
    }
  }
  flush();
  if (stream?.explicit) throw fail('An in-stream JCL data block is missing its delimiter; GDG adjustment requires review.');
  return statements;
}

function jclValueRole(statement, statementText, operand) {
  if (operand === 'INDSN') return 'input';
  if (operand === 'OUTDSN') return 'output';
  if (statement.command !== 'DD') return 'ambiguous';
  const status = statementText.match(/\bDISP\s*=\s*(?:\(\s*|)(NEW|SHR|OLD|MOD)\b/i)?.[1]
    || statementText.match(/\bDISP\s*=\s*\(\s*,\s*(CATLG|KEEP|DELETE|PASS)\b/i)?.[1];
  if (['SHR', 'OLD', 'MOD'].includes(status?.toUpperCase())) return 'input';
  if (status?.toUpperCase() === 'NEW' || status?.toUpperCase() === 'CATLG'
    || /\bCATLG\b/i.test(statementText)) return 'output';
  return 'ambiguous';
}

function analyzeGdgReferences(text, replacement, restartLine) {
  const records = sourceRecords(text);
  const statements = logicalStatements(records);
  const occurrences = [];
  let currentStep = null;
  const supported = [...replacement.operands.map(value => value.toUpperCase())];
  for (const statement of statements) {
    if (statement.command === 'EXEC') currentStep = statement.label;
    const statementText = statement.records.map(record => record.body.slice(0, 71)).join(' ');
    for (const record of statement.records) {
      const expression = new RegExp(`\\b(${supported.join('|')})\\s*=\\s*'?([A-Z0-9@$#&.\\-]+)\\(\\+1\\)'?(?=[,\\s]|$)`, 'gi');
      for (const match of record.body.slice(0, 71).matchAll(expression)) {
        const operand = match[1].toUpperCase();
        occurrences.push({
          line: record.line, column: match.index, length: match[0].length, operand,
          base: match[2].toUpperCase(), role: jclValueRole(statement, statementText, operand),
          step: currentStep || statement.label,
        });
      }
    }
  }
  const states = new Map();
  const decisions = [];
  for (const occurrence of occurrences.sort((left, right) => left.line - right.line || left.column - right.column)) {
    if (occurrence.role === 'output') {
      states.set(occurrence.base, occurrence.line < restartLine ? 'prior-generation' : 'restart-new-generation');
      decisions.push({
        ...occurrence, action: 'retain',
        reason: occurrence.line < restartLine ? 'before-restart producer' : 'new output after restart boundary',
      });
      continue;
    }
    if (occurrence.line < restartLine) continue;
    const producer = states.get(occurrence.base);
    if (occurrence.role === 'input' && producer === 'prior-generation') {
      decisions.push({ ...occurrence, action: 'change-to-zero', reason: 'reuse of generation produced before the failed step' });
    } else if (occurrence.role === 'input' && producer === 'restart-new-generation') {
      decisions.push({ ...occurrence, action: 'retain', reason: 'reuse of output created after the restart boundary' });
    } else {
      decisions.push({
        ...occurrence, action: 'retain',
        reason: occurrence.role === 'ambiguous' ? 'dataset role or disposition is ambiguous' : 'no prior producer for this GDG base',
      });
    }
  }
  const changesByLine = new Map();
  for (const decision of decisions.filter(item => item.action === 'change-to-zero')) {
    if (!changesByLine.has(decision.line)) changesByLine.set(decision.line, []);
    changesByLine.get(decision.line).push(decision);
  }
  const output = records.map(record => {
    let body = record.body.slice(0, 71);
    for (const change of (changesByLine.get(record.line) || []).sort((left, right) => right.column - left.column)) {
      body = `${body.slice(0, change.column)}${body.slice(change.column, change.column + change.length)
        .replace(replacement.search, replacement.value)}${body.slice(change.column + change.length)}`;
    }
    if (record.body.length >= 72) body = body.padEnd(71);
    return `${body}${record.body.length >= 72 ? record.body.slice(71) : ''}${record.eol}`;
  }).join('');
  const startOffset = records.slice(0, restartLine - 1)
    .reduce((sum, record) => sum + record.body.length + record.eol.length, 0);
  const summarize = item => ({ line: item.line, base: item.base, operand: item.operand, step: item.step, reason: item.reason });
  return {
    content: output.slice(startOffset),
    replacementCount: decisions.filter(item => item.action === 'change-to-zero').length,
    gdgChanges: decisions.filter(item => item.action === 'change-to-zero').map(summarize),
    retainedGdgReferences: decisions.filter(item => item.action === 'retain' && item.line >= restartLine).map(summarize),
  };
}

function updateGdgReferences(source, replacement) {
  return analyzeGdgReferences(source.fullContent || source.content, replacement, source.startLine);
}

function resolvedTail(text, source) {
  const symbols = source.resolvedSymbols instanceof Map ? source.resolvedSymbols : new Map();
  const unresolved = new Set();
  const substitutedRecords = sourceRecords(text).map(record => {
    const hasSequence = record.body.length >= 72;
    const suffix = hasSequence ? record.body.slice(71) : '';
    const field = record.body.slice(0, 71).replace(/&([A-Z][A-Z0-9]*)(\.?)/gi, (whole, name) => {
      const key = name.toUpperCase();
      if (!symbols.has(key)) {
        unresolved.add(key);
        return whole;
      }
      return symbols.get(key);
    });
    if (hasSequence && field.length > 71) {
      throw fail(`A resolved PROC symbol exceeds column 71 on output line ${record.line}.`);
    }
    return `${hasSequence ? field.padEnd(71, ' ') : field}${suffix}${record.eol}`;
  });
  if (unresolved.size) {
    throw fail(`Unresolved PROC symbol(s) in restart JCL: ${[...unresolved].join(', ')}.`);
  }
  const records = sourceRecords(substitutedRecords.join(''));
  const statements = logicalJclStatements(records);
  const additions = new Map();
  for (const statement of statements.filter(item => item.command === 'EXEC')) {
    const statementText = statement.records.map(record => record.body.slice(0, 71)).join(' ');
    const missing = source.executionKeywords.filter(([name]) =>
      !new RegExp(`\\b${name}\\s*=`, 'i').test(statementText));
    if (missing.length) additions.set(statement.records[0].line, missing);
  }
  const body = records.map(record => {
    const values = additions.get(record.line);
    if (!values?.length) return `${record.body}${record.eol}`;
    const hasSequence = record.body.length >= 72;
    const sequence = hasSequence ? record.body.slice(71) : '';
    let field = record.body.slice(0, 71).trimEnd();
    field = `${field}${field.endsWith(',') ? '' : ','}${values.map(([name, value]) => `${name}=${value}`).join(',')}`;
    if (field.length <= 71) return `${hasSequence ? field.padEnd(71, ' ') : field}${sequence}${record.eol}`;
    const original = record.body.slice(0, 71).trimEnd();
    const continued = `${original}${original.endsWith(',') ? '' : ','}`;
    const continuation = `//             ${values.map(([name, value]) => `${name}=${value}`).join(',')}`;
    if (continued.length > 71 || continuation.length > 71) {
      throw fail(`Unable to carry PROC execution parameters onto source line ${record.line} within JCL columns.`);
    }
    return `${hasSequence ? continued.padEnd(71, ' ') : continued}${sequence}${record.eol}${continuation}${record.eol}`;
  }).join('');
  return body;
}

export async function writeIncidentOverrides({ codebasePath, sources, rules, io = fs }) {
  if (!sources.length) throw fail('No source selections are available for override creation.');
  const root = await io.realpath(codebasePath);
  const directory = path.join(root, rules.outputDirectory);
  await io.mkdir(directory, { recursive: true });
  const outputDirectory = await io.realpath(directory);
  if (!isWithin(root, outputDirectory)) throw fail('Override Library resolves outside the configured codebase.');
  const entries = await io.readdir(outputDirectory, { withFileTypes: true });
  const plans = [];
  for (const source of sources) {
    assertMemberName(source.memberName, 'Override member name');
    if (source.returnCode !== rules.requiredReturnCode) throw fail('Override source does not have the required ABEND Return Code.');
    const {
      content: sourceContent, fullContent, jobPreamble, invocationValues, procDefaults,
      resolvedSymbols, executionKeywords, ...metadata
    } = source;
    const { content, replacementCount, gdgChanges, retainedGdgReferences } = updateGdgReferences(source, rules.replacement);
    const tail = resolvedTail(content, source);
    const assembled = `${jobPreamble}${tail}`;
    const name = `${source.jobName}${rules.outputExtension}`;
    const existing = entries.filter(entry => entry.name.toUpperCase() === name.toUpperCase());
    if (existing.length > 1 || (existing.length === 1 && !existing[0].isFile())) {
      throw fail(`Override output ${name} is ambiguous or is not a regular file.`);
    }
    const outputPath = path.join(outputDirectory, existing[0]?.name || name);
    if (existing.length) {
      const resolved = await io.realpath(outputPath);
      if (!isWithin(outputDirectory, resolved)) throw fail('Override output resolves outside Override Library.');
      if (!(await io.readFile(resolved)).equals(Buffer.from(assembled, 'utf8'))) {
        throw fail(`Override output ${name} already exists with different content. It was not overwritten.`);
      }
    }
    plans.push({
      ...metadata,
      resolvedParameterCount: resolvedSymbols.size,
      executionKeywords: executionKeywords.map(([name, value]) => ({ name, value })),
      jobPreambleLines: sourceRecords(jobPreamble).length,
      outputPath, replacementCount, gdgChanges, retainedGdgReferences, content: assembled,
      status: existing.length ? 'reused' : 'created',
    });
  }
  const created = [];
  try {
    for (const plan of plans.filter(item => item.status === 'created')) {
      const handle = await io.open(plan.outputPath, 'wx');
      created.push(plan.outputPath);
      try {
        await handle.writeFile(plan.content, 'utf8');
        await handle.sync();
      } finally {
        await handle.close();
      }
    }
  } catch (error) {
    const cleanupErrors = [];
    for (const file of created) {
      try {
        await io.unlink(file);
      } catch (cleanupError) {
        cleanupErrors.push(`${path.basename(file)} (${cleanupError.code || 'cleanup error'})`);
      }
    }
    if (cleanupErrors.length) throw fail(`Override creation failed; cleanup also failed for ${cleanupErrors.join(', ')}. Inspect Override Library before retrying.`);
    throw error;
  }
  return plans.map(({ content, ...metadata }) => metadata);
}
