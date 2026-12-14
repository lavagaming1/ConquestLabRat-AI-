// A whole layer of the layout as ONE PNG file (the "Save as PNG" button of the Level layout screen).
//
// Why not a canvas?  A canvas has a size limit (Chrome and Firefox stop at 32767 pixels in one direction, and a foreground layer may be 256 chunks =
// 32768 pixels wide; the area limit is about 268 million pixels, a big level has more).  So the picture is never held whole: the layer is drawn one
// ROW OF CHUNKS (128 pixel lines) at a time, each row goes straight into the compressor, and the compressed bytes are packed into PNG chunks.
// In memory there are only one row of chunks, the chunk pictures made so far (at most CACHE_LIMIT) and the packed file - never the whole picture.
//
// The pictures of the chunks are the Renderer's (render.js: exactly the way the game draws them, with the palette and the animated-tile picture
// the page has selected).  Nothing else is drawn: no grid, no rings, no collision, no camera frame.  Tile priority is ignored (it only matters
// to objects).  A chunk number the level does not have is left empty.
//
// Nothing here touches the page, so the Node tests run the same code (tests/leveledit_js_checks.mjs) and read the file back with Python's own zlib.

const SIGNATURE = Uint8Array.of(137, 80, 78, 71, 13, 10, 26, 10);
const CHUNK = 128;                                  // pixels in a chunk
const CACHE_LIMIT = 1024;                           // pictures of different chunks kept at once (each is 48 - 64 KB)

const CRC_TABLE = (() => {
  const table = new Uint32Array(256);
  for (let n = 0; n < 256; n++) {
    let c = n;
    for (let k = 0; k < 8; k++) c = c & 1 ? 0xEDB88320 ^ (c >>> 1) : c >>> 1;
    table[n] = c >>> 0;
  }
  return table;
})();

/** the CRC-32 PNG puts after every chunk (`crc` carries on from an earlier piece) */
export function crc32(bytes, crc = 0) {
  let c = (crc ^ 0xFFFFFFFF) >>> 0;
  for (let i = 0; i < bytes.length; i++) c = CRC_TABLE[(c ^ bytes[i]) & 0xFF] ^ (c >>> 8);
  return (c ^ 0xFFFFFFFF) >>> 0;
}

/** one PNG chunk: length, 4 letters, data, CRC of letters + data */
export function pngChunk(type, data) {
  const out = new Uint8Array(12 + data.length);
  const view = new DataView(out.buffer);
  view.setUint32(0, data.length);
  for (let i = 0; i < 4; i++) out[4 + i] = type.charCodeAt(i);
  out.set(data, 8);
  view.setUint32(8 + data.length, crc32(out.subarray(4, 8 + data.length)));
  return out;
}

/** The size of the picture of a layer in pixels, or null for a layer the level does not have.  `layer` is model.js layerOf(). */
export function pictureSize(layer) {
  return layer ? { width: layer.w * CHUNK, height: layer.h * CHUNK } : null;
}

/** The picture of one chunk as the bytes that go into the PNG: 3 per pixel (RGB, the backdrop colour where nothing is drawn) or 4 (RGBA, see-through). */
function chunkBytes(renderer, number, transparent, backdrop) {
  const rgba = renderer.chunkImage(number);          // 128 x 128 x 4, alpha 0 where nothing is drawn
  if (transparent) return new Uint8Array(rgba.buffer, rgba.byteOffset, rgba.length);
  const out = new Uint8Array(CHUNK * CHUNK * 3);
  for (let i = 0; i < CHUNK * CHUNK; i++) {
    const o = i * 4, p = i * 3;
    if (rgba[o + 3]) { out[p] = rgba[o]; out[p + 1] = rgba[o + 1]; out[p + 2] = rgba[o + 2]; }
    else { out[p] = backdrop[0]; out[p + 1] = backdrop[1]; out[p + 2] = backdrop[2]; }
  }
  return out;
}

/**
 * The PNG of one layer.
 *   renderer     render.js Renderer (the level's tiles, blocks, chunks, the palette)
 *   layer        { w, h, grid } in chunks (model.js layerOf): grid[y * w + x] is the chunk number
 *   transparent  true: RGBA, nothing is drawn where the palette colour is 0 (the picture has holes); false (default): RGB, those places get the
 *                backdrop colour (colour 0 of the palette), like the map on the page
 *   onProgress   optional async function (rowsDone, rows) called after every row of chunks (the page shows it; it can wait to let the page breathe)
 * Returns { width, height, parts }: `parts` is a list of Uint8Array that together are the file (new Blob(parts, { type: 'image/png' })).
 */
export async function layerToPng(renderer, layer, { transparent = false, onProgress = null } = {}) {
  if (!layer || !layer.grid) throw new Error('This level has no such layer.');
  if (typeof CompressionStream === 'undefined') {
    throw new Error('This browser cannot pack a PNG (it has no CompressionStream).  A browser from 2023 or later (Chrome, Edge, Firefox, Safari) can.');
  }
  const { w, h, grid } = layer;
  const { width, height } = pictureSize(layer);
  const bpp = transparent ? 4 : 3;
  const rowLength = 1 + width * bpp;                 // a scanline: the filter byte (0 = none) and the pixels
  const backdrop = renderer.backdrop;
  const cache = new Map();                           // chunk number -> its bytes
  const bytesOf = (number) => {
    let bytes = cache.get(number);
    if (!bytes) {
      if (cache.size >= CACHE_LIMIT) cache.clear();
      bytes = chunkBytes(renderer, number, transparent, backdrop);
      cache.set(number, bytes);
    }
    return bytes;
  };

  const header = new Uint8Array(13);
  const hv = new DataView(header.buffer);
  hv.setUint32(0, width);
  hv.setUint32(4, height);
  header[8] = 8;                                     // bits per channel
  header[9] = transparent ? 6 : 2;                   // colour type: RGBA / RGB
  // header[10..12] = 0: deflate, the ordinary filter method, no interlacing

  const packer = new CompressionStream('deflate');   // ("deflate" in the browser's words is the zlib format a PNG wants)
  const writer = packer.writable.getWriter();
  const reader = packer.readable.getReader();
  const compressed = [];
  const collecting = (async () => {
    for (;;) {
      const { done, value } = await reader.read();
      if (done) return;
      compressed.push(pngChunk('IDAT', value));
    }
  })();
  try {
    for (let cy = 0; cy < h; cy++) {
      const band = new Uint8Array(rowLength * CHUNK);          // 128 scanlines; the filter bytes stay 0
      for (let cx = 0; cx < w; cx++) {
        const pixels = bytesOf(grid[cy * w + cx]);
        const across = CHUNK * bpp;
        for (let line = 0; line < CHUNK; line++) band.set(pixels.subarray(line * across, (line + 1) * across), line * rowLength + 1 + cx * across);
      }
      await writer.write(band);
      if (onProgress) await onProgress(cy + 1, h);
    }
    await writer.close();
    await collecting;
  } catch (err) {
    await writer.abort(err).catch(() => {});
    await collecting.catch(() => {});
    throw err;
  }
  return { width, height, parts: [SIGNATURE, pngChunk('IHDR', header), ...compressed, pngChunk('IEND', new Uint8Array(0))] };
}

/** the name of the file the page offers: "avz1_foreground.png" */
export function pngFileName(levelName, layerName) {
  return String(levelName).replace(/[^A-Za-z0-9_.-]+/g, '_') + '_' + layerName + '.png';
}
