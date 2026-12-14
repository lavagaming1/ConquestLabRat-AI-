// The TILES editor: draw 8 x 8 pixel tiles with the colours of a palette line; add, copy, import and export tiles.
import { button, canvas, checkerFill, clear, decodeImage, downloadCanvas, h, pixelContext, segmented, select } from './dom.js';
import { app, edit, emit, level, num, toast } from './state.js';
import { count, tileWord } from './model.js';
import * as ops from './ops.js';
import { createPicker } from './picker.js';
import { getUsage, lineChooser, lineColours, wideNote } from './shared.js';
import { pictureToTiles, tilesToPicture } from './quantize.js';

const ZOOM = 32;

export function mountTiles(root) {
  const v = { tool: 'pencil', line: 0, hover: null, drawing: null, importPic: null };
  root.classList.add('cols3');

  // ---- left: the list of tiles ----------------------------------------------------------------------------------------------------
  const title = h('h2');
  const picker = createPicker({
    cellW: 24, cellH: 24, label: 'Tiles',
    count: () => count.tiles(level().tiles),
    selected: () => app.sel.tile,
    onPick: (i) => { app.sel.tile = i; emit('select'); },
    title: (i) => 'Tile ' + num(i) + usageText(i),
    draw: (ctx, i, x, y, w, hh) => {
      const lv = level();
      ctx.globalAlpha = getUsage().tiles.get(lv.tiles)[i] ? 1 : 0.4;
      ctx.drawImage(app.gfx.tile(tileWord.make(i, v.line)), x, y, w, hh);
      ctx.globalAlpha = 1;
      if (app.ws.animatedNumbers(lv.tiles).has(i)) { ctx.fillStyle = '#f2b84b'; ctx.fillRect(x, y, 5, 5); }
    },
  });
  const usageText = (i) => {
    const n = getUsage().tiles.get(level().tiles)[i];
    return n ? '  (used ' + n + ' time' + (n === 1 ? '' : 's') + ' in blocks)' : '  (not used by any block)';
  };
  const btnNew = button('New tile', () => {
    const n = edit('Add a tile', (tx) => ops.addTile(tx, level().tiles));
    if (n !== undefined) { app.sel.tile = n; emit('select'); picker.reveal(n); }
  }, { title: 'A blank tile at the end of the list' });
  const btnDup = button('Duplicate', () => {
    const lv = level();
    const px = lv.tiles.px.slice(app.sel.tile * 64, app.sel.tile * 64 + 64);
    const n = edit('Duplicate tile ' + num(app.sel.tile), (tx) => ops.addTile(tx, lv.tiles, px));
    if (n !== undefined) { app.sel.tile = n; emit('select'); picker.reveal(n); }
  });
  const btnTrim = button('Remove unused at the end', () => {
    const lv = level();
    const use = getUsage().tiles.get(lv.tiles);
    let keep = count.tiles(lv.tiles);
    const animated = app.ws.animatedNumbers(lv.tiles);
    const floor = Math.max(1, animated.size ? Math.max(...animated) + 1 : 1);
    while (keep > floor && !use[keep - 1]) keep--;
    const remove = count.tiles(lv.tiles) - keep;
    if (!remove) { toast('Every tile at the end of the list is used by a block (or is an animated tile).', 'info'); return; }
    edit('Remove ' + remove + ' unused tiles', (tx) => ops.removeLastTiles(tx, lv.tiles, remove));
    app.sel.tile = Math.min(app.sel.tile, keep - 1);
    emit('select');
    toast(remove + ' unused tile' + (remove === 1 ? '' : 's') + ' removed from the end of the list (Undo brings them back).', 'good');
  }, { title: 'Takes the tiles at the end of the list away while no block uses them.  Tiles in the middle stay where they are (their numbers never change).' });
  const wideBox = h('div');
  root.append(h('div', { class: 'pane' }, title, picker.el, wideBox, h('div', { class: 'row' }, btnNew, btnDup, btnTrim),
    h('p', { class: 'muted small' }, 'Tiles that no block uses are dimmed. A yellow corner marks an animated tile (the sand).')));

  // ---- centre: the pixel editor -----------------------------------------------------------------------------------------------
  const view = canvas(8 * ZOOM, 8 * ZOOM, 'pix drawable');
  const vctx = pixelContext(view);
  const toolBar = h('div', { class: 'row' });
  const transforms = h('div', { class: 'row' });
  const info = h('div', { class: 'small muted' });
  const animNote = h('div', { class: 'note warn', hidden: true });
  const preview = canvas(24, 24, 'pix');
  preview.style.width = '96px';
  preview.style.height = '96px';
  const used = h('div', { class: 'row tight', style: { alignItems: 'flex-start' } });
  root.append(h('div', { class: 'pane' },
    h('h2', {}, 'Draw'), toolBar, transforms,
    h('div', { class: 'stage center' }, view),
    info, animNote,
    h('div', { class: 'row', style: { alignItems: 'flex-start' } },
      h('div', {}, h('div', { class: 'small muted' }, 'Tiled 3 x 3 (to see if the tile repeats well)'), preview),
      h('div', { style: { flex: 1, minWidth: 0 } }, h('div', { class: 'small muted' }, 'Blocks that use this tile (click to open)'), used))));

  // ---- right: colours, copy / paste, pictures ----------------------------------------------------------------------------------
  const lineBox = h('div');
  const swatchBox = h('div', { class: 'swatches' });
  const clipInfo = h('div', { class: 'small muted' });
  const importBox = h('div');
  root.append(h('div', { class: 'pane' },
    h('h2', {}, 'Colours'),
    h('p', { class: 'muted small' }, 'A tile only stores colour numbers 0-15. The palette LINE is chosen by the block that uses the tile - here you pick the line to look at (a palette can have any number of lines).'),
    lineBox, swatchBox, h('p', { class: 'muted small' }, 'Colour 0 is see-through (the crossed swatch). Right-click a pixel to pick its colour.'),
    h('h3', {}, 'Copy and paste'), h('div', { class: 'row' },
      button('Copy tile', () => { app.clipboard.tile = level().tiles.px.slice(app.sel.tile * 64, app.sel.tile * 64 + 64); update(); }),
      button('Paste', () => {
        if (!app.clipboard.tile) return;
        edit('Paste a tile', (tx) => ops.setTilePixels(tx, level().tiles, app.sel.tile, app.clipboard.tile));
      })), clipInfo,
    h('h3', {}, 'Pictures'), importBox));

  // ---- the editor ---------------------------------------------------------------------------------------------------------------
  const px = () => level().tiles.px;
  const at = (x, y) => px()[app.sel.tile * 64 + y * 8 + x];

  function drawEditor() {
    const rgba = app.gfx.renderer.rgba;
    const n = app.sel.tile;
    for (let y = 0; y < 8; y++) {
      for (let x = 0; x < 8; x++) {
        const c = px()[n * 64 + y * 8 + x];
        if (c === 0) checkerFill(vctx, x * ZOOM, y * ZOOM, ZOOM, ZOOM / 2);
        else {
          const o = (v.line * 16 + c) * 4;
          vctx.fillStyle = `rgb(${rgba[o]},${rgba[o + 1]},${rgba[o + 2]})`;
          vctx.fillRect(x * ZOOM, y * ZOOM, ZOOM, ZOOM);
        }
      }
    }
    vctx.strokeStyle = 'rgba(128,140,160,.45)';
    vctx.lineWidth = 1;
    vctx.beginPath();
    for (let i = 1; i < 8; i++) { vctx.moveTo(i * ZOOM + 0.5, 0); vctx.lineTo(i * ZOOM + 0.5, 8 * ZOOM); vctx.moveTo(0, i * ZOOM + 0.5); vctx.lineTo(8 * ZOOM, i * ZOOM + 0.5); }
    vctx.stroke();
    if (v.hover) { vctx.strokeStyle = '#fff'; vctx.lineWidth = 2; vctx.strokeRect(v.hover[0] * ZOOM + 1, v.hover[1] * ZOOM + 1, ZOOM - 2, ZOOM - 2); }
  }

  function drawPreview() {
    const pctx = pixelContext(preview);
    const tile = app.gfx.tile(tileWord.make(app.sel.tile, v.line));
    pctx.clearRect(0, 0, 24, 24);
    pctx.fillStyle = '#' + [...app.gfx.backdrop].map((c) => c.toString(16).padStart(2, '0')).join('');
    pctx.fillRect(0, 0, 24, 24);
    for (let y = 0; y < 3; y++) for (let x = 0; x < 3; x++) pctx.drawImage(tile, x * 8, y * 8);
  }

  function liveUpdate(n) {                         // while the pen is down: redraw without waiting for the end of the stroke
    app.gfx.invalidate(new Map([[level().tiles, new Set([n])]]));
    drawEditor();
    drawPreview();
    picker.refresh();
  }

  const cellOf = (ev) => {
    const r = view.getBoundingClientRect();
    return [Math.max(0, Math.min(7, Math.floor((ev.clientX - r.left) / r.width * 8))), Math.max(0, Math.min(7, Math.floor((ev.clientY - r.top) / r.height * 8)))];
  };

  function fill(tx, n, x, y, to) {
    const from = px()[n * 64 + y * 8 + x];
    if (from === to) return;
    const stack = [[x, y]];
    while (stack.length) {
      const [cx, cy] = stack.pop();
      if (cx < 0 || cy < 0 || cx > 7 || cy > 7 || px()[n * 64 + cy * 8 + cx] !== from) continue;
      ops.setPixel(tx, level().tiles, n, cx, cy, to);
      stack.push([cx + 1, cy], [cx - 1, cy], [cx, cy + 1], [cx, cy - 1]);
    }
  }

  function strokeTo(x, y) {
    const d = v.drawing;
    // a straight line from the last pixel to this one, so fast strokes leave no gaps
    let [x0, y0] = d.last;
    const dx = Math.abs(x - x0), dy = Math.abs(y - y0), sx = x0 < x ? 1 : -1, sy = y0 < y ? 1 : -1;
    let err = dx - dy;
    for (;;) {
      ops.setPixel(d.tx, level().tiles, d.tile, x0, y0, d.value);
      if (x0 === x && y0 === y) break;
      const e2 = 2 * err;
      if (e2 > -dy) { err -= dy; x0 += sx; }
      if (e2 < dx) { err += dx; y0 += sy; }
    }
    d.last = [x, y];
    liveUpdate(d.tile);
  }

  view.addEventListener('contextmenu', (e) => e.preventDefault());
  view.addEventListener('pointerdown', (e) => {
    const [x, y] = cellOf(e);
    view.setPointerCapture(e.pointerId);
    if (e.button === 2 || v.tool === 'pick') { app.sel.colour = at(x, y); update(); return; }
    if (e.button !== 0) return;
    const value = v.tool === 'erase' ? 0 : app.sel.colour;
    const n = app.sel.tile;
    if (v.tool === 'fill') {
      edit('Fill on tile ' + num(n), (tx) => fill(tx, n, x, y, value));
      return;
    }
    const tx = app.history.begin('Draw on tile ' + num(n));
    v.drawing = { tx, tile: n, value, last: [x, y] };
    strokeTo(x, y);
  });
  view.addEventListener('pointermove', (e) => {
    const [x, y] = cellOf(e);
    if (!v.hover || v.hover[0] !== x || v.hover[1] !== y) { v.hover = [x, y]; if (!v.drawing) drawEditor(); }
    if (v.drawing) strokeTo(x, y);
    info.textContent = 'Pixel ' + x + ', ' + y + ' = colour ' + at(x, y).toString(16).toUpperCase();
  });
  const endStroke = () => {
    if (!v.drawing) return;
    const { tx } = v.drawing;
    v.drawing = null;
    tx.commit();
  };
  view.addEventListener('pointerup', endStroke);
  view.addEventListener('pointercancel', endStroke);
  view.addEventListener('pointerleave', () => { v.hover = null; if (!v.drawing) drawEditor(); });

  // ---- transforms ---------------------------------------------------------------------------------------------------------------------
  function transform(label, mapper) {
    const n = app.sel.tile;
    const next = new Uint8Array(64);
    for (let y = 0; y < 8; y++) for (let x = 0; x < 8; x++) { const [sx, sy] = mapper(x, y); next[y * 8 + x] = px()[n * 64 + ((sy + 8) % 8) * 8 + ((sx + 8) % 8)]; }
    edit(label + ' (tile ' + num(n) + ')', (tx) => ops.setTilePixels(tx, level().tiles, n, next));
  }
  const actions = [
    ['Flip left-right', 'H', () => transform('Flip', (x, y) => [7 - x, y])],
    ['Flip up-down', 'V', () => transform('Flip', (x, y) => [x, 7 - y])],
    ['Turn right', 'R', () => transform('Turn', (x, y) => [y, 7 - x])],
    ['Turn left', '', () => transform('Turn', (x, y) => [7 - y, x])],
    ['Shift left', '', () => transform('Shift', (x, y) => [x + 1, y])],
    ['Shift right', '', () => transform('Shift', (x, y) => [x - 1, y])],
    ['Shift up', '', () => transform('Shift', (x, y) => [x, y + 1])],
    ['Shift down', '', () => transform('Shift', (x, y) => [x, y - 1])],
    ['Clear', '', () => edit('Clear tile ' + num(app.sel.tile), (tx) => ops.setTilePixels(tx, level().tiles, app.sel.tile, new Uint8Array(64)))],
    ['Fill with colour', '', () => edit('Fill tile ' + num(app.sel.tile), (tx) => ops.setTilePixels(tx, level().tiles, app.sel.tile, new Uint8Array(64).fill(app.sel.colour)))],
  ];
  for (const [label, key, fn] of actions) transforms.append(button(label, fn, { class: 'small', title: key ? 'Key: ' + key : '' }));

  // ---- tools --------------------------------------------------------------------------------------------------------------------------
  function drawTools() {
    clear(toolBar).append(segmented([['pencil', 'Pencil (P)'], ['erase', 'Eraser (E)'], ['fill', 'Fill (F)'], ['pick', 'Pick (I)']], v.tool, (t) => { v.tool = t; drawTools(); }),
      h('span', { class: 'muted small' }, 'Left button draws, right button picks a colour.'));
  }

  // ---- colours ---------------------------------------------------------------------------------------------------------------------
  function drawColours() {
    clear(lineBox).append(h('div', { class: 'row' }, 'Look at palette line:', lineChooser(v.line, (l) => { v.line = l; app.sel.colourLine = l; update(); }, 'tile-line')));
    clear(swatchBox);
    const colours = lineColours(v.line);
    swatchBox.style.gridTemplateColumns = 'repeat(8, 1fr)';
    for (let i = 0; i < 16; i++) {
      const [r, g, b] = colours[i];
      swatchBox.append(h('button', {
        type: 'button', class: 'swatch' + (i === 0 ? ' clear' : ''), 'aria-pressed': String(app.sel.colour === i),
        title: 'Colour ' + i.toString(16).toUpperCase() + (i === 0 ? ' (see-through)' : ''), style: { background: i === 0 ? '#2a313b' : `rgb(${r},${g},${b})` },
        onclick: () => { app.sel.colour = i; update(); },
      }));
    }
  }

  // ---- pictures: import and export -----------------------------------------------------------------------------------------------------
  function drawImport() {
    const input = h('input', { type: 'file', accept: 'image/*', id: 'tile-import-file' });
    input.addEventListener('change', async () => {
      if (!input.files[0]) return;
      try { v.importPic = await decodeImage(input.files[0]); } catch (err) { toast('That file is not a picture the browser can open.', 'warn'); return; }
      drawImport();
    });
    clear(importBox).append(
      h('p', { class: 'muted small' }, 'Draw tiles in any paint program and bring them in: every pixel becomes the nearest colour of the palette line you are looking at (see-through pixels become colour 0).'),
      h('div', { class: 'row' }, input));
    if (v.importPic) {
      const { cols, rows, px: tiles } = pictureToTiles(v.importPic, lineColours(v.line));
      const pic = tilesToPicture(tiles, cols, lineColours(v.line));
      const c = canvas(pic.width, pic.height, 'pix checker');
      c.getContext('2d').putImageData(new ImageData(pic.data, pic.width, pic.height), 0, 0);
      c.style.width = Math.min(pic.width * 3, 300) + 'px';
      c.style.height = 'auto';
      const total = cols * rows;
      importBox.append(h('div', { class: 'small muted' }, `${v.importPic.width} x ${v.importPic.height} pixels = ${cols} x ${rows} = ${total} tile${total === 1 ? '' : 's'} (colours matched to line ${v.line}):`), c,
        h('div', { class: 'row' },
          button('Add as new tiles', () => {
            const first = count.tiles(level().tiles);
            edit('Import ' + total + ' tiles', (tx) => { for (let t = 0; t < total; t++) ops.addTile(tx, level().tiles, tiles.slice(t * 64, t * 64 + 64)); });
            if (count.tiles(level().tiles) > first) { app.sel.tile = first; emit('select'); picker.reveal(first); toast(total + ' tiles added from tile ' + num(first) + ' on.', 'good'); }
            v.importPic = null; drawImport();
          }, { id: 'tile-import-add' }),
          button('Replace from tile ' + num(app.sel.tile), () => {
            const first = app.sel.tile;
            if (first + total > count.tiles(level().tiles)) { toast('There are not enough tiles after tile ' + num(first) + ' - add them as new tiles instead, or pick an earlier tile.', 'warn'); return; }
            edit('Import ' + total + ' tiles over ' + num(first), (tx) => { for (let t = 0; t < total; t++) ops.setTilePixels(tx, level().tiles, first + t, tiles.slice(t * 64, t * 64 + 64)); });
            v.importPic = null; drawImport();
          }, { id: 'tile-import-replace' }),
          button('Cancel', () => { v.importPic = null; drawImport(); })));
    }
    importBox.append(h('div', { class: 'row' }, button('Download all tiles as a PNG', () => {
      const lv = level();
      const pic = tilesToPicture(lv.tiles.px, 16, lineColours(v.line));
      const c = canvas(pic.width, pic.height);
      c.getContext('2d').putImageData(new ImageData(pic.data, pic.width, pic.height), 0, 0);
      downloadCanvas(c, 'tiles.png');
    }, { id: 'tile-export' })));
  }

  // ---- everything that shows the selected tile ----------------------------------------------------------------------------------------
  function drawUsed() {
    const lv = level();
    clear(used);
    const hits = [];
    for (let b = 0; b < count.blocks(lv.blocks) && hits.length < 40; b++) {
      for (let s = 0; s < 4; s++) if (tileWord.number(lv.blocks.w[b * 4 + s]) === app.sel.tile) { hits.push(b); break; }
    }
    if (!hits.length) used.append(h('span', { class: 'muted small' }, 'No block uses this tile.'));
    for (const b of hits) {
      const c = canvas(16, 16, 'pix');
      c.style.width = '32px'; c.style.height = '32px'; c.style.cursor = 'pointer'; c.title = 'Block ' + num(b, 3);
      c.getContext('2d').drawImage(app.gfx.block(b), 0, 0);
      c.addEventListener('click', () => emit('goto', { tab: 'blocks', sel: { block: b } }));
      used.append(c);
    }
  }

  function update() {
    const lv = level();
    const n = Math.min(app.sel.tile, count.tiles(lv.tiles) - 1);
    app.sel.tile = n;
    title.textContent = 'Tiles (' + count.tiles(lv.tiles) + ')';
    clear(wideBox);
    const wide = wideNote(lv.tiles, 'The tile file');
    if (wide) wideBox.append(wide);
    drawTools();
    drawColours();
    drawEditor();
    drawPreview();
    drawUsed();
    drawImport();
    picker.refresh();
    clipInfo.textContent = app.clipboard.tile ? 'A tile is on the clipboard.' : 'Nothing copied yet.';
    info.textContent = 'Tile ' + num(n) + ' of ' + count.tiles(lv.tiles) + usageText(n);
    const anim = app.ws.animatedTiles(lv.tiles).find((a) => n >= a.firstTile && n < a.firstTile + a.tiles);
    animNote.hidden = !anim;
    if (anim) animNote.textContent = 'This is an animated tile (the sand): while the game runs it shows one of ' + anim.pictures.length + ' pictures from its animation file, not the art you see here. What you draw here is only the placeholder. The pictures are shown in the views as "' + (app.animFrame < 0 ? 'placeholder art' : 'picture ' + (app.animFrame + 1)) + '" (top of the page).';
  }

  return {
    show() { update(); picker.reveal(app.sel.tile); },
    update,
    key(e) {
      const k = e.key.toLowerCase();
      const tools = { p: 'pencil', e: 'erase', f: 'fill', i: 'pick' };
      if (tools[k]) { v.tool = tools[k]; drawTools(); return true; }
      if (k === 'h') { actions[0][2](); return true; }
      if (k === 'v') { actions[1][2](); return true; }
      if (k === 'r') { actions[2][2](); return true; }
      if (k === '[' || k === ']') { app.sel.tile = Math.max(0, Math.min(count.tiles(level().tiles) - 1, app.sel.tile + (k === ']' ? 1 : -1))); update(); picker.reveal(app.sel.tile); return true; }
      if (/^[0-9a-f]$/.test(k) && !e.shiftKey) { app.sel.colour = parseInt(k, 16); update(); return true; }
      const arrows = { arrowleft: 4, arrowright: 5, arrowup: 6, arrowdown: 7 };
      if (arrows[k] !== undefined) { actions[arrows[k]][2](); return true; }
      return false;
    },
  };
}
