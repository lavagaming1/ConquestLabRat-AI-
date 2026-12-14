// The level data as the editor holds it: typed arrays you can edit, plus the words every layer is made of.
//
//   tile    8 x 8 pixels, a colour number 0-15 per pixel                          (Tiles.bin)
//   block   16 x 16 = 4 tile words                                                 (Blocks.unc)
//   chunk   128 x 128 = 8 x 8 block words                                          (Chunks.unc)
//   layout  up to four grids of chunk numbers: foreground, background, FGF, BGB   (Layout.bin)
//   collision index   per block: the collision shape of path 1 and path 2         (IndexesSKAct1.bin)
//   collision shapes  any number of shapes (16 heights, 16 widths, 1 angle)       (data/collision/*)
//   palette any number of lines of 16 colours, any RGB colour                      (Palette.bin)
//   rings   a list of (x, y) positions                                             (Rings.bin)
//
// NOTHING HERE IS LIMITED TO THE MEGA DRIVE'S NUMBERS.  The words are wider than the console's (see engine/wide.py: the old 16 bits
// stay exactly where they were and what does not fit goes above them), the lists are as long as you make them.  `CLASSIC` below is what
// an ORDINARY Mega Drive file can hold: while everything fits in it the editor saves the ordinary file (SonLVL and the ROM project can
// read those), the moment something does not fit, that one file is saved as a ".wide" file.  `wideReasons` says why.
//
// Nothing in here touches the page, so the same code runs in the browser and in the Node tests.

/** what an ordinary (Mega Drive) file holds - engine/wide.py CLASSIC_* */
export const CLASSIC = { tiles: 2047, blocks: 1024, chunks: 2000, layoutRows: 32, paletteLines: 4, shapes: 256 };
/** where the editor and the game stop anyway (a level with a million of anything is a mistake) - engine/wide.py SANITY_* and MAX_* */
export const MAX = { items: 1 << 20, paletteLines: 4096, layerAxis: 1024, fgAxis: 256, ringX: 0x7FFF, ringY: 0x7FFF };

/** the four layers of a layout, in the order the game draws them (back to front): BGB, background, foreground, FGF */
export const LAYERS = ['fg', 'bg', 'fgf', 'bgb'];
export const OPTIONAL_LAYERS = ['fgf', 'bgb'];
export const LAYER_TITLES = { fg: 'Foreground', bg: 'Background', fgf: 'FGF', bgb: 'BGB' };
export const LAYER_NAMES = { fg: 'foreground', bg: 'background', fgf: 'FGF layer', bgb: 'BGB layer' };
export const LAYER_HELP = {
  fg: 'What you play on: the physics walks on this layer.',
  bg: 'What scrolls behind the foreground.',
  fgf: 'FGF ("foreground front"): a layer drawn IN FRONT of the foreground (fog, rain, leaves ...).',
  bgb: 'BGB ("background back"): a layer drawn BEHIND the background; it shows through the see-through (colour 0) pixels of the background.',
};
export const maxAxis = (layerName) => (layerName === 'fg' ? MAX.fgAxis : MAX.layerAxis);

/** the settings of the layers the game has settings for (engine/layers.py DEFAULTS - the page checks that they are the same numbers, in the same order):
 *  FGF and BGB (where they are, how they scroll ...), and "fg", the foreground itself, which only has what it does to objects behind it. */
export const LAYER_DEFAULTS = {
  fgf: {
    enabled: false, scroll_x: 1, scroll_y: 1, auto_x: 0, auto_y: 0, repeat_x: false, repeat_y: false, opacity: 255, bands: [],
    over_objects: true, silhouette: true, silhouette_opacity: 255,
  },
  bgb: { enabled: false, scroll_x: 0.5, scroll_y: 0.5, auto_x: 0, auto_y: 0, repeat_x: false, repeat_y: false, opacity: 255, bands: [] },
  fg: { silhouette: true, silhouette_opacity: 255 },
};
/** the layers that have game settings, in the order engine/layers.py LAYER_NAMES has them */
export const SETTING_LAYERS = ['fgf', 'bgb', 'fg'];
export const SETTING_NUMBER_LIMIT = 64;                        // scroll and drift speeds are kept between -64 and 64
/** scroll bands (engine/layers.py MAX_BANDS, BAND_MAX_HEIGHT, BAND_KEYS): at most 256 per layer, each 1 - 131072 pixels tall */
export const BANDS = { max: 256, maxHeight: 1 << 17, keys: ['height', 'scroll_x', 'auto_x'] };

/** a new copy of the default settings of one layer (the `bands` list is a copy too, so nobody can change LAYER_DEFAULTS by accident) */
export const freshSettings = (layer) => JSON.parse(JSON.stringify(LAYER_DEFAULTS[layer]));

/** One band from untrusted data (engine/layers.py clean_band): { band } - a clean copy - or { problem } - what is wrong, in words. */
export function cleanBand(raw, label = 'the band') {
  if (raw === null || typeof raw !== 'object' || Array.isArray(raw)) return { problem: `${label} has to be like {height: 64, scroll_x: 0.5}` };
  for (const key of Object.keys(raw)) {
    if (!BANDS.keys.includes(key)) return { problem: `${label} has no setting called "${key}" (a band has ${BANDS.keys.join(', ')})` };
  }
  const height = raw.height;
  if (!(Number.isInteger(height) && height >= 1 && height <= BANDS.maxHeight)) {
    return { problem: `${label}.height has to be a whole number of pixels from 1 to ${BANDS.maxHeight}, not ${JSON.stringify(height)}` };
  }
  const band = { height };
  for (const key of ['scroll_x', 'auto_x']) {
    if (!(key in raw)) continue;
    const value = raw[key];
    if (typeof value === 'number' && Number.isFinite(value) && Math.abs(value) <= SETTING_NUMBER_LIMIT) band[key] = value;
    else return { problem: `${label}.${key} has to be a number between -${SETTING_NUMBER_LIMIT} and ${SETTING_NUMBER_LIMIT}, not ${JSON.stringify(value)}` };
  }
  return { band };
}

/** The `bands` setting from untrusted data (engine/layers.py clean_bands): { bands } or { problem }.  All or nothing: one bad band refuses the list. */
export function cleanBands(raw, label = 'the bands') {
  if (!Array.isArray(raw)) return { problem: `${label} has to be a list like [{height: 64, scroll_x: 0.5}, ...]` };
  if (raw.length > BANDS.max) return { problem: `${label} has ${raw.length} bands - ${BANDS.max} is the most` };
  const out = [];
  for (let i = 0; i < raw.length; i++) {
    const found = cleanBand(raw[i], `${label}[${i}]`);
    if (found.problem) return found;
    out.push(found.band);
  }
  return { bands: out };
}

// ---- bytes <-> base64 <-> words (big endian, like the files) -------------------------------------------------------------------------
export function bytesFromB64(text) {
  const bin = atob(text);
  const out = new Uint8Array(bin.length);
  for (let i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i);
  return out;
}

export function b64FromBytes(bytes) {
  let text = '';
  for (let i = 0; i < bytes.length; i += 0x8000) text += String.fromCharCode.apply(null, bytes.subarray(i, i + 0x8000));
  return btoa(text);
}

export function u16FromBytes(bytes) {
  const out = new Uint16Array(bytes.length >> 1);
  for (let i = 0; i < out.length; i++) out[i] = (bytes[i * 2] << 8) | bytes[i * 2 + 1];
  return out;
}

export function bytesFromU16(words) {
  const out = new Uint8Array(words.length * 2);
  for (let i = 0; i < words.length; i++) { out[i * 2] = words[i] >> 8; out[i * 2 + 1] = words[i] & 255; }
  return out;
}

export function u32FromBytes(bytes) {
  const out = new Uint32Array(bytes.length >> 2);
  for (let i = 0; i < out.length; i++) out[i] = ((bytes[i * 4] << 24) | (bytes[i * 4 + 1] << 16) | (bytes[i * 4 + 2] << 8) | bytes[i * 4 + 3]) >>> 0;
  return out;
}

export function bytesFromU32(words) {
  const out = new Uint8Array(words.length * 4);
  for (let i = 0; i < words.length; i++) {
    const w = words[i];
    out[i * 4] = (w >>> 24) & 255; out[i * 4 + 1] = (w >>> 16) & 255; out[i * 4 + 2] = (w >>> 8) & 255; out[i * 4 + 3] = w & 255;
  }
  return out;
}

/** 8 bytes per word -> numbers.  A double holds every whole number up to 2^53 exactly, and a tile word has 53 bits (engine/wide.py
 *  MAX_WORD), so nothing is lost.  (A bigger word cannot come from a level that the game can read; it is cut off at 2^53 - 1.) */
export function u64FromBytes(bytes) {
  const out = new Float64Array(bytes.length >> 3);
  for (let i = 0; i < out.length; i++) {
    const o = i * 8;
    const hi = ((bytes[o] << 24) | (bytes[o + 1] << 16) | (bytes[o + 2] << 8) | bytes[o + 3]) >>> 0;
    const lo = ((bytes[o + 4] << 24) | (bytes[o + 5] << 16) | (bytes[o + 6] << 8) | bytes[o + 7]) >>> 0;
    out[i] = Math.min(hi * 4294967296 + lo, Number.MAX_SAFE_INTEGER);
  }
  return out;
}

export function bytesFromU64(words) {
  const out = new Uint8Array(words.length * 8);
  for (let i = 0; i < words.length; i++) {
    const w = words[i], hi = Math.floor(w / 4294967296), lo = w - hi * 4294967296, o = i * 8;
    out[o] = (hi >>> 24) & 255; out[o + 1] = (hi >>> 16) & 255; out[o + 2] = (hi >>> 8) & 255; out[o + 3] = hi & 255;
    out[o + 4] = (lo >>> 24) & 255; out[o + 5] = (lo >>> 16) & 255; out[o + 6] = (lo >>> 8) & 255; out[o + 7] = lo & 255;
  }
  return out;
}

// ---- the words ------------------------------------------------------------------------------------------------------------------
// The old (Mega Drive) word stays in the LOW 16 bits, so a word that fits the old format IS the old word.  What does not fit goes above.
//
// JavaScript's bit operators (& | ^ << >>) only look at the low 32 bits of a number, which is exactly what is wanted for the low 16 bits.
// The part above bit 15 is picked out with plain arithmetic (Math.floor, %) so it keeps all its bits.
const TWO16 = 65536, TWO36 = 68719476736;

/** A tile word (inside a block), 53 bits:
 *    bit 15 priority (drawn in front of sprites), bits 14-13 palette line (low part), bit 12 flip vertically, bit 11 flip horizontally,
 *    bits 10-0 tile number (low part),  bits 16-35 tile number (high part: number = low + high * 2048),
 *    bits 36-52 palette line (high part: line = low + high * 4). */
export const tileWord = {
  number: (w) => (w & 0x7FF) + (Math.floor(w / TWO16) % 0x100000) * 0x800,
  flipX: (w) => (w >> 11) & 1,
  flipY: (w) => (w >> 12) & 1,
  line: (w) => ((w >> 13) & 3) + Math.floor(w / TWO36) * 4,
  priority: (w) => (w >> 15) & 1,
  make: (number, line = 0, flipX = 0, flipY = 0, priority = 0) => (number % 0x800) + (priority << 15) + ((line % 4) << 13) + (flipY << 12) + (flipX << 11)
    + Math.floor(number / 0x800) * TWO16 + Math.floor(line / 4) * TWO36,
};

/** the word with one of its low flag bits turned the other way (XOR would cut the number above bit 31 off) */
export const toggleBit = (w, bit) => ((w & bit) ? w - bit : w + bit);
/** a tile word turned into the word of the mirrored tile */
export const flipTileX = (w) => toggleBit(w, 0x800);
export const flipTileY = (w) => toggleBit(w, 0x1000);

/** A block word (a cell of a chunk), 32 bits:  SSSS Y X BBBBBBBBBB
 *  bits 9-0 the block number (low part), bit 10 flip the whole block horizontally, bit 11 vertically, then four "solid" bits:
 *  bit 12 path 1 solid from the TOP, bit 13 path 1 solid from the left / right / bottom (LRB), bit 14 and 15 the same for path 2,
 *  bits 31-16 the block number (high part: number = low + high * 1024). */
export const cell = {
  block: (w) => (w & 0x3FF) + (w >>> 16) * 0x400,
  flipX: (w) => (w >> 10) & 1,
  flipY: (w) => (w >> 11) & 1,
  solid: (w) => (w >> 12) & 15,                   // bit 0 = path 1 top, 1 = path 1 LRB, 2 = path 2 top, 3 = path 2 LRB
  make: (block, flipX = 0, flipY = 0, solid = 0) => (((block >>> 10) << 16) | ((solid & 15) << 12) | (flipY << 11) | (flipX << 10) | (block & 0x3FF)) >>> 0,
  /** the same cell with the two solid bits of one path (1 or 2) replaced; every other bit - the block number above bit 15 too - stays */
  withSolid: (w, path, value) => ((w & ~(3 << (12 + (path - 1) * 2))) | (value << (12 + (path - 1) * 2))) >>> 0,
  /** the same cell with all four solid bits replaced */
  withSolidBits: (w, bits) => ((w & ~0xF000) | ((bits & 15) << 12)) >>> 0,
};
export const SOLID = { P1_TOP: 1, P1_LRB: 2, P2_TOP: 4, P2_LRB: 8 };

// ---- the colours ----------------------------------------------------------------------------------------------------------------
/** The 8 levels a Mega Drive colour channel can have, as 0-255 (the same numbers SonLVL and engine/level.py read_palette use) */
export const GENESIS_LEVELS = Array.from({ length: 8 }, (_, v) => Math.floor((v * 510 + 7) / 14));
const GENESIS_LEVEL_SET = new Set(GENESIS_LEVELS);

/** A Mega Drive colour word -> [r, g, b] 0-255 (3 bits per channel) */
export function genesisRgb(word) {
  return [GENESIS_LEVELS[(word >> 1) & 7], GENESIS_LEVELS[(word >> 5) & 7], GENESIS_LEVELS[(word >> 9) & 7]];
}
export const genesisWord = (r3, g3, b3) => ((b3 & 7) << 9) | ((g3 & 7) << 5) | ((r3 & 7) << 1);
const nearestLevel = (v) => Math.max(0, Math.min(7, Math.round(v * 14 / 510)));
/** the Mega Drive colour closest to an [r, g, b] of 0-255, as a $0BGR word */
export function nearestGenesis(r, g, b) {
  return genesisWord(nearestLevel(r), nearestLevel(g), nearestLevel(b));
}
/** the same colour as [r, g, b] 0-255 */
export const snapToGenesis = (r, g, b) => genesisRgb(nearestGenesis(r, g, b));
/** can the Mega Drive show this colour exactly? */
export const isGenesisColour = (r, g, b) => GENESIS_LEVEL_SET.has(r) && GENESIS_LEVEL_SET.has(g) && GENESIS_LEVEL_SET.has(b);
/** [r, g, b] -> '#rrggbb' */
export const hexColour = (r, g, b) => '#' + [r, g, b].map((c) => c.toString(16).padStart(2, '0')).join('');

// ---- resources ------------------------------------------------------------------------------------------------------------------
// A resource is one file of the level: { kind, path, source: 'original' | 'custom', ...its arrays..., orig: copy of what was loaded }.
const FIELDS = {
  tiles: ['px'], blocks: ['w'], chunks: ['w'], colind: ['b'], palette: ['rgb'], rings: ['xy'],
  layout: ['fgW', 'fgH', 'fg', 'bgW', 'bgH', 'bg', 'fgfW', 'fgfH', 'fgf', 'bgbW', 'bgbH', 'bgb'],
  settings: ['fgf', 'bgb', 'fg'],                             // the FGF, BGB and foreground settings of one level of the game (data_custom/layers.json)
  collision: ['heights', 'widths', 'angles'],
};

const copyOf = (v) => (ArrayBuffer.isView(v) ? v.slice() : (v && typeof v === 'object' ? JSON.parse(JSON.stringify(v)) : v));

function snapshot(res) {
  res.orig = {};
  for (const f of FIELDS[res.kind]) res.orig[f] = copyOf(res[f]);
  return res;
}

function same(a, b) {
  if (ArrayBuffer.isView(a) || ArrayBuffer.isView(b)) {
    if (!ArrayBuffer.isView(a) || !ArrayBuffer.isView(b) || a.length !== b.length) return false;
    for (let i = 0; i < a.length; i++) if (a[i] !== b[i]) return false;
    return true;
  }
  if (a && b && typeof a === 'object') return JSON.stringify(a) === JSON.stringify(b);
  return a === b;
}

export function isChanged(res) {
  for (const f of FIELDS[res.kind]) if (!same(res[f], res.orig[f])) return true;
  return false;
}

/** the number of the things in a resource */
export const count = {
  tiles: (r) => r.px.length / 64,
  blocks: (r) => r.w.length / 4,
  chunks: (r) => r.w.length / 64,
  colind: (r) => r.b.length / 2,
  paletteLines: (r) => r.rgb.length / 48,
  colours: (r) => r.rgb.length / 3,
  shapes: (c) => c.angles.length,
  rings: (r) => r.xy.length / 2,
};

/** How many array entries make one tile / block / chunk (to turn an index inside the array into a tile / block / chunk number). */
export const UNIT = { tiles: 64, blocks: 4, chunks: 64 };

// ---- layout layers ------------------------------------------------------------------------------------------------------------------
/** { w, h, grid } of one layer of a layout resource, or null when the level has no such layer (FGF and BGB are optional) */
export function layerOf(lay, name) {
  return lay[name] ? { name, w: lay[name + 'W'], h: lay[name + 'H'], grid: lay[name] } : null;
}

/** the highest chunk number a grid uses */
export function topOf(grid) {
  let top = 0;
  for (let i = 0; i < grid.length; i++) if (grid[i] > top) top = grid[i];
  return top;
}

function layerWire(lay, name) {
  return lay[name] ? { w: lay[name + 'W'], h: lay[name + 'H'], data: b64FromBytes(bytesFromU32(lay[name])) } : null;
}
function layerFromWire(o) { return o ? { w: o.w, h: o.h, grid: u32FromBytes(bytesFromB64(o.data)) } : { w: 0, h: 0, grid: null }; }

// ---- does a file still fit an ordinary Mega Drive file?  (the same rules, in the same words, as engine/wide.py *_reasons) ----------------
// Every function returns the REASONS why it does not: an empty list means "an ordinary file can hold it".  The Save window asks the
// server (which uses the Python functions); these give the same answers at once while you work, and the tests make sure they agree.
export const wideReasons = {
  tiles(res) {
    const n = count.tiles(res);
    if (n > CLASSIC.tiles) return [`${n} tiles (an ordinary Tiles.bin holds ${CLASSIC.tiles})`];
    if (n * 32 === 0xA000) return ['exactly 1280 tiles (an ordinary Tiles.bin cannot store that number: the format reads that size as 1024 tiles)'];
    return [];
  },
  blocks(res) {
    const out = [], n = count.blocks(res);
    if (n > CLASSIC.blocks) out.push(`${n} blocks (an ordinary Blocks.unc holds ${CLASSIC.blocks})`);
    for (let i = 0; i < res.w.length; i++) if (res.w[i] > 0xFFFF) { out.push('a block uses a tile above 2047 or a palette line above 3'); break; }
    return out;
  },
  chunks(res) {
    const out = [], n = count.chunks(res);
    if (n > CLASSIC.chunks) out.push(`${n} chunks (an ordinary Chunks.unc holds ${CLASSIC.chunks})`);
    for (let i = 0; i < res.w.length; i++) if (res.w[i] > 0xFFFF) { out.push('a chunk uses a block above 1023'); break; }
    return out;
  },
  layout(res) {
    const out = [];
    if (res.fgf || res.bgb) out.push('the level has an FGF or BGB layer (an ordinary Layout.bin has only the foreground and the background)');
    for (const name of ['fg', 'bg']) {
      const title = name === 'fg' ? 'foreground' : 'background', w = res[name + 'W'], h = res[name + 'H'];
      if (h > CLASSIC.layoutRows) out.push(`the ${title} layer has ${h} rows (an ordinary Layout.bin holds ${CLASSIC.layoutRows})`);
      if (w > 0xFFFF || topOf(res[name]) > 0xFFFF) out.push(`the ${title} layer has a chunk number above 65535`);
    }
    if (!out.length) {
      const end = 8 + CLASSIC.layoutRows * 4 + (res.fgW * res.fgH + res.bgW * res.bgH) * 2;
      if (end - res.bgW * 2 > 0xFFFF || 8 + CLASSIC.layoutRows * 4 + (res.fgH - 1) * res.fgW * 2 > 0xFFFF) out.push('the layout is too big for an ordinary Layout.bin (its row offsets are 16 bit: the file may not reach 64 KB)');
    }
    return out;
  },
  palette(res) {
    const out = [], lines = count.paletteLines(res);
    if (lines !== CLASSIC.paletteLines) out.push(`${lines} palette lines (the Mega Drive has ${CLASSIC.paletteLines})`);
    for (let i = 0; i < res.rgb.length; i += 3) {
      if (!isGenesisColour(res.rgb[i], res.rgb[i + 1], res.rgb[i + 2])) { out.push('colours the Mega Drive cannot show (it has 8 levels per colour channel)'); break; }
    }
    return out;
  },
  colind(res) {
    for (let i = 0; i < res.b.length; i++) if (res.b[i] >= CLASSIC.shapes) return [`a block uses a collision shape above ${CLASSIC.shapes - 1} (an ordinary index has one byte per path)`];
    return [];
  },
  collision(res) {
    return count.shapes(res) === CLASSIC.shapes ? [] : [`${count.shapes(res)} collision shapes (the ordinary collision files hold ${CLASSIC.shapes})`];
  },
  rings: () => [],                                  // (a rings file always fits: positions are 16 bit)
  settings: () => [],                               // (the FGF / BGB settings are a small text file, layers.json)
};

// ---- the whole zone ------------------------------------------------------------------------------------------------------------------
export class Workspace {
  /** `zone` is what the server's /api/zone answers (tools/level_editor.py Zone.describe). */
  constructor(zone) {
    this.zone = zone.zone;
    this.customDir = zone.custom_dir;
    this.warnings = zone.warnings || [];
    this.rev = 0;                                  // goes up with every edit (caches compare it)
    this.res = { tiles: {}, blocks: {}, chunks: {}, colind: {}, palette: {}, layout: {}, rings: {}, settings: {} };
    const r = zone.resources;
    const base = (kind, path, e) => ({ kind, path, source: e.source, wide: !!e.wide });
    for (const [path, e] of Object.entries(r.tiles)) this.res.tiles[path] = snapshot({ ...base('tiles', path, e), px: bytesFromB64(e.data) });
    for (const [path, e] of Object.entries(r.blocks)) this.res.blocks[path] = snapshot({ ...base('blocks', path, e), w: u64FromBytes(bytesFromB64(e.data)) });
    for (const [path, e] of Object.entries(r.chunks)) this.res.chunks[path] = snapshot({ ...base('chunks', path, e), w: u32FromBytes(bytesFromB64(e.data)) });
    for (const [path, e] of Object.entries(r.colind)) this.res.colind[path] = snapshot({ ...base('colind', path, e), b: u32FromBytes(bytesFromB64(e.data)) });
    for (const [path, e] of Object.entries(r.palette)) this.res.palette[path] = snapshot({ ...base('palette', path, e), rgb: bytesFromB64(e.data) });
    for (const [path, e] of Object.entries(r.rings || {})) this.res.rings[path] = snapshot({ ...base('rings', path, e), xy: u16FromBytes(bytesFromB64(e.data)) });
    for (const [path, e] of Object.entries(r.layout)) {
      const res = base('layout', path, e);
      for (const name of LAYERS) {
        const L = layerFromWire((e.layers || {})[name]);
        res[name + 'W'] = L.w; res[name + 'H'] = L.h; res[name] = L.grid;
      }
      this.res.layout[path] = snapshot(res);
    }
    const c = r.collision;
    this.collision = snapshot({
      ...base('collision', 'collision', c), paths: c.paths,
      heights: new Int8Array(bytesFromB64(c.heights).buffer.slice(0)), widths: new Int8Array(bytesFromB64(c.widths).buffer.slice(0)),
      angles: bytesFromB64(c.angles),
    });
    // the pictures of the animated tiles (the sand): {tiles path: [{firstTile, tiles, duration, pictures: [Uint8Array of tiles*64]}]}
    this.animated = {};
    for (const [path, list] of Object.entries(zone.animated || {})) {
      this.animated[path] = list.map((a) => ({ firstTile: a.first_tile, tiles: a.tiles, duration: a.duration, pictures: a.pictures.map(bytesFromB64) }));
    }
    this.levels = zone.levels.map((l) => {
      const level = {
        key: l.key, name: l.name, gameKey: l.game_key || null, limitsPx: l.limits_px || null, start: l.start || null, problems: l.problems || [],
        tiles: this.res.tiles[l.tiles], blocks: this.res.blocks[l.blocks], chunks: this.res.chunks[l.chunks], layout: this.res.layout[l.layout],
        colind: this.res.colind[l.colind], palette: this.res.palette[l.palette],
        nightPalette: l.night_palette ? this.res.palette[l.night_palette] : null,
        rings: l.rings ? this.res.rings[l.rings] || null : null,
        settings: null,
      };
      if (l.game_key && l.layer_settings) {                    // the FGF / BGB settings belong to a level the game plays (levels.py key)
        let s = this.res.settings[l.game_key];
        if (!s) {
          s = this.res.settings[l.game_key] = snapshot({
            kind: 'settings', path: 'layers.json:' + l.game_key, gameKey: l.game_key, source: l.layers_custom ? 'custom' : 'original', wide: false,
            fgf: { ...freshSettings('fgf'), ...l.layer_settings.fgf }, bgb: { ...freshSettings('bgb'), ...l.layer_settings.bgb },
            fg: { ...freshSettings('fg'), ...l.layer_settings.fg },
          });
        }
        level.settings = s;
      }
      return level;
    });
  }

  level(key) { return this.levels.find((l) => l.key === key) || this.levels[0]; }

  allResources() {
    const out = [];
    for (const kind of Object.keys(this.res)) out.push(...Object.values(this.res[kind]));
    out.push(this.collision);
    return out;
  }

  changed() { return this.allResources().filter(isChanged); }

  // ---- how the files belong together (several levels may share a file) ----------------------------------------------------------
  levelsUsing(res) {
    if (res.kind === 'collision') return this.levels;
    return this.levels.filter((l) => l[res.kind] === res);
  }

  /** every collision index that goes with this block file in any level (they all have to grow with the blocks) */
  colindsOf(blocksRes) {
    return [...new Set(this.levels.filter((l) => l.blocks === blocksRes).map((l) => l.colind))];
  }

  animatedTiles(tilesRes) { return this.animated[tilesRes.path] || []; }

  /** the animated tile numbers of a tile file: Set */
  animatedNumbers(tilesRes) {
    const set = new Set();
    for (const a of this.animatedTiles(tilesRes)) for (let i = 0; i < a.tiles; i++) set.add(a.firstTile + i);
    return set;
  }

  // ---- saving -----------------------------------------------------------------------------------------------------------------------
  /** the request body for /api/save (and /api/check): only the files that changed */
  payload() {
    const resources = {}, settings = {};
    for (const res of this.changed()) {
      if (res.kind === 'collision') {
        resources.collision = {
          heights: b64FromBytes(new Uint8Array(res.heights.buffer, res.heights.byteOffset, res.heights.length)),
          widths: b64FromBytes(new Uint8Array(res.widths.buffer, res.widths.byteOffset, res.widths.length)),
          angles: b64FromBytes(res.angles),
        };
        continue;
      }
      if (res.kind === 'settings') { settings[res.gameKey] = { fgf: copyOf(res.fgf), bgb: copyOf(res.bgb), fg: copyOf(res.fg) }; continue; }
      const group = resources[res.kind] || (resources[res.kind] = {});
      if (res.kind === 'tiles') group[res.path] = { data: b64FromBytes(res.px) };
      else if (res.kind === 'colind') group[res.path] = { data: b64FromBytes(bytesFromU32(res.b)) };
      else if (res.kind === 'palette') group[res.path] = { data: b64FromBytes(res.rgb) };
      else if (res.kind === 'rings') group[res.path] = { data: b64FromBytes(bytesFromU16(res.xy)) };
      else if (res.kind === 'blocks') group[res.path] = { data: b64FromBytes(bytesFromU64(res.w)) };
      else if (res.kind === 'chunks') group[res.path] = { data: b64FromBytes(bytesFromU32(res.w)) };
      else if (res.kind === 'layout') {
        const layers = {};
        for (const name of LAYERS) layers[name] = layerWire(res, name);
        group[res.path] = { layers };
      }
    }
    const body = { zone: this.zone, resources };
    if (Object.keys(settings).length) body.layer_settings = settings;
    return body;
  }

  /** after a successful save: what is on screen is what is on disk now */
  markSaved() {
    for (const res of this.changed()) { snapshot(res); res.source = 'custom'; }
  }
}

// ---- which blocks does a level really draw? -------------------------------------------------------------------------------------
/** The blocks the level draws: the ones in a chunk that one of its four layers uses.  A Uint8Array with one entry per block (1 = drawn).
 *  (Levels share block files, so a level often has blocks it never shows.) */
export function drawnBlocks(level) {
  const blocks = count.blocks(level.blocks), chunks = count.chunks(level.chunks), cw = level.chunks.w;
  const drawn = new Uint8Array(blocks), seen = new Uint8Array(chunks);
  for (const name of LAYERS) {
    const L = layerOf(level.layout, name);
    if (L) for (let i = 0; i < L.grid.length; i++) if (L.grid[i] < chunks) seen[L.grid[i]] = 1;
  }
  for (let c = 0; c < chunks; c++) {
    if (!seen[c]) continue;
    for (let s = 0; s < 64; s++) { const b = cell.block(cw[c * 64 + s]); if (b < blocks) drawn[b] = 1; }
  }
  return drawn;
}

/** Which palette lines the level's drawn blocks use: a Map line -> how many drawn blocks use it. */
export function linesUsed(level) {
  const drawn = drawnBlocks(level), bw = level.blocks.w, out = new Map();
  for (let b = 0; b < drawn.length; b++) {
    if (!drawn[b]) continue;
    const mine = new Set();
    for (let s = 0; s < 4; s++) mine.add(tileWord.line(bw[b * 4 + s]));
    for (const line of mine) out.set(line, (out.get(line) || 0) + 1);
  }
  return out;
}

// ---- does a level's set of files fit together?  (the same rules as engine/level.py check_level_data) -----------------------------
export function findProblems(level, collision) {
  const bad = [];
  const tiles = count.tiles(level.tiles), blocks = count.blocks(level.blocks), chunks = count.chunks(level.chunks);
  for (const [what, n] of [['tiles', tiles], ['blocks', blocks], ['chunks', chunks]]) {
    if (n < 1) bad.push(`there are no ${what} (a level needs at least one)`);
    else if (n > MAX.items) bad.push(`there are ${n} ${what} - ${MAX.items} is where the game and the editor stop`);
  }
  if (bad.length) return bad;
  let lines = null;                                            // how many palette lines the tiles may use
  if (level.palette) {
    lines = count.paletteLines(level.palette);
    if (lines > MAX.paletteLines) bad.push(`${level.palette.path} has ${lines} palette lines - ${MAX.paletteLines} is where the game and the editor stop`);
  }
  const bw = level.blocks.w, cw = level.chunks.w;
  // a palette line only matters for a block the level really draws (levels share block files but have palettes of their own)
  const drawn = lines !== null ? drawnBlocks(level) : new Uint8Array(blocks);
  for (let i = 0; i < blocks; i++) {
    for (let s = 0; s < 4; s++) {
      const word = bw[i * 4 + s], number = tileWord.number(word);
      if (number >= tiles) { bad.push(`block ${i} uses tile ${number} but there are only ${tiles} tiles`); break; }
      if (lines !== null && drawn[i] && tileWord.line(word) >= lines) { bad.push(`block ${i} uses palette line ${tileWord.line(word)} but the palette has only ${lines} lines`); break; }
    }
    if (bad.length >= 5) break;
  }
  for (let i = 0; i < chunks; i++) {
    let top = 0;
    for (let s = 0; s < 64; s++) top = Math.max(top, cell.block(cw[i * 64 + s]));
    if (top >= blocks) bad.push(`chunk ${i} uses block ${top} but there are only ${blocks} blocks`);
    if (bad.length >= 5) break;
  }
  const lay = level.layout;
  const TITLES = { fg: 'foreground', bg: 'background', fgf: 'FGF', bgb: 'BGB' };
  for (const name of LAYERS) {
    const L = layerOf(lay, name);
    if (!L && (name === 'fgf' || name === 'bgb')) continue;      // the extra layers are optional
    const title = TITLES[name];
    if (!L || L.w < 1 || L.h < 1) bad.push(`the ${title} layer is empty or its rows are not equally long`);
    else if (L.w > maxAxis(name) || L.h > maxAxis(name)) {
      bad.push(`the ${title} layer is ${L.w} x ${L.h} chunks - at most ${maxAxis(name)} in each direction${name === 'fg' ? ' (positions in the game are 16 bit: 256 chunks = 32768 pixels)' : ''}`);
    } else {
      const top = topOf(L.grid);
      if (top >= chunks) bad.push(`the ${title} layer uses chunk ${top} but there are only ${chunks} chunks`);
    }
  }
  if (level.colind.b.length < blocks * 2) bad.push(`the collision index has ${level.colind.b.length >> 1} entries but there are ${blocks} blocks`);
  if (collision && level.colind.b.length) {
    let top = 0;
    for (let i = 0; i < level.colind.b.length; i++) if (level.colind.b[i] > top) top = level.colind.b[i];
    if (top >= count.shapes(collision)) bad.push(`the collision index points at shape ${top} but there are only ${count.shapes(collision)} collision shapes`);
  }
  return bad;
}
