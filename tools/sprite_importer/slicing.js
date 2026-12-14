// Cutting a picture into pieces: by a grid, or by finding the separate sprites on it.
// Like pixels.js this works on plain {width, height, data} pictures and never touches the page.

export const MAX_PIECES = 5000;

/**
 * Grid cutting.  g = { cellW, cellH, offsetX, offsetY, gapX, gapY, cols, rows }  (cols / rows 0 = as many as fit).
 * Returns rectangles {x, y, w, h}, row by row.
 */
export function gridRects(imageW, imageH, g) {
  const cellW = Math.max(1, g.cellW | 0), cellH = Math.max(1, g.cellH | 0);
  const stepX = cellW + Math.max(0, g.gapX | 0), stepY = cellH + Math.max(0, g.gapY | 0);
  const offX = Math.max(0, g.offsetX | 0), offY = Math.max(0, g.offsetY | 0);
  const fitX = Math.max(0, Math.floor((imageW - offX + Math.max(0, g.gapX | 0)) / stepX));
  const fitY = Math.max(0, Math.floor((imageH - offY + Math.max(0, g.gapY | 0)) / stepY));
  const cols = g.cols > 0 ? Math.min(g.cols | 0, fitX) : fitX;
  const rows = g.rows > 0 ? Math.min(g.rows | 0, fitY) : fitY;
  const rects = [];
  for (let r = 0; r < rows; r++) {
    for (let c = 0; c < cols; c++) {
      if (rects.length >= MAX_PIECES) return rects;
      rects.push({ x: offX + c * stepX, y: offY + r * stepY, w: cellW, h: cellH });
    }
  }
  return rects;
}

/** true when every pixel of the rectangle is see-through */
export function isEmptyRect(p, r) {
  for (let y = r.y; y < r.y + r.h; y++) {
    for (let x = r.x; x < r.x + r.w; x++) if (p.data[(y * p.width + x) * 4 + 3] > 0) return false;
  }
  return true;
}

/** Marks every pixel within `radius` (a square) of a marked pixel.  Two passes of running sums: fast even for big pictures. */
function grow(mask, w, h, radius) {
  const pass = (src, count, length, stride, lineStride) => {
    const out = new Uint8Array(src.length);
    const sums = new Int32Array(length + 1);
    for (let line = 0; line < count; line++) {
      const base = line * lineStride;
      for (let i = 0; i < length; i++) sums[i + 1] = sums[i] + src[base + i * stride];
      for (let i = 0; i < length; i++) {
        const lo = Math.max(0, i - radius), hi = Math.min(length, i + radius + 1);
        out[base + i * stride] = sums[hi] - sums[lo] > 0 ? 1 : 0;
      }
    }
    return out;
  };
  return pass(pass(mask, h, w, 1, w), w, h, w, 1);
}

/**
 * Finds the separate sprites on a picture that has a see-through background.
 *   merge   : parts with a gap of up to this many pixels between them count as ONE sprite (a gun, a spark or a shadow that floats
 *             next to it).  Every part is grown by half of it and the pieces that touch are joined, so odd numbers round up:
 *             1 and 2 both join gaps of up to 2 pixels, 3 and 4 join gaps of up to 4 ...
 *   minArea : areas with fewer visible pixels than this are dust and are ignored
 * Returns rectangles {x, y, w, h} in reading order (row by row, left to right).
 */
export function findSprites(p, opt) {
  const { width: w, height: h, data } = p;
  const merge = Math.max(0, opt.merge | 0), minArea = Math.max(1, opt.minArea | 0);
  const mask = new Uint8Array(w * h);
  for (let i = 0; i < w * h; i++) mask[i] = data[i * 4 + 3] > 0 ? 1 : 0;
  const area = merge > 0 ? grow(mask, w, h, Math.ceil(merge / 2)) : mask;
  const seen = new Uint8Array(w * h);
  const stack = new Int32Array(w * h);
  const boxes = [];
  for (let start = 0; start < w * h; start++) {
    if (!area[start] || seen[start]) continue;
    let top = 0;
    stack[top++] = start;
    seen[start] = 1;
    let minX = w, minY = h, maxX = -1, maxY = -1, count = 0;
    while (top > 0) {
      const n = stack[--top];
      const x = n % w, y = (n - x) / w;
      if (mask[n]) {
        count++;
        if (x < minX) minX = x;
        if (x > maxX) maxX = x;
        if (y < minY) minY = y;
        if (y > maxY) maxY = y;
      }
      for (let dy = -1; dy <= 1; dy++) {
        const ny = y + dy;
        if (ny < 0 || ny >= h) continue;
        for (let dx = -1; dx <= 1; dx++) {
          const nx = x + dx;
          if (nx < 0 || nx >= w) continue;
          const m = ny * w + nx;
          if (area[m] && !seen[m]) { seen[m] = 1; stack[top++] = m; }
        }
      }
    }
    if (count >= minArea && maxX >= 0) boxes.push({ x: minX, y: minY, w: maxX - minX + 1, h: maxY - minY + 1 });
    if (boxes.length >= MAX_PIECES) break;
  }
  return readingOrder(boxes);
}

/** Row by row, left to right inside a row.  Sprites whose middles line up (within half their height) share a row. */
export function readingOrder(rects) {
  const byMiddle = rects.map((r) => ({ r, cy: r.y + r.h / 2 })).sort((a, b) => a.cy - b.cy || a.r.x - b.r.x);
  const rows = [];
  for (const item of byMiddle) {
    const row = rows.find((candidate) => Math.abs(candidate.cy - item.cy) <= 0.5 * Math.max(candidate.h, item.r.h));
    if (row) {
      row.items.push(item.r);
      row.cy = (row.cy * (row.items.length - 1) + item.cy) / row.items.length;
      row.h = Math.max(row.h, item.r.h);
    } else {
      rows.push({ cy: item.cy, h: item.r.h, items: [item.r] });
    }
  }
  rows.sort((a, b) => a.cy - b.cy);
  return rows.flatMap((row) => row.items.sort((a, b) => a.x - b.x));
}
