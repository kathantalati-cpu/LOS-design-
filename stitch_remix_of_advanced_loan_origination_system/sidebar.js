/**
 * Del Capital – Sidebar Controller  v3
 * ──────────────────────────────────────
 * FLOW:
 *   1. Inline <script> after <body> reads localStorage → sets
 *      html.sidebar-pre-collapsed immediately (no transition, no flash).
 *   2. global-search.css CSS rules match that class → sidebar is already
 *      narrow before the browser paints a single pixel.
 *   3. This file (sidebar.js, deferred) runs after DOM ready:
 *      a. Syncs the proper .sidebar-collapsed / .main-collapsed classes
 *         onto the actual elements (so toggle works correctly).
 *      b. Removes the html class (it was only needed for pre-paint).
 *      c. Wires the toggle button + floating tooltips.
 */
(function () {
  'use strict';

  const STORAGE_KEY    = 'del-sidebar-collapsed';
  const PRE_CLASS      = 'sidebar-pre-collapsed';

  document.addEventListener('DOMContentLoaded', () => {
    const sidebar     = document.getElementById('main-sidebar');
    const mainContent = document.getElementById('main-content');
    const toggleBtn   = document.getElementById('sidebar-toggle');

    if (!sidebar || !mainContent || !toggleBtn) return;

    const wasCollapsed = localStorage.getItem(STORAGE_KEY) === '1';

    // ── Sync element classes (transition disabled so no jump) ──────────────
    // Disable transition on sidebar + main for this one frame
    sidebar.style.transition     = 'none';
    mainContent.style.transition = 'none';

    if (wasCollapsed) {
      sidebar.classList.add('sidebar-collapsed');
      mainContent.classList.add('main-collapsed');
    }

    // Remove the html pre-collapsed class now that proper classes are set
    document.documentElement.classList.remove(PRE_CLASS);

    // Re-enable transitions on the next paint
    requestAnimationFrame(() => {
      requestAnimationFrame(() => {
        sidebar.style.transition     = '';
        mainContent.style.transition = '';
      });
    });

    // ── Toggle on button click ─────────────────────────────────────────────
    toggleBtn.addEventListener('click', (e) => {
      e.stopPropagation();
      const isNowCollapsed = sidebar.classList.toggle('sidebar-collapsed');
      mainContent.classList.toggle('main-collapsed', isNowCollapsed);
      try { localStorage.setItem(STORAGE_KEY, isNowCollapsed ? '1' : '0'); } catch (_) {}
    });

    // ── Floating tooltip when collapsed ───────────────────────────────────
    const tooltip = document.createElement('div');
    tooltip.id = 'sidebar-tooltip';
    tooltip.style.cssText = [
      'position:fixed',
      'left:0',
      'top:0',
      'background:#1B2A4A',
      'color:#fff',
      'font-size:12px',
      'font-weight:600',
      'padding:5px 11px',
      'border-radius:7px',
      'pointer-events:none',
      'z-index:9999',
      'white-space:nowrap',
      'opacity:0',
      'transition:opacity 0.12s',
      'box-shadow:0 3px 10px rgba(0,0,0,0.22)',
    ].join(';');
    document.body.appendChild(tooltip);

    document.querySelectorAll('.nav-item').forEach(item => {
      item.addEventListener('mouseenter', () => {
        if (!sidebar.classList.contains('sidebar-collapsed')) return;
        const label = item.getAttribute('data-tooltip') || '';
        if (!label) return;
        tooltip.textContent = label;
        const rect = item.getBoundingClientRect();
        tooltip.style.left    = (rect.right + 10) + 'px';
        tooltip.style.top     = (rect.top + rect.height / 2 - 12) + 'px';
        tooltip.style.opacity = '1';
      });
      item.addEventListener('mouseleave', () => {
        tooltip.style.opacity = '0';
      });
    });
  });
})();
