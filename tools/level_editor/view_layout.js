// The LEVEL LAYOUT editor: the map of the level, a grid of chunks, in four layers:
//     foreground (FG)   what you play on                              background (BG)   what scrolls behind it
//     FGF               a layer drawn IN FRONT of the foreground      BGB               a layer drawn BEHIND the background
// Like the main window of SonLVL, without objects - except the rings: the Rings tool places, moves and deletes them.
import { button, checkbox, clear, h, segmented } from './dom.js';
import { app, edit, emit, level, num, toast } from './state.js';
import { LAYERS, LAYER_HELP, count, layerOf, maxAxis } from './model.js';
import * as ops from './ops.js';
import { createPicker } from './picker.js';
import { getUsage, usedText, wideNote } from './shared.js';
import { collisionView } from './collview.js';
import { createRingTool } from './layout_rings.js';
import { createLayerSettings } from './layout_settings.js';
import { layerToPng, pictureSize, pngFileName } from './export_png.js';

const CELLS = [[16, '1/8'], [32, '1/4'], [64, '1/2'], [128, '1 x']];          // size of one chunk on screen
const ANCHORS = [['tl', 'top left'], ['tr', 'top right'], ['bl', 'bottom left'], ['br', 'bottom right'], ['c', 'middle']];
const NAMES = { fg: 'foreground', bg: 'background', fgf: 'FGF', bgb: 'BGB' };    // "the foreground layer", "the FGF layer"

export function mountLayout(root) {
  const v = {
    which: 'fg', cell: 64, tool: 'paint', grid: true, numbers: false, mark: false, limits: true, ghost: false,
    hover: null, stroke: null, sel: null, selecting: false, pasting: false, pan: null, anchor: 'tl',
    pngSee: false, pngBusy: false,          // the PNG export: see-through where nothing is drawn, and "it is being made"
  };
  root.classList.add('cols2');

  const cv = collisionView('layout');                          // the collision view: path, colours, drawing (collview.js)
  const lay = () => level().layout;
  const dims = () => ops.layerSize(lay(), v.which);             // [0, 0] for an FGF / BGB layer the level does not have
  const grid = () => lay()[v.which];                            // null for a layer the level does not have
  const layerName = () => NAMES[v.which];
  const extra = () => v.which === 'fgf' || v.which === 'bgb';
  const ringsOn = () => v.tool === 'rings' && v.which === 'fg';

  // ---- the map -------------------------------------------------------------------------------------------------------------------
  const toolBar = h('div', { class: 'row' });
  const viewBar = h('div', { class: 'row' });
  const collBox = h('div');
  const selBar = h('div', { class: 'row' });
  const readout = h('div', { class: 'small muted', style: { minHeight: '18px' } });
  const map = h('div', { class: 'mapscroll', tabindex: 0, 'aria-label': 'Level map' });
  const spacer = h('div', { class: 'map-spacer' });
  const mc = h('canvas', { class: 'map-canvas' });
  const missing = h('div', { class: 'missing-layer', id: 'missing-layer', hidden: true });
  spacer.append(mc);
  map.append(spacer);
  root.append(h('div', { class: 'pane' }, toolBar, viewBar, collBox, selBar, map, missing, readout));

  // ---- right: size, settings, chunks ------------------------------------------------------------------------------------------------------
  const sizeBox = h('div');
  const exportBox = h('div');
  const settings = createLayerSettings();
  const listTitle = h('h2');
  const chunkPicker = createPicker({
    cellW: 56, cellH: 56, label: 'Chunks',
    count: () => count.chunks(level().chunks),
    selected: () => app.sel.chunk,
    onPick: (i) => { app.sel.chunk = i; emit('select'); },
    title: (i) => 'Chunk ' + num(i, 3) + '  (' + usedText(getUsage().chunks.get(level().chunks)[i]) + ' in the layout)',
    draw: (ctx, i, x, y, w, hh) => {
      ctx.fillStyle = cv.backdrop(v.which !== 'fg');
      ctx.fillRect(x, y, w, hh);
      ctx.imageSmoothingEnabled = true;
      ctx.imageSmoothingQuality = 'high';
      cv.chunk(ctx, i, x, y, w, hh, v.which !== 'fg');
    },
  });
  root.append(h('div', { class: 'pane' }, sizeBox, exportBox, settings.el, listTitle,
    h('div', { class: 'row' }, button('Edit this chunk', () => emit('goto', { tab: 'chunks', sel: { chunk: app.sel.chunk } }))),
    chunkPicker.el));

  // ---- the rings tool (layout_rings.js) -------------------------------------------------------------------------------------------------------
  const scale = () => v.cell / 128;                           // screen pixels per level pixel
  function pointAt(e) {                                       // the level pixel under the mouse
    const r = mc.getBoundingClientRect();
    return { x: (e.clientX - r.left + map.scrollLeft) / scale(), y: (e.clientY - r.top + map.scrollTop) / scale() };
  }
  const rings = createRingTool({ scale, pointAt, redraw: () => drawMap(), rebuildBar: () => drawBars() });

  // ---- drawing the map -----------------------------------------------------------------------------------------------------------------------
  function fit() {
    const [w, hh] = dims();
    const cw = Math.max(1, map.clientWidth), ch = Math.max(1, map.clientHeight);
    spacer.style.width = Math.max(cw, w * v.cell) + 'px';
    spacer.style.height = Math.max(ch, hh * v.cell) + 'px';
    if (mc.width !== cw || mc.height !== ch) { mc.width = cw; mc.height = ch; }
  }

  const normSel = () => {
    if (!v.sel) return null;
    const x = Math.min(v.sel.x0, v.sel.x1), y = Math.min(v.sel.y0, v.sel.y1);
    return { x, y, w: Math.abs(v.sel.x1 - v.sel.x0) + 1, h: Math.abs(v.sel.y1 - v.sel.y0) + 1 };
  };

  /** draws the chunks of one layer that are in view (the numbers are drawn by the caller for the layer being edited only) */
  function drawCells(ctx, which, alpha, plain) {
    const L = layerOf(lay(), which);
    if (!L) return;
    const cell = v.cell, sx = map.scrollLeft, sy = map.scrollTop, chunks = count.chunks(level().chunks);
    const x0 = Math.max(0, Math.floor(sx / cell)), y0 = Math.max(0, Math.floor(sy / cell));
    const x1 = Math.min(L.w, Math.ceil((sx + mc.width) / cell)), y1 = Math.min(L.h, Math.ceil((sy + mc.height) / cell));
    ctx.globalAlpha = alpha;
    for (let y = y0; y < y1; y++) {
      for (let x = x0; x < x1; x++) {
        const n = L.grid[y * L.w + x];
        if (n < chunks) cv.chunk(ctx, n, x * cell - sx, y * cell - sy, cell, cell, plain);
      }
    }
    ctx.globalAlpha = 1;
  }

  function drawMap() {
    fit();
    const ctx = mc.getContext('2d'), lv = level();
    const [w, hh] = dims(), g = grid(), cell = v.cell, sx = map.scrollLeft, sy = map.scrollTop;
    const chunks = count.chunks(lv.chunks);
    ctx.setTransform(1, 0, 0, 1, 0, 0);
    ctx.globalAlpha = 1;
    ctx.fillStyle = '#0e1116';
    ctx.fillRect(0, 0, mc.width, mc.height);
    if (!g) return;                                                                 // (the layer is not there: the "add it" box is shown instead)
    const plain = v.which !== 'fg';                                                 // only the foreground has collision to show
    ctx.fillStyle = cv.backdrop(plain);
    ctx.fillRect(-sx, -sy, w * cell, hh * cell);
    ctx.imageSmoothingEnabled = cell < 128;
    ctx.imageSmoothingQuality = 'high';
    const x0 = Math.max(0, Math.floor(sx / cell)), y0 = Math.max(0, Math.floor(sy / cell));
    const x1 = Math.min(w, Math.ceil((sx + mc.width) / cell)), y1 = Math.min(hh, Math.ceil((sy + mc.height) / cell));
    const mark = v.mark ? app.sel.chunk : -1;
    ctx.font = '11px ui-monospace, monospace';
    ctx.textBaseline = 'top';
    if (v.ghost && v.which === 'fgf') drawCells(ctx, 'fg', 0.5, true);               // the foreground under the FGF, so you can line them up
    for (let y = y0; y < y1; y++) {
      for (let x = x0; x < x1; x++) {
        const n = g[y * w + x], px = x * cell - sx, py = y * cell - sy;
        if (n < chunks) cv.chunk(ctx, n, px, py, cell, cell, plain);
        else { ctx.fillStyle = 'rgba(255,60,60,.45)'; ctx.fillRect(px, py, cell, cell); }
        if (n === mark) { ctx.fillStyle = 'rgba(94,168,255,.32)'; ctx.fillRect(px, py, cell, cell); ctx.strokeStyle = '#5ea8ff'; ctx.lineWidth = 2; ctx.strokeRect(px + 1, py + 1, cell - 2, cell - 2); }
        if (v.numbers && cell >= 32) {
          const label = num(n, 3);
          ctx.fillStyle = 'rgba(0,0,0,.65)'; ctx.fillRect(px + 2, py + 2, ctx.measureText(label).width + 6, 15);
          ctx.fillStyle = n < chunks ? '#fff' : '#ff8d8d'; ctx.fillText(label, px + 5, py + 4);
        }
      }
    }
    if (v.ghost && v.which === 'bgb') drawCells(ctx, 'bg', 0.4, true);               // the background in front of the BGB (it is only seen through the BG's holes)
    ctx.imageSmoothingEnabled = cell < 128;
    if (v.grid && cell >= 32) {
      ctx.strokeStyle = 'rgba(255,255,255,.2)'; ctx.lineWidth = 1; ctx.beginPath();
      for (let x = x0; x <= x1; x++) { ctx.moveTo(x * cell - sx + 0.5, Math.max(0, y0 * cell - sy)); ctx.lineTo(x * cell - sx + 0.5, y1 * cell - sy); }
      for (let y = y0; y <= y1; y++) { ctx.moveTo(Math.max(0, x0 * cell - sx), y * cell - sy + 0.5); ctx.lineTo(x1 * cell - sx, y * cell - sy + 0.5); }
      ctx.stroke();
    }
    const k = cell / 128;
    if (v.limits && v.which === 'fg' && lv.limitsPx && lv.limitsPx.length === 4) {            // where the game stops the camera
      const [xa, xb, ya, yb] = lv.limitsPx;
      ctx.strokeStyle = '#f2b84b'; ctx.lineWidth = 2; ctx.setLineDash([8, 6]);
      ctx.strokeRect(xa * k - sx, ya * k - sy, (xb - xa) * k, (yb - ya) * k);
      ctx.setLineDash([]);
    }
    if (v.limits && v.which === 'fg' && lv.start && lv.start.length === 2) {                    // where the player starts
      const px = lv.start[0] * k - sx, py = lv.start[1] * k - sy;
      ctx.strokeStyle = '#4cc38a'; ctx.lineWidth = 2; ctx.beginPath();
      ctx.moveTo(px - 8, py); ctx.lineTo(px + 8, py); ctx.moveTo(px, py - 8); ctx.lineTo(px, py + 8); ctx.stroke();
      ctx.fillStyle = '#4cc38a'; ctx.fillText('start', px + 10, py - 6);
    }
    if (v.which === 'fg') rings.draw(ctx, sx, sy, mc.width, mc.height);                        // the rings are in the foreground's pixels
    const s = normSel();
    if (s) {
      ctx.fillStyle = 'rgba(255,255,255,.12)'; ctx.fillRect(s.x * cell - sx, s.y * cell - sy, s.w * cell, s.h * cell);
      ctx.strokeStyle = '#fff'; ctx.lineWidth = 2; ctx.setLineDash([6, 4]); ctx.strokeRect(s.x * cell - sx + 1, s.y * cell - sy + 1, s.w * cell - 2, s.h * cell - 2); ctx.setLineDash([]);
    }
    if (v.pasting && app.clipboard.layout && v.hover) {
      const c = app.clipboard.layout;
      ctx.globalAlpha = 0.65;
      for (let yy = 0; yy < c.h; yy++) for (let xx = 0; xx < c.w; xx++) {
        const n = c.data[yy * c.w + xx];
        if (n < chunks) cv.chunk(ctx, n, (v.hover[0] + xx) * cell - sx, (v.hover[1] + yy) * cell - sy, cell, cell, plain);
      }
      ctx.globalAlpha = 1;
      ctx.strokeStyle = '#5ea8ff'; ctx.lineWidth = 2; ctx.strokeRect(v.hover[0] * cell - sx + 1, v.hover[1] * cell - sy + 1, c.w * cell - 2, c.h * cell - 2);
    } else if (v.hover && !ringsOn()) {
      ctx.strokeStyle = '#fff'; ctx.lineWidth = 2; ctx.strokeRect(v.hover[0] * cell - sx + 1, v.hover[1] * cell - sy + 1, cell - 2, cell - 2);
    }
  }

  // ---- the mouse ---------------------------------------------------------------------------------------------------------------------------
  /** the chunk cell under the mouse, or null when it is outside the layer */
  function cellAt(e, clamp = false) {
    const r = mc.getBoundingClientRect(), [w, hh] = dims();
    let x = Math.floor((e.clientX - r.left + map.scrollLeft) / v.cell), y = Math.floor((e.clientY - r.top + map.scrollTop) / v.cell);
    if (clamp) { x = Math.max(0, Math.min(w - 1, x)); y = Math.max(0, Math.min(hh - 1, y)); }
    return x >= 0 && y >= 0 && x < w && y < hh ? [x, y] : null;
  }

  function paintLine(tx, from, to) {                               // every cell between two mouse positions (so a fast stroke leaves no gaps)
    let [x0, y0] = from;
    const [x1, y1] = to, dx = Math.abs(x1 - x0), dy = Math.abs(y1 - y0), sx = x0 < x1 ? 1 : -1, sy = y0 < y1 ? 1 : -1;
    let err = dx - dy;
    for (;;) {
      ops.setLayoutCell(tx, lay(), v.which, x0, y0, app.sel.chunk);
      if (x0 === x1 && y0 === y1) break;
      const e2 = 2 * err;
      if (e2 > -dy) { err -= dy; x0 += sx; }
      if (e2 < dx) { err += dx; y0 += sy; }
    }
  }

  function floodFill(x, y) {
    const [w, hh] = dims(), g = grid(), from = g[y * w + x], to = app.sel.chunk;
    if (from === to) return;
    edit('Fill the ' + layerName() + ' layer', (tx) => {
      const stack = [[x, y]];
      while (stack.length) {
        const [cx, cy] = stack.pop();
        if (cx < 0 || cy < 0 || cx >= w || cy >= hh || grid()[cy * w + cx] !== from) continue;
        ops.setLayoutCell(tx, lay(), v.which, cx, cy, to);
        stack.push([cx + 1, cy], [cx - 1, cy], [cx, cy + 1], [cx, cy - 1]);
      }
    });
  }

  function stamp(at) {
    const c = app.clipboard.layout, [w, hh] = dims();
    edit('Paste into the ' + layerName() + ' layer', (tx) => {
      for (let y = 0; y < c.h; y++) for (let x = 0; x < c.w; x++) if (at[0] + x < w && at[1] + y < hh) ops.setLayoutCell(tx, lay(), v.which, at[0] + x, at[1] + y, c.data[y * c.w + x]);
    });
  }

  mc.addEventListener('contextmenu', (e) => e.preventDefault());
  mc.addEventListener('pointerdown', (e) => {
    mc.setPointerCapture(e.pointerId);
    map.focus({ preventScroll: true });
    if (e.button === 1) { v.pan = { x: e.clientX, y: e.clientY, sl: map.scrollLeft, st: map.scrollTop }; e.preventDefault(); return; }
    if (!grid()) return;
    if (ringsOn() && rings.down(e)) return;
    const at = cellAt(e);
    if (!at) return;
    if (e.button === 2) { app.sel.chunk = grid()[at[1] * dims()[0] + at[0]]; emit('select'); chunkPicker.reveal(app.sel.chunk); return; }
    if (e.button !== 0) return;
    if (v.pasting && app.clipboard.layout) { stamp(at); return; }
    if (v.tool === 'pick') { app.sel.chunk = grid()[at[1] * dims()[0] + at[0]]; emit('select'); chunkPicker.reveal(app.sel.chunk); return; }
    if (v.tool === 'fill') { floodFill(at[0], at[1]); return; }
    if (v.tool === 'select') { v.sel = { x0: at[0], y0: at[1], x1: at[0], y1: at[1] }; v.selecting = true; update(); return; }
    v.stroke = { tx: app.history.begin('Draw on the ' + layerName() + ' layer'), last: at };
    paintLine(v.stroke.tx, at, at);
    drawMap(); chunkPicker.refresh();
  });
  mc.addEventListener('pointermove', (e) => {
    if (v.pan) { map.scrollLeft = v.pan.sl - (e.clientX - v.pan.x); map.scrollTop = v.pan.st - (e.clientY - v.pan.y); return; }
    if (!grid()) return;
    if (ringsOn()) {                                                // (the rings work in pixels of the level, not in chunk cells)
      readout.textContent = rings.readout(pointAt(e));
      v.hover = null;
      if (rings.move(e)) drawMap();
      return;
    }
    const at = cellAt(e);
    const changed = (at === null) !== (v.hover === null) || (at && v.hover && (at[0] !== v.hover[0] || at[1] !== v.hover[1]));
    v.hover = at;
    if (at) {
      const n = grid()[at[1] * dims()[0] + at[0]];
      readout.textContent = 'Column ' + at[0] + ', row ' + at[1] + '   |   chunk ' + num(n, 3) + '   |   pixels from (' + at[0] * 128 + ', ' + at[1] * 128 + ')' + (n >= count.chunks(level().chunks) ? '   |   this chunk does not exist!' : '');
    } else readout.textContent = 'Outside the layer.';
    if (v.stroke && at && (at[0] !== v.stroke.last[0] || at[1] !== v.stroke.last[1])) { paintLine(v.stroke.tx, v.stroke.last, at); v.stroke.last = at; chunkPicker.refresh(); }
    if (v.selecting) { const c = cellAt(e, true); v.sel.x1 = c[0]; v.sel.y1 = c[1]; }
    if (changed || v.stroke || v.selecting) drawMap();
  });
  const release = () => {
    v.pan = null;
    if (ringsOn()) { rings.up(); return; }
    if (v.selecting) { v.selecting = false; update(); }
    if (!v.stroke) return;
    const { tx } = v.stroke;
    v.stroke = null;
    tx.commit();
    update();
  };
  mc.addEventListener('pointerup', release);
  mc.addEventListener('pointercancel', release);
  mc.addEventListener('pointerleave', () => { v.hover = null; if (!v.stroke) drawMap(); });
  map.addEventListener('scroll', drawMap);
  new ResizeObserver(drawMap).observe(map);

  // ---- selection: copy / cut / fill / clear -----------------------------------------------------------------------------------------------
  function copySelection() {
    const s = normSel();
    if (!s) { toast('Choose the Select tool and drag a rectangle over the chunks first.', 'warn'); return false; }
    const [w] = dims(), g = grid(), data = new Uint32Array(s.w * s.h);
    for (let y = 0; y < s.h; y++) for (let x = 0; x < s.w; x++) data[y * s.w + x] = g[(s.y + y) * w + s.x + x];
    app.clipboard.layout = { w: s.w, h: s.h, data };
    toast(s.w + ' x ' + s.h + ' chunks copied. Press Ctrl+V (or the Paste button) and click where they should go.', 'info', 2500);
    return true;
  }
  function fillSelection(chunk, label) {
    const s = normSel();
    if (!s) { toast('Choose the Select tool and drag a rectangle over the chunks first.', 'warn'); return; }
    edit(label, (tx) => { for (let y = 0; y < s.h; y++) for (let x = 0; x < s.w; x++) ops.setLayoutCell(tx, lay(), v.which, s.x + x, s.y + y, chunk); });
  }
  function startPaste() {
    const c = app.clipboard.layout;
    if (!c) { toast('Copy something first (Select tool, drag a rectangle, Copy).', 'warn'); return; }
    if (c.data.some((n) => n >= count.chunks(level().chunks))) { toast('The copied chunks do not all exist in this level.', 'warn'); return; }
    v.pasting = true; update();
    toast('Click on the map where the top-left chunk should go. Esc cancels.', 'info', 2500);
  }

  // ---- the size of a layer, adding and removing FGF / BGB ----------------------------------------------------------------------------------------
  // (the boxes are made once and kept: picking an anchor or redrawing the panel must not wipe what was typed in them)
  const wIn = h('input', { type: 'number', min: 1, max: 1024, id: 'layer-w', 'aria-label': 'Layer width in chunks' });
  const hIn = h('input', { type: 'number', min: 1, max: 1024, id: 'layer-h', 'aria-label': 'Layer height in chunks' });
  const addW = h('input', { type: 'number', min: 1, max: 1024, id: 'add-w', 'aria-label': 'Width of the new layer in chunks' });
  const addH = h('input', { type: 'number', min: 1, max: 1024, id: 'add-h', 'aria-label': 'Height of the new layer in chunks' });
  let sizeKey = '', addKey = '';

  function drawSize() {
    const [w, hh] = dims(), l = lay();
    if (!grid()) { clear(sizeBox).append(h('h2', {}, 'The ' + layerName() + ' layer'), h('p', { class: 'small muted' }, 'This level does not have one.')); return; }
    const key = v.which + ':' + w + 'x' + hh;
    const limit = maxAxis(v.which);
    wIn.max = hIn.max = String(limit);
    if (key !== sizeKey) { sizeKey = key; wIn.value = String(w); hIn.value = String(hh); }       // (only when the layer's real size changed)
    const note = wideNote(l, 'The layout');
    clear(sizeBox).append(h('h2', {}, 'Size of the ' + layerName() + ' layer'),
      h('p', { class: 'small muted' }, w + ' x ' + hh + ' chunks = ' + w * 128 + ' x ' + hh * 128 + ' pixels.  At most ' + limit + ' chunks in each direction'
        + (v.which === 'fg' ? ' (the game\'s positions are 16 bit: ' + limit + ' chunks = ' + limit * 128 + ' pixels).' : '.')),
      h('div', { class: 'row' }, 'Width', wIn, 'Height', hIn),
      h('div', { class: 'row' }, 'Keep the picture at the', segmented(ANCHORS.map(([k, t]) => [k, t]), v.anchor, (a) => { v.anchor = a; drawSize(); })),
      h('div', { class: 'row' }, button('Resize', () => {
        const nw = parseInt(wIn.value, 10), nh = parseInt(hIn.value, 10);
        if (!(nw >= 1 && nh >= 1)) { toast('Type a width and a height of at least 1 chunk.', 'warn'); return; }
        const [cw, ch] = dims();
        const a = v.anchor, dx = a === 'tr' || a === 'br' ? nw - cw : a === 'c' ? Math.floor((nw - cw) / 2) : 0;
        const dy = a === 'bl' || a === 'br' ? nh - ch : a === 'c' ? Math.floor((nh - ch) / 2) : 0;
        edit('Resize the ' + layerName() + ' layer to ' + nw + ' x ' + nh, (tx) => ops.resizeLayer(tx, lay(), v.which, nw, nh, dx, dy));
      }, { id: 'layer-resize', title: 'New cells are chunk 0. Cells that fall outside are cut off (Undo brings them back).' }),
      extra() ? button('Remove this layer', () => edit('Remove the ' + layerName() + ' layer', (tx) => ops.removeLayer(tx, lay(), v.which)),
        { id: 'layer-remove', class: 'danger', title: 'The level has no ' + layerName() + ' layer afterwards.  Undo brings it back.' }) : null),
      note || h('p', { class: 'small muted' }, 'An ordinary Layout.bin can hold this layout (SonLVL and the ROM project can read it).'),
      h('hr', { style: { border: 0, borderTop: '1px solid var(--line)', margin: '10px 0' } }));
  }

  // ---- the whole layer as a PNG file (export_png.js) --------------------------------------------------------------------------------------------
  // (the box is made once and kept, so the progress text and the tick box survive a redraw of the panel)
  const FILE_NAMES = { fg: 'foreground', bg: 'background', fgf: 'fgf', bgb: 'bgb' };
  const pngInfo = h('p', { class: 'small muted' });
  const pngStatus = h('p', { class: 'small muted', id: 'png-status', 'aria-live': 'polite' });
  const pngButton = button('Save as PNG', () => exportPng(), { id: 'png-export' });
  const pngSee = checkbox('See-through where nothing is drawn', v.pngSee, (c) => { v.pngSee = c; }, 'Off: those places get the backdrop colour (colour 0 of the palette), like on the map.  On: they stay see-through (the PNG has an alpha channel).');
  pngSee.input.id = 'png-see';
  exportBox.append(pngInfo, h('div', { class: 'row' }, pngSee, pngButton), pngStatus);
  const pngHeading = h('h2');
  exportBox.prepend(pngHeading);

  function drawExport() {
    const L = layerOf(lay(), v.which), size = pictureSize(L);
    exportBox.hidden = !L;
    if (!L) return;
    pngHeading.textContent = 'Picture of the ' + layerName() + ' layer';
    pngInfo.textContent = 'Saves the whole ' + layerName() + ' layer as ONE PNG file: ' + size.width + ' x ' + size.height + ' pixels.  It is drawn the way the game draws it, '
      + 'with the palette and the animated-tile picture chosen at the top of the page - no grid, rings or collision.  The file is written one row of chunks at a time, so the size limit of a browser canvas does not apply.';
    pngButton.textContent = 'Save the ' + layerName() + ' layer as PNG';
    pngButton.disabled = v.pngBusy;
  }

  function download(blob, fileName) {
    const url = URL.createObjectURL(blob);
    const link = h('a', { href: url, download: fileName });
    document.body.append(link);
    link.click();
    link.remove();
    setTimeout(() => URL.revokeObjectURL(url), 60000);
  }

  async function exportPng() {
    const which = v.which, found = layerOf(lay(), which);
    if (!found || v.pngBusy) return;
    const L = { w: found.w, h: found.h, grid: found.grid.slice() };          // (a copy: what you change while it is being made does not end up in half of the picture)
    const lv = level();
    v.pngBusy = true;
    pngButton.disabled = true;
    try {
      const started = performance.now();
      const { width, height, parts } = await layerToPng(app.gfx.renderer, L, {
        transparent: v.pngSee,
        onProgress: async (done, rows) => {
          pngStatus.textContent = 'Row ' + done + ' of ' + rows + ' ...';
          await new Promise((resolve) => setTimeout(resolve, 0));              // (lets the page show it)
        },
      });
      const blob = new Blob(parts, { type: 'image/png' });
      const name = pngFileName(lv.gameKey || lv.key, FILE_NAMES[which]);
      download(blob, name);
      pngStatus.textContent = name + ': ' + width + ' x ' + height + ' pixels, ' + (blob.size / 1048576).toFixed(2) + ' MB (' + ((performance.now() - started) / 1000).toFixed(1) + ' s).  Your browser saved it like any download.';
      toast('The ' + layerName() + ' layer was saved as ' + name + '.', 'info');
    } catch (err) {
      pngStatus.textContent = '';
      toast('The PNG could not be made: ' + err.message, 'bad');
    } finally {
      v.pngBusy = false;
      pngButton.disabled = false;
    }
  }

  /** what is shown instead of the map when the level has no FGF / BGB layer yet */
  function drawMissing() {
    const has = !!grid();
    map.hidden = !has;
    missing.hidden = has;
    if (has) return;
    const l = lay(), limit = maxAxis(v.which);
    const like = v.which === 'fgf' ? 'fg' : 'bg';
    const key = v.which + ':' + l[like + 'W'] + 'x' + l[like + 'H'];
    if (key !== addKey) { addKey = key; addW.value = String(Math.min(limit, l[like + 'W'])); addH.value = String(Math.min(limit, l[like + 'H'])); }
    addW.max = addH.max = String(limit);
    clear(missing).append(
      h('h2', {}, 'This level has no ' + layerName() + ' layer yet'),
      h('p', {}, LAYER_HELP[v.which]),
      h('p', { class: 'small muted' }, 'Adding one makes a grid of chunk 0 (normally the empty chunk), so nothing is drawn until you paint chunks into it.  '
        + 'It starts at the size of the ' + NAMES[like] + ' layer; you can change that here and later.  The game draws it from the moment you add it '
        + '(the box "Draw this layer in the game" in the settings on the right switches it off again).'),
      h('div', { class: 'row' }, 'Width', addW, 'Height', addH, button('Add the ' + layerName() + ' layer', () => {
        const nw = parseInt(addW.value, 10), nh = parseInt(addH.value, 10);
        if (!(nw >= 1 && nh >= 1)) { toast('Type a width and a height of at least 1 chunk.', 'warn'); return; }
        edit('Add a ' + layerName() + ' layer', (tx) => {
          ops.addLayer(tx, lay(), v.which, nw, nh, 0);
          const settings = level().settings;           // (a level the game plays has settings: a layer you add is meant to be seen, so it is switched on - in the same undo step)
          if (settings && !settings[v.which].enabled) ops.setLayerSetting(tx, settings, v.which, 'enabled', true);
        });
      }, { id: 'layer-add', class: 'primary' })));
  }

  // ---- toolbars ----------------------------------------------------------------------------------------------------------------------------------
  function setZoom(cell) {
    const cx = (map.scrollLeft + map.clientWidth / 2) / v.cell, cy = (map.scrollTop + map.clientHeight / 2) / v.cell;
    v.cell = cell;
    fit();
    map.scrollLeft = cx * cell - map.clientWidth / 2;
    map.scrollTop = cy * cell - map.clientHeight / 2;
    update();
  }

  function chooseLayer(which) {
    v.which = which;
    v.sel = null;
    v.pasting = false;
    rings.cancel();
    if (v.tool === 'rings' && which !== 'fg') v.tool = 'paint';
    update();
  }

  function drawBars() {
    const l = lay();
    const layerButtons = LAYERS.map((name) => {
      const there = !!l[name];
      return [name, { fg: 'Foreground', bg: 'Background', fgf: 'FGF (in front)', bgb: 'BGB (behind)' }[name] + (there ? '' : ' - none'), LAYER_HELP[name]];
    });
    const tools = [['paint', 'Paint (P)', 'Left button places the selected chunk (drag to paint); right button picks the chunk under the mouse'], ['pick', 'Pick (I)'],
      ['fill', 'Fill (F)', 'Replaces the whole connected area of the same chunk'], ['select', 'Select (S)', 'Drag a rectangle, then copy it, or fill / clear it']];
    if (v.which === 'fg') tools.push(['rings', 'Rings (R)', 'Place, move and delete the rings of the level (Rings.bin)']);
    clear(toolBar).append(
      segmented(layerButtons, v.which, chooseLayer),
      segmented(tools, v.tool, (t) => { v.tool = t; v.pasting = false; rings.cancel(); update(); }),
      h('span', { class: 'muted small' }, 'Selected chunk: ' + num(app.sel.chunk, 3)));
    clear(viewBar).append(...['Zoom', segmented(CELLS.map(([px, label]) => [px, label]), v.cell, setZoom),
      checkbox('Grid', v.grid, (c) => { v.grid = c; drawMap(); }),
      checkbox('Chunk numbers', v.numbers, (c) => { v.numbers = c; drawMap(); }),
      checkbox('Mark the selected chunk', v.mark, (c) => { v.mark = c; drawMap(); }, 'Colours every place that uses the chunk selected on the right'),
      v.which === 'fg' ? checkbox('Camera limits and start', v.limits, (c) => { v.limits = c; drawMap(); }, 'The yellow dashed frame is where the game stops the camera; the green cross is the player start') : null,
      v.which === 'fg' ? checkbox('Show the rings', rings.show, (c) => { rings.show = c; drawMap(); }, 'The golden dots are the rings of the level (Rings.bin). Choose the Rings tool to move them.') : null,
      v.which === 'fgf' ? checkbox('Show the foreground under it', v.ghost, (c) => { v.ghost = c; drawMap(); }, 'Draws the foreground faintly under the FGF, so you can line the two up (they scroll together when the FGF scroll is 1)') : null,
      v.which === 'bgb' ? checkbox('Show the background over it', v.ghost, (c) => { v.ghost = c; drawMap(); }, 'Draws the background faintly over the BGB: in the game the BGB is only seen through the see-through pixels of the background') : null].filter(Boolean));       // (append would write the word "null" for an empty place)
    clear(collBox);
    if (v.which === 'fg') collBox.append(cv.bar(update));
    else collBox.append(h('p', { class: 'small muted' }, 'The ' + layerName() + ' layer has no collision.' + (v.which === 'bg' ? ' Switch to Foreground to look at collision (key C).' : '')));
    clear(selBar);
    if (ringsOn()) selBar.append(rings.bar());
    else if (v.tool === 'select' || v.pasting) {
      const s = normSel();
      selBar.append(h('span', { class: 'small muted' }, s ? 'Selection: ' + s.w + ' x ' + s.h + ' chunks' : 'Drag a rectangle on the map.'),
        button('Copy', copySelection, { id: 'sel-copy' }), button('Paste', startPaste, { id: 'sel-paste' }),
        button('Fill with the chunk', () => fillSelection(app.sel.chunk, 'Fill a rectangle of the ' + layerName() + ' layer'), { id: 'sel-fill' }),
        button('Clear to chunk 0', () => fillSelection(0, 'Clear a rectangle of the ' + layerName() + ' layer')),
        button('Deselect', () => { v.sel = null; v.pasting = false; update(); }));
    }
  }

  function update() {
    const l = level();
    app.sel.chunk = Math.max(0, Math.min(app.sel.chunk, count.chunks(l.chunks) - 1));
    listTitle.textContent = 'Chunks (' + count.chunks(l.chunks) + ')';
    drawBars();
    drawSize();
    drawExport();
    drawMissing();
    settings.el.hidden = !(extra() || v.which === 'fg');         // FGF and BGB have settings, and the foreground has the white-figure ones
    if (!settings.el.hidden) settings.show(v.which);
    if (v.tool !== 'rings') rings.cancel();
    drawMap();
    chunkPicker.refresh();
  }

  function scrollToChunk(n) {                                       // bring the first place that uses chunk n into the middle of the map
    const [w, hh] = dims(), g = grid();
    if (!g) return;
    for (let i = 0; i < w * hh; i++) {
      if (g[i] === n) {
        map.scrollLeft = (i % w) * v.cell - map.clientWidth / 2 + v.cell / 2;
        map.scrollTop = Math.floor(i / w) * v.cell - map.clientHeight / 2 + v.cell / 2;
        return;
      }
    }
    toast('Chunk ' + num(n, 3) + ' is not used in the ' + layerName() + ' layer.', 'info');
  }

  return {
    show() {
      const [w, hh] = dims();
      v.sel = v.sel && v.sel.x1 < w && v.sel.y1 < hh && v.sel.x0 < w && v.sel.y0 < hh ? v.sel : null;
      update();
      chunkPicker.reveal(app.sel.chunk);
      if (app.jump === 'layout') { v.mark = true; update(); scrollToChunk(app.sel.chunk); }
    },
    update,
    key(e) {
      if (ringsOn() && rings.key(e)) return true;
      const k = e.key.toLowerCase();
      const tools = { p: 'paint', i: 'pick', f: 'fill', s: 'select' };
      if (v.which === 'fg') tools.r = 'rings';
      if (tools[k]) { v.tool = tools[k]; v.pasting = false; update(); return true; }
      if (k === 'escape') { v.pasting = false; v.sel = null; update(); return true; }
      if (k === 'delete' && v.sel) { fillSelection(0, 'Clear a rectangle of the ' + layerName() + ' layer'); return true; }
      if (k === 'g') { v.grid = !v.grid; update(); return true; }
      if (k === 'c' && v.which === 'fg') { cv.cycle(update); return true; }
      if (k === '[' || k === ']') { app.sel.chunk = Math.max(0, Math.min(count.chunks(level().chunks) - 1, app.sel.chunk + (k === ']' ? 1 : -1))); update(); chunkPicker.reveal(app.sel.chunk); return true; }
      return false;
    },
    shortcut(e) {                                                  // Ctrl+C / Ctrl+X / Ctrl+V
      const k = e.key.toLowerCase();
      if (k === 'c') { copySelection(); return true; }
      if (k === 'x') { if (copySelection()) fillSelection(0, 'Cut a rectangle of the ' + layerName() + ' layer'); return true; }
      if (k === 'v') { startPaste(); return true; }
      return false;
    },
  };
}
