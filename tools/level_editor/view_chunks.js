// The CHUNKS editor: a chunk is 8 x 8 blocks (128 x 128 pixels).  Every cell is a block with optional flips and four "solid" bits that
// say how Sonic collides with it on path 1 and path 2.  The Select tool chooses several cells at once and sets their solidity, the collision
// shapes of their blocks, or the block itself in one go.
import { button, canvas, checkbox, clear, decodeImage, downloadCanvas, h, pixelContext, segmented, select } from './dom.js';
import { app, edit, emit, level, num, paletteRes, parseNum, toast } from './state.js';
import { cell, count } from './model.js';
import { allCells, cellList, combineSelection, rectCells, selectionMode } from './cell_selection.js';
import * as ops from './ops.js';
import { createPicker } from './picker.js';
import { SOLID_LABELS, SOLID_TITLES, getUsage, lineChooser, lineColours, solidOf, usedText, wideNote } from './shared.js';
import { IMPORT, buildRegistry, planChunkImport } from './chunk_import.js';
import { collisionView } from './collview.js';
import { COLLISION_COLOURS, cellCollisionKind } from './collision.js';

const ZOOM = 5;                                          // 128 x 128 pixels shown 5 times bigger
const CELL = 16 * ZOOM;

export function mountChunks(root) {
  const v = { tool: 'paint', brush: { flipX: 0, flipY: 0, p1: 3, p2: 3 }, marks: true, grid: true, stroke: null, hover: -1,
    importPic: null, imp: { best: true, line: 0, reuse: true, priority: false },
    // the Select tool: the cells chosen in chunk selChunk of chunk file selFile (another chunk or level starts with none), the rectangle being dragged,
    // and what the boxes of the panel say
    sel: new Set(), selChunk: -1, selFile: null, band: null, selSolid: { 1: 'keep', 2: 'keep' }, selShape: { 1: '', 2: '' }, selOwn: true };
  const cv = collisionView('chunks');                          // the collision view: path, colours, drawing (collview.js)
  root.classList.add('cols3');

  // ---- left: the chunks ------------------------------------------------------------------------------------------------------------
  const listTitle = h('h2');
  const chunkPicker = createPicker({
    cellW: 56, cellH: 56, label: 'Chunks',
    count: () => count.chunks(level().chunks),
    selected: () => app.sel.chunk,
    onPick: (i) => { app.sel.chunk = i; emit('select'); },
    title: (i) => 'Chunk ' + num(i, 3) + '  (' + usedText(getUsage().chunks.get(level().chunks)[i]) + ' in the layout)',
    draw: (ctx, i, x, y, w, hh) => {
      ctx.fillStyle = `rgb(${app.gfx.backdrop.join(',')})`;
      ctx.fillRect(x, y, w, hh);
      ctx.imageSmoothingEnabled = true;
      ctx.imageSmoothingQuality = 'high';
      ctx.globalAlpha = getUsage().chunks.get(level().chunks)[i] ? 1 : 0.4;
      ctx.drawImage(app.gfx.chunk(i), x, y, w, hh);
      ctx.globalAlpha = 1;
    },
  });
  const wideBox = h('div');
  root.append(h('div', { class: 'pane' }, listTitle, chunkPicker.el, wideBox,
    h('div', { class: 'row' },
      button('New chunk', () => addChunk(null), { title: 'An empty chunk at the end of the list' }),
      button('Duplicate', () => addChunk(app.sel.chunk)),
      button('Remove unused at the end', () => trim(), { title: 'Takes chunks away from the end of the list while the layout does not use them. Chunks in the middle keep their numbers.' })),
    h('p', { class: 'muted small' }, 'Chunks the layout does not use are dimmed.')));

  // ---- centre: the chunk ------------------------------------------------------------------------------------------------------------------
  const chunkTitle = h('h2');
  const view = canvas(8 * CELL, 8 * CELL, 'pix drawable');
  const vctx = pixelContext(view);
  const toolBar = h('div', { class: 'row' });
  const showBar = h('div');
  const readout = h('div', { class: 'small muted', style: { minHeight: '18px' } });
  const actions = h('div', { class: 'row' });
  const selectionBox = h('div', { id: 'chunk-selection' });
  const importBox = h('div', { id: 'chunk-import' });
  root.append(h('div', { class: 'pane' }, chunkTitle, toolBar,
    h('div', { class: 'stage center', style: { flex: 'none', alignSelf: 'flex-start' } }, view),
    readout, showBar, actions, selectionBox, h('h3', {}, 'Pictures'), importBox));

  // ---- right: the blocks and what to place ---------------------------------------------------------------------------------------------------------
  const blockTitle = h('h2');
  const brushBox = h('div');
  const blockPicker = createPicker({
    cellW: 36, cellH: 36, label: 'Blocks',
    count: () => count.blocks(level().blocks),
    selected: () => app.sel.block,
    onPick: (i) => { app.sel.block = i; emit('select'); },
    title: (i) => 'Block ' + num(i, 3),
    draw: (ctx, i, x, y, w, hh) => {
      ctx.fillStyle = `rgb(${app.gfx.backdrop.join(',')})`;
      ctx.fillRect(x, y, w, hh);
      ctx.imageSmoothingEnabled = false;
      ctx.drawImage(app.gfx.block(i), x + 2, y + 2, 32, 32);
    },
  });
  root.append(h('div', { class: 'pane' }, blockTitle,
    h('p', { class: 'muted small' }, 'Pick a block, then click cells of the chunk. Right-click a cell to pick up what is in it.'),
    blockPicker.el, h('h3', {}, 'What gets placed'), brushBox));

  // ---- helpers -------------------------------------------------------------------------------------------------------------------------------------------
  const lv = () => level();
  const cells = () => lv().chunks.w;
  const solidBits = () => v.brush.p1 | (v.brush.p2 << 2);
  const brushWord = () => cell.make(app.sel.block, v.brush.flipX, v.brush.flipY, solidBits());

  function loadBrush(word) {
    app.sel.block = cell.block(word);
    v.brush = { flipX: cell.flipX(word), flipY: cell.flipY(word), p1: solidOf(word, 1), p2: solidOf(word, 2) };
  }

  function addChunk(from) {
    const l = lv();
    const n = edit(from === null ? 'Add a chunk' : 'Duplicate chunk ' + num(from, 3), (tx) => ops.addChunk(tx, l.chunks, from === null ? null : l.chunks.w.slice(from * 64, from * 64 + 64)));
    if (n !== undefined) { app.sel.chunk = n; emit('select'); chunkPicker.reveal(n); }
  }

  function trim() {
    const l = lv(), use = getUsage().chunks.get(l.chunks);
    let keep = count.chunks(l.chunks);
    const was = keep;
    while (keep > 1 && !use[keep - 1]) keep--;
    if (keep === was) { toast('Every chunk at the end of the list is used by the layout.', 'info'); return; }
    edit('Remove ' + (was - keep) + ' unused chunks', (tx) => ops.removeLastChunks(tx, l.chunks, was - keep));
    app.sel.chunk = Math.min(app.sel.chunk, keep - 1);
    emit('select');
    toast((was - keep) + ' unused chunk' + (was - keep === 1 ? '' : 's') + ' removed from the end of the list (Undo brings them back).', 'good');
  }

  // ---- pictures: import and export ---------------------------------------------------------------------------------------------------------------------
  let registryCache = null;
  /** what the level already has, as look-up tables (chunk_import.js).  Made again whenever anything was edited, undone or redone (app.ws.rev counts those: a pixel,
   *  a block word or a colour is changed IN PLACE, the arrays keep their identity) and when a whole file was swapped (another level, the night palette). */
  function registry() {
    const l = lv(), rgba = app.gfx.renderer.rgba, c = registryCache;
    if (c && c.ws === app.ws && c.rev === app.ws.rev && c.tiles === l.tiles.px && c.blocks === l.blocks.w && c.rgba === rgba) return c.value;
    const numbers = app.ws.animatedNumbers(l.tiles);
    const value = buildRegistry({ tiles: l.tiles.px, blocks: l.blocks.w, rgba, skipTile: (n) => numbers.has(n) });
    registryCache = { ws: app.ws, rev: app.ws.rev, tiles: l.tiles.px, blocks: l.blocks.w, rgba, value };
    return value;
  }

  /** the plan for the picture on screen with the options on screen: { problem } or what would be added (chunk_import.js) */
  function importPlan() {
    const l = lv(), lines = count.paletteLines(paletteRes()), o = v.imp;
    if (!o.best && o.line >= lines) return { problem: 'This palette has only ' + lines + ' line' + (lines === 1 ? '' : 's') + ': there is no line ' + o.line + ' to take the colours from.' };
    const wanted = o.best ? Array.from({ length: Math.min(lines, IMPORT.maxLines) }, (_, i) => i) : [o.line];
    return planChunkImport(v.importPic, {
      candidates: wanted.map((line) => ({ line, colours: lineColours(line) })),
      tileBase: count.tiles(l.tiles), blockBase: count.blocks(l.blocks), registry: o.reuse ? registry() : null, priority: o.priority, solid: solidBits(),
    });
  }

  const plural = (n, word) => n + ' ' + word + (n === 1 ? '' : 's');

  /** carries the import out as ONE undo step: the new tiles, the new blocks, then the chunks (added at the end, or over the chunk that is selected) */
  function doImport(mode) {
    const l = lv(), plan = importPlan();                       // (made again now, so it fits the level as it is)
    if (plan.problem) { toast(plan.problem, 'warn'); return; }
    const total = plan.chunks.length, first = mode === 'add' ? count.chunks(l.chunks) : app.sel.chunk;
    if (mode === 'replace' && first + total > count.chunks(l.chunks)) {
      toast('There are not enough chunks after chunk ' + num(first, 3) + ' - add the picture as new chunks instead, or pick an earlier chunk.', 'warn');
      return;
    }
    const done = edit(mode === 'add' ? 'Import a picture as ' + plural(total, 'chunk') : 'Import a picture over ' + plural(total, 'chunk') + ' from ' + num(first, 3), (tx) => {
      ops.addTiles(tx, l.tiles, plan.newTiles);
      ops.addBlocks(tx, app.ws, l.blocks, plan.newBlocks);
      if (mode === 'add') ops.addChunks(tx, l.chunks, plan.chunks);
      else ops.replaceChunks(tx, l.chunks, first, plan.chunks);
      return first;
    });
    if (done === undefined) return;
    v.importPic = null;
    app.sel.chunk = first;
    emit('select');
    chunkPicker.reveal(first);
    toast((mode === 'add' ? plural(total, 'chunk') + ' added from chunk ' : plural(total, 'chunk') + ' replaced from chunk ') + num(first, 3) + ' on: ' + plural(plan.stats.newTiles, 'new tile') + ', ' + plural(plan.stats.newBlocks, 'new block') + '.', 'good');
  }

  function drawImport() {
    const input = h('input', { type: 'file', accept: 'image/*', id: 'chunk-import-file' });
    input.addEventListener('change', async () => {
      if (!input.files[0]) return;
      try { v.importPic = await decodeImage(input.files[0]); } catch (err) { toast('That file is not a picture the browser can open.', 'warn'); return; }
      drawImport();
    });
    clear(importBox).append(
      h('p', { class: 'muted small' }, 'Draw a chunk (128 x 128 pixels) in any paint program and bring it in: the picture is cut into tiles, the tiles into blocks and the blocks into a chunk, all in one step.  '
        + 'A bigger picture makes several chunks (reading order); a smaller one is padded with see-through pixels.  Every pixel takes the nearest colour of the palette, see-through pixels become colour 0.'),
      h('div', { class: 'row' }, input, button('Download chunk ' + num(app.sel.chunk, 3) + ' as a PNG', () => downloadCanvas(app.gfx.chunk(app.sel.chunk), 'chunk_' + num(app.sel.chunk, 3).replace('$', '').padStart(3, '0') + '.png'),
        { id: 'chunk-export', title: 'The picture of this chunk (see-through where nothing is drawn): change it in a paint program and bring it back with "Replace chunk"' })));
    const pic = v.importPic;
    if (!pic) return;
    const o = v.imp;
    const best = checkbox('Best palette line for every tile', o.best, (c) => { o.best = c; drawImport(); },
      'On: every 8 x 8 piece of the picture uses the line of the palette that fits it best (the first ' + IMPORT.maxLines + ' lines are tried).  Off: the whole picture uses one line.');
    const reuse = checkbox('Use tiles and blocks the level already has', o.reuse, (c) => { o.reuse = c; drawImport(); },
      'On: a tile or block that looks the same (or the same mirrored) is used again instead of added - a chunk that came out of the level goes back in without adding anything, '
      + 'and the blocks of a changed chunk that did not change keep their collision.  The sand tiles that the game animates are never used again.');
    const front = checkbox('In front of Sonic and the objects (high priority)', o.priority, (c) => { o.priority = c; drawImport(); },
      'Tiles with something in them are drawn over Sonic and the objects (like the front of a tunnel).  A block with tiles in front is a different block.');
    best.input.id = 'chunk-import-best'; reuse.input.id = 'chunk-import-reuse'; front.input.id = 'chunk-import-priority';
    importBox.append(h('div', { class: 'row' }, best, reuse, front));
    if (!o.best) importBox.append(h('div', { class: 'row' }, h('span', {}, 'Palette line'), lineChooser(o.line, (n) => { o.line = n; drawImport(); }, 'chunk-import-line')));
    const plan = importPlan();
    if (plan.problem) {
      importBox.append(h('p', { class: 'warn small', id: 'chunk-import-problem' }, plan.problem), h('div', { class: 'row' }, button('Cancel', () => { v.importPic = null; drawImport(); }, { id: 'chunk-import-cancel' })));
      return;
    }
    const total = plan.chunks.length, st = plan.stats;
    const c = canvas(plan.width, plan.height, 'pix checker');
    c.getContext('2d').putImageData(new ImageData(plan.preview.data, plan.width, plan.height), 0, 0);
    c.style.width = Math.min(plan.width * 2, 320) + 'px';
    c.style.height = 'auto';
    c.id = 'chunk-import-preview';
    const padded = plan.width !== pic.width || plan.height !== pic.height;
    importBox.append(
      h('div', { class: 'small muted', id: 'chunk-import-summary' }, `${pic.width} x ${pic.height} pixels = ${plan.wide} x ${plan.high} = ${plural(total, 'chunk')}` + (padded ? ` (padded with see-through pixels to ${plan.width} x ${plan.height})` : '') + '.  '
        + `New: ${plural(st.newTiles, 'tile')}, ${plural(st.newBlocks, 'block')}, ${plural(total, 'chunk')}.  ${st.reusedCells} of ${st.cells} cells use a block the level already has.`
        + (st.inexact ? `  ${st.inexact} of ${st.opaque} solid pixels are not exactly a colour of the palette: they take the nearest one.` : '')),
      c,
      h('p', { class: 'muted small' }, 'The new cells get the solidity of the brush on the right; the collision shapes of new blocks are still empty (Blocks screen).  Replace keeps the solidity the cells had.'),
      h('div', { class: 'row' },
        button('Add as ' + plural(total, 'new chunk'), () => doImport('add'), { id: 'chunk-import-add' }),
        button('Replace chunk ' + num(app.sel.chunk, 3) + (total > 1 ? ' to ' + num(app.sel.chunk + total - 1, 3) : ''), () => doImport('replace'), { id: 'chunk-import-replace' }),
        button('Cancel', () => { v.importPic = null; drawImport(); }, { id: 'chunk-import-cancel' })));
  }

  // ---- the Select tool: several cells at once ----------------------------------------------------------------------------------------------------------------
  const SOLID_CHOICES = [['keep', 'keep'], ['0', 'None'], ['1', 'Top'], ['2', 'Sides'], ['3', 'All']];
  const keepOr = (text) => (text === 'keep' ? null : Number(text));

  /** the cells that are selected now, with the rectangle that is being dragged joined to them */
  const effective = () => (v.band ? combineSelection(v.band.base, rectCells(v.band.from, v.band.to), v.band.mode) : v.sel);

  /** the selection belongs to one chunk of one chunk file: another chunk (or another level) starts with nothing selected */
  function syncSelection() {
    const file = lv().chunks;
    if (v.selChunk === app.sel.chunk && v.selFile === file) return;
    v.sel = new Set(); v.band = null; v.selChunk = app.sel.chunk; v.selFile = file;
  }

  /** "$03 (2 blocks), $00 (1 block)": the shape numbers the blocks have on a path (0 or 1) */
  function shapesNow(blocks, path) {
    const found = new Map();
    for (const b of blocks) { const s = lv().colind.b[b * 2 + path] || 0; found.set(s, (found.get(s) || 0) + 1); }
    return [...found].sort((a, b) => a[0] - b[0]).map(([s, k]) => num(s) + ' (' + plural(k, 'block') + ')').join(', ');
  }

  function applySolid() {
    const n = app.sel.chunk, list = cellList(v.sel), p1 = keepOr(v.selSolid[1]), p2 = keepOr(v.selSolid[2]);
    if (!list.length || (p1 === null && p2 === null)) return;
    const done = edit('Set the solidity of ' + plural(list.length, 'cell') + ' in chunk ' + num(n, 3), (tx) => { ops.setCellsSolid(tx, lv().chunks, n, list, p1, p2); return true; });
    if (!done) return;
    const word = (p) => ['none', 'top only', 'sides only', 'all around'][p];
    toast(plural(list.length, 'cell') + ': ' + [p1 === null ? '' : 'path 1 is now ' + word(p1), p2 === null ? '' : 'path 2 is now ' + word(p2)].filter(Boolean).join(', ') + '.', 'good', 2500);
  }

  function applyShapes() {
    const l = lv(), n = app.sel.chunk, list = cellList(v.sel), shapes = count.shapes(app.ws.collision);
    const read = (path) => { const text = v.selShape[path].trim(); if (text === '') return null; const s = parseNum(text); return Number.isInteger(s) && s >= 0 && s < shapes ? s : undefined; };
    const p1 = read(1), p2 = read(2);
    if (p1 === undefined || p2 === undefined) { toast('A shape number is 0 to ' + num(shapes - 1) + ' (the Collision screen can add more shapes).', 'warn'); return; }
    if (p1 === null && p2 === null) { toast('Type a shape number for path 1, path 2 or both.', 'warn'); return; }
    if (!ops.blocksOfCells(l.chunks, n, list).length) { toast('These cells hold only the empty block, which never gets a collision shape.', 'warn'); return; }
    const copies = edit('Set the collision shape of the blocks of ' + plural(list.length, 'cell') + ' in chunk ' + num(n, 3), (tx) => {
      const made = v.selOwn ? ops.ownBlocksForCells(tx, app.ws, l, n, list) : new Map();
      ops.setBlocksShapes(tx, l.colind, ops.blocksOfCells(l.chunks, n, list), p1, p2, shapes);        // (after the copies: the cells hold them now)
      return made;
    });
    if (copies === undefined) return;
    const now = ops.blocksOfCells(l.chunks, n, list);
    toast('Collision shape set for ' + plural(now.length, 'block') + ' (' + [p1 === null ? '' : 'path 1: ' + num(p1), p2 === null ? '' : 'path 2: ' + num(p2)].filter(Boolean).join(', ') + ')'
      + (copies.size ? '; ' + plural(copies.size, 'block') + ' copied for these cells, so the other cells keep their shapes.' : '.'), 'good');
  }

  function fillSelected(word, label) {
    const n = app.sel.chunk, list = cellList(v.sel);
    if (list.length) edit(label + ' ' + plural(list.length, 'cell') + ' in chunk ' + num(n, 3), (tx) => ops.setCells(tx, lv().chunks, n, list, word));
  }

  function drawSelection() {
    clear(selectionBox);
    const l = lv(), n = app.sel.chunk, list = cellList(v.sel);
    if (!list.length && v.tool !== 'select') return;
    const everyCell = button('Select all 64', () => { v.sel = allCells(); update(); }, { id: 'chunk-select-all', title: 'Ctrl+A with the Select tool' });
    const noCell = button('Select none', () => { v.sel = new Set(); update(); }, { id: 'chunk-select-none', title: 'Esc' });
    selectionBox.append(h('h3', {}, 'Selected cells'));
    if (!list.length) {
      selectionBox.append(h('p', { class: 'muted small', id: 'chunk-selection-summary' }, 'No cells selected. Drag over the cells of the chunk to select a rectangle (Shift adds another rectangle, Ctrl takes cells in or out), '
        + 'then set what they have in common in one go.'), h('div', { class: 'row' }, everyCell));
      return;
    }
    const blocks = ops.blocksOfCells(l.chunks, n, list);
    const shown = blocks.slice(0, 8).map((b) => num(b, 3)).join(', ') + (blocks.length > 8 ? ', ...' : '');
    selectionBox.append(
      h('div', { class: 'row' }, h('span', { id: 'chunk-selection-summary' }, plural(list.length, 'cell') + ' selected' + (blocks.length ? ': ' + plural(blocks.length, 'different block') + ' (' + shown + ')' : ': only the empty block') + '.'), everyCell, noCell));
    // solidity: what the cell says about how Sonic collides with the block that is in it
    const solidSelect = (path) => select(SOLID_CHOICES, v.selSolid[path], (value) => { v.selSolid[path] = value; drawSelection(); }, { id: 'chunk-sel-solid-' + path, 'aria-label': 'Solidity on path ' + path });
    selectionBox.append(h('div', { class: 'row' }, h('b', {}, 'Solidity'), h('span', {}, 'path 1'), solidSelect(1), h('span', {}, 'path 2'), solidSelect(2),
      button('Set solidity of ' + plural(list.length, 'cell'), applySolid, {
        id: 'chunk-sel-solid-apply', disabled: keepOr(v.selSolid[1]) === null && keepOr(v.selSolid[2]) === null,
        title: 'Gives every selected cell this solidity on the path(s) you picked (the same as painting the solidity cell by cell); "keep" leaves that path as it is',
      })));
    // collision shapes: what the BLOCK says (the Blocks screen has the same numbers)
    const sharing = ops.blockSharing(app.ws, l.blocks, l.chunks, n, list), shared = blocks.filter((b) => sharing.perBlock.get(b)).length;
    const shapeBox = (path) => {
      const input = h('input', { type: 'text', class: 'num', value: v.selShape[path], placeholder: 'keep', id: 'chunk-sel-shape-' + path, 'aria-label': 'Collision shape number on path ' + path });
      input.addEventListener('input', () => { v.selShape[path] = input.value; });
      return input;
    };
    const own = checkbox('Only for these cells', v.selOwn, (c) => { v.selOwn = c; drawSelection(); },
      'On: a block that other cells use too is copied for the selected cells (a new block at the end of the list, same tiles, same collision), so the other cells keep their shape. '
      + 'Off: the shape of the block changes everywhere it is used.');
    own.input.id = 'chunk-sel-own';
    selectionBox.append(h('div', { class: 'row' }, h('b', {}, 'Collision shape'), h('span', {}, 'path 1'), shapeBox(1), h('span', {}, 'path 2'), shapeBox(2), own,
      button('Set shape of ' + plural(blocks.length, 'block'), applyShapes, {
        id: 'chunk-sel-shape-apply', disabled: !blocks.length,
        title: 'Sets the shape number of the blocks in the selected cells (the number the Blocks screen shows as "Path 1 shape" / "Path 2 shape"); an empty box leaves that path as it is',
      })));
    if (blocks.length) {
      selectionBox.append(h('p', { class: 'muted small', id: 'chunk-sel-now' }, 'Shape now - path 1: ' + shapesNow(blocks, 0) + '; path 2: ' + shapesNow(blocks, 1) + '.'));
      const where = plural(sharing.otherCells, 'other cell') + ' in ' + plural(sharing.otherChunks, 'chunk');
      const alsoUsed = shared + ' of these blocks (' + where + ') ' + (shared === 1 ? 'is' : 'are') + ' used somewhere else too';
      selectionBox.append(h('p', { class: 'small' + (sharing.otherCells && !v.selOwn ? ' warn' : ' muted'), id: 'chunk-sel-note' },
        !sharing.otherCells ? 'No other cell uses these blocks.'
          : v.selOwn ? alsoUsed + ': the selected cells get their own copies, so those cells keep their shape.'
            : alsoUsed + ': the new shape applies there too.'));
    } else {
      selectionBox.append(h('p', { class: 'muted small', id: 'chunk-sel-note' }, 'The empty block (' + num(0, 3) + ') never gets a collision shape. Solidity can still be set.'));
    }
    selectionBox.append(h('div', { class: 'row' },
      button('Fill the selected cells with the block', () => fillSelected(brushWord(), 'Fill'), { id: 'chunk-sel-fill', title: 'Puts the block, flips and solidity of the brush (on the right) into the selected cells' }),
      button('Clear the selected cells', () => fillSelected(0, 'Clear'), { id: 'chunk-sel-clear', title: 'Empties the selected cells (the empty block, no solidity)' })));
  }

  // ---- the big picture --------------------------------------------------------------------------------------------------------------------------------------
  /** the marks of one cell: where its solid bits say it is solid.  Same colours as the legend (white top, yellow sides, black all);
   *  a dark outline keeps the white and the yellow readable on light art. */
  function markCell(ctx, kind, x, y) {
    const C = (c) => 'rgb(' + c.slice(0, 3).join(',') + ')', B = 6;
    const bar = (rx, ry, rw, rh, colour) => { ctx.fillStyle = 'rgba(0,0,0,.85)'; ctx.fillRect(rx - 1, ry - 1, rw + 2, rh + 2); ctx.fillStyle = colour; ctx.fillRect(rx, ry, rw, rh); };
    if (kind === 'top') bar(x + 1, y + 1, CELL - 2, B, C(COLLISION_COLOURS.top));
    else if (kind === 'sides') { const c = C(COLLISION_COLOURS.sides); bar(x + 1, y + 1, B, CELL - 2, c); bar(x + CELL - 1 - B, y + 1, B, CELL - 2, c); bar(x + 1, y + CELL - 1 - B, CELL - 2, B, c); }
    else if (kind === 'all') { ctx.strokeStyle = '#fff'; ctx.lineWidth = 8; ctx.strokeRect(x + 4, y + 4, CELL - 8, CELL - 8); ctx.strokeStyle = '#000'; ctx.lineWidth = 6; ctx.strokeRect(x + 4, y + 4, CELL - 8, CELL - 8); }
    else if (kind === 'off') { ctx.strokeStyle = C(COLLISION_COLOURS.off); ctx.lineWidth = 3; ctx.setLineDash([7, 5]); ctx.strokeRect(x + 2, y + 2, CELL - 4, CELL - 4); ctx.setLineDash([]); }
  }

  function drawChunk() {
    const l = lv(), n = app.sel.chunk, path = cv.path();
    vctx.fillStyle = cv.backdrop();
    vctx.fillRect(0, 0, 8 * CELL, 8 * CELL);
    cv.chunk(vctx, n, 0, 0, 8 * CELL, 8 * CELL);
    if (path && v.marks) {
      for (let i = 0; i < 64; i++) {
        const w = cells()[n * 64 + i] || 0;
        const kind = cellCollisionKind(w, path, l.colind.b, app.ws.collision);
        if (kind && (kind !== 'off' || app.col.showOff)) markCell(vctx, kind, (i & 7) * CELL, (i >> 3) * CELL);
        else if (!kind && solidOf(w, path)) markCell(vctx, ['', 'top', 'sides', 'all'][solidOf(w, path)], (i & 7) * CELL, (i >> 3) * CELL);    // solid bits on a block that has no shape: the game ignores them
      }
    }
    if (v.grid) {
      vctx.strokeStyle = 'rgba(255,255,255,.18)'; vctx.lineWidth = 1; vctx.beginPath();
      for (let i = 1; i < 8; i++) { vctx.moveTo(i * CELL + 0.5, 0); vctx.lineTo(i * CELL + 0.5, 8 * CELL); vctx.moveTo(0, i * CELL + 0.5); vctx.lineTo(8 * CELL, i * CELL + 0.5); }
      vctx.stroke();
    }
    const picked = effective();
    view.dataset.selection = cellList(picked).join(',');                        // (for the tests, and for anyone looking at the page's code)
    if (picked.size) {
      vctx.fillStyle = 'rgba(70,150,255,.30)'; vctx.strokeStyle = '#5ab0ff'; vctx.lineWidth = 3;
      for (const i of picked) { const x = (i & 7) * CELL, y = (i >> 3) * CELL; vctx.fillRect(x, y, CELL, CELL); vctx.strokeRect(x + 2.5, y + 2.5, CELL - 5, CELL - 5); }
    }
    if (v.band) {                                                               // the rectangle being dragged
      const a = v.band.from, b = v.band.to;
      const x0 = Math.min(a & 7, b & 7) * CELL, y0 = Math.min(a >> 3, b >> 3) * CELL, x1 = (Math.max(a & 7, b & 7) + 1) * CELL, y1 = (Math.max(a >> 3, b >> 3) + 1) * CELL;
      vctx.setLineDash([8, 5]);
      vctx.strokeStyle = '#000'; vctx.lineWidth = 4; vctx.strokeRect(x0 + 2, y0 + 2, x1 - x0 - 4, y1 - y0 - 4);
      vctx.strokeStyle = '#fff'; vctx.lineWidth = 2; vctx.strokeRect(x0 + 2, y0 + 2, x1 - x0 - 4, y1 - y0 - 4);
      vctx.setLineDash([]);
    }
    if (v.hover >= 0) { vctx.strokeStyle = '#fff'; vctx.lineWidth = 2; vctx.strokeRect((v.hover & 7) * CELL + 1, (v.hover >> 3) * CELL + 1, CELL - 2, CELL - 2); }
  }

  const cellAt = (e) => {
    const r = view.getBoundingClientRect();
    const x = Math.min(7, Math.max(0, Math.floor((e.clientX - r.left) / r.width * 8))), y = Math.min(7, Math.max(0, Math.floor((e.clientY - r.top) / r.height * 8)));
    return y * 8 + x;
  };

  function applyTool(i) {
    const l = lv(), tx = v.stroke.tx, at = app.sel.chunk * 64 + i;
    const w = l.chunks.w[at];
    ops.setCell(tx, l.chunks, app.sel.chunk, i, v.tool === 'solid' ? cell.withSolidBits(w, solidBits()) : brushWord());
    app.gfx.invalidate(new Map([[l.chunks, new Set([app.sel.chunk])]]));
    drawChunk(); chunkPicker.refresh();
  }

  function describeCell(i) {
    const w = cells()[app.sel.chunk * 64 + i] || 0;
    return 'Cell ' + (i & 7) + ', ' + (i >> 3) + ':  block ' + num(cell.block(w), 3) + (cell.flipX(w) ? ', flipped left-right' : '') + (cell.flipY(w) ? ', flipped up-down' : '')
      + '   |   path 1: ' + SOLID_LABELS[solidOf(w, 1)].toLowerCase() + '   |   path 2: ' + SOLID_LABELS[solidOf(w, 2)].toLowerCase();
  }

  view.addEventListener('contextmenu', (e) => e.preventDefault());
  view.addEventListener('pointerdown', (e) => {
    const i = cellAt(e);
    view.setPointerCapture(e.pointerId);
    if (e.button === 2 || v.tool === 'pick') { loadBrush(cells()[app.sel.chunk * 64 + i] || 0); update(); blockPicker.reveal(app.sel.block); return; }
    if (e.button !== 0) return;
    if (v.tool === 'select') {                                                   // a rectangle from this cell; Shift adds it to the selection, Ctrl takes cells in or out
      syncSelection();
      v.band = { from: i, to: i, base: new Set(v.sel), mode: selectionMode(e) };
      drawChunk();
      return;
    }
    v.stroke = { tx: app.history.begin((v.tool === 'solid' ? 'Set solidity in chunk ' : 'Place blocks in chunk ') + num(app.sel.chunk, 3)), last: i };
    applyTool(i);
  });
  view.addEventListener('pointermove', (e) => {
    const i = cellAt(e);
    if (i !== v.hover) { v.hover = i; readout.textContent = describeCell(i); if (!v.stroke && !v.band) drawChunk(); }
    if (v.stroke && i !== v.stroke.last) { v.stroke.last = i; applyTool(i); }
    if (v.band && i !== v.band.to) { v.band.to = i; drawChunk(); }
  });
  const endStroke = (e) => {
    if (v.band) {                                                                // the rectangle is final: the selection is what it makes of the old one (a cancelled drag changes nothing)
      if (!e || e.type !== 'pointercancel') v.sel = effective();
      v.band = null;
      update();
      return;
    }
    if (!v.stroke) return;
    const { tx } = v.stroke;
    v.stroke = null;
    tx.commit();
    update();
  };
  view.addEventListener('pointerup', endStroke);
  view.addEventListener('pointercancel', endStroke);
  view.addEventListener('pointerleave', () => { v.hover = -1; if (!v.stroke) drawChunk(); });

  // ---- the panels ---------------------------------------------------------------------------------------------------------------------------------------------
  function drawControls() {
    clear(toolBar).append(segmented([['paint', 'Paint blocks (B)', 'Places the block and its flips and solidity'], ['solid', 'Paint solidity only (S)', 'Changes only the path 1 / path 2 solidity of the cells you click; the blocks stay'], ['pick', 'Pick (I)'], ['select', 'Select cells (M)', 'Drag over cells to select several (Shift adds, Ctrl takes cells in or out), then set their solidity or collision shape in one go']], v.tool, (t) => { v.tool = t; update(); }),
      h('span', { class: 'muted small' }, v.tool === 'select' ? 'Left button drags a selection rectangle, right button picks up the cell.' : 'Left button paints (drag to paint many), right button picks up the cell.'));
    clear(showBar).append(cv.bar(update),
      h('div', { class: 'row' },
        checkbox('Mark the solid bits of every cell', v.marks, (c) => { v.marks = c; update(); }, 'Bars on the edge of each cell: white = top only, yellow = sides and bottom only, black frame = solid all around'),
        checkbox('Grid', v.grid, (c) => { v.grid = c; update(); }),
        (v.tool === 'solid' || (v.tool === 'select' && v.sel.size)) && !cv.path() ? h('span', { class: 'warn small' }, 'Collision is off, so you cannot see the solidity you set: choose Path 1 or Path 2.') : null));
    clear(actions).append(
      button('Mirror left-right', () => edit('Mirror chunk ' + num(app.sel.chunk, 3), (tx) => ops.flipChunk(tx, lv().chunks, app.sel.chunk, 'x')), { title: 'The blocks swap places and flip, so the picture is mirrored' }),
      button('Mirror up-down', () => edit('Mirror chunk ' + num(app.sel.chunk, 3), (tx) => ops.flipChunk(tx, lv().chunks, app.sel.chunk, 'y'))),
      button('Fill with the block', () => edit('Fill chunk ' + num(app.sel.chunk, 3), (tx) => { for (let i = 0; i < 64; i++) ops.setCell(tx, lv().chunks, app.sel.chunk, i, brushWord()); })),
      button('Clear', () => edit('Clear chunk ' + num(app.sel.chunk, 3), (tx) => { for (let i = 0; i < 64; i++) ops.setCell(tx, lv().chunks, app.sel.chunk, i, 0); })),
      button('Copy chunk', () => { app.clipboard.chunk = lv().chunks.w.slice(app.sel.chunk * 64, app.sel.chunk * 64 + 64); toast('Chunk copied.', 'info', 1500); }),
      button('Paste chunk', () => {
        if (!app.clipboard.chunk) { toast('Copy a chunk first.', 'warn'); return; }
        const src = app.clipboard.chunk, blocks = count.blocks(lv().blocks);
        if (src.some((w) => cell.block(w) >= blocks)) { toast('That chunk uses blocks that do not exist in this level.', 'warn'); return; }
        edit('Paste chunk ' + num(app.sel.chunk, 3), (tx) => { for (let i = 0; i < 64; i++) ops.setCell(tx, lv().chunks, app.sel.chunk, i, src[i]); });
      }),
      button('Show in the layout', () => emit('goto', { tab: 'layout', sel: { chunk: app.sel.chunk } }), { title: 'Opens the level layout with this chunk marked everywhere it is used' }));
    const flagRow = h('div', { class: 'row' },
      checkbox('Flip left-right', !!v.brush.flipX, (c) => { v.brush.flipX = c ? 1 : 0; update(); }),
      checkbox('Flip up-down', !!v.brush.flipY, (c) => { v.brush.flipY = c ? 1 : 0; update(); }));
    const solidRow = (path) => h('div', { class: 'row' }, h('span', { style: { width: '52px' } }, 'Path ' + path),
      segmented(SOLID_LABELS.map((label, k) => [k, label, SOLID_TITLES[k]]), v.brush['p' + path], (k) => { v.brush['p' + path] = k; update(); }));
    clear(brushBox).append(flagRow, solidRow(1), solidRow(2),
      h('p', { class: 'muted small' }, 'Path 1 / path 2: Sonic uses path 1 normally and switches path at the loop switches. "Top" = solid only from above (a platform), "Sides" = walls and ceiling only, "All" = a normal solid block.'));
  }

  function fitView() {
    const size = Math.max(320, Math.min(8 * CELL, window.innerHeight - 430));
    view.style.width = size + 'px';
    view.style.height = size + 'px';
  }
  window.addEventListener('resize', () => { if (!root.hidden) fitView(); });

  function update() {
    const l = lv();
    fitView();
    app.sel.chunk = Math.max(0, Math.min(app.sel.chunk, count.chunks(l.chunks) - 1));
    app.sel.block = Math.max(0, Math.min(app.sel.block, count.blocks(l.blocks) - 1));
    syncSelection();
    listTitle.textContent = 'Chunks (' + count.chunks(l.chunks) + ')';
    clear(wideBox);
    const wide = wideNote(l.chunks, 'The chunk file');
    if (wide) wideBox.append(wide);
    blockTitle.textContent = 'Blocks (' + count.blocks(l.blocks) + ')';
    chunkTitle.textContent = 'Chunk ' + num(app.sel.chunk, 3) + '  -  ' + usedText(getUsage().chunks.get(l.chunks)[app.sel.chunk]) + ' in the layout' + (app.sel.chunk === 0 ? '  (chunk 0 is normally the empty chunk)' : '');
    drawControls();
    drawChunk();
    drawSelection();
    drawImport();
    if (v.hover >= 0) readout.textContent = describeCell(v.hover);
    else readout.textContent = 'Move over the chunk to see what a cell holds.';
    chunkPicker.refresh();
    blockPicker.refresh();
  }

  return {
    show() { update(); chunkPicker.reveal(app.sel.chunk); blockPicker.reveal(app.sel.block); },
    update,
    key(e) {
      const k = e.key.toLowerCase();
      if (k === 'b') { v.tool = 'paint'; update(); return true; }
      if (k === 's') { v.tool = 'solid'; update(); return true; }
      if (k === 'i') { v.tool = 'pick'; update(); return true; }
      if (k === 'm') { v.tool = 'select'; update(); return true; }
      if (k === 'escape' && (v.sel.size || v.band)) { v.sel = new Set(); v.band = null; update(); return true; }
      if (k === 'c') { cv.cycle(update); return true; }
      if (k === 'h') { v.brush.flipX ^= 1; update(); return true; }
      if (k === 'v') { v.brush.flipY ^= 1; update(); return true; }
      if (k === '[' || k === ']') { app.sel.block = Math.max(0, Math.min(count.blocks(lv().blocks) - 1, app.sel.block + (k === ']' ? 1 : -1))); update(); blockPicker.reveal(app.sel.block); return true; }
      if (k === ',' || k === '.') { app.sel.chunk = Math.max(0, Math.min(count.chunks(lv().chunks) - 1, app.sel.chunk + (k === '.' ? 1 : -1))); update(); chunkPicker.reveal(app.sel.chunk); return true; }
      return false;
    },
    shortcut(e) {                                                  // Ctrl+A: select all 64 cells (with the Select tool)
      if (e.key.toLowerCase() === 'a' && v.tool === 'select') { v.sel = allCells(); update(); return true; }
      return false;
    },
  };
}
