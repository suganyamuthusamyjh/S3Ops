import { useState } from 'react';
import Icon from '../../components/Icon.jsx';
import { categories, ENABLED_WORKBENCHES, filterWorkbenches, workbenches } from '../../data/workbenches.js';

export default function WorkbenchCatalog({ onOpen }) {
  const [query, setQuery] = useState('');
  const [category, setCategory] = useState('All');
  const filtered = filterWorkbenches(workbenches, query, category);

  return <section className="catalog" aria-labelledby="catalog-title">
    <div className="section-heading"><div><h2 id="catalog-title"><Icon name="grid" size={20} />Workbench Modes <span className="available-badge">{workbenches.length} Available</span></h2><p>Your AI-powered toolkit for smarter, more resilient operations.</p></div></div>
    <div className="catalog-controls">
      <div className="search-field"><Icon name="search" size={18} /><input aria-label="Search workbenches" placeholder="Search workbenches..." value={query} onChange={event => setQuery(event.target.value)} />{query ? <button className="icon-button" aria-label="Clear search" onClick={() => setQuery('')}><Icon name="close" size={16} /></button> : <kbd>/</kbd>}</div>
      <div className="category-filters" aria-label="Workbench categories">{categories.map(item => <button key={item.name} className={`category-chip ${category === item.name ? 'active' : ''}`} aria-pressed={category === item.name} onClick={() => setCategory(item.name)}>{item.name} <span>({item.count})</span></button>)}</div>
    </div>
    <div className="catalog-result-line"><span>{category === 'All' ? 'ALL WORKBENCHES' : category.toUpperCase()}</span><span aria-live="polite">Showing {filtered.length} of {workbenches.length}</span></div>
    <div className="workbench-grid">{filtered.map(item => {
      const view = ENABLED_WORKBENCHES[item.name];
      const isHub = Boolean(view);
      const content = <><span className="workbench-icon" style={{ color: item.color, background: `${item.color}10` }}><Icon name={item.icon} size={21} /></span><span className="workbench-copy"><span className="workbench-title">{item.name}{isHub ? <span className="featured-badge">AVAILABLE</span> : <span className="wip-badge">Work in progress</span>}</span><span className="workbench-description">{item.description}</span></span>{isHub && <span className="card-arrow"><Icon name="arrow" size={19} /></span>}</>;
      return isHub
        ? <button key={item.name} className="workbench-card featured-card" style={{ '--accent': item.color }} onClick={() => onOpen(view)}>{content}</button>
        : <button key={item.name} className="workbench-card disabled-card" style={{ '--accent': item.color }} disabled title="Work in progress">{content}</button>;
    })}</div>
    {filtered.length === 0 && <div className="empty-search"><Icon name="search" size={28} /><h3>No matching workbenches</h3><p>Try a different search or category.</p><button className="outline-button" onClick={() => { setQuery(''); setCategory('All'); }}>Clear filters</button></div>}
    <div className="catalog-footer"><Icon name="shield" size={14} /><span>Enterprise-grade intelligence. Built for your operations.</span><span>{workbenches.length} workbenches. One command center.</span></div>
  </section>;
}
