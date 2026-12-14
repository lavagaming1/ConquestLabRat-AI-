// Pixel work on plain pictures:  { width, height, data }  where data holds RGBA bytes (the same layout a canvas gives you).
// Nothing in this file touches the web page, so tests/importer_js_checks.mjs can run it in Node.

export function newPicture(width, height) {
  return { width, height, data: new Uint8ClampedArray(width * height * 4) };
}

export function copyPicture(p) {
  return { width: p.width, height: p.height, data: new Uint8ClampedArray(p.data) };
}

export function pixelAt(p, x, y) {
  const i = (y * p.width + x) * 4;
  return [p.data[i], p.data[i + 1], p.data[i + 2], p.data[i + 3]];
}

/** true when at least one pixel is not fully solid (so the picture already has a see-through background) */
export function hasTransparency(p) {
  for (let i = 3; i < p.data.length; i += 4) if (p.data[i] < 255) return true;
  return false;
}

/** The colour of the top-left pixel - on a sheet with a solid background that is nearly always the background. */
export function cornerColour(p) {
  return pixelAt(p, 0, 0).slice(0, 3);
}

/**
 * Makes a colour see-through.  `tolerance` (0-255) = how far a pixel's red, green and blue may each be from `rgb` and still
 * count.  `outsideOnly` = only the background that touches the picture's edge (so a sprite's own pixels of that colour stay).
 * Returns a new picture.
 */
export function removeColour(p, rgb, tolerance, outsideOnly) {
  const out = copyPicture(p);
  const { width: w, height: h, data } = out;
  const isBackground = (i) =>
    data[i + 3] === 0 ||
    (Math.abs(data[i] - rgb[0]) <= tolerance && Math.abs(data[i + 1] - rgb[1]) <= tolerance && Math.abs(data[i + 2] - rgb[2]) <= tolerance);
  const clear = (i) => { data[i] = data[i + 1] = data[i + 2] = data[i + 3] = 0; };
  if (!outsideOnly) {
    for (let i = 0; i < data.length; i += 4) if (isBackground(i)) clear(i);
    return out;
  }
  const seen = new Uint8Array(w * h);
  const stack = new Int32Array(w * h);
  let top = 0;
  const push = (x, y) => {
    const n = y * w + x;
    if (!seen[n] && isBackground(n * 4)) { seen[n] = 1; stack[top++] = n; }
  };
  for (let x = 0; x < w; x++) { push(x, 0); push(x, h - 1); }
  for (let y = 0; y < h; y++) { push(0, y); push(w - 1, y); }
  while (top > 0) {
    const n = stack[--top];
    clear(n * 4);
    const x = n % w, y = (n - x) / w;
    if (x > 0) push(x - 1, y);
    if (x < w - 1) push(x + 1, y);
    if (y > 0) push(x, y - 1);
    if (y < h - 1) push(x, y + 1);
  }
  return out;
}

/** The smallest rectangle {x, y, w, h} holding every visible pixel (alpha > 0) of `p` - or of `rect` inside it - or null. */
export function visibleBounds(p, rect) {
  const r = rect || { x: 0, y: 0, w: p.width, h: p.height };
  let minX = Infinity, minY = Infinity, maxX = -1, maxY = -1;
  for (let y = r.y; y < r.y + r.h; y++) {
    for (let x = r.x; x < r.x + r.w; x++) {
      if (p.data[(y * p.width + x) * 4 + 3] > 0) {
        if (x < minX) minX = x;
        if (x > maxX) maxX = x;
        if (y < minY) minY = y;
        if (y > maxY) maxY = y;
      }
    }
  }
  return maxX < 0 ? null : { x: minX, y: minY, w: maxX - minX + 1, h: maxY - minY + 1 };
}

/** A copy of the part `rect` of `p`. */
export function cropPicture(p, rect) {
  const out = newPicture(rect.w, rect.h);
  for (let y = 0; y < rect.h; y++) {
    const from = ((rect.y + y) * p.width + rect.x) * 4;
    out.data.set(p.data.subarray(from, from + rect.w * 4), y * rect.w * 4);
  }
  return out;
}

/** The same picture with every colour multiplied by `factor` (0.55 = 55 % as bright).  Transparency is kept. */
export function darkenPicture(p, factor) {
  const out = copyPicture(p);
  for (let i = 0; i < out.data.length; i += 4) {
    out.data[i] *= factor;
    out.data[i + 1] *= factor;
    out.data[i + 2] *= factor;
  }
  return out;
}

/** true when two pictures are the same size and have exactly the same pixels */
export function samePicture(a, b) {
  if (a.width !== b.width || a.height !== b.height) return false;
  for (let i = 0; i < a.data.length; i++) if (a.data[i] !== b.data[i]) return false;
  return true;
}

/**
 * Resizes a picture to newW x newH.
 *   smooth = false : "sharp" - every new pixel copies the nearest old one (right for pixel art).
 *   smooth = true  : every new pixel is the average of the old pixels it covers (right for big drawings and renders).
 *                    Transparent pixels do not tint their neighbours (the colours are weighted by their opacity).
 */
export function resizePicture(p, newW, newH, smooth) {
  newW = Math.max(1, Math.round(newW));
  newH = Math.max(1, Math.round(newH));
  if (newW === p.width && newH === p.height) return copyPicture(p);
  const out = newPicture(newW, newH);
  if (!smooth) {
    for (let y = 0; y < newH; y++) {
      const sy = Math.min(p.height - 1, Math.floor(((y + 0.5) * p.height) / newH));
      for (let x = 0; x < newW; x++) {
        const sx = Math.min(p.width - 1, Math.floor(((x + 0.5) * p.width) / newW));
        const from = (sy * p.width + sx) * 4, to = (y * newW + x) * 4;
        out.data[to] = p.data[from]; out.data[to + 1] = p.data[from + 1]; out.data[to + 2] = p.data[from + 2]; out.data[to + 3] = p.data[from + 3];
      }
    }
    return out;
  }
  // for each new column / row: which old columns / rows it covers, and how much of each
  const spans = (oldN, newN) => {
    const list = [];
    for (let i = 0; i < newN; i++) {
      const a = (i * oldN) / newN, b = ((i + 1) * oldN) / newN;
      const items = [];
      for (let s = Math.floor(a); s < Math.min(oldN, Math.ceil(b)); s++) {
        const weight = Math.min(b, s + 1) - Math.max(a, s);
        if (weight > 1e-9) items.push([s, weight]);
      }
      list.push(items);
    }
    return list;
  };
  const cols = spans(p.width, newW), rows = spans(p.height, newH);
  // pass 1 (across): old height x new width, premultiplied  [r*a, g*a, b*a, a]
  const mid = new Float64Array(p.height * newW * 4);
  for (let y = 0; y < p.height; y++) {
    for (let x = 0; x < newW; x++) {
      let r = 0, g = 0, b = 0, a = 0, total = 0;
      for (const [s, wt] of cols[x]) {
        const i = (y * p.width + s) * 4, al = p.data[i + 3] / 255;
        r += p.data[i] * al * wt; g += p.data[i + 1] * al * wt; b += p.data[i + 2] * al * wt; a += al * wt; total += wt;
      }
      const o = (y * newW + x) * 4;
      mid[o] = r / total; mid[o + 1] = g / total; mid[o + 2] = b / total; mid[o + 3] = a / total;
    }
  }
  // pass 2 (down)
  for (let y = 0; y < newH; y++) {
    for (let x = 0; x < newW; x++) {
      let r = 0, g = 0, b = 0, a = 0, total = 0;
      for (const [s, wt] of rows[y]) {
        const i = (s * newW + x) * 4;
        r += mid[i] * wt; g += mid[i + 1] * wt; b += mid[i + 2] * wt; a += mid[i + 3] * wt; total += wt;
      }
      const o = (y * newW + x) * 4;
      a /= total;
      if (a > 0) {
        out.data[o] = r / total / a; out.data[o + 1] = g / total / a; out.data[o + 2] = b / total / a;
        out.data[o + 3] = Math.round(a * 255);
      }
    }
  }
  return out;
}
