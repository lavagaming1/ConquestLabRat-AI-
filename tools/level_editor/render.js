// Draws tiles, blocks and chunks into plain RGBA pixel buffers - exactly the way the game does (engine/level.py tile_pixels,
// Level.block_tiles and tile_words_of_chunk), so what you see here is what the game shows.  No page needed: the Node tests run it
// and compare every chunk with the game's own picture.
import { cell, flipTileX, flipTileY, tileWord } from './model.js';

/** the palette's RGB bytes (3 per colour) -> RGBA (4 per colour, opaque; colour 0 of a line is see-through when drawing, its RGBA is only
 *  used for swatches).  Any number of lines. */
export function paletteRgba(rgb) {
  const n = rgb.length / 3;
  const out = new Uint8Array(n * 4);
  for (let i = 0; i < n; i++) {
    out[i * 4] = rgb[i * 3]; out[i * 4 + 1] = rgb[i * 3 + 1]; out[i * 4 + 2] = rgb[i * 3 + 2]; out[i * 4 + 3] = 255;
  }
  return out;
}

const BLANK = new Uint8Array(64);
/** what a palette colour that does not exist looks like (a tile that uses a palette line the palette does not have) - the game's MISSING_COLOUR */
const MISSING = [255, 0, 255];

export class Renderer {
  /** tiles, blocks, chunks, palette are RESOURCES (model.js): they are read every time, so edits show at once.
   *  `animated(tileNumber)` (optional) returns the 64 pixels an animated tile shows, or null. */
  constructor({ tiles, blocks, chunks, palette, animated = null }) {
    this.tiles = tiles;
    this.blocks = blocks;
    this.chunks = chunks;
    this.palette = palette;
    this.animated = animated;
    this.rgba = paletteRgba(palette.rgb);
  }

  refreshPalette() { this.rgba = paletteRgba(this.palette.rgb); }

  get backdrop() { return [this.rgba[0], this.rgba[1], this.rgba[2]]; }

  pixelsOf(number) {
    if (this.animated) {
      const px = this.animated(number);
      if (px) return px;
    }
    const px = this.tiles.px;
    return (number + 1) * 64 <= px.length ? px.subarray(number * 64, number * 64 + 64) : BLANK;
  }

  /** draws one tile word (number, flips, palette line) at (x, y) of a buffer that is `stride` pixels wide */
  drawTileWord(buf, stride, x, y, word, rgba = this.rgba) {
    const px = this.pixelsOf(tileWord.number(word));
    const flipX = word & 0x800, flipY = word & 0x1000;
    const line = tileWord.line(word) * 16;
    for (let ty = 0; ty < 8; ty++) {
      const sy = flipY ? 7 - ty : ty;
      for (let tx = 0; tx < 8; tx++) {
        const p = px[sy * 8 + (flipX ? 7 - tx : tx)];
        if (!p) continue;
        const o = ((y + ty) * stride + x + tx) * 4;
        const c = (line + p) * 4;
        if (c + 3 < rgba.length) { buf[o] = rgba[c]; buf[o + 1] = rgba[c + 1]; buf[o + 2] = rgba[c + 2]; }
        else { buf[o] = MISSING[0]; buf[o + 1] = MISSING[1]; buf[o + 2] = MISSING[2]; }
        buf[o + 3] = 255;
      }
    }
  }

  /** the four tile words of a block word with the block's own flips applied: [top-left, top-right, bottom-left, bottom-right] */
  blockTileWords(blockWord) {
    const n = cell.block(blockWord);
    const b = this.blocks.w;
    let tl = 0, tr = 0, bl = 0, br = 0;
    if ((n + 1) * 4 <= b.length) { tl = b[n * 4]; tr = b[n * 4 + 1]; bl = b[n * 4 + 2]; br = b[n * 4 + 3]; }
    if (blockWord & 0x400) [tl, tr, bl, br] = [flipTileX(tr), flipTileX(tl), flipTileX(br), flipTileX(bl)];
    if (blockWord & 0x800) [tl, tr, bl, br] = [flipTileY(bl), flipTileY(br), flipTileY(tl), flipTileY(tr)];
    return [tl, tr, bl, br];
  }

  drawBlock(buf, stride, x, y, blockWord, rgba = this.rgba) {
    const [tl, tr, bl, br] = this.blockTileWords(blockWord);
    this.drawTileWord(buf, stride, x, y, tl, rgba);
    this.drawTileWord(buf, stride, x + 8, y, tr, rgba);
    this.drawTileWord(buf, stride, x, y + 8, bl, rgba);
    this.drawTileWord(buf, stride, x + 8, y + 8, br, rgba);
  }

  drawChunk(buf, stride, x, y, chunk, rgba = this.rgba) {
    const w = this.chunks.w;
    if ((chunk + 1) * 64 > w.length) return;
    for (let i = 0; i < 64; i++) this.drawBlock(buf, stride, x + (i & 7) * 16, y + (i >> 3) * 16, w[chunk * 64 + i], rgba);
  }

  // ---- whole pictures (fresh buffers, see-through where nothing is drawn) ------------------------------------------------------
  tileImage(word) {
    const buf = new Uint8ClampedArray(8 * 8 * 4);
    this.drawTileWord(buf, 8, 0, 0, word);
    return buf;
  }

  blockImage(blockWord) {
    const buf = new Uint8ClampedArray(16 * 16 * 4);
    this.drawBlock(buf, 16, 0, 0, blockWord);
    return buf;
  }

  chunkImage(chunk) {
    const buf = new Uint8ClampedArray(128 * 128 * 4);
    this.drawChunk(buf, 128, 0, 0, chunk);
    return buf;
  }
}
