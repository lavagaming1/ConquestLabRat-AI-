// Collision shapes.  A shape is 16 HEIGHTS (the floor / ceiling profile, one number per column), 16 WIDTHS (the same shape turned
// 90 degrees, one number per row - used by the wall sensors) and an ANGLE byte.
//
//   height  +1..+16  solid from the bottom of the block up that many pixels      -1..-16  solid from the top of the block down
//   width   +1..+16  solid from the right edge in that many pixels                -1..-16  solid from the left edge in
//   0       nothing solid in that column / row
//
// A shape you draw as a picture (16 x 16 solid pixels) is turned into both lists here.  Pure functions, no page.
import { cell } from './model.js';

/** 16 heights -> 256 solid flags (row by row) */
export function heightsBitmap(heights, base = 0) {
  const bm = new Uint8Array(256);
  for (let x = 0; x < 16; x++) {
    const h = heights[base + x];
    if (h > 0) for (let y = 16 - Math.min(h, 16); y < 16; y++) bm[y * 16 + x] = 1;
    else if (h < 0) for (let y = 0; y < Math.min(-h, 16); y++) bm[y * 16 + x] = 1;
  }
  return bm;
}

/** 16 widths -> 256 solid flags */
export function widthsBitmap(widths, base = 0) {
  const bm = new Uint8Array(256);
  for (let y = 0; y < 16; y++) {
    const w = widths[base + y];
    if (w > 0) for (let x = 16 - Math.min(w, 16); x < 16; x++) bm[y * 16 + x] = 1;
    else if (w < 0) for (let x = 0; x < Math.min(-w, 16); x++) bm[y * 16 + x] = 1;
  }
  return bm;
}

/** 256 solid flags -> 16 heights.  A column counts from the bottom when its bottom pixel is solid, else from the top when its top
 *  pixel is; solid pixels floating in the middle of a column cannot be written (the file format has no way to say it) and are dropped. */
export function bitmapHeights(bm) {
  const out = new Int8Array(16);
  for (let x = 0; x < 16; x++) {
    let n = 0;
    if (bm[15 * 16 + x]) { while (n < 16 && bm[(15 - n) * 16 + x]) n++; out[x] = n; }
    else if (bm[x]) { while (n < 16 && bm[n * 16 + x]) n++; out[x] = -n; }
  }
  return out;
}

export function bitmapWidths(bm) {
  const out = new Int8Array(16);
  for (let y = 0; y < 16; y++) {
    let n = 0;
    if (bm[y * 16 + 15]) { while (n < 16 && bm[y * 16 + 15 - n]) n++; out[y] = n; }
    else if (bm[y * 16]) { while (n < 16 && bm[y * 16 + n]) n++; out[y] = -n; }
  }
  return out;
}

/** can this picture be stored exactly (no solid pixels floating in the middle of a column / row)? */
export function representable(bm) {
  const again = heightsBitmap(bitmapHeights(bm));
  const sideways = widthsBitmap(bitmapWidths(bm));
  for (let i = 0; i < 256; i++) if (again[i] !== bm[i] || sideways[i] !== bm[i]) return false;
  return true;
}

/** do the heights and the widths of a shape describe the same picture? */
export function shapesAgree(heights, widths, shape) {
  const a = heightsBitmap(heights, shape * 16), b = widthsBitmap(widths, shape * 16);
  for (let i = 0; i < 256; i++) if (a[i] !== b[i]) return false;
  return true;
}

export const isEmptyShape = (coll, shape) => {
  for (let i = 0; i < 16; i++) if (coll.heights[shape * 16 + i] || coll.widths[shape * 16 + i]) return false;
  return true;
};

/** the picture a block shows for one shape when the block is flipped (the heights picture, since that is the floor you see) */
export function blockShapeBitmap(coll, shape, flipX, flipY) {
  const bm = heightsBitmap(coll.heights, shape * 16);
  if (!flipX && !flipY) return bm;
  const out = new Uint8Array(256);
  for (let y = 0; y < 16; y++) for (let x = 0; x < 16; x++) out[y * 16 + x] = bm[(flipY ? 15 - y : y) * 16 + (flipX ? 15 - x : x)];
  return out;
}

// ---- angles -------------------------------------------------------------------------------------------------------------------------
// 256 units = a full turn.  0 = flat ground, $40 / $C0 = a wall, $80 = a ceiling.  The numbers count the other way round than you
// might expect: ground that rises to the right is $E0 (-45 degrees), ground that falls to the right is $20.  An ODD value (like $FF)
// means "this shape has no angle of its own": the game uses the default for the direction it is probing instead.
export const angleDegrees = (angle) => ((256 - (angle & 255)) & 255) * 360 / 256;

/** the angle byte of a floor profile that rises `rise` pixels over `run` pixels to the right (always even) */
export function angleOfSlope(run, rise) {
  const turn = Math.atan2(rise, run) / (2 * Math.PI);
  return ((256 - Math.round(turn * 256)) & 255) & 0xFE;
}

/** a guess at the angle of a floor shape: the line through the tops of its columns (least squares).  null when it is not a floor. */
export function guessAngle(heights, shape) {
  const pts = [];
  for (let x = 0; x < 16; x++) {
    const h = heights[shape * 16 + x];
    if (h < 0) return null;
    if (h > 0) pts.push([x, h]);
  }
  if (pts.length < 2) return pts.length ? 0 : null;
  const n = pts.length;
  const sx = pts.reduce((s, p) => s + p[0], 0), sy = pts.reduce((s, p) => s + p[1], 0);
  const sxx = pts.reduce((s, p) => s + p[0] * p[0], 0), sxy = pts.reduce((s, p) => s + p[0] * p[1], 0);
  const slope = (n * sxy - sx * sy) / (n * sxx - sx * sx);          // pixels of rise per pixel to the right
  return angleOfSlope(1, slope);
}

// ---- editing a shape ---------------------------------------------------------------------------------------------------------------
/** the new heights list of a shape after painting at pixel (x, y) of the 16 x 16 grid: the column becomes solid from y to the bottom
 *  ('bottom') or from y to the top ('top').  Returns the new value of that column. */
export function columnHeightAt(y, mode) { return mode === 'top' ? full(-(y + 1)) : 16 - y; }
export function rowWidthAt(x, mode) { return mode === 'left' ? full(-(x + 1)) : 16 - x; }

/** A whole column / row solid is written +16 (the hack's own files never contain -16, and the game treats both the same).  */
const full = (n) => (n === -16 ? 16 : n);

/** the shape turned into its mirror image (left <-> right): heights and widths mirrored, and the angle mirrored with them */
export function mirrorShapeX(heights, widths) {
  const h = new Int8Array(16), w = new Int8Array(16);
  for (let i = 0; i < 16; i++) { h[i] = heights[15 - i]; w[i] = full(-widths[i]); }
  return { heights: h, widths: w };
}

/** the shape turned upside down: heights negated and re-ordered like the pictures */
export function mirrorShapeY(heights, widths) {
  const h = new Int8Array(16), w = new Int8Array(16);
  for (let i = 0; i < 16; i++) { h[i] = full(-heights[i]); w[i] = widths[15 - i]; }
  return { heights: h, widths: w };
}

export const mirrorAngleX = (a) => (256 - a) & 255;
export const mirrorAngleY = (a) => (128 - a + 256) & 255;

// ---- showing collision the way SonLVL does -----------------------------------------------------------------------------------------
// SonLVL draws the collision of a path as flat silhouettes: WHITE = solid from the top only, YELLOW = solid from the left, right and
// bottom (SonLVL says "LRB"), BLACK = solid from every side.  The editor uses the same three colours everywhere (layout, chunks,
// blocks).  On top of that it shows what SonLVL hides: a block that HAS a collision shape on this path but whose chunk cell has the
// solid bits switched off.  Sonic walks straight through such a cell, so it is drawn as magenta stripes ("off").
export const COLLISION_COLOURS = {
  top: [255, 255, 255, 255],
  sides: [255, 255, 0, 255],
  all: [0, 0, 0, 255],
  off: [255, 0, 200, 255],
};
export const COLLISION_NAMES = {
  top: 'solid from the top only (a platform)',
  sides: 'solid from the left, right and bottom only (a wall or ceiling)',
  all: 'solid from every side',
  off: 'has a collision shape, but the chunk cell switches it off (Sonic walks through it)',
};

/** What the game makes of one chunk cell on one path (1 or 2):  'top' | 'sides' | 'all' when the cell is solid, 'off' when the block
 *  has a shape on that path but the cell's solid bits are 0, or null when there is nothing there.
 *  The game's rules (engine/collision.py find_floor): block 0 never has collision, the cell must have the solid bit, and the
 *  block's shape number (the collision index) must not be 0.  `colind` is the index's bytes (2 per block: path 1, path 2). */
export function cellCollisionKind(word, path, colind, coll) {
  const block = cell.block(word);
  if (!block) return null;
  const shape = colind[block * 2 + path - 1] || 0;
  if (!shape || isEmptyShape(coll, shape)) return null;
  const bits = (word >> (12 + (path - 1) * 2)) & 3;
  return bits === 1 ? 'top' : bits === 2 ? 'sides' : bits === 3 ? 'all' : 'off';
}

/** The picture of one chunk's collision on one path: 128 x 128 RGBA, see-through where there is nothing.  `words` are the chunk's 64
 *  cell words.  `showOff` = also draw the "switched off" cells as stripes. */
export function collisionChunkRgba(words, path, colind, coll, showOff = true) {
  const out = new Uint8ClampedArray(128 * 128 * 4);
  for (let i = 0; i < 64; i++) {
    const word = words[i];
    const kind = cellCollisionKind(word, path, colind, coll);
    if (!kind || (kind === 'off' && !showOff)) continue;
    const shape = colind[cell.block(word) * 2 + path - 1];
    const bm = blockShapeBitmap(coll, shape, cell.flipX(word), cell.flipY(word));
    const colour = COLLISION_COLOURS[kind], bx = (i & 7) * 16, by = (i >> 3) * 16;
    for (let y = 0; y < 16; y++) {
      for (let x = 0; x < 16; x++) {
        if (!bm[y * 16 + x]) continue;
        if (kind === 'off' && ((bx + x + by + y) & 7) >= 4) continue;           // stripes: 4 pixels on, 4 off, running diagonally
        out.set(colour, ((by + y) * 128 + bx + x) * 4);
      }
    }
  }
  return out;
}

/** The same for one block (16 x 16): its shape on a path in the colour `kind` names (a block alone has no solid bits, so a block
 *  is shown as if it were solid from every side). */
export function collisionBlockRgba(shape, flipX, flipY, coll, kind = 'all') {
  const out = new Uint8ClampedArray(16 * 16 * 4);
  if (!shape) return out;
  const bm = blockShapeBitmap(coll, shape, flipX, flipY), colour = COLLISION_COLOURS[kind];
  for (let i = 0; i < 256; i++) if (bm[i]) out.set(colour, i * 4);
  return out;
}
