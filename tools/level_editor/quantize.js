// Turning pictures into tiles: every pixel becomes the nearest of the 15 colours of ONE palette line (colour 0 = see-through).
// Pure functions - the page gets the pixels from a canvas and hands them in.

/** index (1-15) of the colour of `line` (16 x [r, g, b]) that is nearest to r, g, b - colour 0 is never chosen */
export function nearestColour(r, g, b, line) {
  return nearestColourWithError(r, g, b, line) & 15;
}

/** The same search, but it also says how far off the colour is: the index in the low 4 bits, the distance above them
 *  (`value & 15` = the colour, `value >> 4` = the squared, weighted distance - at most 255 * 255 * 9, so it fits).  Ties go to the lower index. */
export function nearestColourWithError(r, g, b, line) {
  let best = 1, bestDist = Infinity;
  for (let i = 1; i < 16; i++) {
    const dr = r - line[i][0], dg = g - line[i][1], db = b - line[i][2];
    const d = dr * dr * 3 + dg * dg * 4 + db * db * 2;            // the eye notices green most (a cheap weighting)
    if (d < bestDist) { bestDist = d; best = i; }
  }
  return best | (bestDist << 4);
}

/** A picture ({width, height, data: RGBA}) -> tiles.  Returns { cols, rows, px } - px holds the tiles one after another (left to
 *  right, top to bottom), 64 colour numbers each.  A size that is not a multiple of 8 is padded with see-through pixels. */
export function pictureToTiles(picture, line, alphaCutoff = 128) {
  const cols = Math.ceil(picture.width / 8), rows = Math.ceil(picture.height / 8);
  const px = new Uint8Array(cols * rows * 64);
  for (let ty = 0; ty < rows; ty++) {
    for (let tx = 0; tx < cols; tx++) {
      for (let y = 0; y < 8; y++) {
        for (let x = 0; x < 8; x++) {
          const sx = tx * 8 + x, sy = ty * 8 + y;
          if (sx >= picture.width || sy >= picture.height) continue;
          const o = (sy * picture.width + sx) * 4;
          if (picture.data[o + 3] < alphaCutoff) continue;
          px[(ty * cols + tx) * 64 + y * 8 + x] = nearestColour(picture.data[o], picture.data[o + 1], picture.data[o + 2], line);
        }
      }
    }
  }
  return { cols, rows, px };
}

/** tiles -> a picture (RGBA), `cols` tiles per row; `line` = 16 x [r, g, b]; colour 0 becomes see-through */
export function tilesToPicture(px, cols, line) {
  const count = px.length / 64, rows = Math.ceil(count / cols);
  const width = cols * 8, height = rows * 8;
  const data = new Uint8ClampedArray(width * height * 4);
  for (let t = 0; t < count; t++) {
    const bx = (t % cols) * 8, by = Math.floor(t / cols) * 8;
    for (let i = 0; i < 64; i++) {
      const c = px[t * 64 + i];
      if (!c) continue;
      const o = ((by + (i >> 3)) * width + bx + (i & 7)) * 4;
      data[o] = line[c][0]; data[o + 1] = line[c][1]; data[o + 2] = line[c][2]; data[o + 3] = 255;
    }
  }
  return { width, height, data };
}
