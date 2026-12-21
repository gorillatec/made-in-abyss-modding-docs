(() => {
  'use strict';
  const $ = id => document.getElementById(id);
  const raw = Array.isArray(window.MIA_SEARCH) ? window.MIA_SEARCH : null;
  const size = 30;
  let visible = size;
  const str = value => Array.isArray(value) ? value.map(str).join(' ') : value == null ? '' : String(value);
  // All result destinations are relative to the site root.
  const safePath = path => typeof path === 'string' && path.length > 0 && !/^(?:[a-z][a-z\d+.-]*:|[\\/])/i.test(path) && !path.split(/[\\/]/).includes('..');
  const make = (tag, text, cls) => {
    const node = document.createElement(tag);
    if (text != null) node.textContent = text;
    if (cls) node.className = cls;
    return node;
  };
  if (!raw) {
    $('result-count').textContent = 'Reference index unavailable';
    $('results').setAttribute('aria-busy', 'false');
    $('results').append(make('p', 'The search index could not be loaded. Check that search-index.js is present.', 'empty'));
    return;
  }
  const entries = raw.filter(x => x && x.title && x.kind && safePath(x.path)).map((x, i) => {
    const title = str(x.title), kind = str(x.kind), subtitle = str(x.subtitle);
    const summary=str(x.summary);
    const evidence=str(x.summary_evidence);
    return {title, kind, subtitle, summary, evidence, path:x.path, order:i, normalized:title.toLowerCase(), haystack:[title,kind,subtitle,summary,evidence,str(x.terms)].join(' ').toLowerCase()};
  });
  const kinds = new Map();
  for (const entry of entries) kinds.set(entry.kind, (kinds.get(entry.kind) || 0) + 1);
  const params = new URLSearchParams(location.search);
  $('search').value = params.get('q') || '';
  let kind = kinds.has(params.get('kind')) ? params.get('kind') : '';
  $('total').textContent = entries.length.toLocaleString();
  const updateUrl = () => {
    const current = new URL(location.href);
    const query = $('search').value.trim();
    if (query) current.searchParams.set('q', query); else current.searchParams.delete('q');
    if (kind) current.searchParams.set('kind', kind); else current.searchParams.delete('kind');
    try { history.replaceState(null, '', current); } catch (_) { /* File browsers can restrict history. */ }
  };
  function filterButton(name, amount, value) {
    const button = make('button', null, 'filter-button');
    button.type = 'button';
    button.setAttribute('aria-pressed', String(kind === value));
    button.append(make('span', name), make('span', amount.toLocaleString()));
    button.onclick = () => { kind = value; visible = size; updateUrl(); render(); };
    return button;
  }
  function drawFilters() {
    const container = $('filters'); container.replaceChildren();
    container.append(filterButton('All entries', entries.length, ''));
    for (const [name, amount] of [...kinds.entries()].sort((a,b) => a[0].localeCompare(b[0]))) container.append(filterButton(name, amount, name));
  }
  function card(entry) {
    const a = make('a', null, 'result-card'); a.href = entry.path;
    const content = make('div'), top = make('div', null, 'result-top');
    top.append(make('span', entry.kind, 'kind-tag'), make('span', entry.title, 'result-title'));
    content.append(top);
    if (entry.subtitle) content.append(make('span', entry.subtitle, 'result-subtitle'));
    if (entry.summary) content.append(make('span', entry.summary, 'result-summary'));
    if (entry.summary_evidence) content.append(make('span', entry.summary_evidence, 'result-evidence'));
    if (entry.evidence) content.append(make('span', entry.evidence, 'result-evidence'));
    const arrow = make('span', '↗', 'result-arrow'); arrow.setAttribute('aria-hidden', 'true');
    a.append(content, arrow); return a;
  }
  function render() {
    const query = $('search').value.trim().toLowerCase();
    const terms = query ? query.split(/\s+/) : [];
    const hits = entries.filter(e => (!kind || kind === e.kind) && terms.every(t => e.haystack.includes(t)));
    if (query) hits.sort((a,b) => {
      const score = e => e.normalized === query ? 0 : e.normalized.startsWith(query) ? 1 : e.normalized.includes(query) ? 2 : 3;
      return score(a)-score(b) || a.order-b.order;
    });
    drawFilters(); $('active-kind').textContent = kind || 'All entries';
    $('result-count').textContent = hits.length.toLocaleString() + (hits.length === 1 ? ' result' : ' results');
    const dest = $('results'); dest.replaceChildren(); dest.setAttribute('aria-busy', 'false');
    for (const item of hits.slice(0,visible)) dest.append(card(item));
    dest.hidden = hits.length === 0; $('empty').hidden = hits.length !== 0;
    $('more').hidden = hits.length <= visible;
    if (!$('more').hidden) $('more').textContent = 'Show more (' + (hits.length - visible).toLocaleString() + ' remaining) ↓';
  }
  let debounce;
  $('search').addEventListener('input', () => { clearTimeout(debounce); debounce=setTimeout(() => {visible=size;updateUrl();render();},100); });
  $('search-form').addEventListener('submit', e => { e.preventDefault(); clearTimeout(debounce); visible=size;updateUrl();render(); $('explore').scrollIntoView({behavior:'smooth'}); });
  $('more').addEventListener('click', () => {visible+=size;render();});
  $('clear-search').addEventListener('click', () => {$('search').value='';kind='';visible=size;updateUrl();render();$('search').focus();});
  document.querySelectorAll('[data-query]').forEach(b => b.addEventListener('click', () => {$('search').value=b.dataset.query;kind='';visible=size;updateUrl();render();$('explore').scrollIntoView({behavior:'smooth'});}));
  document.addEventListener('keydown', e => {if(e.key==='/' && !e.ctrlKey && !e.metaKey && !e.altKey && !/INPUT|TEXTAREA|SELECT/.test(document.activeElement.tagName)){e.preventDefault();$('search').focus();}});
  render();
})();
