// Card filter. Without JS every card stays visible.
document.addEventListener('DOMContentLoaded', () => {
  const bar = document.querySelector('.filters');
  if (!bar) return;
  bar.hidden = false;
  const cards = document.querySelectorAll('.card');
  bar.addEventListener('click', (e) => {
    const btn = e.target.closest('button[data-kind]');
    if (!btn) return;
    bar.querySelectorAll('button').forEach((b) => b.setAttribute('aria-pressed', b === btn));
    const k = btn.dataset.kind;
    cards.forEach((c) => { c.hidden = k !== 'all' && c.dataset.kind !== k; });
  });
});
