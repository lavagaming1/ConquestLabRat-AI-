// Pictures of tiles, blocks and chunks as canvases, remembered until something they are made of changes.
import { Renderer } from './render.js';
import { canvas, canvasFromRgba } from './dom.js';
import { tileWord, cell } from './model.js';
import { blockShapeBitmap, collisionBlockRgba, collisionChunkRgba } from './collision.js';

export class Gfx {
  constructor(ws, level, palette, animFrame = 0) {
    this.ws = ws;
    this.level = level;
    this.palette = palette;
    this.animFrame = animFrame;
    this.renderer = new Renderer({ tiles: level.tiles, blocks: level.blocks, chunks: level.chunks, palette, animated: (n) => this.animatedPixels(n) });
    this.tiles = new Map();              // tile word (without the priority bit) -> 8 x 8 canvas
    this.blocks = new Map();             // block word (block number + flips, without the solid bits) -> 16 x 16 canvas
    this.chunks = new Map();             // chunk number -> 128 x 128 canvas
    this.shapes = new Map();             // "shape,flipX,flipY,colour" -> 16 x 16 canvas
    this.colBlocks = new Map();          // "shape,flipX,flipY,kind" -> 16 x 16 canvas of a block's collision (SonLVL colours)
    this.colChunks = new Map();          // "chunk,path,showOff" -> 128 x 128 canvas of a chunk's collision on one path
    this.version = 0;                   // goes up whenever pictures may have changed (views compare it)
  }

  /** what an animated tile shows: the picture of the animation (the game copies it over the placeholder), or null for an ordinary tile */
  animatedPixels(number) {
    if (this.animFrame < 0) return null;
    for (const a of this.ws.animatedTiles(this.level.tiles)) {
      if (number >= a.firstTile && number < a.firstTile + a.tiles) {
        const picture = a.pictures[this.animFrame % a.pictures.length];
        return picture.subarray((number - a.firstTile) * 64, (number - a.firstTile + 1) * 64);
      }
    }
    return null;
  }

  setAnimFrame(frame) {
    if (frame === this.animFrame) return;
    this.animFrame = frame;
    this.clearAll();
  }

  clearAll() {
    this.tiles.clear(); this.blocks.clear(); this.chunks.clear(); this.shapes.clear(); this.colBlocks.clear(); this.colChunks.clear();
    this.version++;
  }

  // ---- pictures ---------------------------------------------------------------------------------------------------------------
  tile(word) {
    const key = word - (word & 0x8000);                   // the priority bit does not change the picture (a plain "& 0x7FFF" would cut the high bits off)
    let c = this.tiles.get(key);
    if (!c) { c = canvasFromRgba(this.renderer.tileImage(key), 8, 8); this.tiles.set(key, c); }
    return c;
  }

  block(blockWord) {
    const key = (blockWord & ~0xF000) >>> 0;              // the four solid bits do not change the picture either
    let c = this.blocks.get(key);
    if (!c) { c = canvasFromRgba(this.renderer.blockImage(key), 16, 16); this.blocks.set(key, c); }
    return c;
  }

  chunk(number) {
    let c = this.chunks.get(number);
    if (!c) { c = canvasFromRgba(this.renderer.chunkImage(number), 128, 128); this.chunks.set(number, c); }
    return c;
  }

  /** the solid pixels of a collision shape as a 16 x 16 canvas in one colour ([r, g, b, a]), flipped like the block */
  shape(shape, flipX, flipY, colour) {
    const key = shape + ',' + flipX + ',' + flipY + ',' + colour.join('.');
    let c = this.shapes.get(key);
    if (!c) {
      const bm = blockShapeBitmap(this.ws.collision, shape, flipX, flipY);
      const rgba = new Uint8ClampedArray(16 * 16 * 4);
      for (let i = 0; i < 256; i++) if (bm[i]) rgba.set(colour, i * 4);
      c = canvasFromRgba(rgba, 16, 16);
      this.shapes.set(key, c);
    }
    return c;
  }

  /** the collision of one block on one path as a 16 x 16 canvas in the colour `kind` names (collision.js COLLISION_COLOURS) */
  collisionBlock(shape, flipX, flipY, kind = 'all') {
    const key = shape + ',' + flipX + ',' + flipY + ',' + kind;
    let c = this.colBlocks.get(key);
    if (!c) { c = canvasFromRgba(collisionBlockRgba(shape, flipX, flipY, this.ws.collision, kind), 16, 16); this.colBlocks.set(key, c); }
    return c;
  }

  /** the collision of one chunk on one path (1 or 2) as a 128 x 128 canvas: white / yellow / black silhouettes, and stripes where
   *  the block has a shape but the chunk cell switches it off (when `showOff`).  See-through everywhere else. */
  collisionChunk(number, path, showOff = true) {
    const key = number + ',' + path + ',' + (showOff ? 1 : 0);
    let c = this.colChunks.get(key);
    if (!c) {
      const w = this.level.chunks.w;
      const words = (number + 1) * 64 <= w.length ? w.subarray(number * 64, number * 64 + 64) : new Uint32Array(64);
      c = canvasFromRgba(collisionChunkRgba(words, path, this.level.colind.b, this.ws.collision, showOff), 128, 128);
      this.colChunks.set(key, c);
    }
    return c;
  }

  get backdrop() { return this.renderer.backdrop; }

  // ---- after an edit ------------------------------------------------------------------------------------------------------------
  refreshPalette() {
    this.renderer.refreshPalette();
    this.clearAll();
  }

  /** `touched` is what history.js reports: Map(resource -> Set of numbers | 'all'). Forgets the pictures that depended on it. */
  invalidate(touched) {
    const lv = this.level;
    if (touched.has(this.palette)) { this.refreshPalette(); return; }
    if (touched.has(this.ws.collision)) { this.shapes.clear(); this.colBlocks.clear(); this.colChunks.clear(); }
    if (touched.has(lv.colind)) this.colChunks.clear();
    const t = touched.get(lv.tiles), b = touched.get(lv.blocks), c = touched.get(lv.chunks);
    if (c) this.colChunks.clear();                    // (a chunk's cells changed: its collision picture is made again when it is next drawn)
    if (!t && !b && !c) { this.version++; return; }
    if (t === 'all' || b === 'all' || c === 'all') { this.clearAll(); return; }
    const bw = lv.blocks.w;
    // does block n use one of the tiles that changed?  (only the pictures that were drawn before are looked at - there can be thousands of blocks)
    const usesChangedTile = (n) => {
      if (!t || (n + 1) * 4 > bw.length) return false;
      for (let s = 0; s < 4; s++) if (t.has(tileWord.number(bw[n * 4 + s]))) return true;
      return false;
    };
    const blockChanged = (n) => !!(b && b.has(n)) || usesChangedTile(n);
    if (t) for (const key of [...this.tiles.keys()]) if (t.has(tileWord.number(key))) this.tiles.delete(key);
    for (const key of [...this.blocks.keys()]) if (blockChanged(cell.block(key))) this.blocks.delete(key);
    const cw = lv.chunks.w;
    for (const n of [...this.chunks.keys()]) {
      let stale = !!(c && c.has(n));
      for (let i = 0; !stale && i < 64; i++) stale = blockChanged(cell.block(cw[n * 64 + i]));
      if (stale) this.chunks.delete(n);
    }
    this.version++;
  }
}

/** a canvas holding one picture of the gfx scaled up whole-number times (for big views) */
export function scaled(source, zoom) {
  const c = canvas(source.width * zoom, source.height * zoom);
  const ctx = c.getContext('2d');
  ctx.imageSmoothingEnabled = false;
  ctx.drawImage(source, 0, 0, c.width, c.height);
  return c;
}
