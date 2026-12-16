// Alignment maths for the sprite importer: how well do two frames lie on top of each other when both are drawn with their ORIGIN on the
// same spot (that is how the game draws them), and where would the origin have to be to make them lie better?
// Nothing in this file touches the web page, so tests/importer_js_checks.mjs can run it in Node.
//
// A "placement" is { picture, ox, oy }: a picture and the point of it that sits on the object's position.  Frames of the page
// (store.js makeFrame) are placements already.  "Shift" always means: how far the PICTURE moves on the screen (right and down are
// positive).  The origin moves the other way: a picture that moves 2 pixels left needs its origin 2 pixels further right.
import { visibleBounds } from './pixels.js';

export const COLOUR_TOLERANCE = 16;     // two visible pixels have "the same colour" when no channel differs by more than this
export const OPAQUE = 128;              // a pixel is part of the shape from this alpha on (pictures are solid or see-through, apart from soft edges)
export const BETTER_BY = 0.01;          // a move has to raise the match by one point (of 100) before it is called an improvement
export const UNSURE_BELOW = 0.3;        // below this match, even at its best place, two frames are too different to be compared by overlap
const WORK = 6e6;                       // roughly how many pixel comparisons one search may spend (it decides how far the search looks)

// ---- the match of two frames ----------------------------------------------------------------------------------------------------
const prepared = new WeakMap();
/** which pixels are part of the shape (pictures are never changed after they are made, so this is remembered per picture) */
function prep(picture) {
  let known = prepared.get(picture);
  if (!known) {
    const mask = new Uint8Array(picture.width * picture.height);
    let count = 0;
    for (let i = 0; i < mask.length; i++) if (picture.data[i * 4 + 3] >= OPAQUE) { mask[i] = 1; count++; }
    known = { mask, count };
    prepared.set(picture, known);
  }
  return known;
}

/** two pixels (at byte index ja of the data da, and jb of db) have the same colour when no channel - red, green, blue - differs by more than COLOUR_TOLERANCE */
function sameColour(da, ja, db, jb) {
  return Math.abs(da[ja] - db[jb]) <= COLOUR_TOLERANCE && Math.abs(da[ja + 1] - db[jb + 1]) <= COLOUR_TOLERANCE && Math.abs(da[ja + 2] - db[jb + 2]) <= COLOUR_TOLERANCE;
}

/** the pixels both pictures have (`both`), of which with the same colour (`same`), and those only one of them has - with b's top-left at (bx, by) on a */
function countsAt(a, b, bx, by) {
  const A = a.picture, B = b.picture, pa = prep(A), pb = prep(B);
  const x0 = Math.max(0, bx), x1 = Math.min(A.width, bx + B.width);
  const y0 = Math.max(0, by), y1 = Math.min(A.height, by + B.height);
  let both = 0, same = 0;
  for (let y = y0; y < y1; y++) {
    let ia = y * A.width + x0, ib = (y - by) * B.width + (x0 - bx);
    for (let x = x0; x < x1; x++, ia++, ib++) {
      if (!pa.mask[ia] || !pb.mask[ib]) continue;
      both++;
      if (sameColour(A.data, ia * 4, B.data, ib * 4)) same++;
    }
  }
  return { both, same, onlyA: pa.count - both, onlyB: pb.count - both };
}

/**
 * How well `b` lies on `a` when both are drawn with their origins on the same spot (`shift` = b's picture moved that far from there).
 * score 0..1: a pixel both have in the same colour counts 1, one both have in another colour counts a half, a pixel only one of them
 * has counts 0 - divided by all pixels either has.  Two equal pictures with the same origin: 1.
 */
export function overlap(a, b, shift = [0, 0]) {
  const counts = countsAt(a, b, a.ox - b.ox + shift[0], a.oy - b.oy + shift[1]);
  const union = counts.onlyA + counts.onlyB + counts.both;
  return { ...counts, union, score: union ? (counts.same + counts.both) / (2 * union) : 0 };
}

// ---- the best place -------------------------------------------------------------------------------------------------------------
const orders = new Map();
/** every shift within `r` pixels, the ones nearest to "no move" first (so equally good places lose against the one that moves least) */
function shiftOrder(r) {
  let list = orders.get(r);
  if (!list) {
    list = [];
    for (let sy = -r; sy <= r; sy++) for (let sx = -r; sx <= r; sx++) list.push([sx, sy]);
    list.sort((p, q) => (p[0] * p[0] + p[1] * p[1]) - (q[0] * q[0] + q[1] * q[1]) || Math.abs(p[1]) - Math.abs(q[1]) || p[1] - q[1] || p[0] - q[0]);
    orders.set(r, list);
  }
  return list;
}

/** how many pixels the search looks to every side: 24 for ordinary sprites, less for big pictures (so a search never takes long) */
export function searchRadius(...pictures) {
  const area = Math.max(1, ...pictures.map((p) => p.width * p.height));
  return Math.max(4, Math.min(24, Math.floor((Math.sqrt(WORK / area) - 1) / 2)));
}

/**
 * Where should the picture of `frame` be to lie best on `refs` (one placement, or several: the best compromise for all of them)?
 *   shift    how far to move the PICTURE ([0, 0] when it is fine where it is, or when nothing is sure enough to suggest)
 *   score    the match there, 0..1          current  the match now          top  the best match found anywhere (a move may not be worth it)
 *   better   true when the move is worth it (it adds at least BETTER_BY, and the match is not hopeless)
 *   unsure   true when even the best place matches below UNSURE_BELOW: the frames look too different to be compared this way
 */
export function bestShift(frame, refs, { radius } = {}) {
  const list = Array.isArray(refs) ? refs : [refs];
  const r = radius || searchRadius(frame.picture, ...list.map((o) => o.picture));
  const scoreAt = (sx, sy) => { let sum = 0; for (const ref of list) sum += overlap(ref, frame, [sx, sy]).score; return sum / list.length; };
  const current = scoreAt(0, 0);
  let top = current, topShift = [0, 0];
  if (current < 1) {
    for (const [sx, sy] of shiftOrder(r)) {
      if (!sx && !sy) continue;
      const s = scoreAt(sx, sy);
      if (s > top + 1e-9) { top = s; topShift = [sx, sy]; }
    }
  }
  const unsure = top < UNSURE_BELOW;
  const better = !unsure && top - current >= BETTER_BY;
  return { shift: better ? topShift : [0, 0], score: better ? top : current, current, top, better, unsure, radius: r };
}

export const LINE_UP_METHODS = [
  ['overlap', 'Best overlap', 'Slides the picture to where its pixels lie best on the other frame\'s - for frames that mostly look alike (a body that stays, wings or legs that move)'],
  ['middle', 'Middle of the shape', 'The middle of the visible pixels goes on the same spot as the middle of the other frame\'s - for frames that differ a lot (a growing fireball)'],
  ['feet', 'Bottom middle of the shape', 'The lowest visible pixel goes on the same line as the other frame\'s, centred - for something that stands or lands on the floor'],
];

/**
 * The origin `frame` should have to line up with `refs` (method: 'overlap' | 'middle' | 'feet'), or null when that is not possible
 * (no reference, or a picture with nothing visible).  With several refs 'overlap' finds the best compromise; the other methods use the first.
 */
export function lineUpOrigin(frame, refs, method = 'overlap') {
  const list = (Array.isArray(refs) ? refs : [refs]).filter(Boolean);
  if (!list.length) return null;
  if (method === 'overlap') {
    const best = bestShift(frame, list);
    return [frame.ox - best.shift[0], frame.oy - best.shift[1]];
  }
  const ref = list[0];
  const mine = visibleBounds(frame.picture), theirs = visibleBounds(ref.picture);
  if (!mine || !theirs) return null;
  const x = mine.x + mine.w / 2 + ref.ox - (theirs.x + theirs.w / 2);
  const y = method === 'feet' ? mine.y + mine.h + ref.oy - (theirs.y + theirs.h) : mine.y + mine.h / 2 + ref.oy - (theirs.y + theirs.h / 2);
  return [Math.round(x), Math.round(y)];
}

/**
 * Line a list of frames up (their ox / oy are changed).  mode 'chain': every frame with the one before it, which is already lined up;
 * 'first': every frame with the first one.  A frame that appears twice is only handled once.  Returns the number of origins that changed.
 */
export function lineUpFrames(frames, method = 'overlap', mode = 'chain') {
  const list = [...new Set(frames)];
  let moved = 0;
  for (let i = 1; i < list.length; i++) {
    const to = lineUpOrigin(list[i], [mode === 'first' ? list[0] : list[i - 1]], method);
    if (to && (to[0] !== list[i].ox || to[1] !== list[i].oy)) { list[i].ox = to[0]; list[i].oy = to[1]; moved++; }
  }
  return moved;
}

// ---- showing it -------------------------------------------------------------------------------------------------------------------
export const DIFF_COLOURS = { same: [128, 138, 158], differ: [242, 184, 75], onlyA: [76, 195, 138], onlyB: [255, 112, 112] };   // (the grey shows on the dark and on the light page)

/**
 * A picture of where `a` (the frame being aligned) and `b` (the one it is compared with) agree, both drawn with their origins on the same spot:
 * grey = both have a pixel there, in the same colour; yellow = both have one, in different colours; green = only `a` has one; red = only `b`.
 * Returns { x, y, width, height, data } - (x, y) is where the picture's top-left lies in a's own picture coordinates.
 */
export function diffMap(a, b, shift = [0, 0]) {
  const A = a.picture, B = b.picture, pa = prep(A), pb = prep(B);
  const bx = a.ox - b.ox + shift[0], by = a.oy - b.oy + shift[1];
  const x0 = Math.min(0, bx), y0 = Math.min(0, by);
  const width = Math.max(A.width, bx + B.width) - x0, height = Math.max(A.height, by + B.height) - y0;
  const data = new Uint8ClampedArray(width * height * 4);
  for (let y = 0; y < height; y++) {
    for (let x = 0; x < width; x++) {
      const ax = x + x0, ay = y + y0, qx = ax - bx, qy = ay - by;
      const inA = ax >= 0 && ay >= 0 && ax < A.width && ay < A.height && pa.mask[ay * A.width + ax] === 1;
      const inB = qx >= 0 && qy >= 0 && qx < B.width && qy < B.height && pb.mask[qy * B.width + qx] === 1;
      if (!inA && !inB) continue;
      let colour;
      if (inA && inB) {
        colour = sameColour(A.data, (ay * A.width + ax) * 4, B.data, (qy * B.width + qx) * 4) ? DIFF_COLOURS.same : DIFF_COLOURS.differ;
      } else colour = inA ? DIFF_COLOURS.onlyA : DIFF_COLOURS.onlyB;
      const i = (y * width + x) * 4;
      data[i] = colour[0]; data[i + 1] = colour[1]; data[i + 2] = colour[2]; data[i + 3] = 255;
    }
  }
  return { x: x0, y: y0, width, height, data };
}

/** how far the visible pixels of a frame reach from its origin: { left, right, up, down }, or null for an empty picture */
export function shapeEdges(frame) {
  const b = visibleBounds(frame.picture);
  return b ? { left: frame.ox - b.x, right: b.x + b.w - frame.ox, up: frame.oy - b.y, down: b.y + b.h - frame.oy } : null;
}

/** a move of the picture in words: [-2, 1] -> "2 pixels left and 1 pixel down" */
export function moveWords([sx, sy]) {
  const part = (n, negative, positive) => (n ? Math.abs(n) + (Math.abs(n) === 1 ? ' pixel ' : ' pixels ') + (n < 0 ? negative : positive) : '');
  const parts = [part(sx, 'left', 'right'), part(sy, 'up', 'down')].filter(Boolean);
  return parts.length ? parts.join(' and ') : 'not at all';
}

/** a match as a whole percentage ("93 %") */
export const percent = (score) => Math.round(score * 100) + ' %';
