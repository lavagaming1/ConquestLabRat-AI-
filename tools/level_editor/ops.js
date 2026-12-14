// Every change the editor can make to the level, written as small functions that go through an undo transaction (history.js).
// No page in here either, so the Node tests can run them.
//
// There are no Mega Drive limits here (2047 tiles, 1024 blocks ...): a level can grow until MAX.items (a million) of anything, which
// is only there to catch mistakes.  What the console's files cannot hold is saved as a ".wide" file (see model.js wideReasons).
import { EditError } from './history.js';
import { BANDS, LAYERS, LAYER_NAMES, MAX, cell, cleanBands, count, flipTileX, flipTileY, layerOf, maxAxis, tileWord } from './model.js';

const tooMany = (what) => new EditError(`A level can have at most ${MAX.items} ${what}.`);

// ---- tiles ----------------------------------------------------------------------------------------------------------------------
export function setPixel(tx, tiles, number, x, y, value) {
  tx.set(tiles, 'px', number * 64 + y * 8 + x, value);
}

export function setTilePixels(tx, tiles, number, px) {
  for (let i = 0; i < 64; i++) tx.set(tiles, 'px', number * 64 + i, px[i]);
}

/** adds a tile at the end (blank, or with the given 64 pixels).  Returns its number. */
export function addTile(tx, tiles, px = null) {
  const n = count.tiles(tiles);
  if (n >= MAX.items) throw tooMany('tiles');
  const next = new Uint8Array(tiles.px.length + 64);
  next.set(tiles.px);
  if (px) next.set(px, tiles.px.length);
  tx.replace(tiles, 'px', next);
  return n;
}

/** adds many tiles at the end in ONE change (a list of 64-pixel arrays).  Returns the number of the first new tile. */
export function addTiles(tx, tiles, list) {
  const n = count.tiles(tiles);
  if (n + list.length > MAX.items) throw tooMany('tiles');
  if (!list.length) return n;
  const next = new Uint8Array(tiles.px.length + list.length * 64);
  next.set(tiles.px);
  list.forEach((px, i) => next.set(px, tiles.px.length + i * 64));
  tx.replace(tiles, 'px', next);
  return n;
}

export function removeLastTiles(tx, tiles, howMany) {
  const n = count.tiles(tiles);
  if (howMany < 1 || n - howMany < 1) throw new EditError('A level needs at least one tile.');
  tx.replace(tiles, 'px', tiles.px.slice(0, (n - howMany) * 64));
}

// ---- blocks ---------------------------------------------------------------------------------------------------------------------
export function setBlockSlot(tx, blocks, number, slot, word) {
  tx.set(blocks, 'w', number * 4 + slot, word);
}

export function setBlockWords(tx, blocks, number, words) {
  for (let s = 0; s < 4; s++) tx.set(blocks, 'w', number * 4 + s, words[s]);
}

/** makes sure a collision index has an entry for every one of `blocks` blocks */
export function growColind(tx, colind, blocks) {
  if (colind.b.length >= blocks * 2) return;
  const next = new Uint32Array(blocks * 2);
  next.set(colind.b);
  tx.replace(colind, 'b', next);
}

/** adds a block at the end; the collision index of every level that uses these blocks grows with it.  Returns its number. */
export function addBlock(tx, ws, blocks, words = null) {
  const n = count.blocks(blocks);
  if (n >= MAX.items) throw tooMany('blocks');
  const next = new Float64Array(blocks.w.length + 4);                 // (a tile word has 53 bits: a double holds it exactly)
  next.set(blocks.w);
  if (words) next.set(words, blocks.w.length);
  tx.replace(blocks, 'w', next);
  for (const colind of ws.colindsOf(blocks)) growColind(tx, colind, n + 1);
  return n;
}

/** adds many blocks at the end in ONE change (a list of 4 tile words each); the collision index of every level that uses these blocks grows with them.
 *  Returns the number of the first new block. */
export function addBlocks(tx, ws, blocks, list) {
  const n = count.blocks(blocks);
  if (n + list.length > MAX.items) throw tooMany('blocks');
  if (!list.length) return n;
  const next = new Float64Array(blocks.w.length + list.length * 4);
  next.set(blocks.w);
  list.forEach((words, i) => next.set(words, blocks.w.length + i * 4));
  tx.replace(blocks, 'w', next);
  for (const colind of ws.colindsOf(blocks)) growColind(tx, colind, n + list.length);
  return n;
}

export function removeLastBlocks(tx, blocks, howMany) {
  const n = count.blocks(blocks);
  if (howMany < 1 || n - howMany < 1) throw new EditError('A level needs at least one block.');
  tx.replace(blocks, 'w', blocks.w.slice(0, (n - howMany) * 4));
}

/** the block turned into its mirror image: the tiles swap places and every tile's flip bit toggles.  `how` = 'x' or 'y'. */
export function flipBlock(tx, blocks, number, how) {
  const b = blocks.w, o = number * 4;
  const [tl, tr, bl, br] = [b[o], b[o + 1], b[o + 2], b[o + 3]];
  const words = how === 'x' ? [flipTileX(tr), flipTileX(tl), flipTileX(br), flipTileX(bl)] : [flipTileY(bl), flipTileY(br), flipTileY(tl), flipTileY(tr)];
  setBlockWords(tx, blocks, number, words);
}

// ---- collision index (which shape a block has) ---------------------------------------------------------------------------------
export function setBlockShape(tx, colind, block, path, shape) {
  if (colind.b.length < (block + 1) * 2) growColind(tx, colind, block + 1);
  tx.set(colind, 'b', block * 2 + path, shape);
}

// ---- chunks ---------------------------------------------------------------------------------------------------------------------
export function setCell(tx, chunks, number, index, word) {
  tx.set(chunks, 'w', number * 64 + index, word);
}

export function addChunk(tx, chunks, words = null) {
  const n = count.chunks(chunks);
  if (n >= MAX.items) throw tooMany('chunks');
  const next = new Uint32Array(chunks.w.length + 64);
  next.set(chunks.w);
  if (words) next.set(words, chunks.w.length);
  tx.replace(chunks, 'w', next);
  return n;
}

/** adds many chunks at the end in ONE change (a list of 64 cell words each).  Returns the number of the first new chunk. */
export function addChunks(tx, chunks, list) {
  const n = count.chunks(chunks);
  if (n + list.length > MAX.items) throw tooMany('chunks');
  if (!list.length) return n;
  const next = new Uint32Array(chunks.w.length + list.length * 64);
  next.set(chunks.w);
  list.forEach((words, i) => next.set(words, chunks.w.length + i * 64));
  tx.replace(chunks, 'w', next);
  return n;
}

/** the cells of the chunks `first`, first + 1 ... replaced by a list of 64 cell words each.  keepSolid: every cell keeps the four solid bits (the
 *  path 1 / path 2 solidity) it had, only the block and its flips change - a re-imported chunk keeps the collision you set up. */
export function replaceChunks(tx, chunks, first, list, keepSolid = true) {
  if (first < 0 || first + list.length > count.chunks(chunks)) throw new EditError(`there are no chunks ${first} to ${first + list.length - 1}`);
  list.forEach((words, k) => {
    for (let i = 0; i < 64; i++) {
      const at = (first + k) * 64 + i;
      tx.set(chunks, 'w', at, keepSolid ? cell.withSolidBits(words[i], cell.solid(chunks.w[at])) : words[i]);
    }
  });
}

export function removeLastChunks(tx, chunks, howMany) {
  const n = count.chunks(chunks);
  if (howMany < 1 || n - howMany < 1) throw new EditError('A level needs at least one chunk.');
  tx.replace(chunks, 'w', chunks.w.slice(0, (n - howMany) * 64));
}

/** the chunk turned into its mirror image: the blocks swap places and each block's flip bit toggles */
export function flipChunk(tx, chunks, number, how) {
  const w = chunks.w, o = number * 64;
  const src = Array.from(w.subarray(o, o + 64));
  for (let y = 0; y < 8; y++) {
    for (let x = 0; x < 8; x++) {
      const from = how === 'x' ? y * 8 + 7 - x : (7 - y) * 8 + x;
      tx.set(chunks, 'w', o + y * 8 + x, (src[from] ^ (how === 'x' ? 0x400 : 0x800)) >>> 0);
    }
  }
}

// ---- several cells of a chunk at once (the Select tool of the Chunks screen) ----------------------------------------------------------------------------
/** refuses a chunk that is not there and cell numbers that are not 0 - 63 */
function checkCells(chunks, number, list) {
  if (!Number.isInteger(number) || number < 0 || number >= count.chunks(chunks)) throw new EditError(`There is no chunk ${number}.`);
  for (const i of list) if (!Number.isInteger(i) || i < 0 || i > 63) throw new EditError(`A chunk has the cells 0 to 63 (not ${i}).`);
}

/** the same cell word in every cell of the list */
export function setCells(tx, chunks, number, list, word) {
  checkCells(chunks, number, list);
  for (const i of list) setCell(tx, chunks, number, i, word);
}

/** the solid bits of the cells in the list: p1 and p2 are 0 none, 1 top, 2 sides (left, right and bottom), 3 all - or null to leave that path the way it is.
 *  The block and the flips of every cell stay. */
export function setCellsSolid(tx, chunks, number, list, p1, p2) {
  checkCells(chunks, number, list);
  for (const p of [p1, p2]) if (p !== null && !(Number.isInteger(p) && p >= 0 && p <= 3)) throw new EditError('Solidity is 0 (none), 1 (top), 2 (sides) or 3 (all).');
  for (const i of list) {
    let word = chunks.w[number * 64 + i];
    if (p1 !== null) word = cell.withSolid(word, 1, p1);
    if (p2 !== null) word = cell.withSolid(word, 2, p2);
    tx.set(chunks, 'w', number * 64 + i, word);
  }
}

/** the blocks the cells in the list hold: each once, smallest first.  The empty block 0 is left out - it is the block that never has collision. */
export function blocksOfCells(chunks, number, list) {
  const found = new Set();
  for (const i of list) {
    const block = cell.block(chunks.w[number * 64 + i]);
    if (block > 0) found.add(block);
  }
  return [...found].sort((a, b) => a - b);
}

/** Who else uses the blocks of the cells in the list (in every chunk file of every level that has these blocks - the cells in the list do not count).
 *  Returns { blocks: the blocks of the cells, perBlock: Map(block -> how many OTHER cells hold it), otherCells, otherChunks }. */
export function blockSharing(ws, blocksRes, chunksRes, number, list) {
  const blocks = blocksOfCells(chunksRes, number, list), mine = new Set(blocks), picked = new Set(list);
  const out = { blocks, perBlock: new Map(), otherCells: 0, otherChunks: 0 };
  if (!mine.size) return out;
  const seen = new Set();
  for (const lv of ws.levels) {
    if (lv.blocks !== blocksRes || seen.has(lv.chunks)) continue;
    seen.add(lv.chunks);
    const w = lv.chunks.w, chunkCount = count.chunks(lv.chunks);
    for (let c = 0; c < chunkCount; c++) {
      let here = 0;
      for (let i = 0; i < 64; i++) {
        if (lv.chunks === chunksRes && c === number && picked.has(i)) continue;
        const block = cell.block(w[c * 64 + i]);
        if (!mine.has(block)) continue;
        here++;
        out.perBlock.set(block, (out.perBlock.get(block) || 0) + 1);
      }
      if (here) { out.otherCells += here; out.otherChunks++; }
    }
  }
  return out;
}

/** Gives the cells in the list their OWN copies of the blocks that other cells hold too, so a change to the copy changes nothing anywhere else.  A block
 *  that no other cell holds is left alone (it already is their own).  A copy has the same four tiles and the same collision shapes (in every level that
 *  has these blocks); the cells keep their flips and their solid bits.  Returns a Map: block -> its copy (only the blocks that were copied). */
export function ownBlocksForCells(tx, ws, lv, number, list) {
  checkCells(lv.chunks, number, list);
  const sharing = blockSharing(ws, lv.blocks, lv.chunks, number, list);
  const wanted = sharing.blocks.filter((b) => sharing.perBlock.get(b));
  const copies = new Map();
  if (!wanted.length) return copies;
  const first = addBlocks(tx, ws, lv.blocks, wanted.map((b) => lv.blocks.w.slice(b * 4, b * 4 + 4)));
  wanted.forEach((b, k) => {
    copies.set(b, first + k);
    for (const colind of ws.colindsOf(lv.blocks)) for (const path of [0, 1]) setBlockShape(tx, colind, first + k, path, colind.b[b * 2 + path] || 0);
  });
  for (const i of list) {
    const word = lv.chunks.w[number * 64 + i], copy = copies.get(cell.block(word));
    if (copy !== undefined) tx.set(lv.chunks, 'w', number * 64 + i, cell.make(copy, cell.flipX(word), cell.flipY(word), cell.solid(word)));
  }
  return copies;
}

/** the collision shape numbers of the blocks in the list: p1 (path 1) and p2 (path 2) are shape numbers below `shapes` - or null to leave that path as it is.
 *  The empty block 0 never gets a shape. */
export function setBlocksShapes(tx, colind, blocks, p1, p2, shapes) {
  for (const s of [p1, p2]) if (s !== null && !(Number.isInteger(s) && s >= 0 && s < shapes)) throw new EditError(`A shape number is 0 to ${shapes - 1}.`);
  for (const block of blocks) {
    if (block === 0) continue;
    if (p1 !== null) setBlockShape(tx, colind, block, 0, p1);
    if (p2 !== null) setBlockShape(tx, colind, block, 1, p2);
  }
}

// ---- layout (up to four layers: foreground, background, FGF, BGB) -------------------------------------------------------------------
export function layerSize(lay, which) {
  const L = layerOf(lay, which);
  return L ? [L.w, L.h] : [0, 0];
}

export function setLayoutCell(tx, lay, which, x, y, chunk) {
  const L = layerOf(lay, which);
  if (!L || x < 0 || y < 0 || x >= L.w || y >= L.h) return;
  tx.set(lay, which, y * L.w + x, chunk);
}

function checkLayerSize(which, w, h) {
  const most = maxAxis(which);
  if (!(w >= 1 && h >= 1)) throw new EditError(`A layer is at least 1 chunk wide and 1 chunk high.`);
  if (w > most || h > most) {
    throw new EditError(`The ${LAYER_NAMES[which]} can be at most ${most} x ${most} chunks (${most * 128} pixels each way)`
      + (which === 'fg' ? ': it is the layer the physics walks on, and positions in the game are 16 bit.' : '.'));
  }
}

/** Gives a layer the size w x h.  The old picture moves by (dx, dy) cells (so "add a column on the left" is dx = 1); new cells are chunk 0. */
export function resizeLayer(tx, lay, which, w, h, dx = 0, dy = 0) {
  const L = layerOf(lay, which);
  if (!L) throw new EditError(`There is no ${LAYER_NAMES[which]} in this level yet.`);
  checkLayerSize(which, w, h);
  const next = new Uint32Array(w * h);
  for (let y = 0; y < L.h; y++) {
    for (let x = 0; x < L.w; x++) {
      const nx = x + dx, ny = y + dy;
      if (nx >= 0 && ny >= 0 && nx < w && ny < h) next[ny * w + nx] = L.grid[y * L.w + x];
    }
  }
  tx.replace(lay, which + 'W', w);
  tx.replace(lay, which + 'H', h);
  tx.replace(lay, which, next);
}

/** gives the level an FGF or a BGB layer (blank: every cell is chunk `chunk`, usually 0) */
export function addLayer(tx, lay, which, w, h, chunk = 0) {
  if (which !== 'fgf' && which !== 'bgb') throw new EditError('Only the FGF and the BGB layer can be added: every level has a foreground and a background.');
  if (lay[which]) throw new EditError(`This level already has a ${LAYER_NAMES[which]}.`);
  checkLayerSize(which, w, h);
  tx.replace(lay, which + 'W', w);
  tx.replace(lay, which + 'H', h);
  tx.replace(lay, which, new Uint32Array(w * h).fill(chunk));
}

/** takes the FGF or the BGB layer away again (the foreground and the background stay) */
export function removeLayer(tx, lay, which) {
  if (which !== 'fgf' && which !== 'bgb') throw new EditError('The foreground and the background cannot be removed.');
  tx.replace(lay, which + 'W', 0);
  tx.replace(lay, which + 'H', 0);
  tx.replace(lay, which, null);
}

/** the settings of a layer of a level the game plays ("fgf", "bgb" or "fg"): one setting changed (each change is an undo step) */
export function setLayerSetting(tx, settings, layer, key, value) {
  if (!settings[layer] || !(key in settings[layer])) throw new EditError(`the ${layer} layer has no setting called "${key}"`);
  const now = settings[layer][key];
  if (now === value || (typeof now === 'object' && JSON.stringify(now) === JSON.stringify(value))) return;      // the same value again changes nothing (and is no undo step)
  tx.replace(settings, layer, { ...settings[layer], [key]: typeof value === 'object' ? JSON.parse(JSON.stringify(value)) : value });
}

// ---- scroll bands (engine/layers.py: strips of FGF / BGB that scroll at a speed of their own) ------------------------------------------
/** the whole list of bands of a layer replaced (checked the way the game checks it; one undo step) */
export function setBands(tx, settings, layer, bands) {
  if (!settings[layer] || !Array.isArray(settings[layer].bands)) throw new EditError(`the ${layer} layer has no scroll bands`);
  const found = cleanBands(bands, 'The bands');
  if (found.problem) throw new EditError(found.problem);
  setLayerSetting(tx, settings, layer, 'bands', found.bands);
}

const bandsOf = (settings, layer) => {
  if (!settings[layer] || !Array.isArray(settings[layer].bands)) throw new EditError(`the ${layer} layer has no scroll bands`);
  return settings[layer].bands.map((b) => ({ ...b }));
};

/** a new band (`height` lines tall, moving like the layer unless it says otherwise) at place `index` (default: at the end).  Returns its place. */
export function addBand(tx, settings, layer, index = null, band = { height: 32 }) {
  const list = bandsOf(settings, layer);
  const at = index === null ? list.length : Math.max(0, Math.min(index, list.length));
  list.splice(at, 0, { ...band });
  setBands(tx, settings, layer, list);
  return at;
}

export function removeBand(tx, settings, layer, index) {
  const list = bandsOf(settings, layer);
  if (!(index >= 0 && index < list.length)) throw new EditError(`there is no band number ${index + 1}`);
  list.splice(index, 1);
  setBands(tx, settings, layer, list);
}

/** band `from` moves to place `to` (the others make room) */
export function moveBand(tx, settings, layer, from, to) {
  const list = bandsOf(settings, layer);
  if (!(from >= 0 && from < list.length && to >= 0 && to < list.length)) return;
  const [band] = list.splice(from, 1);
  list.splice(to, 0, band);
  setBands(tx, settings, layer, list);
}

/** one number of one band: `height`, `scroll_x` or `auto_x`.  null (or undefined) takes scroll_x / auto_x away, so the band moves like the layer again. */
export function setBand(tx, settings, layer, index, key, value) {
  const list = bandsOf(settings, layer);
  if (!(index >= 0 && index < list.length)) throw new EditError(`there is no band number ${index + 1}`);
  if (!BANDS.keys.includes(key)) throw new EditError(`a band has no setting called "${key}" (it has ${BANDS.keys.join(', ')})`);
  if (value === null || value === undefined) {
    if (key === 'height') throw new EditError('a band needs a height');
    delete list[index][key];
  } else {
    list[index][key] = value;
  }
  setBands(tx, settings, layer, list);
}

// ---- rings --------------------------------------------------------------------------------------------------------------------------
const clampX = (x) => Math.max(0, Math.min(MAX.ringX, Math.round(x)));
const clampY = (y) => Math.max(0, Math.min(MAX.ringY, Math.round(y)));

/** adds one ring (x, y are pixels in the level, rounded and kept between 0 and 32767).  Returns its index. */
export function addRing(tx, rings, x, y) {
  return addRings(tx, rings, [[x, y]]);
}

/** adds many rings at once (a list of [x, y]); returns the index of the first new one */
export function addRings(tx, rings, list) {
  const n = count.rings(rings);
  if (n + list.length > MAX.items) throw tooMany('rings');
  const next = new Uint16Array(rings.xy.length + list.length * 2);
  next.set(rings.xy);
  list.forEach(([x, y], i) => { next[(n + i) * 2] = clampX(x); next[(n + i) * 2 + 1] = clampY(y); });
  tx.replace(rings, 'xy', next);
  return n;
}

export function setRing(tx, rings, index, x, y) {
  tx.set(rings, 'xy', index * 2, clampX(x));
  tx.set(rings, 'xy', index * 2 + 1, clampY(y));
}

/** moves the rings in `indices` by (dx, dy) pixels */
export function moveRings(tx, rings, indices, dx, dy) {
  for (const i of indices) setRing(tx, rings, i, rings.xy[i * 2] + dx, rings.xy[i * 2 + 1] + dy);
}

/** takes the rings in `indices` away; the others keep their order.  Returns how many were removed. */
export function removeRings(tx, rings, indices) {
  const gone = new Set(indices), n = count.rings(rings);
  const keep = [];
  for (let i = 0; i < n; i++) if (!gone.has(i)) keep.push(i);
  if (keep.length === n) return 0;
  const next = new Uint16Array(keep.length * 2);
  keep.forEach((from, to) => { next[to * 2] = rings.xy[from * 2]; next[to * 2 + 1] = rings.xy[from * 2 + 1]; });
  tx.replace(rings, 'xy', next);
  return n - keep.length;
}

// ---- collision shapes ---------------------------------------------------------------------------------------------------------------
export function setShape(tx, coll, shape, heights, widths, angle) {
  for (let i = 0; i < 16; i++) {
    if (heights) tx.set(coll, 'heights', shape * 16 + i, heights[i]);
    if (widths) tx.set(coll, 'widths', shape * 16 + i, widths[i]);
  }
  if (angle !== undefined && angle !== null) tx.set(coll, 'angles', shape, angle);
}

/** adds a shape at the end of the shape list (empty, or a copy of shape `from`).  Returns its number.  The three collision files grow together. */
export function addShape(tx, coll, from = null) {
  const n = count.shapes(coll);
  if (n >= MAX.items) throw tooMany('collision shapes');
  const heights = new Int8Array((n + 1) * 16), widths = new Int8Array((n + 1) * 16), angles = new Uint8Array(n + 1);
  heights.set(coll.heights); widths.set(coll.widths); angles.set(coll.angles);
  if (from !== null) {
    heights.set(coll.heights.subarray(from * 16, from * 16 + 16), n * 16);
    widths.set(coll.widths.subarray(from * 16, from * 16 + 16), n * 16);
    angles[n] = coll.angles[from];
  }
  tx.replace(coll, 'heights', heights);
  tx.replace(coll, 'widths', widths);
  tx.replace(coll, 'angles', angles);
  return n;
}

export function removeLastShapes(tx, coll, howMany) {
  const n = count.shapes(coll);
  if (howMany < 1 || n - howMany < 1) throw new EditError('There has to be at least one collision shape.');
  tx.replace(coll, 'heights', coll.heights.slice(0, (n - howMany) * 16));
  tx.replace(coll, 'widths', coll.widths.slice(0, (n - howMany) * 16));
  tx.replace(coll, 'angles', coll.angles.slice(0, n - howMany));
}

// ---- palette (any number of lines of 16 colours, any RGB colour) -----------------------------------------------------------------------
export function setColour(tx, palette, index, [r, g, b]) {
  tx.set(palette, 'rgb', index * 3, r);
  tx.set(palette, 'rgb', index * 3 + 1, g);
  tx.set(palette, 'rgb', index * 3 + 2, b);
}

/** adds palette lines at the end: copies of line `from` (or black when `from` is null).  Returns the number of the first new line. */
export function addPaletteLines(tx, palette, howMany = 1, from = null) {
  const lines = count.paletteLines(palette);
  if (lines + howMany > MAX.paletteLines) throw new EditError(`A palette can have at most ${MAX.paletteLines} lines.`);
  const next = new Uint8Array(palette.rgb.length + howMany * 48);
  next.set(palette.rgb);
  if (from !== null) for (let k = 0; k < howMany; k++) next.set(palette.rgb.subarray(from * 48, from * 48 + 48), (lines + k) * 48);
  tx.replace(palette, 'rgb', next);
  return lines;
}

export function removeLastPaletteLines(tx, palette, howMany) {
  const lines = count.paletteLines(palette);
  if (howMany < 1 || lines - howMany < 1) throw new EditError('A palette needs at least one line.');
  tx.replace(palette, 'rgb', palette.rgb.slice(0, (lines - howMany) * 48));
}

// ---- who uses what ---------------------------------------------------------------------------------------------------------------
/** How often each tile / block / chunk / shape is used, over every level that shares the file.
 *  Returns { tiles: Map(tiles resource -> Uint32Array), blocks: Map(...), chunks: Map(...) } - counted by DIRECT use: a tile counts as
 *  used when any block of a level that uses that tile file contains it, and so on. */
export function usage(ws) {
  const out = { tiles: new Map(), blocks: new Map(), chunks: new Map() };
  const arrayFor = (map, res, n) => { let a = map.get(res); if (!a) map.set(res, (a = new Uint32Array(n))); return a; };
  const seen = new Set();
  for (const lv of ws.levels) {
    const tn = count.tiles(lv.tiles), bn = count.blocks(lv.blocks), cn = count.chunks(lv.chunks);
    const tileUse = arrayFor(out.tiles, lv.tiles, tn), blockUse = arrayFor(out.blocks, lv.blocks, bn), chunkUse = arrayFor(out.chunks, lv.chunks, cn);
    const pair = (a, b) => { const key = a.path + '|' + b.path; if (seen.has(key)) return false; seen.add(key); return true; };
    if (pair(lv.tiles, lv.blocks)) {
      const w = lv.blocks.w;
      for (let i = 0; i < w.length; i++) { const t = tileWord.number(w[i]); if (t < tn) tileUse[t]++; }
    }
    if (pair(lv.blocks, lv.chunks)) {
      const w = lv.chunks.w;
      for (let i = 0; i < w.length; i++) { const b = cell.block(w[i]); if (b < bn) blockUse[b]++; }
    }
    if (pair(lv.chunks, lv.layout)) {
      for (const name of LAYERS) {
        const g = lv.layout[name];
        if (g) for (let i = 0; i < g.length; i++) if (g[i] < cn) chunkUse[g[i]]++;
      }
    }
  }
  return out;
}
