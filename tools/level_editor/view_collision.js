// The COLLISION editor.  Two jobs:
//   1. the SHAPES: as many as you like (the Mega Drive files hold 256), each 16 heights (the floor / ceiling profile), 16 widths (the wall
//      profile) and an angle.  These files are shared by the whole game.
//   2. giving every BLOCK its shape (path 1 and path 2).
import { button, canvas, checkbox, checkerFill, clear, h, pixelContext, segmented, select } from './dom.js';
import { app, edit, emit, level, num, parseNum, toast } from './state.js';
import { CLASSIC, count } from './model.js';
import * as ops from './ops.js';
import { createPicker } from './picker.js';
import { PATH_COLOURS, numberFieldValue, wideNote } from './shared.js';
import {
  angleDegrees, bitmapHeights, bitmapWidths, columnHeightAt, guessAngle, heightsBitmap, isEmptyShape, mirrorAngleX, mirrorAngleY,
  mirrorShapeX, mirrorShapeY, rowWidthAt, shapesAgree, widthsBitmap,
} from './collision.js';

const Z = 24;                                             // screen pixels per shape pixel
const SHAPE_COLOUR = [226, 232, 245, 255];
const hex2 = (n) => '$' + n.toString(16).toUpperCase().padStart(2, '0');
const byteFromDegrees = (deg) => ((256 - Math.round(deg / 360 * 256)) & 255) & 0xFE;

export function mountCollision(root) {
  const v = { edit: 'both', side: 'near', mode: 'assign', path: 1, behind: true, stroke: null, hover: null, mark: true };
  root.classList.add('cols3');
  const coll = () => app.ws.collision;
  const slice = (arr, s) => Int8Array.from(arr.subarray(s * 16, s * 16 + 16));
  const touchShapes = () => app.gfx.invalidate(new Map([[coll(), 'all']]));

  // how many blocks use each shape (over every level of the zone), until the next edit
  let useCache = { rev: -1, value: null };
  function shapeUse() {
    if (useCache.rev === app.ws.rev && useCache.value) return useCache.value;
    const shapes = count.shapes(coll());
    const use = [new Uint32Array(shapes), new Uint32Array(shapes)], seen = new Set();
    for (const lv of app.ws.levels) {
      if (seen.has(lv.colind)) continue;
      seen.add(lv.colind);
      const n = Math.min(count.blocks(lv.blocks), lv.colind.b.length >> 1);
      for (let b = 1; b < n; b++) {
        if (lv.colind.b[b * 2] < shapes) use[0][lv.colind.b[b * 2]]++;                 // (a number past the last shape is a fault the Save window reports)
        if (lv.colind.b[b * 2 + 1] < shapes) use[1][lv.colind.b[b * 2 + 1]]++;
      }
    }
    useCache = { rev: app.ws.rev, value: use };
    return use;
  }
  const totalUse = (s) => shapeUse()[0][s] + shapeUse()[1][s];

  // ---- left: the shapes ----------------------------------------------------------------------------------------------------------------
  const shapePicker = createPicker({
    cellW: 36, cellH: 36, label: 'Collision shapes',
    count: () => count.shapes(coll()),
    selected: () => app.sel.shape,
    onPick: (i) => { app.sel.shape = i; emit('select'); },
    title: (i) => 'Shape ' + hex2(i) + '  (' + (totalUse(i) ? 'used by ' + totalUse(i) + ' block entries' : 'not used') + ')',
    draw: (ctx, i, x, y, w, hh) => {
      ctx.fillStyle = '#10151b';
      ctx.fillRect(x, y, w, hh);
      ctx.imageSmoothingEnabled = false;
      ctx.globalAlpha = totalUse(i) || i === 0 ? 1 : 0.55;
      ctx.drawImage(app.gfx.shape(i, 0, 0, SHAPE_COLOUR), x + 2, y + 2, 32, 32);
      ctx.globalAlpha = 1;
      ctx.font = '9px ui-monospace, monospace'; ctx.textBaseline = 'bottom';
      const label = i.toString(16).toUpperCase().padStart(2, '0');
      ctx.fillStyle = 'rgba(0,0,0,.7)'; ctx.fillRect(x + 1, y + hh - 11, ctx.measureText(label).width + 3, 10);
      ctx.fillStyle = totalUse(i) ? '#9fd0ff' : '#8c97a8'; ctx.fillText(label, x + 2, y + hh - 1);
    },
  });
  const shapesTitle = h('h2');
  const shapesWide = h('div');
  root.append(h('div', { class: 'pane' }, shapesTitle,
    h('p', { class: 'muted small' }, 'A number in blue means some block uses the shape. Shape 0 means "nothing is solid".'), shapePicker.el, shapesWide,
    h('div', { class: 'row' },
      button('New shape', () => newShape(null), { id: 'shape-new', title: 'An empty shape at the end of the list.  There is no limit on how many shapes there are.' }),
      button('Remove unused at the end', () => trimShapes(), { id: 'shape-trim', title: 'Takes shapes away from the end of the list while no block uses them - but never below the 256 shapes of the original game.' }))));

  // ---- centre: one shape ----------------------------------------------------------------------------------------------------------------------
  const title = h('h2');
  const warnBox = h('div');
  const view = canvas(16 * Z, 16 * Z, 'pix drawable');
  const vctx = pixelContext(view);
  const modeBar = h('div', { class: 'row' });
  const sideBar = h('div', { class: 'row' });
  const readout = h('div', { class: 'small muted', style: { minHeight: '18px' } });
  const heightsBox = h('div'), widthsBox = h('div'), angleBox = h('div');
  const actionBar = h('div', { class: 'row' });
  const slopeBox = h('div', { class: 'row' });
  const noteBox = h('div');
  root.append(h('div', { class: 'pane' }, title, warnBox,
    h('div', { class: 'row', style: { alignItems: 'flex-start', flexWrap: 'nowrap' } },
      h('div', { class: 'stage center', style: { flex: 'none', alignItems: 'flex-start' } }, view),
      h('div', { style: { flex: 1, minWidth: '240px' } }, modeBar, sideBar, readout, actionBar, slopeBox)),
    noteBox,
    h('h3', {}, 'Heights - the floor (+) or ceiling (-) of each of the 16 columns, left to right'), heightsBox,
    h('h3', {}, 'Widths - the wall of each of the 16 rows, top to bottom'), widthsBox,
    h('h3', {}, 'Angle'), angleBox));

  // ---- right: the blocks -------------------------------------------------------------------------------------------------------------------------
  const blockTitle = h('h2');
  const modeBox = h('div');
  const selBox = h('div');
  const shownPaths = () => (v.path === 3 ? [1, 2] : [v.path]);
  const shapeOf = (b, path) => level().colind.b[b * 2 + path - 1] || 0;
  const blockPicker = createPicker({
    cellW: 36, cellH: 36, label: 'Blocks',
    count: () => count.blocks(level().blocks),
    selected: () => app.sel.block,
    onPick: (i) => {
      app.sel.block = i;
      if (v.mode === 'assign') {
        v.stroke = { tx: app.history.begin('Give blocks shape ' + hex2(app.sel.shape)) };
        assign(i);
      } else emit('select');
    },
    onDrag: (i) => { if (v.stroke) { app.sel.block = i; assign(i); } },
    onRelease: () => {
      if (!v.stroke) return;
      const { tx } = v.stroke;
      v.stroke = null;
      tx.commit();
      update();
    },
    title: (i) => 'Block ' + num(i, 3) + '   shape ' + hex2(shapeOf(i, 1)) + ' (path 1), ' + hex2(shapeOf(i, 2)) + ' (path 2)',
    draw: (ctx, i, x, y, w, hh) => {
      ctx.fillStyle = `rgb(${app.gfx.backdrop.join(',')})`;
      ctx.fillRect(x, y, w, hh);
      ctx.imageSmoothingEnabled = false;
      ctx.drawImage(app.gfx.block(i), x + 2, y + 2, 32, 32);
      const lvl = level();
      for (const path of shownPaths()) {
        const s = shapeOf(i, path);
        if (lvl.colind.b.length >= (i + 1) * 2 && i > 0) ctx.drawImage(app.gfx.shape(s, 0, 0, PATH_COLOURS[path]), x + 2, y + 2, 32, 32);
        if (v.mark && i > 0 && s === app.sel.shape) { ctx.strokeStyle = '#ffd24a'; ctx.lineWidth = 2; ctx.strokeRect(x + 1, y + 1, w - 2, hh - 2); }
      }
      if (v.path !== 3 && i > 0) {
        ctx.font = '9px ui-monospace, monospace'; ctx.textBaseline = 'top';
        ctx.fillStyle = 'rgba(0,0,0,.7)'; ctx.fillRect(x + 1, y + 1, 15, 10);
        ctx.fillStyle = '#fff'; ctx.fillText(shapeOf(i, v.path).toString(16).toUpperCase().padStart(2, '0'), x + 2, y + 2);
      }
    },
  });
  root.append(h('div', { class: 'pane' }, blockTitle, modeBox, blockPicker.el, selBox));

  function assign(block) {
    const lvl = level(), tx = v.stroke.tx;
    if (block === 0) return;                                             // the empty block never has collision
    for (const path of shownPaths()) ops.setBlockShape(tx, lvl.colind, block, path - 1, app.sel.shape);
    blockPicker.refresh();
  }

  // ---- drawing the shape ---------------------------------------------------------------------------------------------------------------------------
  function drawShape() {
    const c = coll(), s = app.sel.shape;
    vctx.clearRect(0, 0, 16 * Z, 16 * Z);
    checkerFill(vctx, 0, 0, 16 * Z, Z);
    if (v.behind) { vctx.globalAlpha = 0.5; vctx.drawImage(app.gfx.block(app.sel.block), 0, 0, 16 * Z, 16 * Z); vctx.globalAlpha = 1; }
    const a = heightsBitmap(c.heights, s * 16), b = widthsBitmap(c.widths, s * 16);
    for (let i = 0; i < 256; i++) {
      if (!a[i] && !b[i]) continue;
      vctx.fillStyle = a[i] && b[i] ? 'rgba(60,220,150,.72)' : a[i] ? 'rgba(70,170,255,.72)' : 'rgba(255,165,60,.72)';
      vctx.fillRect((i & 15) * Z, (i >> 4) * Z, Z, Z);
    }
    vctx.strokeStyle = 'rgba(255,255,255,.16)'; vctx.lineWidth = 1; vctx.beginPath();
    for (let i = 1; i < 16; i++) { vctx.moveTo(i * Z + 0.5, 0); vctx.lineTo(i * Z + 0.5, 16 * Z); vctx.moveTo(0, i * Z + 0.5); vctx.lineTo(16 * Z, i * Z + 0.5); }
    vctx.stroke();
    vctx.strokeStyle = 'rgba(255,255,255,.4)'; vctx.beginPath(); vctx.moveTo(8 * Z + 0.5, 0); vctx.lineTo(8 * Z + 0.5, 16 * Z); vctx.moveTo(0, 8 * Z + 0.5); vctx.lineTo(16 * Z, 8 * Z + 0.5); vctx.stroke();
    const angle = c.angles[s];
    if (!(angle & 1) && !isEmptyShape(c, s)) {                          // the direction of the surface
      const t = angleDegrees(angle) * Math.PI / 180, dx = Math.cos(t) * 7.5 * Z, dy = -Math.sin(t) * 7.5 * Z;
      vctx.strokeStyle = '#ffd24a'; vctx.lineWidth = 3; vctx.beginPath(); vctx.moveTo(8 * Z - dx, 8 * Z - dy); vctx.lineTo(8 * Z + dx, 8 * Z + dy); vctx.stroke();
      vctx.fillStyle = '#ffd24a'; vctx.beginPath(); vctx.arc(8 * Z + dx, 8 * Z + dy, 5, 0, 7); vctx.fill();
    }
    if (v.hover) { vctx.strokeStyle = '#fff'; vctx.lineWidth = 2; vctx.strokeRect(v.hover[0] * Z + 1, v.hover[1] * Z + 1, Z - 2, Z - 2); }
  }

  const pixelAt = (e) => {
    const r = view.getBoundingClientRect();
    return [Math.max(0, Math.min(15, Math.floor((e.clientX - r.left) / r.width * 16))), Math.max(0, Math.min(15, Math.floor((e.clientY - r.top) / r.height * 16)))];
  };

  /** one mouse position while drawing: sets that column's height (or that row's width), and keeps the other list in step */
  function paintAt(x, y) {
    const c = coll(), s = app.sel.shape, tx = v.stroke.tx, erase = v.stroke.erase;
    const heights = slice(c.heights, s), widths = slice(c.widths, s);
    if (v.edit === 'widths') widths[y] = erase ? 0 : rowWidthAt(x, v.side === 'near' ? 'right' : 'left');
    else {
      heights[x] = erase ? 0 : columnHeightAt(y, v.side === 'near' ? 'bottom' : 'top');
      if (v.edit === 'both') widths.set(bitmapWidths(heightsBitmap(heights)));
    }
    ops.setShape(tx, c, s, heights, widths, null);
    touchShapes();
    drawShape(); shapePicker.refresh(); blockPicker.refresh();
  }

  view.addEventListener('contextmenu', (e) => e.preventDefault());
  view.addEventListener('pointerdown', (e) => {
    if (e.button !== 0 && e.button !== 2) return;
    view.setPointerCapture(e.pointerId);
    v.stroke = { tx: app.history.begin('Draw shape ' + hex2(app.sel.shape)), erase: e.button === 2, shape: true };
    const [x, y] = pixelAt(e);
    paintAt(x, y);
  });
  view.addEventListener('pointermove', (e) => {
    const [x, y] = pixelAt(e);
    if (!v.hover || v.hover[0] !== x || v.hover[1] !== y) {
      v.hover = [x, y];
      const c = coll(), s = app.sel.shape;
      readout.textContent = 'Column ' + x + ': height ' + c.heights[s * 16 + x] + '    Row ' + y + ': width ' + c.widths[s * 16 + y];
      if (!(v.stroke && v.stroke.shape)) drawShape();
    }
    if (v.stroke && v.stroke.shape) paintAt(x, y);
  });
  const endStroke = () => {
    if (!v.stroke || !v.stroke.shape) return;
    const { tx } = v.stroke;
    v.stroke = null;
    tx.commit();
    update();
  };
  view.addEventListener('pointerup', endStroke);
  view.addEventListener('pointercancel', endStroke);
  view.addEventListener('pointerleave', () => { v.hover = null; if (!v.stroke) drawShape(); });

  // ---- actions on the shape ------------------------------------------------------------------------------------------------------------------------
  const setShape = (label, heights, widths, angle) => edit(label + ' (shape ' + hex2(app.sel.shape) + ')', (tx) => ops.setShape(tx, coll(), app.sel.shape, heights, widths, angle));

  /** an empty shape nobody uses among the first 256 (the ones an ordinary Mega Drive file has), or -1 */
  function nextFreeShape() {
    for (let s = 1; s < Math.min(CLASSIC.shapes, count.shapes(coll())); s++) if (isEmptyShape(coll(), s) && !totalUse(s)) return s;
    return -1;
  }

  /** a new shape at the end of the list (a copy of shape `from`, or empty) */
  function newShape(from) {
    const n = edit(from === null ? 'Add a collision shape' : 'Copy shape ' + hex2(from) + ' to a new shape', (tx) => ops.addShape(tx, coll(), from));
    if (n === undefined) return -1;
    app.sel.shape = n;
    emit('select');
    shapePicker.reveal(n);
    return n;
  }

  function duplicateToFree() {
    const c = coll(), from = app.sel.shape, to = nextFreeShape();
    if (to < 0) {                                                      // no empty shape to reuse: there is no limit, so add a new one
      const added = newShape(from);
      if (added >= 0) toast('Copied into the new shape ' + hex2(added) + '. Give it to blocks with the block list on the right (Give mode).', 'good');
      return;
    }
    edit('Copy shape ' + hex2(from) + ' to ' + hex2(to), (tx) => ops.setShape(tx, c, to, slice(c.heights, from), slice(c.widths, from), c.angles[from]));
    app.sel.shape = to;
    emit('select');
    shapePicker.reveal(to);
    toast('Copied into the empty shape ' + hex2(to) + '. Give it to blocks with the block list on the right (Give mode).', 'good');
  }

  function trimShapes() {
    const c = coll();
    let keep = count.shapes(c);
    const was = keep;
    while (keep > CLASSIC.shapes && !totalUse(keep - 1)) keep--;
    if (keep === was) { toast(was > CLASSIC.shapes ? 'Every shape at the end of the list is used by a block.' : 'The list is not longer than the original game\'s ' + CLASSIC.shapes + ' shapes.', 'info'); return; }
    edit('Remove ' + (was - keep) + ' unused shapes', (tx) => ops.removeLastShapes(tx, c, was - keep));
    app.sel.shape = Math.min(app.sel.shape, keep - 1);
    emit('select');
    toast((was - keep) + ' unused shape' + (was - keep === 1 ? '' : 's') + ' removed from the end (Undo brings them back).  Only the blocks of this zone were looked at.', 'good');
  }

  function drawActions() {
    const c = coll(), s = app.sel.shape;
    clear(modeBar).append('Painting changes', segmented([['both', 'Floor and wall together', 'Draw the floor; the wall numbers are made to match'], ['heights', 'Floor only (heights)'], ['widths', 'Wall only (widths)']], v.edit, (m) => { v.edit = m; update(); }));
    const labels = v.edit === 'widths' ? ['Solid from the right edge', 'Solid from the left edge'] : ['Floor: solid below the click', 'Ceiling: solid above the click'];
    clear(sideBar).append(segmented([['near', labels[0]], ['far', labels[1]]], v.side, (m) => { v.side = m; update(); }),
      h('span', { class: 'muted small' }, 'Left button draws, right button erases the column. Drag across to draw a slope.'));
    clear(actionBar).append(
      button('Clear', () => setShape('Clear', new Int8Array(16), new Int8Array(16), null), { title: 'Nothing is solid any more (the angle stays)' }),
      button('Fill', () => setShape('Fill', new Int8Array(16).fill(16), new Int8Array(16).fill(16), null)),
      button('Mirror left-right', () => { const m = mirrorShapeX(slice(c.heights, s), slice(c.widths, s)); setShape('Mirror', m.heights, m.widths, mirrorAngleX(c.angles[s])); }),
      button('Mirror up-down', () => { const m = mirrorShapeY(slice(c.heights, s), slice(c.widths, s)); setShape('Mirror', m.heights, m.widths, mirrorAngleY(c.angles[s])); }),
      button('Copy', () => { app.clipboard.shape = { heights: slice(c.heights, s), widths: slice(c.widths, s), angle: c.angles[s] }; toast('Shape ' + hex2(s) + ' copied.', 'info', 1500); }),
      button('Paste', () => { const p = app.clipboard.shape; if (!p) { toast('Copy a shape first.', 'warn'); return; } setShape('Paste', p.heights, p.widths, p.angle); }),
      button('Copy to a free shape', duplicateToFree, { id: 'shape-duplicate', title: 'Copies this shape into the next empty shape nobody uses, and selects it: the safe way to make a variant without changing a shape other blocks use' }),
      button('Walls from floor', () => setShape('Walls from floor', null, bitmapWidths(heightsBitmap(slice(c.heights, s))), null), { title: 'Recalculates the 16 wall numbers so they draw the same picture as the floor numbers' }),
      button('Floor from walls', () => setShape('Floor from walls', bitmapHeights(widthsBitmap(slice(c.widths, s))), null, null), { title: 'Recalculates the 16 floor numbers so they draw the same picture as the wall numbers' }));
    const from = h('input', { type: 'text', class: 'num', value: '0', id: 'slope-from', 'aria-label': 'Height at the left edge', style: { width: '44px' } });
    const to = h('input', { type: 'text', class: 'num', value: '16', id: 'slope-to', 'aria-label': 'Height at the right edge', style: { width: '44px' } });
    clear(slopeBox).append('Slope maker: height', from, 'at the left to', to, 'at the right',
      button('Make slope', () => {
        const a = parseInt(from.value, 10), b = parseInt(to.value, 10);
        if (!(a >= 0 && a <= 16 && b >= 0 && b <= 16)) { toast('Type heights from 0 to 16.', 'warn'); return; }
        const heights = new Int8Array(16);
        for (let x = 0; x < 16; x++) heights[x] = Math.round(a + (b - a) * x / 15);
        const widths = bitmapWidths(heightsBitmap(heights));
        const tmp = { heights: Int8Array.from(heights) };
        const angle = guessAngle(tmp.heights, 0);
        setShape('Slope', heights, widths, angle === null ? 0 : angle);
      }, { id: 'slope-make', title: 'Fills the shape with a straight slope and sets a matching angle' }));
  }

  function drawNumbers() {
    const c = coll(), s = app.sel.shape;
    const row = (arr, kind) => {
      const box = h('div', { style: { display: 'grid', gridTemplateColumns: 'repeat(16, 1fr)', gap: '3px' } });
      for (let i = 0; i < 16; i++) {
        const input = h('input', { type: 'text', value: String(arr[s * 16 + i]), class: 'num', id: kind + '-' + i, 'aria-label': (kind === 'h' ? 'Height of column ' : 'Width of row ') + i, style: { width: '100%', padding: '3px 2px', textAlign: 'center', minWidth: '0' } });
        input.addEventListener('change', () => {
          const n = numberFieldValue(input, (t) => (/^-?\d+$/.test(t.trim()) ? parseInt(t, 10) : NaN), -16, 16);
          if (n === null) { toast('Type a number from -16 to 16 (0 = nothing solid).', 'warn'); return; }
          const list = slice(arr, s);
          list[i] = n;
          if (kind === 'h') setShape('Height', list, null, null); else setShape('Width', null, list, null);
        });
        box.append(input);
      }
      return box;
    };
    clear(heightsBox).append(row(c.heights, 'h'));
    clear(widthsBox).append(row(c.widths, 'w'));
    const angle = c.angles[s];
    const input = h('input', { type: 'text', class: 'num', value: hex2(angle), id: 'shape-angle', 'aria-label': 'Angle byte' });
    input.addEventListener('change', () => {
      const n = numberFieldValue(input, (t) => parseNum(t.trim().replace(/^\$/, '$')), 0, 255);
      if (n === null) { toast('The angle is a number from 0 to ' + hex2(255) + '.', 'warn'); return; }
      setShape('Angle', null, null, n);
    });
    const presets = [['', 'Preset...']];
    for (let k = 0; k < 32; k++) { const deg = k * 11.25; presets.push([String(byteFromDegrees(deg)), deg + '°   ' + hex2(byteFromDegrees(deg))]); }
    const preset = select(presets, '', (val) => { if (val !== '') setShape('Angle', null, null, +val); }, { id: 'angle-preset', title: 'Surface direction in degrees, counter-clockwise from flat ground: ground that climbs to the right is positive' });
    const guess = guessAngle(c.heights, s);
    clear(angleBox).append(h('div', { class: 'row' }, 'Angle byte', input, preset,
      button('Guess from the floor', () => { if (guess === null) toast('This shape has no floor to measure.', 'warn'); else setShape('Angle', null, null, guess); }, { id: 'angle-guess' }),
      h('span', { class: 'small muted' }, (angle & 1) ? 'Odd value: this shape has no angle of its own, the game uses its default (flat floor, wall or ceiling for the direction it is checking).' : angleDegrees(angle).toFixed(1) + '° (counter-clockwise from flat ground; the yellow line in the picture)')));
  }

  function drawInfo() {
    const c = coll(), s = app.sel.shape, use = shapeUse();
    title.textContent = 'Shape ' + hex2(s) + (s === 0 ? '  -  nothing solid' : '');
    shapesTitle.textContent = 'Shapes (' + count.shapes(c) + ')';
    clear(shapesWide);
    const wide = wideNote(c, 'The collision files');
    if (wide) shapesWide.append(wide);
    clear(warnBox).append(h('p', { class: 'note warn' }, 'These ' + count.shapes(c) + ' shapes are shared by the WHOLE game: every zone reads the same files. Changing a shape changes every block that uses it, in every level. To try a variant safely, use "Copy to a free shape" and give the copy to the blocks you want.'));
    clear(noteBox);
    if (!shapesAgree(c.heights, c.widths, s)) noteBox.append(h('p', { class: 'note' }, 'The floor numbers (blue) and the wall numbers (orange) draw different pictures here. Green is where they agree. That is normal for a bump in the middle of a block, or when you paint "floor only" / "wall only".'));
    noteBox.append(h('p', { class: 'small muted' }, 'In this zone ' + use[0][s] + ' block' + (use[0][s] === 1 ? '' : 's') + ' use this shape on path 1 and ' + use[1][s] + ' on path 2 (other zones are not counted).'));
  }

  function drawBlocks() {
    const lvl = level(), n = app.sel.block;
    blockTitle.textContent = 'Blocks (' + count.blocks(lvl.blocks) + ')';
    clear(modeBox).append(
      h('div', { class: 'row' }, 'Path', segmented([[1, 'Path 1'], [2, 'Path 2'], [3, 'Both']], v.path, (p) => { v.path = p; update(); })),
      h('div', { class: 'row' }, 'Clicking a block', segmented([['assign', 'Gives it shape ' + hex2(app.sel.shape)], ['look', 'Only selects it']], v.mode, (m) => { v.mode = m; update(); }),
        checkbox('Outline blocks with this shape', v.mark, (c) => { v.mark = c; update(); })));
    clear(selBox);
    const row = h('div', { class: 'row', style: { alignItems: 'flex-start' } });
    for (const path of [1, 2]) {
      const shape = shapeOf(n, path);
      const input = h('input', { type: 'text', class: 'num', value: hex2(shape), id: 'sel-block-shape-' + path, 'aria-label': 'Shape of path ' + path });
      input.addEventListener('change', () => {
        const top = count.shapes(coll()) - 1;
        const s = numberFieldValue(input, parseNum, 0, top);
        if (s === null) { toast('A shape number is 0 to ' + hex2(top) + ' (use New shape to add more).', 'warn'); return; }
        edit('Shape of block ' + num(n, 3) + ', path ' + path, (tx) => ops.setBlockShape(tx, level().colind, n, path - 1, s));
      });
      row.append(h('div', {}, h('div', { class: 'small muted' }, 'Block ' + num(n, 3) + ', path ' + path), input,
        button('Edit it', () => { app.sel.shape = shape; emit('select'); shapePicker.reveal(shape); }, { class: 'small', title: 'Selects this shape on the left' })));
    }
    selBox.append(...[h('h3', {}, 'The selected block'), row,
      checkbox('Show this block behind the shape (to draw on top of its art)', v.behind, (c) => { v.behind = c; drawShape(); }),
      n === 0 ? h('p', { class: 'note' }, 'Block 0 is the empty block: the game never gives it collision, so its shape is ignored.') : null].filter(Boolean));       // (append would write the word "null" for an empty place)
  }

  function update() {
    const lvl = level();
    app.sel.shape = Math.max(0, Math.min(count.shapes(coll()) - 1, app.sel.shape));
    app.sel.block = Math.max(0, Math.min(app.sel.block, count.blocks(lvl.blocks) - 1));
    drawInfo(); drawActions(); drawNumbers(); drawShape(); drawBlocks();
    shapePicker.refresh(); blockPicker.refresh();
  }

  return {
    show() { update(); shapePicker.reveal(app.sel.shape); blockPicker.reveal(app.sel.block); },
    update,
    key(e) {
      const k = e.key.toLowerCase();
      if (k === '[' || k === ']') { app.sel.shape = Math.max(0, Math.min(count.shapes(coll()) - 1, app.sel.shape + (k === ']' ? 1 : -1))); update(); shapePicker.reveal(app.sel.shape); return true; }
      if (k === 'a') { v.mode = v.mode === 'assign' ? 'look' : 'assign'; update(); return true; }
      if (k === '1' || k === '2' || k === '3') { v.path = +k; update(); return true; }
      return false;
    },
  };
}
