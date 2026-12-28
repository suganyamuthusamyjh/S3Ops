import { useMemo, useState } from 'react';
import Icon from '../../components/Icon.jsx';

const PAGE_SIZES = [25, 50, 100, 250];
const SELECT_LIMIT = 25;
const NUMERIC = new Set(['integer', 'number', 'currency', 'percent', 'grade']);
const GRADE_COLORS = { Excellent: '#22c55e', Good: '#3b82f6', 'Needs Improvement': '#f59e0b', Poor: '#ef4444' };
const EMPTY = '—';

const numberFormat = new Intl.NumberFormat('en-US', { maximumFractionDigits: 2 });
const integerFormat = new Intl.NumberFormat('en-US', { maximumFractionDigits: 0 });
const currencyFormat = new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD', maximumFractionDigits: 0 });

export function formatCell(value, type) {
  if (value === null || value === undefined || value === '') return EMPTY;
  switch (type) {
    case 'integer': return typeof value === 'number' ? integerFormat.format(value) : String(value);
    case 'number': return typeof value === 'number' ? numberFormat.format(value) : String(value);
    case 'currency': return typeof value === 'number' ? currencyFormat.format(value) : String(value);
    case 'percent': return typeof value === 'number' ? `${(value * 100).toFixed(1)}%` : String(value);
    case 'datetime': {
      const date = new Date(value);
      return Number.isNaN(date.getTime()) ? String(value) : date.toLocaleString('en-US', { year: 'numeric', month: 'short', day: '2-digit', hour: '2-digit', minute: '2-digit' });
    }
    default: return String(value);
  }
}

function comparable(value, type) {
  if (value === null || value === undefined || value === '') return null;
  if (type === 'percent' && typeof value === 'number') return value * 100;
  if (type === 'datetime') return new Date(value).getTime();
  return value;
}

function numericMatcher(filter) {
  const match = filter.match(/^(>=|<=|>|<|=)\s*(-?[\d,.]+)\s*%?$/);
  if (!match) return null;
  const target = Number(match[2].replace(/,/g, ''));
  if (Number.isNaN(target)) return null;
  const tests = { '>': v => v > target, '<': v => v < target, '>=': v => v >= target, '<=': v => v <= target, '=': v => v === target };
  return tests[match[1]];
}

function rowMatchesFilter(row, column, filter) {
  const raw = row[column.key];
  if (column.options) return filter === '__empty__' ? (raw === null || raw === undefined || raw === '') : String(raw ?? '') === filter;
  if (NUMERIC.has(column.type) && typeof raw === 'number') {
    const test = numericMatcher(filter.trim());
    if (test) return test(Math.round(comparable(raw, column.type) * 100) / 100);
  }
  return formatCell(raw, column.type).toLowerCase().includes(filter.trim().toLowerCase());
}

function heatColor(value, max) {
  if (!max || typeof value !== 'number' || value <= 0) return undefined;
  const t = Math.min(1, value / max);
  const mix = (from, to) => Math.round(from + (to - from) * t);
  return { background: `rgb(${mix(255, 91)}, ${mix(255, 155)}, ${mix(255, 213)})`, color: t > 0.6 ? '#fff' : '#111827' };
}

export default function DataGrid({ columns, rows, title, description, emptyMessage = 'No rows to display.', rowKey, defaultPageSize = 50, toolbar }) {
  const [query, setQuery] = useState('');
  const [filters, setFilters] = useState({});
  const [sort, setSort] = useState(null);
  const [page, setPage] = useState(0);
  const [pageSize, setPageSize] = useState(defaultPageSize);
  const [showFilters, setShowFilters] = useState(true);

  const enriched = useMemo(() => columns.map(column => {
    if (NUMERIC.has(column.type) && column.type !== 'grade') return column;
    if (column.type === 'longtext' || column.type === 'datetime') return column;
    const distinct = new Set(rows.map(row => String(row[column.key] ?? '')));
    if (distinct.size > SELECT_LIMIT || distinct.size < 2) return column;
    return { ...column, options: [...distinct].sort((a, b) => a.localeCompare(b, undefined, { numeric: true })) };
  }), [columns, rows]);

  const heatMax = useMemo(() => {
    const heatColumns = columns.filter(column => column.heat);
    return heatColumns.length ? Math.max(0, ...rows.flatMap(row => heatColumns.map(column => Number(row[column.key]) || 0))) : 0;
  }, [columns, rows]);

  const filtered = useMemo(() => {
    const search = query.trim().toLowerCase();
    const active = enriched.filter(column => filters[column.key]?.trim());
    const result = rows.filter(row =>
      (!search || enriched.some(column => formatCell(row[column.key], column.type).toLowerCase().includes(search))) &&
      active.every(column => rowMatchesFilter(row, column, filters[column.key])),
    );
    if (!sort) return result;
    const column = enriched.find(item => item.key === sort.key);
    const direction = sort.direction === 'asc' ? 1 : -1;
    return [...result].sort((a, b) => {
      const left = comparable(a[sort.key], column?.type);
      const right = comparable(b[sort.key], column?.type);
      if (left === null) return right === null ? 0 : 1;
      if (right === null) return -1;
      if (typeof left === 'number' && typeof right === 'number') return (left - right) * direction;
      return String(left).localeCompare(String(right), undefined, { numeric: true, sensitivity: 'base' }) * direction;
    });
  }, [rows, enriched, filters, query, sort]);

  const pages = Math.max(1, Math.ceil(filtered.length / pageSize));
  const current = Math.min(page, pages - 1);
  const visible = filtered.slice(current * pageSize, current * pageSize + pageSize);
  const activeFilterCount = Object.values(filters).filter(value => value?.trim()).length + (query.trim() ? 1 : 0);

  const setFilter = (key, value) => { setFilters(prev => ({ ...prev, [key]: value })); setPage(0); };
  const toggleSort = key => {
    setSort(prev => (!prev || prev.key !== key ? { key, direction: 'asc' } : prev.direction === 'asc' ? { key, direction: 'desc' } : null));
    setPage(0);
  };
  const clearAll = () => { setFilters({}); setQuery(''); setSort(null); setPage(0); };

  return <div className="data-grid">
    {(title || description) && <div className="data-grid-title">{title && <h3>{title}</h3>}{description && <p>{description}</p>}</div>}
    <div className="data-grid-toolbar">
      <div className="search-field grid-search"><Icon name="search" size={16} /><input aria-label={`Search ${title || 'table'}`} placeholder="Search all columns..." value={query} onChange={event => { setQuery(event.target.value); setPage(0); }} />{query && <button className="icon-button" aria-label="Clear search" onClick={() => { setQuery(''); setPage(0); }}><Icon name="close" size={14} /></button>}</div>
      <button className={`outline-button ${showFilters ? 'active' : ''}`} aria-pressed={showFilters} onClick={() => setShowFilters(value => !value)}><Icon name="layers" size={13} />Column filters</button>
      {activeFilterCount > 0 && <button className="outline-button" onClick={clearAll}><Icon name="close" size={13} />Clear ({activeFilterCount})</button>}
      <span className="grid-count" aria-live="polite">{filtered.length === rows.length ? `${rows.length.toLocaleString('en-US')} rows` : `${filtered.length.toLocaleString('en-US')} of ${rows.length.toLocaleString('en-US')} rows`}</span>
      {toolbar}
    </div>
    <div className="table-scroll grid-scroll">
      <table className="grid-table">
        <thead>
          <tr>{enriched.map(column => {
            const sorted = sort?.key === column.key ? sort.direction : null;
            return <th key={column.key} className={`${NUMERIC.has(column.type) && column.type !== 'grade' ? 'align-right' : ''} ${column.type === 'longtext' ? 'wide-col' : ''}`} aria-sort={sorted === 'asc' ? 'ascending' : sorted === 'desc' ? 'descending' : 'none'}>
              <button className="sort-button" onClick={() => toggleSort(column.key)} title="Sort">{column.label}<span className={`sort-indicator ${sorted || ''}`}>{sorted === 'asc' ? '▲' : sorted === 'desc' ? '▼' : '↕'}</span></button>
            </th>;
          })}</tr>
          {showFilters && <tr className="filter-row">{enriched.map(column => <th key={column.key}>
            {column.options
              ? <select aria-label={`Filter ${column.label}`} value={filters[column.key] || ''} onChange={event => setFilter(column.key, event.target.value)}>
                <option value="">All</option>
                {column.options.map(option => <option key={option || '__empty__'} value={option || '__empty__'}>{option || '(Blank)'}</option>)}
              </select>
              : <input aria-label={`Filter ${column.label}`} placeholder={NUMERIC.has(column.type) ? 'e.g. >10' : 'Filter…'} value={filters[column.key] || ''} onChange={event => setFilter(column.key, event.target.value)} />}
          </th>)}</tr>}
        </thead>
        <tbody>
          {visible.map((row, index) => <tr key={rowKey ? rowKey(row) : `${current}-${index}`} className={row._bold ? 'bold-row' : ''} style={row._fill ? { '--row-fill': row._fill } : undefined} data-filled={row._fill ? 'true' : undefined}>
            {enriched.map(column => {
              const value = row[column.key];
              if (column.type === 'grade') return <td key={column.key}>{value ? <span className="grade-badge" style={{ background: GRADE_COLORS[value] || '#94a3b8' }}>{value}</span> : EMPTY}</td>;
              const text = formatCell(value, column.type);
              return <td key={column.key} className={`${NUMERIC.has(column.type) ? 'align-right' : ''} ${column.type === 'longtext' ? 'long-cell' : ''}`} style={column.heat ? heatColor(value, heatMax) : undefined} title={column.type === 'longtext' || text.length > 40 ? text : undefined}>
                {column.type === 'longtext' ? <div className="clamp">{text}</div> : text}
              </td>;
            })}
          </tr>)}
        </tbody>
      </table>
      {!visible.length && <p className="analysis-empty">{rows.length ? 'No rows match the current search or filters.' : emptyMessage}</p>}
    </div>
    {filtered.length > PAGE_SIZES[0] && <div className="grid-pagination">
      <label>Rows per page <select value={pageSize} onChange={event => { setPageSize(Number(event.target.value)); setPage(0); }}>{PAGE_SIZES.map(size => <option key={size} value={size}>{size}</option>)}</select></label>
      <span>{(current * pageSize + 1).toLocaleString('en-US')}–{Math.min(filtered.length, (current + 1) * pageSize).toLocaleString('en-US')} of {filtered.length.toLocaleString('en-US')}</span>
      <button className="outline-button" disabled={current === 0} onClick={() => setPage(0)} aria-label="First page">«</button>
      <button className="outline-button" disabled={current === 0} onClick={() => setPage(current - 1)} aria-label="Previous page">‹</button>
      <span>Page {current + 1} of {pages}</span>
      <button className="outline-button" disabled={current >= pages - 1} onClick={() => setPage(current + 1)} aria-label="Next page">›</button>
      <button className="outline-button" disabled={current >= pages - 1} onClick={() => setPage(pages - 1)} aria-label="Last page">»</button>
    </div>}
  </div>;
}
