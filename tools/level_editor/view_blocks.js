// The BLOCKS editor: a block is 16 x 16 pixels = 4 tiles (top-left, top-right, bottom-left, bottom-right).  Every tile of a block has
// its own flips, palette line and priority.  The collision shapes of a block (path 1 and path 2) can be set here too.
import { button, canvas, checkbox, checkerFill, clear, h, pixelContext, segmented } from './dom.js';
import { app, edit, emit, level, num, parseNum, toast } from './state.js';
import { cell, count, tileWord } from './model.js';
import * as ops from './ops.js';
import { createPicker } from './picker.js';
import { getUsage, lineChooser, numberFieldValue, usedText, wideNote } from './shared.js';
import { collisionView, GREY } from './collview.js';
import { cellCollisionKind } from './collision.js';

const ZOOM = 20;                                        // pixels of the big picture per block pixel
const CORNERS = ['Top left', 'Top right', 'Bottom left', 'Bottom right'];

export function mountBlocks(root) {
  const v = { brush: { flipX: 0, flipY: 0, line: 0, priority: 0 }, stroke: null, hover: -1 };
  const cv = collisionView('blocks');                          // the collision view: path, colours, drawing (collview.js)
  root.classList.add('cols3');

  // ---- left: the blocks -----------------------------------------------------------------------------------------------------------
  const listTitle = h('h2');
  const blockPicker = createPicker({
    cellW: 36, cellH: 36, label: 'Blocks',
    count: () => count.blocks(level().blocks),
    selected: () => app.sel.block,
    onPick: (i) => { app.sel.block = i; emit('select'); },
    title: (i) => 'Block ' + num(i, 3) + '  (' + usedText(getUsage().blocks.get(level().blocks)[i]) + ' in chunks)',
    draw: (ctx, i, x, y, w, hh) => {
      ctx.fillStyle = cv.backdrop();
      ctx.fillRect(x, y, w, hh);
      ctx.imageSmoothingEnabled = false;
      ctx.globalAlpha = getUsage().blocks.get(level().blocks)[i] ? 1 : 0.4;
      cv.block(ctx, i, level().colind.b[i * 2 + cv.path() - 1] || 0, x + 2, y + 2, 32, 32);
      ctx.globalAlpha = 1;
    },
  });
  const wideBox = h('div');
  root.append(h('div', { class: 'pane' }, listTitle, blockPicker.el, wideBox,
    h('div', { class: 'row' },
      button('New block', () => addBlock(null), { title: 'A new empty block at the end of the list' }),
      button('Duplicate', () => addBlock(app.sel.block)),
      button('Remove unused at the end', () => trim(), { title: 'Takes blocks away from the end of the list while no chunk uses them. Blocks in the middle keep their numbers.' })),
    h('p', { class: 'muted small' }, 'Blocks that no chunk uses are dimmed.')));

  // ---- centre: the block ----------------------------------------------------------------------------------------------------------------
  const blockTitle = h('h2');
  const view = canvas(16 * ZOOM, 16 * ZOOM, 'pix drawable');
  const vctx = pixelContext(view);
  const collBarBox = h('div');
  const cornerBox = h('div', { class: 'row' });
  const tileRow = h('div', { class: 'row' });
  const slotInfo = h('div', { class: 'small muted' });
  const collBox = h('div');
  const usedBox = h('div', { class: 'row tight', id: 'block-used' });
  const noteBox = h('div');
  root.append(h('div', { class: 'pane' }, blockTitle,
    h('div', { class: 'row', style: { alignItems: 'flex-start', flexWrap: 'nowrap' } },
      h('div', { class: 'stage center', style: { flex: 'none', alignItems: 'flex-start' } }, view),
      h('div', { style: { flex: 1, minWidth: '220px' } },
        h('h3', { style: { marginTop: 0 } }, 'Selected tile of the block'), cornerBox, tileRow, slotInfo,
        h('h3', {}, 'The whole block'),
        h('div', { class: 'row' },
          button('Mirror left-right', () => flip('x'), { title: 'Turns the block into its mirror image (the four tiles swap places and flip). The collision shapes stay as they are.' }),
          button('Mirror up-down', () => flip('y')),
          button('Clear', () => clearBlock(), { title: 'All four corners become tile 0 with no flips' })),
        collBarBox)),
    noteBox,
    h('h3', {}, 'Collision of this block'), collBox,
    h('h3', {}, 'Chunks that use this block (click one to open it)'), usedBox));

  // ---- right: the tiles and what to place ------------------------------------------------------------------------------------------------
  const tileTitle = h('h2');
  const lineBox = h('div', { class: 'row' });
  const flagBox = h('div', { class: 'row' });
  const tilePicker = createPicker({
    cellW: 24, cellH: 24, label: 'Tiles',
    count: () => count.tiles(level().tiles),
    selected: () => app.sel.tile,
    onPick: (i) => { app.sel.tile = i; emit('select'); },
    title: (i) => 'Tile ' + num(i),
    draw: (ctx, i, x, y, w, hh) => {
      ctx.imageSmoothingEnabled = false;
      ctx.drawImage(app.gfx.tile(tileWord.make(i, v.brush.line, v.brush.flipX, v.brush.flipY)), x, y, w, hh);
    },
  });
  root.append(h('div', { class: 'pane' }, tileTitle,
    h('p', { class: 'muted small' }, 'Pick a tile here, then click a corner of the block. Right-click a corner to pick the tile that is in it.'),
    tilePicker.el,
    h('h3', {}, 'Settings for the tile you place'), lineBox, flagBox));

  // ---- helpers -----------------------------------------------------------------------------------------------------------------------------
  const lv = () => level();
  const slotWord = (slot = app.sel.slot) => lv().blocks.w[app.sel.block * 4 + slot] || 0;
  const brushWord = () => tileWord.make(app.sel.tile, v.brush.line, v.brush.flipX, v.brush.flipY, v.brush.priority);

  /** the settings (flips, line, priority) the controls show come from the selected corner whenever it is picked */
  function loadBrush(word) {
    v.brush = { flipX: tileWord.flipX(word), flipY: tileWord.flipY(word), line: tileWord.line(word), priority: tileWord.priority(word) };
  }

  function changeSlot(changes) {
    Object.assign(v.brush, changes);
    const w = slotWord();
    const word = tileWord.make(changes.number !== undefined ? changes.number : tileWord.number(w), v.brush.line, v.brush.flipX, v.brush.flipY, v.brush.priority);
    edit('Change a tile of block ' + num(app.sel.block, 3), (tx) => ops.setBlockSlot(tx, lv().blocks, app.sel.block, app.sel.slot, word));
    update();
  }

  function addBlock(from) {
    const l = lv();
    const words = from === null ? null : l.blocks.w.slice(from * 4, from * 4 + 4);
    const n = edit(from === null ? 'Add a block' : 'Duplicate block ' + num(from, 3), (tx) => {
      const made = ops.addBlock(tx, app.ws, l.blocks, words);
      if (from !== null) {                                    // the copy keeps the collision shapes of the original, in every level that shares these blocks
        for (const colind of app.ws.colindsOf(l.blocks)) for (const path of [0, 1]) ops.setBlockShape(tx, colind, made, path, colind.b[from * 2 + path] || 0);
      }
      return made;
    });
    if (n !== undefined) { app.sel.block = n; emit('select'); blockPicker.reveal(n); }
  }

  function trim() {
    const l = lv(), use = getUsage().blocks.get(l.blocks);
    let keep = count.blocks(l.blocks);
    const was = keep;
    while (keep > 1 && !use[keep - 1]) keep--;
    if (keep === was) { toast('Every block at the end of the list is used by a chunk.', 'info'); return; }
    edit('Remove ' + (was - keep) + ' unused blocks', (tx) => ops.removeLastBlocks(tx, l.blocks, was - keep));
    app.sel.block = Math.min(app.sel.block, keep - 1);
    emit('select');
    toast((was - keep) + ' unused block' + (was - keep === 1 ? '' : 's') + ' removed from the end of the list (Undo brings them back).', 'good');
  }

  function flip(how) {
    edit('Mirror block ' + num(app.sel.block, 3), (tx) => ops.flipBlock(tx, lv().blocks, app.sel.block, how));
  }

  function clearBlock() {
    edit('Clear block ' + num(app.sel.block, 3), (tx) => ops.setBlockWords(tx, lv().blocks, app.sel.block, [0, 0, 0, 0]));
  }

  // ---- the big picture -----------------------------------------------------------------------------------------------------------------------
  function drawBlock() {
    const l = lv(), n = app.sel.block, S = 8 * ZOOM;
    vctx.clearRect(0, 0, 16 * ZOOM, 16 * ZOOM);
    const path = cv.path(), flat = path && app.col.blocks.look === 'colours';            // flat = only the collision, no art
    if (flat) { vctx.fillStyle = cv.backdrop(); vctx.fillRect(0, 0, 16 * ZOOM, 16 * ZOOM); } else checkerFill(vctx, 0, 0, 16 * ZOOM, ZOOM);
    for (let s = 0; s < 4 && !flat; s++) {
      const word = l.blocks.w[n * 4 + s] || 0, x = (s & 1) * S, y = (s >> 1) * S;
      vctx.drawImage(app.gfx.tile(word), x, y, S, S);
      if (tileWord.priority(word)) {
        vctx.fillStyle = 'rgba(0,0,0,.65)'; vctx.fillRect(x + 4, y + 4, 22, 20);
        vctx.fillStyle = '#ffd24a'; vctx.font = 'bold 15px sans-serif'; vctx.textBaseline = 'top'; vctx.fillText('P', x + 10, y + 6);
      }
    }
    if (path) {
      vctx.globalAlpha = flat ? 1 : 0.85;
      vctx.drawImage(app.gfx.collisionBlock(l.colind.b[n * 2 + path - 1] || 0, 0, 0, 'all'), 0, 0, 16 * ZOOM, 16 * ZOOM);
      vctx.globalAlpha = 1;
    }
    vctx.strokeStyle = 'rgba(160,175,200,.5)'; vctx.lineWidth = 1; vctx.setLineDash([4, 4]);
    vctx.beginPath(); vctx.moveTo(S + 0.5, 0); vctx.lineTo(S + 0.5, 2 * S); vctx.moveTo(0, S + 0.5); vctx.lineTo(2 * S, S + 0.5); vctx.stroke();
    vctx.setLineDash([]);
    const sx = (app.sel.slot & 1) * S, sy = (app.sel.slot >> 1) * S;
    vctx.strokeStyle = '#5ea8ff'; vctx.lineWidth = 3; vctx.strokeRect(sx + 1.5, sy + 1.5, S - 3, S - 3);
    if (v.hover >= 0 && v.hover !== app.sel.slot) {
      vctx.strokeStyle = 'rgba(255,255,255,.6)'; vctx.lineWidth = 1; vctx.strokeRect((v.hover & 1) * S + 0.5, (v.hover >> 1) * S + 0.5, S - 1, S - 1);
    }
  }

  const slotAt = (e) => {
    const r = view.getBoundingClientRect();
    const x = Math.min(1, Math.max(0, Math.floor((e.clientX - r.left) / r.width * 2))), y = Math.min(1, Math.max(0, Math.floor((e.clientY - r.top) / r.height * 2)));
    return y * 2 + x;
  };

  function placeAt(slot) {
    const l = lv(), tx = v.stroke.tx;
    app.sel.slot = slot;
    ops.setBlockSlot(tx, l.blocks, app.sel.block, slot, brushWord());
    app.gfx.invalidate(new Map([[l.blocks, new Set([app.sel.block])]]));
    drawBlock(); blockPicker.refresh();
  }

  view.addEventListener('contextmenu', (e) => e.preventDefault());
  view.addEventListener('pointerdown', (e) => {
    const slot = slotAt(e);
    view.setPointerCapture(e.pointerId);
    if (e.button === 2) {                                            // pick
      app.sel.slot = slot;
      const w = slotWord(slot);
      app.sel.tile = tileWord.number(w);
      loadBrush(w);
      update();
      return;
    }
    if (e.button !== 0) return;
    v.stroke = { tx: app.history.begin('Place tiles in block ' + num(app.sel.block, 3)), last: slot };
    placeAt(slot);
  });
  view.addEventListener('pointermove', (e) => {
    const slot = slotAt(e);
    if (slot !== v.hover) { v.hover = slot; if (!v.stroke) drawBlock(); }
    if (v.stroke && slot !== v.stroke.last) { v.stroke.last = slot; placeAt(slot); }
  });
  const endStroke = () => {
    if (!v.stroke) return;
    const { tx } = v.stroke;
    v.stroke = null;
    tx.commit();
    update();
  };
  view.addEventListener('pointerup', endStroke);
  view.addEventListener('pointercancel', endStroke);
  view.addEventListener('pointerleave', () => { v.hover = -1; if (!v.stroke) drawBlock(); });

  // ---- the panels ----------------------------------------------------------------------------------------------------------------------------------
  function drawControls() {
    const l = lv(), w = slotWord();
    clear(collBarBox).append(cv.bar(update, { cells: false }));
    clear(cornerBox).append('Corner:', segmented(CORNERS.map((name, i) => [i, name]), app.sel.slot, (s) => { app.sel.slot = s; loadBrush(slotWord(s)); update(); }));
    const tileInput = h('input', { type: 'text', class: 'num', value: num(tileWord.number(w)), id: 'slot-tile', 'aria-label': 'Tile number of the selected corner' });
    const apply = () => {
      const n = numberFieldValue(tileInput, parseNum, 0, count.tiles(l.tiles) - 1);
      if (n === null) { toast('That tile does not exist: pick 0 to ' + num(count.tiles(l.tiles) - 1) + '.', 'warn'); return; }
      app.sel.tile = n;
      changeSlot({ number: n });
    };
    tileInput.addEventListener('change', apply);
    clear(tileRow).append('Tile', tileInput,
      button('Use the tile picked on the right', () => { changeSlot({ number: app.sel.tile }); }, { id: 'slot-use-tile' }),
      button('Open this tile', () => emit('goto', { tab: 'tiles', sel: { tile: tileWord.number(slotWord()) } })));
    slotInfo.textContent = CORNERS[app.sel.slot] + ' corner: tile ' + num(tileWord.number(w)) + (tileWord.flipX(w) ? ', flipped left-right' : '') + (tileWord.flipY(w) ? ', flipped up-down' : '') + ', palette line ' + tileWord.line(w) + (tileWord.priority(w) ? ', in front of the sprites (priority)' : '') + '.';
    clear(lineBox).append('Palette line', lineChooser(v.brush.line, (line) => changeSlot({ line }), 'block-line'));
    clear(flagBox).append(
      checkbox('Flip left-right', !!v.brush.flipX, (c) => changeSlot({ flipX: c ? 1 : 0 })),
      checkbox('Flip up-down', !!v.brush.flipY, (c) => changeSlot({ flipY: c ? 1 : 0 })),
      checkbox('Priority', !!v.brush.priority, (c) => changeSlot({ priority: c ? 1 : 0 }), 'A tile with priority is drawn in FRONT of Sonic and the other sprites (use it for the front of a loop, a bridge, grass in front of the player ...)'));
  }

  /** where the chunks use block `n`: per chunk how many cells, and over all chunks how the cells treat each path
   *  (kind = 'top' | 'sides' | 'all' when solid, 'off' when the block has a shape but the cell switches it off) */
  function usageOf(n) {
    const l = lv(), cw = l.chunks.w, found = new Map();
    const total = { 1: { top: 0, sides: 0, all: 0, off: 0 }, 2: { top: 0, sides: 0, all: 0, off: 0 } };
    for (let c = 0; c < count.chunks(l.chunks); c++) {
      for (let i = 0; i < 64; i++) {
        const w = cw[c * 64 + i];
        if (cell.block(w) !== n) continue;
        let f = found.get(c);
        if (!f) found.set(c, (f = { cells: 0, off: { 1: 0, 2: 0 } }));
        f.cells++;
        for (const path of [1, 2]) {
          const kind = cellCollisionKind(w, path, l.colind.b, app.ws.collision);
          if (!kind) continue;
          total[path][kind]++;
          if (kind === 'off') f.off[path]++;
        }
      }
    }
    return { found, total };
  }

  /** "solid in 5 cells (3 all around, 2 top only), switched off in 1 cell" */
  function usageLine(shape, t) {
    if (!shape) return h('div', { class: 'small muted' }, 'No shape on this path: Sonic walks through this block.');
    const solid = [['all', 'solid all around'], ['top', 'top only'], ['sides', 'sides and bottom only']].filter(([k]) => t[k]).map(([k, label]) => t[k] + ' ' + label);
    const n = t.top + t.sides + t.all;
    const plural = (k) => k + ' cell' + (k === 1 ? '' : 's');
    return h('div', { class: 'small' },
      n ? 'Solid in ' + plural(n) + ' (' + solid.join(', ') + ')' : 'Not solid in any chunk cell',
      t.off ? h('span', { class: 'warn' }, (n ? ', ' : '; ') + 'switched off in ' + plural(t.off) + ' (the stripes in the chunk view)') : '');
  }

  function drawCollision(usage) {
    const l = lv(), n = app.sel.block;
    clear(collBox);
    if (l.colind.b.length < (n + 1) * 2) { collBox.append(h('p', { class: 'note warn' }, 'This block has no collision entry yet (it is added when you give it a shape).')); }
    const row = h('div', { class: 'row', style: { alignItems: 'flex-start' } });
    for (const path of [1, 2]) {
      const shape = l.colind.b[n * 2 + path - 1] || 0;
      const c = canvas(16, 16, 'pix');
      c.style.width = '64px'; c.style.height = '64px';
      const cx = pixelContext(c);
      cx.fillStyle = `rgb(${GREY.join(',')})`;
      cx.fillRect(0, 0, 16, 16);
      cx.drawImage(app.gfx.collisionBlock(shape, 0, 0, 'all'), 0, 0);
      const input = h('input', { type: 'text', class: 'num', value: num(shape), id: 'block-shape-' + path, 'aria-label': 'Collision shape of path ' + path });
      input.addEventListener('change', () => {
        const top = count.shapes(app.ws.collision) - 1;
        const s = numberFieldValue(input, parseNum, 0, top);
        if (s === null) { toast('A shape number is 0 to ' + num(top) + ' (the collision screen can add more shapes).', 'warn'); return; }
        edit('Shape of block ' + num(n, 3) + ', path ' + path, (tx) => ops.setBlockShape(tx, lv().colind, n, path - 1, s));
        update();
      });
      row.append(h('div', { class: 'row tight', style: { alignItems: 'flex-start' } }, c, h('div', {},
        h('div', {}, 'Path ' + path + ' shape'), input,
        h('div', { class: 'small' }, button('Open in Collision', () => emit('goto', { tab: 'collision', sel: { shape, block: n } }), { class: 'small' })))));
    }
    collBox.append(row,
      h('div', { id: 'block-usage-1' }, h('b', { class: 'small' }, 'Path 1: '), usageLine(l.colind.b[n * 2] || 0, usage.total[1])),
      h('div', { id: 'block-usage-2' }, h('b', { class: 'small' }, 'Path 2: '), usageLine(l.colind.b[n * 2 + 1] || 0, usage.total[2])),
      h('p', { class: 'muted small' }, 'Sonic follows path 1 or path 2 depending on the loop he is in. Most blocks have the same shape on both. Block ' + num(0, 3) + ' (the empty block) never has collision. Whether a chunk cell is solid, and from which side, is set in the Chunks screen.'));
  }

  function drawUsed(usage) {
    const found = usage.found, n = app.sel.block;
    clear(usedBox);
    if (!found.size) usedBox.append(h('span', { class: 'muted small' }, 'No chunk uses this block.'));
    let shown = 0;
    for (const [c, f] of found) {
      if (shown++ >= 30) { usedBox.append(h('span', { class: 'muted small' }, '... and ' + (found.size - 30) + ' more chunks')); break; }
      const off = [f.off[1] ? 'off on path 1 in ' + f.off[1] : '', f.off[2] ? 'off on path 2 in ' + f.off[2] : ''].filter(Boolean);
      usedBox.append(button('Chunk ' + num(c, 3) + (f.cells > 1 ? ' (x' + f.cells + ')' : '') + (off.length ? '  \u2022 ' + off.join(', ') : ''),
        () => emit('goto', { tab: 'chunks', sel: { chunk: c, block: n } }),
        { class: 'small', title: off.length ? 'The block has a collision shape here, but this chunk switches the solid bits off (' + off.join(', ') + ' cells)' : '' }));
    }
  }

  function update() {
    const l = lv();
    app.sel.block = Math.max(0, Math.min(app.sel.block, count.blocks(l.blocks) - 1));
    app.sel.tile = Math.max(0, Math.min(app.sel.tile, count.tiles(l.tiles) - 1));
    listTitle.textContent = 'Blocks (' + count.blocks(l.blocks) + ')';
    clear(wideBox);
    const wide = wideNote(l.blocks, 'The block file');
    if (wide) wideBox.append(wide);
    blockTitle.textContent = 'Block ' + num(app.sel.block, 3);
    tileTitle.textContent = 'Tiles (' + count.tiles(l.tiles) + ')';
    clear(noteBox);
    if (app.sel.block === 0) noteBox.append(h('p', { class: 'note' }, 'Block 0 is the empty block. Chunks use it for open sky and the game never gives it collision.'));
    drawControls();
    drawBlock();
    const usage = usageOf(app.sel.block);
    drawCollision(usage);
    drawUsed(usage);
    blockPicker.refresh();
    tilePicker.refresh();
  }

  return {
    show() { update(); blockPicker.reveal(app.sel.block); tilePicker.reveal(app.sel.tile); },
    update,
    key(e) {
      const k = e.key.toLowerCase();
      if (k >= '1' && k <= '4') { app.sel.slot = +k - 1; loadBrush(slotWord()); update(); return true; }
      if (k === 'c') { cv.cycle(update); return true; }
      if (k === 'h') { changeSlot({ flipX: v.brush.flipX ^ 1 }); return true; }
      if (k === 'v') { changeSlot({ flipY: v.brush.flipY ^ 1 }); return true; }
      if (k === 'p') { changeSlot({ priority: v.brush.priority ^ 1 }); return true; }
      if (k === '[' || k === ']') { app.sel.tile = Math.max(0, Math.min(count.tiles(lv().tiles) - 1, app.sel.tile + (k === ']' ? 1 : -1))); update(); tilePicker.reveal(app.sel.tile); return true; }
      return false;
    },
  };
}
