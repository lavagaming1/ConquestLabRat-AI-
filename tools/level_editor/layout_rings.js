// The RINGS tool of the layout screen.  A ring is an (x, y) position in the level (Rings.bin): place them, move them, delete them,
// lay a line of them.  Every action is ONE undo step, and there is no limit on how many rings a level has.
//
// Positions are pixels of the level, kept between 0 and 32767 (that is all a Mega Drive style ring file can say).  The file is sorted by
// x when it is saved, because the game's ring manager walks the list as the camera moves - you never have to think about the order.
//
// The layout screen (view_layout.js) owns the map; this file only gets told where the mouse is (in level pixels) and asks it to redraw.
import { button, checkbox, h, segmented, select } from './dom.js';
import { edit, level, toast } from './state.js';
import { MAX, count } from './model.js';
import * as ops from './ops.js';

const SNAPS = [1, 2, 4, 8, 16, 24, 32];
const TOOLS = [
  ['place', 'Place', 'Click puts a ring there (it snaps to the grid you choose).  Right button deletes the ring under the mouse.'],
  ['move', 'Move / select', 'Click a ring to select it (Shift adds more).  Drag a selected ring to move all selected rings.  Drag on empty space to select the rings in a rectangle.  Arrow keys nudge by 1 pixel (Shift: 8).'],
  ['line', 'Line', 'Drag from where the line starts to where it ends: rings are laid along it, about the spacing apart.'],
];
const MAX_LINE = 20000;                                          // one drag never lays more rings than this (a slip of the mouse must not add a million)

const TWO_PI = Math.PI * 2;
const clampX = (x) => Math.max(0, Math.min(MAX.ringX, Math.round(x)));
const clampY = (y) => Math.max(0, Math.min(MAX.ringY, Math.round(y)));

/** env: { scale() -> screen pixels per level pixel, pointAt(event) -> {x, y} in level pixels, redraw(), rebuildBar() } */
export function createRingTool(env) {
  const st = { tool: 'move', snap: 8, spacing: 24, show: true, sel: new Set(), drag: null, band: null, line: null };
  const rings = () => level().rings;
  const snapTo = (n) => Math.round(n / st.snap) * st.snap;
  const snapPoint = (p) => ({ x: clampX(snapTo(p.x)), y: clampY(snapTo(p.y)) });

  /** forget selected rings that are not there any more (after an undo, say) */
  function prune() {
    const r = rings(), n = r ? count.rings(r) : 0;
    for (const i of [...st.sel]) if (i >= n) st.sel.delete(i);
  }

  /** the ring under a point (level pixels), or -1 */
  function ringAt(p) {
    const r = rings();
    if (!r) return -1;
    const tol = Math.max(8, 6 / env.scale()), tol2 = tol * tol;
    const xy = r.xy;
    let best = -1, bestD = Infinity;
    for (let i = 0; i < xy.length; i += 2) {
      const dx = xy[i] - p.x, dy = xy[i + 1] - p.y, d = dx * dx + dy * dy;
      if (d <= tol2 && d < bestD) { best = i >> 1; bestD = d; }
    }
    return best;
  }

  /** the rings of a line from a to b: both ends, and about `spacing` pixels between them */
  function lineRings(a, b) {
    const dist = Math.hypot(b.x - a.x, b.y - a.y);
    if (dist === 0) return [[a.x, a.y]];
    const n = Math.max(1, Math.round(dist / Math.max(1, st.spacing)));
    const out = [];
    for (let i = 0; i <= n; i++) out.push([a.x + ((b.x - a.x) * i) / n, a.y + ((b.y - a.y) * i) / n]);
    return out;
  }

  // ---- actions (each one undo step) -----------------------------------------------------------------------------------------------------
  function removeRings(indices) {
    const r = rings();
    if (!r || !indices.length) return;
    edit('Delete ' + indices.length + ' ring' + (indices.length === 1 ? '' : 's'), (tx) => ops.removeRings(tx, r, indices));
    st.sel = new Set();
    env.rebuildBar();
  }
  function nudge(dx, dy) {
    const r = rings();
    if (!r || !st.sel.size) return false;
    edit('Move ' + st.sel.size + ' ring' + (st.sel.size === 1 ? '' : 's'), (tx) => ops.moveRings(tx, r, [...st.sel], dx, dy));
    return true;
  }
  function roundToGrid() {
    const r = rings();
    if (!r || !st.sel.size) return;
    edit('Round ' + st.sel.size + ' rings to the grid', (tx) => {
      for (const i of st.sel) ops.setRing(tx, r, i, snapTo(r.xy[i * 2]), snapTo(r.xy[i * 2 + 1]));
    });
  }
  function selectAll() {
    const r = rings();
    st.sel = new Set(r ? Array.from({ length: count.rings(r) }, (_, i) => i) : []);
    env.rebuildBar();
    env.redraw();
  }

  // ---- drawing --------------------------------------------------------------------------------------------------------------------------------
  function circles(ctx, points, radius) {
    ctx.beginPath();
    for (const [x, y] of points) { ctx.moveTo(x + radius, y); ctx.arc(x, y, radius, 0, TWO_PI); }
  }

  /** draws the rings that are in view onto the map canvas; (sx, sy) = how far the map is scrolled, in screen pixels */
  function draw(ctx, sx, sy, width, height) {
    const r = rings();
    if (!r || !st.show) return;
    const k = env.scale(), xy = r.xy, radius = Math.max(2.5, 7 * k);
    const x0 = sx / k - 10, y0 = sy / k - 10, x1 = (sx + width) / k + 10, y1 = (sy + height) / k + 10;
    const screen = (x, y) => [x * k - sx, y * k - sy];
    const plain = [];
    for (let i = 0; i < xy.length; i += 2) {
      const x = xy[i], y = xy[i + 1];
      if (x < x0 || x > x1 || y < y0 || y > y1 || st.sel.has(i >> 1)) continue;
      plain.push(screen(x, y));
    }
    ctx.lineWidth = Math.max(1, 1.6 * k);
    ctx.fillStyle = '#f2c14b';
    ctx.strokeStyle = '#6b4e08';
    circles(ctx, plain, radius);
    ctx.fill();
    ctx.stroke();
    const picked = [];
    const move = st.drag;
    for (const i of st.sel) {
      if (i * 2 >= xy.length) continue;
      const x = move ? clampX(xy[i * 2] + move.dx) : xy[i * 2], y = move ? clampY(xy[i * 2 + 1] + move.dy) : xy[i * 2 + 1];
      if (x < x0 || x > x1 || y < y0 || y > y1) continue;
      picked.push(screen(x, y));
    }
    ctx.fillStyle = '#5ee0ff';
    ctx.strokeStyle = '#ffffff';
    ctx.lineWidth = Math.max(1.5, 2 * k);
    circles(ctx, picked, radius);
    ctx.fill();
    ctx.stroke();
    if (st.line) {
      const pts = lineRings(st.line.a, st.line.b).map(([x, y]) => screen(x, y));
      ctx.globalAlpha = 0.75;
      ctx.fillStyle = '#9cf09c';
      ctx.strokeStyle = '#0f4a0f';
      ctx.lineWidth = Math.max(1, 1.6 * k);
      circles(ctx, pts, radius);
      ctx.fill();
      ctx.stroke();
      ctx.globalAlpha = 1;
    }
    if (st.band) {
      const b = st.band;
      const [ax, ay] = screen(Math.min(b.x0, b.x1), Math.min(b.y0, b.y1));
      ctx.fillStyle = 'rgba(94,224,255,.14)';
      ctx.fillRect(ax, ay, Math.abs(b.x1 - b.x0) * k, Math.abs(b.y1 - b.y0) * k);
      ctx.strokeStyle = '#5ee0ff';
      ctx.lineWidth = 1.5;
      ctx.setLineDash([5, 4]);
      ctx.strokeRect(ax + 0.5, ay + 0.5, Math.abs(b.x1 - b.x0) * k, Math.abs(b.y1 - b.y0) * k);
      ctx.setLineDash([]);
    }
  }

  // ---- the mouse ------------------------------------------------------------------------------------------------------------------------------
  /** a mouse button went down on the map.  Returns true when the tool used it. */
  function down(e) {
    const r = rings();
    if (!r) { toast('This level has no Rings file, so there are no rings to edit.', 'warn'); return true; }
    const p = env.pointAt(e);
    if (e.button === 2) {
      const i = ringAt(p);
      if (i >= 0) removeRings([i]);
      return true;
    }
    if (e.button !== 0) return false;
    if (st.tool === 'place') {
      const q = snapPoint(p);
      let index;
      edit('Add a ring', (tx) => { index = ops.addRing(tx, r, q.x, q.y); });
      if (index !== undefined) st.sel = new Set([index]);
      env.rebuildBar();
    } else if (st.tool === 'line') {
      const q = snapPoint(p);
      st.line = { a: q, b: q };
    } else {
      const i = ringAt(p);
      if (i >= 0) {
        if (e.shiftKey) {
          if (st.sel.has(i)) st.sel.delete(i); else st.sel.add(i);
        } else {
          if (!st.sel.has(i)) st.sel = new Set([i]);
          st.drag = { from: p, dx: 0, dy: 0 };
        }
      } else {
        st.band = { x0: p.x, y0: p.y, x1: p.x, y1: p.y, add: e.shiftKey };
        if (!e.shiftKey) st.sel = new Set();
      }
      env.rebuildBar();
    }
    env.redraw();
    return true;
  }

  /** the mouse moved over the map; returns true when the map has to be drawn again */
  function move(e) {
    const p = env.pointAt(e);
    let again = false;
    if (st.line) { st.line.b = snapPoint(p); again = true; }
    if (st.drag) { st.drag.dx = snapTo(p.x - st.drag.from.x); st.drag.dy = snapTo(p.y - st.drag.from.y); again = true; }
    if (st.band) { st.band.x1 = p.x; st.band.y1 = p.y; again = true; }
    return again;
  }

  /** the mouse button went up */
  function up() {
    const r = rings();
    if (st.line) {
      let list = lineRings(st.line.a, st.line.b);
      st.line = null;
      if (list.length > MAX_LINE) { toast('A line is at most ' + MAX_LINE + ' rings - the end of it was cut off.', 'warn'); list = list.slice(0, MAX_LINE); }
      let first;
      edit('Lay a line of ' + list.length + ' ring' + (list.length === 1 ? '' : 's'), (tx) => { first = ops.addRings(tx, r, list); });
      if (first !== undefined) st.sel = new Set(list.map((_, i) => first + i));
    }
    if (st.drag) {
      const { dx, dy } = st.drag;
      st.drag = null;
      if (dx || dy) nudge(dx, dy);
    }
    if (st.band) {
      const b = st.band, xa = Math.min(b.x0, b.x1), xb = Math.max(b.x0, b.x1), ya = Math.min(b.y0, b.y1), yb = Math.max(b.y0, b.y1);
      st.band = null;
      const xy = r ? r.xy : [];
      for (let i = 0; i < xy.length; i += 2) if (xy[i] >= xa && xy[i] <= xb && xy[i + 1] >= ya && xy[i + 1] <= yb) st.sel.add(i >> 1);
    }
    env.rebuildBar();
    env.redraw();
  }

  /** the text under the map while the mouse is over it */
  function readout(p) {
    const i = ringAt(p), r = rings();
    return 'x ' + Math.round(p.x) + ', y ' + Math.round(p.y) + ' (pixels in the level)'
      + (i >= 0 ? '   |   ring ' + i + ' at (' + r.xy[i * 2] + ', ' + r.xy[i * 2 + 1] + ')' : '');
  }

  function key(e) {
    const k = e.key;
    if (k === 'Delete' || k === 'Backspace') { if (st.sel.size) { removeRings([...st.sel]); return true; } return false; }
    if (k === 'Escape') { st.sel = new Set(); st.drag = st.band = st.line = null; env.rebuildBar(); env.redraw(); return true; }
    const step = e.shiftKey ? 8 : 1;
    const arrows = { ArrowLeft: [-step, 0], ArrowRight: [step, 0], ArrowUp: [0, -step], ArrowDown: [0, step] };
    if (arrows[k] && st.sel.size) return nudge(arrows[k][0], arrows[k][1]);
    return false;
  }

  // ---- the controls ---------------------------------------------------------------------------------------------------------------------------
  // (these boxes are made once and moved into each new bar, so typing in one is not interrupted)
  const xIn = h('input', { type: 'number', min: 0, max: MAX.ringX, step: 1, id: 'ring-x', 'aria-label': 'Ring x position in pixels' });
  const yIn = h('input', { type: 'number', min: 0, max: MAX.ringY, step: 1, id: 'ring-y', 'aria-label': 'Ring y position in pixels' });
  const spacingIn = h('input', { type: 'number', min: 1, max: 4096, step: 1, id: 'ring-spacing', 'aria-label': 'Distance between the rings of a line, in pixels', value: String(st.spacing) });
  spacingIn.addEventListener('change', () => {
    const n = parseInt(spacingIn.value, 10);
    if (n >= 1 && n <= 4096) st.spacing = n; else spacingIn.value = String(st.spacing);
  });
  function setPosition() {
    const r = rings();
    if (!r || st.sel.size !== 1) return;
    const x = parseFloat(xIn.value), y = parseFloat(yIn.value);
    if (!Number.isFinite(x) || !Number.isFinite(y)) { sync(); return; }
    edit('Move a ring', (tx) => ops.setRing(tx, r, [...st.sel][0], x, y));
  }
  xIn.addEventListener('change', setPosition);
  yIn.addEventListener('change', setPosition);

  let countLabel = null;                                         // "1234 rings, 3 selected" in the bar that is on screen now

  function sync() {
    prune();
    const r = rings();
    if (r && st.sel.size === 1) {
      const i = [...st.sel][0];
      if (document.activeElement !== xIn) xIn.value = String(r.xy[i * 2]);
      if (document.activeElement !== yIn) yIn.value = String(r.xy[i * 2 + 1]);
    }
    if (countLabel && r) countLabel.textContent = count.rings(r) + ' ring' + (count.rings(r) === 1 ? '' : 's') + (st.sel.size ? ', ' + st.sel.size + ' selected' : '');
  }

  /** the row of controls shown while the Rings tool is on */
  function bar() {
    const r = rings();
    const row = h('div', { class: 'row', id: 'ring-bar' });
    if (!r) {
      row.append(h('span', { class: 'small muted' }, 'This level has no Rings file, so there are no rings to edit here.'));
      return row;
    }
    prune();
    const picked = st.sel.size;
    row.append(...[
      segmented(TOOLS, st.tool, (t) => { st.tool = t; st.drag = st.band = st.line = null; env.rebuildBar(); env.redraw(); }),
      h('label', { class: 'inline', title: 'Rings you place or move snap to this grid (in pixels)' }, 'Snap to',
        select(SNAPS.map((s) => [s, s === 1 ? '1 (free)' : String(s)]), st.snap, (value) => { st.snap = parseInt(value, 10); }, { id: 'ring-snap' })),
      st.tool === 'line' ? h('label', { class: 'inline', title: 'About how many pixels there are between two rings of the line' }, 'Spacing', spacingIn) : null,
      (countLabel = h('span', { class: 'small muted', id: 'ring-count' }, '')),
      button('Select all', selectAll, { id: 'ring-all' }),
      button('Delete', () => removeRings([...st.sel]), { id: 'ring-delete', disabled: !picked, title: 'Delete the selected rings (Delete key)' }),
      button('Round to the grid', roundToGrid, { id: 'ring-round', disabled: !picked, title: 'Moves every selected ring onto the nearest point of the snap grid' })].filter(Boolean));       // (append would write the word "null" for an empty place)
    if (picked === 1) row.append(h('label', { class: 'inline' }, 'x', xIn), h('label', { class: 'inline' }, 'y', yIn));
    sync();
    return row;
  }

  return {
    draw, down, move, up, key, bar, sync, readout,
    get selected() { return st.sel; },
    get show() { return st.show; },
    set show(on) { st.show = !!on; },
    get tool() { return st.tool; },
    cancel() { st.drag = st.band = st.line = null; },
  };
}
