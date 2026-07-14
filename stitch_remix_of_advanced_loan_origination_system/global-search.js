/**
 * Del Capital – Global Smart Search
 * Indexes all visible text on the current page and surfaces matching
 * snippets in a live dropdown. Clicking a result scrolls the element
 * into view and briefly highlights it.
 */
(function () {
  'use strict';

  /* ─── Page-level navigation map ────────────────────────────────────── */
  const NAV_PAGES = [
    { label: 'Overview',       icon: 'dashboard',              url: '../Overview%20Page/Overview.html' },
    { label: 'My Loan',        icon: 'account_balance_wallet', url: '../del_capital_live_transfer_control_center/Loan.html' },
    { label: 'Documents',      icon: 'description',            url: '../del_capital_ai_powered_document_management/Document.html' },
    { label: 'Profile',        icon: 'person',                 url: '../account_profile_del_capital_customer_360/Profile.html' },
    { label: 'Actions',        icon: 'flash_on',               url: '../Overview%20Page/QuickActions.html' },
    { label: 'Support',        icon: 'support_agent',          url: '../del_capital_journey_aware_support_hub/Support.html' },
    { label: 'RBI Compliances',icon: 'policy',                 url: '../del_capital_rbi_compliance/Compliance.html' },
  ];

  /* ─── Helpers ───────────────────────────────────────────────────────── */
  function escHtml(str) {
    return str.replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
  }
  function highlight(text, query) {
    const re = new RegExp(`(${query.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')})`, 'gi');
    return escHtml(text).replace(re, '<mark class="gs-mark">$1</mark>');
  }
  function truncate(str, max = 90) {
    return str.length > max ? str.slice(0, max) + '…' : str;
  }

  /* ─── Page-content index ────────────────────────────────────────────── */
  function buildIndex() {
    const index = [];
    const seen  = new Set();
    const selectors = 'h1,h2,h3,h4,h5,h6,p,td,th,li,label,span,a,button';
    document.querySelectorAll(selectors).forEach(el => {
      const raw = (el.innerText || '').trim();
      if (!raw || raw.length < 3 || seen.has(raw)) return;
      seen.add(raw);
      index.push({ text: raw, el });
    });
    return index;
  }

  /* ─── Scroll & flash ────────────────────────────────────────────────── */
  function flashEl(el) {
    el.scrollIntoView({ behavior: 'smooth', block: 'center' });
    el.classList.add('gs-flash');
    setTimeout(() => el.classList.remove('gs-flash'), 1800);
  }

  /* ─── Search logic ──────────────────────────────────────────────────── */
  function search(query, index) {
    if (!query) return { pages: [], content: [] };
    const q = query.toLowerCase();

    const pages = NAV_PAGES.filter(p => p.label.toLowerCase().includes(q));

    const content = [];
    for (const item of index) {
      if (item.text.toLowerCase().includes(q)) {
        content.push(item);
        if (content.length >= 8) break;
      }
    }
    return { pages, content };
  }

  /* ─── Render dropdown ───────────────────────────────────────────────── */
  function renderDropdown(dropdown, results, query) {
    dropdown.innerHTML = '';
    const { pages, content } = results;
    const total = pages.length + content.length;

    if (total === 0) {
      dropdown.innerHTML = `<div class="gs-empty">No results found for <b>"${escHtml(query)}"</b></div>`;
      dropdown.classList.remove('gs-hidden');
      return;
    }

    if (pages.length) {
      const sec = document.createElement('div');
      sec.className = 'gs-section';
      sec.innerHTML = `<div class="gs-section-label">Pages</div>`;
      pages.forEach(p => {
        const row = document.createElement('a');
        row.className = 'gs-row gs-page-row';
        row.href = p.url;
        row.innerHTML = `
          <span class="gs-row-icon"><span class="material-symbols-outlined">${p.icon}</span></span>
          <span class="gs-row-text">${highlight(p.label, query)}</span>
          <span class="gs-row-arrow material-symbols-outlined">arrow_forward</span>`;
        sec.appendChild(row);
      });
      dropdown.appendChild(sec);
    }

    if (content.length) {
      const sec = document.createElement('div');
      sec.className = 'gs-section';
      sec.innerHTML = `<div class="gs-section-label">On this page</div>`;
      content.forEach(item => {
        const row = document.createElement('div');
        row.className = 'gs-row gs-content-row';
        row.setAttribute('role', 'button');
        row.tabIndex = 0;
        row.innerHTML = `
          <span class="gs-row-icon"><span class="material-symbols-outlined">search</span></span>
          <span class="gs-row-text">${highlight(truncate(item.text), query)}</span>`;
        row.addEventListener('click', () => { flashEl(item.el); dropdown.classList.add('gs-hidden'); });
        row.addEventListener('keydown', e => { if (e.key === 'Enter') row.click(); });
        sec.appendChild(row);
      });
      dropdown.appendChild(sec);
    }

    dropdown.classList.remove('gs-hidden');
  }

  /* ─── Bootstrap ─────────────────────────────────────────────────────── */
  document.addEventListener('DOMContentLoaded', () => {
    const bar = document.getElementById('gs-bar');
    const input = document.getElementById('gs-input');
    const dropdown = document.getElementById('gs-dropdown');
    if (!bar || !input || !dropdown) return;

    let index = [];
    // Defer index build slightly so page content is fully painted
    setTimeout(() => { index = buildIndex(); }, 300);

    let debounce;
    input.addEventListener('input', () => {
      clearTimeout(debounce);
      const q = input.value.trim();
      if (!q) { dropdown.classList.add('gs-hidden'); return; }
      debounce = setTimeout(() => renderDropdown(dropdown, search(q, index), q), 120);
    });

    // Close on outside click
    document.addEventListener('click', e => {
      if (!bar.contains(e.target)) dropdown.classList.add('gs-hidden');
    });

    // Keyboard shortcut  ⌘K / Ctrl+K
    document.addEventListener('keydown', e => {
      if ((e.metaKey || e.ctrlKey) && e.key === 'k') {
        e.preventDefault();
        input.focus();
        input.select();
      }
      if (e.key === 'Escape') {
        dropdown.classList.add('gs-hidden');
        input.blur();
      }
    });
  });
})();
