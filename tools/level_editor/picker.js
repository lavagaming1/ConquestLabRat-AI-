// A scrolling grid of pictures on ONE canvas (a level can have thousands of tiles / chunks - that many little elements would be slow).
// Only the rows you can see are drawn.
//
//   const picker = createPicker({ cellW: 24, cellH: 24, count: () => n, draw: (ctx, i, x, y) => {...}, selected: () => i, onPick: (i, event) => {...} });
//   (optional) onDrag(i, event) while the left button is held and the pointer moves over other items, onRelease() when it is let go.
//   parent.append(picker.el);   picker.refresh();   picker.reveal(i);
import { h } from './dom.js';

export function createPicker({ cellW, cellH, gap = 2, count, draw, selected, onPick, onDrag, onRelease, title, label, minCols = 1 }) {
  const el = h('div', { class: 'picker', tabindex: 0 });
  const spacer = h('div', { class: 'picker-spacer' });
  const canvas = h('canvas', { class: 'picker-canvas' });
  spacer.append(canvas);
  el.append(spacer);
  let cols = minCols, hover = -1, dragging = false, lastDrag = -1;

  const layout = () => {
    const width = Math.max(40, el.clientWidth);
    cols = Math.max(minCols, Math.floor((width - gap) / (cellW + gap)));
    const rows = Math.ceil(Math.max(1, count()) / cols);
    spacer.style.height = Math.max(el.clientHeight, rows * (cellH + gap) + gap) + 'px';
    if (canvas.width !== width || canvas.height !== Math.max(1, el.clientHeight)) { canvas.width = width; canvas.height = Math.max(1, el.clientHeight); }
  };

  const render = () => {
    layout();
    const ctx = canvas.getContext('2d');
    ctx.imageSmoothingEnabled = false;
    ctx.clearRect(0, 0, canvas.width, canvas.height);
    const n = count(), top = el.scrollTop;
    const first = Math.max(0, Math.floor((top - gap) / (cellH + gap)) * cols);
    const last = Math.min(n, (Math.ceil((top + canvas.height) / (cellH + gap)) + 1) * cols);
    const sel = selected ? selected() : -1;
    const isSel = typeof sel === 'object' && sel ? (i) => sel.has(i) : (i) => i === sel;
    for (let i = first; i < last; i++) {
      const x = gap + (i % cols) * (cellW + gap), y = gap + Math.floor(i / cols) * (cellH + gap) - top;
      ctx.save();
      ctx.translate(x, y);
      ctx.beginPath();
      ctx.rect(0, 0, cellW, cellH);
      ctx.clip();
      draw(ctx, i, 0, 0, cellW, cellH);
      ctx.restore();
      if (isSel(i)) { ctx.strokeStyle = '#5ea8ff'; ctx.lineWidth = 2; ctx.strokeRect(x - 1, y - 1, cellW + 2, cellH + 2); }
      else if (i === hover) { ctx.strokeStyle = 'rgba(255,255,255,.55)'; ctx.lineWidth = 1; ctx.strokeRect(x - 0.5, y - 0.5, cellW + 1, cellH + 1); }
    }
  };

  const indexAt = (ev) => {
    const r = canvas.getBoundingClientRect();
    const x = ev.clientX - r.left, y = ev.clientY - r.top + el.scrollTop;
    const col = Math.floor((x - gap / 2) / (cellW + gap)), row = Math.floor((y - gap / 2) / (cellH + gap));
    const i = row * cols + col;
    return col >= 0 && col < cols && row >= 0 && i < count() ? i : -1;
  };

  canvas.addEventListener('contextmenu', (ev) => { if (onDrag) ev.preventDefault(); });
  canvas.addEventListener('pointerdown', (ev) => {
    const i = indexAt(ev);
    if (onDrag && ev.button === 0) { dragging = true; lastDrag = i; canvas.setPointerCapture(ev.pointerId); }
    if (i >= 0 && onPick) onPick(i, ev);
  });
  canvas.addEventListener('pointermove', (ev) => {
    const i = indexAt(ev);
    if (i !== hover) { hover = i; canvas.title = i >= 0 && title ? title(i) : ''; render(); }
    if (dragging && i >= 0 && i !== lastDrag) { lastDrag = i; onDrag(i, ev); }
  });
  const release = () => { if (!dragging) return; dragging = false; lastDrag = -1; if (onRelease) onRelease(); };
  canvas.addEventListener('pointerup', release);
  canvas.addEventListener('pointercancel', release);
  canvas.addEventListener('pointerleave', () => { hover = -1; render(); });
  el.addEventListener('scroll', render);
  new ResizeObserver(render).observe(el);

  const picker = {
    el,
    refresh: render,
    /** scroll so that item i is in view */
    reveal(i) {
      layout();
      const y = gap + Math.floor(i / cols) * (cellH + gap);
      if (y < el.scrollTop) el.scrollTop = y - gap;
      else if (y + cellH > el.scrollTop + el.clientHeight) el.scrollTop = y + cellH - el.clientHeight + gap;
      render();
    },
    get columns() { return cols; },
  };
  if (label) el.setAttribute('aria-label', label);
  return picker;
}
