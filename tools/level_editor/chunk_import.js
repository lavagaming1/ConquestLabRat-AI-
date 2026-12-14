// Turning a PICTURE into CHUNKS.  The picture is cut into 128 x 128 pieces (one chunk each), a chunk into 16 x 16 blocks, a block into 8 x 8 tiles - the
// same way you would do it by hand in the Tiles, Blocks and Chunks screens, only all at once:
//
//   * every pixel becomes the nearest colour of a palette line (colour 0 = see-through and is never chosen for a solid pixel).  Every tile takes the
//     palette line that fits ITS pixels best (or the one line you choose), so a picture can use all the lines of the palette;
//   * a block the level already has - the same picture, or the same picture mirrored - is used again instead of added, and so is a tile; the same goes
//     for a block or tile that appears twice in the picture itself.  A chunk that came out of the level therefore goes back in without adding anything,
//     and the parts of a re-imported chunk that did not change keep their collision;
//   * what is new is added at the END of the tile list, the block list and the chunk list.
//
// Pure functions: the page hands in the pixels and the level's numbers and gets a PLAN back; it carries the plan out in one undo step
// (ops.addTiles, ops.addBlocks, ops.addChunks / ops.replaceChunks).  The Node tests run this file too.
import { cell, tileWord } from './model.js';
import { nearestColourWithError } from './quantize.js';

export const IMPORT = {
  maxChunks: 64,                  // one picture makes at most this many chunks (8 x 8 of them = 1024 x 1024 pixels)
  maxLines: 16,                   // "the best line for every tile" tries this many palette lines (the first ones)
  alphaCutoff: 128,               // a pixel that is less opaque than this is see-through
};

const ORIENTATIONS = [[0, 0], [1, 0], [0, 1], [1, 1]];     // [flip left-right, flip up-down]; "no flip" comes first, so what fits as it is never uses a flip
const MISSING = 0xFF00FF;                                   // what a palette line that the palette does not have looks like (render.js)
const packRgb = (r, g, b) => 1 + ((r << 16) | (g << 8) | b);     // a pixel of a picture of colours: 0 = see-through, else the colour + 1

// ---- tiles: 64 colour numbers (0-15), row by row -------------------------------------------------------------------------------------
const tileKey = (px) => String.fromCharCode.apply(null, px);

/** the pixels of a tile as the game shows it with its flip bits (tile word bit 11 = left-right, bit 12 = up-down) */
export function flipTilePixels(px, fx, fy) {
  const out = new Uint8Array(64);
  for (let y = 0; y < 8; y++) for (let x = 0; x < 8; x++) out[y * 8 + x] = px[(fy ? 7 - y : y) * 8 + (fx ? 7 - x : x)];
  return out;
}

// ---- blocks: 256 pixels (16 x 16) as colours + the four priority bits ----------------------------------------------------------------------
const unitBuffer = new Uint16Array(513);
/** one string for a block's look: its 256 pixels and which of its four tiles are drawn in front of the sprites (priority) */
function visualKey(vis, prio) {
  let k = 0;
  for (let i = 0; i < 256; i++) { const v = vis[i]; unitBuffer[k++] = v >>> 16; unitBuffer[k++] = v & 0xFFFF; }
  unitBuffer[k] = prio[0] | (prio[1] << 1) | (prio[2] << 2) | (prio[3] << 3);
  return String.fromCharCode.apply(null, unitBuffer);
}

/** a block picture turned the way a chunk cell with flip bits shows it (mirroring the whole 16 x 16 picture) */
export function flipBlockPicture(vis, fx, fy) {
  const out = new Uint32Array(256);
  for (let y = 0; y < 16; y++) for (let x = 0; x < 16; x++) out[y * 16 + x] = vis[(fy ? 15 - y : y) * 16 + (fx ? 15 - x : x)];
  return out;
}

/** the priority bits of a block's four tiles [top-left, top-right, bottom-left, bottom-right] after the same flips */
export function flipBlockPriority(prio, fx, fy) {
  const out = [0, 0, 0, 0];
  for (let row = 0; row < 2; row++) for (let col = 0; col < 2; col++) out[row * 2 + col] = prio[(fy ? 1 - row : row) * 2 + (fx ? 1 - col : col)];
  return out;
}

/** how a block of the level looks: { vis: 256 colours, prio: 4 bits } - or null when a tile of it is one the game replaces while it runs */
function blockPicture(words, existing) {
  const vis = new Uint32Array(256), prio = [0, 0, 0, 0];
  const tiles = existing.tiles, rgba = existing.rgba;
  for (let slot = 0; slot < 4; slot++) {
    const word = words[slot], number = tileWord.number(word);
    if (existing.skipTile(number)) return null;
    prio[slot] = tileWord.priority(word);
    if ((number + 1) * 64 > tiles.length) continue;               // a tile the file does not have is drawn as nothing (render.js)
    const fx = tileWord.flipX(word), fy = tileWord.flipY(word), line = tileWord.line(word) * 16, ox = (slot & 1) * 8, oy = (slot >> 1) * 8;
    for (let y = 0; y < 8; y++) {
      for (let x = 0; x < 8; x++) {
        const p = tiles[number * 64 + (fy ? 7 - y : y) * 8 + (fx ? 7 - x : x)];
        if (!p) continue;
        const c = (line + p) * 4;
        vis[(oy + y) * 16 + ox + x] = c + 3 < rgba.length ? packRgb(rgba[c], rgba[c + 1], rgba[c + 2]) : 1 + MISSING;
      }
    }
  }
  return { vis, prio };
}

/** What the level already has, as lookup tables.  Made once per state of the level (the page remembers it); planChunkImport uses it as `registry`.
 *    existing = { tiles: Uint8Array (64 per tile), blocks: Float64Array (4 tile words per block), rgba: Uint8Array (4 per palette colour),
 *                 skipTile(n): true for a tile the game changes while it runs (the sand) - those are never used again }
 *  Returns { tileKeys, blockKeys }: look of a tile / block (and each of its three mirror images) -> { tile | block, fx, fy }. */
export function buildRegistry(existing) {
  const tileKeys = new Map(), blockKeys = new Map();
  const tileCount = Math.floor(existing.tiles.length / 64), blockCount = Math.floor(existing.blocks.length / 4);
  const pictures = [];
  for (let b = 0; b < blockCount; b++) pictures.push(blockPicture(existing.blocks.subarray(b * 4, b * 4 + 4), existing));
  for (const [fx, fy] of ORIENTATIONS) {                          // the unflipped look of every tile and block is entered before any flipped look
    for (let n = 0; n < tileCount; n++) {
      if (existing.skipTile(n)) continue;
      const px = existing.tiles.subarray(n * 64, n * 64 + 64);
      const key = tileKey(fx || fy ? flipTilePixels(px, fx, fy) : px);
      if (!tileKeys.has(key)) tileKeys.set(key, { tile: n, fx, fy });
    }
    for (let b = 0; b < blockCount; b++) {
      const pic = pictures[b];
      if (!pic) continue;
      const key = fx || fy ? visualKey(flipBlockPicture(pic.vis, fx, fy), flipBlockPriority(pic.prio, fx, fy)) : visualKey(pic.vis, pic.prio);
      if (!blockKeys.has(key)) blockKeys.set(key, { block: b, fx, fy });
    }
  }
  return { tileKeys, blockKeys };
}

// ---- the picture, one 8 x 8 tile at a time -----------------------------------------------------------------------------------------------------
/** one 8 x 8 piece of the picture: for every palette line in `candidates` the nearest colours and how far off they are; the line that is nearest wins
 *  (the lower line when two are equally near).  Lines that give exactly the same colours as the winner are kept as `alts`, so a tile the level
 *  already has can be used with whichever of them fits it. */
function quantizeArea(picture, tx, ty, candidates, cutoff) {
  const pw = picture.width, ph = picture.height, data = picture.data;
  const rgb = new Int32Array(64 * 3), solid = new Uint8Array(64);
  let any = false;
  for (let y = 0; y < 8; y++) {
    for (let x = 0; x < 8; x++) {
      const sx = tx * 8 + x, sy = ty * 8 + y;
      if (sx >= pw || sy >= ph) continue;                        // (the padding of a picture that is not a whole number of chunks: see-through)
      const o = (sy * pw + sx) * 4;
      if (data[o + 3] < cutoff) continue;
      const i = y * 8 + x;
      solid[i] = 1; any = true;
      rgb[i * 3] = data[o]; rgb[i * 3 + 1] = data[o + 1]; rgb[i * 3 + 2] = data[o + 2];
    }
  }
  if (!any) return { empty: true, px: new Uint8Array(64), packed: new Uint32Array(64), alts: [], inexact: 0, opaque: 0 };
  const results = candidates.map((c) => {
    const px = new Uint8Array(64), packed = new Uint32Array(64);
    let error = 0;
    for (let i = 0; i < 64; i++) {
      if (!solid[i]) continue;
      const found = nearestColourWithError(rgb[i * 3], rgb[i * 3 + 1], rgb[i * 3 + 2], c.colours);
      const index = found & 15, colour = c.colours[index];
      px[i] = index;
      error += found >> 4;
      packed[i] = packRgb(colour[0], colour[1], colour[2]);
    }
    return { line: c.line, px, packed, error };
  });
  let best = results[0];
  for (const r of results) if (r.error < best.error) best = r;
  const alts = [best];
  for (const r of results) if (r !== best && r.packed.every((v, i) => v === best.packed[i])) alts.push(r);
  let inexact = 0, opaque = 0;
  for (let i = 0; i < 64; i++) {
    if (!solid[i]) continue;
    opaque++;
    if (best.packed[i] !== packRgb(rgb[i * 3], rgb[i * 3 + 1], rgb[i * 3 + 2])) inexact++;
  }
  return { empty: false, px: best.px, packed: best.packed, alts, inexact, opaque };
}

/** How many chunks a picture of this size makes: { wide, high } (a size that is not a multiple of 128 is padded with see-through pixels) */
export const chunkGrid = (width, height) => ({ wide: Math.ceil(width / 128), high: Math.ceil(height / 128) });

/** Plans the import of a picture ({ width, height, data: RGBA }).
 *    options.candidates  the palette lines to take colours from: [{ line: number, colours: 16 x [r, g, b] }]
 *    options.tileBase / blockBase  how many tiles / blocks the level has now (the new ones are numbered from there)
 *    options.registry    buildRegistry(...) of the level - or leave it out to add everything as new
 *    options.priority    true: the tiles that have something in them are drawn in front of Sonic and the objects (tile word bit 15)
 *    options.solid       the four solid bits every new cell gets (SOLID in model.js; default 15 = all, like the Chunks screen's brush)
 *  Returns { problem } (a sentence) or
 *    { wide, high, width, height, newTiles: [64 pixels], newBlocks: [4 tile words], chunks: [64 cell words], preview: { width, height, data: RGBA }, stats }. */
export function planChunkImport(picture, options) {
  const { candidates, tileBase, blockBase, registry = null, priority = false, solid = 15, alphaCutoff = IMPORT.alphaCutoff } = options;
  if (!candidates || !candidates.length) return { problem: 'There is no palette line to take the colours from.' };
  if (!(picture.width >= 1 && picture.height >= 1)) return { problem: 'The picture is empty.' };
  const { wide, high } = chunkGrid(picture.width, picture.height);
  if (wide * high > IMPORT.maxChunks) {
    return { problem: `This picture would make ${wide} x ${high} = ${wide * high} chunks - ${IMPORT.maxChunks} is the most at once (cut it into smaller pictures).` };
  }
  const W = wide * 128, H = high * 128, across = W / 8;
  // 1. every 8 x 8 piece of the picture: its colours, its palette line
  const areas = new Array(across * (H / 8));
  const look = new Uint32Array(W * H);                              // the picture as it will look (0 = see-through)
  let inexact = 0, opaque = 0;
  for (let ty = 0; ty < H / 8; ty++) {
    for (let tx = 0; tx < across; tx++) {
      const a = quantizeArea(picture, tx, ty, candidates, alphaCutoff);
      areas[ty * across + tx] = a;
      inexact += a.inexact; opaque += a.opaque;
      for (let y = 0; y < 8; y++) for (let x = 0; x < 8; x++) look[(ty * 8 + y) * W + tx * 8 + x] = a.packed[y * 8 + x];
    }
  }
  // 2. chunk by chunk, block by block: the block the level has, or a new one (and its tiles, the ones the level has or new ones)
  const newTiles = [], newBlocks = [], chunks = [];
  const newTileKeys = new Map(), newBlockKeys = new Map();
  const oldTiles = registry ? registry.tileKeys : new Map(), oldBlocks = registry ? registry.blockKeys : new Map();
  const findTile = (key) => oldTiles.get(key) || newTileKeys.get(key);
  const makeTile = (px) => {
    const number = tileBase + newTiles.length;
    newTiles.push(px.slice());
    for (const [fx, fy] of ORIENTATIONS) {
      const key = tileKey(fx || fy ? flipTilePixels(px, fx, fy) : px);
      if (!newTileKeys.has(key)) newTileKeys.set(key, { tile: number, fx, fy });
    }
    return number;
  };
  const tileWordOf = (area, inFront) => {
    if (area.empty) {                                                // nothing in it: the tile the level has with nothing in it (line 0, no flips)
      const hit = findTile(tileKey(area.px));
      return hit ? tileWord.make(hit.tile, 0, hit.fx, hit.fy, 0) : tileWord.make(makeTile(area.px), 0, 0, 0, 0);
    }
    const prio = inFront ? 1 : 0;
    for (const alt of area.alts) {
      const hit = findTile(tileKey(alt.px));
      if (hit) return tileWord.make(hit.tile, alt.line, hit.fx, hit.fy, prio);
    }
    return tileWord.make(makeTile(area.alts[0].px), area.alts[0].line, 0, 0, prio);
  };
  let reusedCells = 0;
  for (let cy = 0; cy < high; cy++) {
    for (let cx = 0; cx < wide; cx++) {
      const cells = new Uint32Array(64);
      for (let by = 0; by < 8; by++) {
        for (let bx = 0; bx < 8; bx++) {
          const x0 = cx * 128 + bx * 16, y0 = cy * 128 + by * 16;
          const vis = new Uint32Array(256);
          for (let y = 0; y < 16; y++) for (let x = 0; x < 16; x++) vis[y * 16 + x] = look[(y0 + y) * W + x0 + x];
          const slots = [0, 1, 2, 3].map((s) => areas[((y0 >> 3) + (s >> 1)) * across + (x0 >> 3) + (s & 1)]);
          const prio = slots.map((a) => (priority && !a.empty ? 1 : 0));
          const key = visualKey(vis, prio);
          let hit = oldBlocks.get(key) || newBlockKeys.get(key);
          if (!hit) {
            const number = blockBase + newBlocks.length;
            newBlocks.push(slots.map((a, s) => tileWordOf(a, prio[s])));
            for (const [fx, fy] of ORIENTATIONS) {
              const k = fx || fy ? visualKey(flipBlockPicture(vis, fx, fy), flipBlockPriority(prio, fx, fy)) : key;
              if (!newBlockKeys.has(k)) newBlockKeys.set(k, { block: number, fx, fy });
            }
            hit = { block: number, fx: 0, fy: 0 };
          }
          if (hit.block < blockBase) reusedCells++;
          cells[by * 8 + bx] = cell.make(hit.block, hit.fx, hit.fy, solid);
        }
      }
      chunks.push(cells);
    }
  }
  // 3. the picture as it will look
  const data = new Uint8ClampedArray(W * H * 4);
  for (let i = 0; i < look.length; i++) {
    const v = look[i];
    if (!v) continue;
    data[i * 4] = ((v - 1) >> 16) & 255; data[i * 4 + 1] = ((v - 1) >> 8) & 255; data[i * 4 + 2] = (v - 1) & 255; data[i * 4 + 3] = 255;
  }
  return {
    wide, high, width: W, height: H, newTiles, newBlocks, chunks,
    preview: { width: W, height: H, data },
    stats: { opaque, inexact, cells: chunks.length * 64, reusedCells, newTiles: newTiles.length, newBlocks: newBlocks.length },
  };
}
