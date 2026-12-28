import ExcelJS from 'exceljs';
import { MTTR_UPLOAD_COLUMNS } from './incidents.js';

export class UploadError extends Error {
  constructor(message) {
    super(message);
    this.status = 400;
    this.expose = true;
  }
}

export const MAX_UPLOAD_ROWS = 20000;

// Section 2 step 2 of the context file: fuzzy column auto-mapping.
const SYNONYMS = {
  ticket_id: ['number', 'incident', 'incident number', 'inc', 'ticket id', 'ticket', 'ticket number', 'nimic', 'case id', 'id'],
  short_description: ['short description', 'short desc', 'summary', 'title', 'titel', 'subject'],
  description: ['description', 'details', 'body', 'problembeschreibung', 'problem description'],
  resolution_notes: ['resolution notes', 'close notes', 'resolution', 'resolved notes', 'resolution note', 'loesung', 'closure notes'],
  work_notes: ['work notes', 'work notes list', 'worknote', 'worknotes', 'activity', 'comments and work notes'],
  priority: ['priority', 'pri', 'prioritaet', 'severity'],
  state: ['state', 'status', 'incident state', 'loesertyp'],
  assignment_group: ['assignment group', 'assigned group', 'team', 'zustaendiges team', 'support group'],
  assigned_to: ['assigned to', 'assignee', 'agent'],
  category: ['category', 'symptom', 'kk1', 'type'],
  subcategory: ['subcategory', 'sub category', 'kk2'],
  created_at: ['sys created on', 'created', 'created at', 'created on', 'created time'],
  opened_at: ['opened', 'opened at', 'open date'],
  resolved_at: ['resolved', 'resolved at', 'resolved on', 'resolved time', 'resolve time'],
  closed_at: ['closed', 'closed at', 'closed on', 'closed time'],
  ci: ['configuration item', 'ci', 'cmdb ci', 'application', 'app', 'service', 'business service', 'affected ci'],
  resolution_code: ['resolution code', 'close code', 'closecode', 'loesungsart', 'resolution category'],
  root_cause: ['root cause', 'u root cause', 'cause'],
};

export const normalizeHeader = header => String(header ?? '')
  .toLowerCase()
  .replace(/[_\-./]+/g, ' ')
  .replace(/[^a-z0-9 ]/g, '')
  .replace(/\s+/g, ' ')
  .trim();

export function autoMapColumns(headers) {
  const normalized = headers.map(header => ({ header, key: normalizeHeader(header) }));
  const used = new Set();
  const mapping = {};
  for (const [field, label] of Object.entries(MTTR_UPLOAD_COLUMNS)) {
    const match = normalized.find(item => item.key === normalizeHeader(label));
    if (match) {
      mapping[field] = match.header;
      // Severity remains available as a legacy generic priority alias.
      if (field !== 'mttr_priority') used.add(match.header);
    }
  }
  const take = (field, predicate) => {
    if (mapping[field]) return;
    for (const synonym of SYNONYMS[field]) {
      const match = normalized.find(item => !used.has(item.header) && predicate(item.key, synonym, field));
      if (match) {
        mapping[field] = match.header;
        used.add(match.header);
        return;
      }
    }
  };
  for (const field of Object.keys(SYNONYMS)) take(field, (key, synonym) => key === synonym);
  for (const field of Object.keys(SYNONYMS)) {
    take(field, (key, synonym, name) => {
      if (synonym.length < 5) return false;
      if (name.endsWith('_at') && /\bby\b/.test(key)) return false;
      return ` ${key} `.includes(` ${synonym} `);
    });
  }
  // Keep legacy analyses working for exports that only include Created or Closed.
  if (!mapping.opened_at && mapping.created_at) mapping.opened_at = mapping.created_at;
  if (!mapping.resolved_at && mapping.closed_at) mapping.resolved_at = mapping.closed_at;
  return mapping;
}

function cellValue(value) {
  if (value === null || value === undefined) return '';
  if (value instanceof Date) return value;
  if (typeof value === 'object') {
    if (Array.isArray(value.richText)) return value.richText.map(part => part.text).join('');
    if ('result' in value) return cellValue(value.result);
    if ('text' in value) return cellValue(value.text);
    if ('error' in value) return '';
    return '';
  }
  return value;
}

export function parseCsv(text, { strict = false, delimiter: specifiedDelimiter } = {}) {
  const source = text.replace(/^\uFEFF/, '');
  const counts = new Map([[',', 0], [';', 0], ['\t', 0]]);
  if (specifiedDelimiter !== undefined && !counts.has(specifiedDelimiter)) throw new UploadError('Unsupported CSV separator.');
  if (specifiedDelimiter === undefined) {
    let inQuotes = false;
    for (let index = 0; index < source.length; index += 1) {
      const char = source[index];
      if (char === '"') {
        if (inQuotes && source[index + 1] === '"') index += 1;
        else inQuotes = !inQuotes;
      } else if (!inQuotes) {
        if (char === '\r' || char === '\n') break;
        if (counts.has(char)) counts.set(char, counts.get(char) + 1);
      }
    }
  }
  const delimiter = specifiedDelimiter ?? [...counts].sort((a, b) => b[1] - a[1])[0][0];
  const rows = [];
  let row = [];
  let field = '';
  let quoted = false;
  let closedQuote = false;
  for (let index = 0; index < source.length; index += 1) {
    const char = source[index];
    if (quoted) {
      if (char === '"' && source[index + 1] === '"') { field += '"'; index += 1; } else if (char === '"') { quoted = false; closedQuote = true; }
      else field += char;
    } else if (char === '"') {
      if (strict && (field || closedQuote)) throw new UploadError('CSV has an unexpected quote.');
      quoted = true;
    } else if (char === delimiter) { row.push(field); field = ''; closedQuote = false; } else if (char === '\n' || char === '\r') {
      if (char === '\r' && source[index + 1] === '\n') index += 1;
      row.push(field);
      rows.push(row);
      row = [];
      field = '';
      closedQuote = false;
    } else {
      if (strict && closedQuote) throw new UploadError('CSV has characters after a closing quote.');
      field += char;
    }
  }
  if (strict && quoted) throw new UploadError('CSV has an unclosed quoted field.');
  if (field || row.length) { row.push(field); rows.push(row); }
  return rows.filter(cells => cells.some(cell => String(cell).trim()));
}

function toRecords(matrix, sheetName) {
  const headerIndex = matrix.slice(0, 10).findIndex(cells => cells.filter(cell => String(cell ?? '').trim()).length >= 2);
  if (headerIndex === -1) throw new UploadError('Could not find a header row in the uploaded file.');
  const headers = matrix[headerIndex].map((cell, index) => String(cell ?? '').trim() || `Column ${index + 1}`);
  const body = matrix.slice(headerIndex + 1).filter(cells => cells.some(cell => String(cell ?? '').trim()));
  if (body.length > MAX_UPLOAD_ROWS) throw new UploadError(`The file has ${body.length.toLocaleString('en-US')} rows. The limit is ${MAX_UPLOAD_ROWS.toLocaleString('en-US')}.`);
  const rows = body.map(cells => Object.fromEntries(headers.map((header, index) => [header, cells[index] ?? ''])));
  return { headers, rows, sheetName };
}

export async function parseIncidentFile(buffer, fileName = '') {
  const extension = fileName.toLowerCase().split('.').pop();
  if (extension === 'csv') return toRecords(parseCsv(buffer.toString('utf8')), 'CSV');
  if (extension !== 'xlsx' && extension !== 'xlsm') throw new UploadError('Upload an Excel workbook (.xlsx) or a CSV file. Save legacy .xls files as .xlsx first.');

  const workbook = new ExcelJS.Workbook();
  try {
    await workbook.xlsx.load(buffer);
  } catch {
    throw new UploadError('The file could not be read as an Excel workbook.');
  }
  const worksheet = workbook.worksheets.find(sheet => sheet.actualRowCount > 1);
  if (!worksheet) throw new UploadError('The workbook does not contain any data rows.');
  const matrix = [];
  worksheet.eachRow({ includeEmpty: false }, row => {
    const values = row.values.slice(1).map(cellValue);
    matrix.push(values);
  });
  return toRecords(matrix, worksheet.name);
}

// ---------- Export (Section 5 / Section 12 formatting) ----------

const HEADER_FILL = 'FF1F3864';
const argb = hex => `FF${hex.replace('#', '').toUpperCase()}`;
const NUMBER_FORMATS = { currency: '$#,##0', percent: '0.0%', number: '#,##0.0', integer: '#,##0' };
const GRADE_FILLS = { Excellent: '#22c55e', Good: '#3b82f6', 'Needs Improvement': '#f59e0b', Poor: '#ef4444' };

// Interpolates white → #5B9BD5 so darker cells mean higher volume.
function heatFill(value, max) {
  if (!max || !value) return null;
  const intensity = value / max;
  const mix = (from, to) => Math.round(from + (to - from) * intensity).toString(16).padStart(2, '0');
  return `FF${mix(255, 0x5b)}${mix(255, 0x9b)}${mix(255, 0xd5)}`.toUpperCase();
}

function writePart(worksheet, part, startRow, widths) {
  let rowNumber = startRow;
  if (part.title) {
    const titleRow = worksheet.getRow(rowNumber);
    titleRow.getCell(1).value = part.title;
    titleRow.getCell(1).font = { bold: true, size: 12, color: { argb: HEADER_FILL } };
    rowNumber += 1;
  }
  const headerRow = worksheet.getRow(rowNumber);
  part.columns.forEach((column, index) => {
    const cell = headerRow.getCell(index + 1);
    cell.value = column.label;
    cell.font = { bold: true, color: { argb: 'FFFFFFFF' } };
    cell.fill = { type: 'pattern', pattern: 'solid', fgColor: { argb: HEADER_FILL } };
    cell.alignment = { vertical: 'middle', wrapText: true };
    widths[index] = Math.max(widths[index] || 0, column.label.length + 2);
  });
  const headerRowNumber = rowNumber;
  rowNumber += 1;

  const heatMax = Math.max(0, ...part.columns.filter(column => column.heat).flatMap(column => part.rows.map(row => Number(row[column.key]) || 0)));
  const dataStartRow = rowNumber;
  for (const data of part.rows) {
    const row = worksheet.getRow(rowNumber);
    part.columns.forEach((column, index) => {
      const cell = row.getCell(index + 1);
      const value = data[column.key];
      cell.value = value === undefined || value === null ? '' : value;
      if (NUMBER_FORMATS[column.type]) cell.numFmt = NUMBER_FORMATS[column.type];
      cell.alignment = { vertical: 'top', wrapText: column.type === 'longtext' };
      if (data._fill) cell.fill = { type: 'pattern', pattern: 'solid', fgColor: { argb: argb(data._fill) } };
      if (column.heat) {
        const fill = heatFill(Number(value) || 0, heatMax);
        if (fill) cell.fill = { type: 'pattern', pattern: 'solid', fgColor: { argb: fill } };
      }
      if (column.type === 'grade' && GRADE_FILLS[value]) {
        cell.fill = { type: 'pattern', pattern: 'solid', fgColor: { argb: argb(GRADE_FILLS[value]) } };
        cell.font = { bold: true, color: { argb: 'FFFFFFFF' } };
      }
      if (data._bold) cell.font = { bold: true };
      const length = String(cell.value instanceof Date ? 'yyyy-mm-dd hh:mm' : cell.value).split('\n').reduce((max, line) => Math.max(max, line.length), 0);
      widths[index] = Math.max(widths[index] || 0, Math.min(length + 2, 55));
    });
    rowNumber += 1;
  }
  if (part.mergeOn?.length && part.mergeColumns?.length && part.rows.length > 1) {
    const columnIndexes = new Map(part.columns.map((column, index) => [column.key, index + 1]));
    let runStart = 0;
    const sameGroup = (left, right) => part.mergeOn.every(key => String(left[key] ?? '') === String(right[key] ?? ''));
    for (let index = 1; index <= part.rows.length; index += 1) {
      if (index === part.rows.length || !sameGroup(part.rows[runStart], part.rows[index])) {
        if (index - runStart > 1) {
          for (const key of part.mergeColumns) {
            const column = columnIndexes.get(key);
            if (column) worksheet.mergeCells(dataStartRow + runStart, column, dataStartRow + index - 1, column);
          }
        }
        runStart = index;
      }
    }
  }
  return { nextRow: rowNumber + 1, headerRowNumber };
}

export async function buildWorkbook(analysis) {
  const workbook = new ExcelJS.Workbook();
  workbook.creator = 'S3OPS Ticket Intelligence Hub';
  workbook.created = new Date(analysis.generatedAt || Date.now());
  for (const sheet of analysis.sheets) {
    const worksheet = workbook.addWorksheet(sheet.name.slice(0, 31));
    const widths = [];
    let row = 1;
    let firstHeader = null;
    for (const part of sheet.parts) {
      const result = writePart(worksheet, part, row, widths);
      firstHeader ??= result.headerRowNumber;
      row = result.nextRow;
    }
    widths.forEach((width, index) => { worksheet.getColumn(index + 1).width = Math.min(55, Math.max(10, width)); });
    if (sheet.parts.length === 1) worksheet.views = [{ state: 'frozen', ySplit: firstHeader }];
  }
  return workbook.xlsx.writeBuffer();
}

export const exportFileName = (date = new Date()) => `Ticket_Intelligence_Analysis_${date.toISOString().slice(0, 10).replaceAll('-', '')}.xlsx`;
