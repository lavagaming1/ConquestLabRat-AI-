// The pictures the user opened ("sources") and how they are cut into pieces.
//
//   source = { id, name, stem, type, raw, clean, bg, mode, auto, grid, rects, skipped, zoom }
//     raw      the picture exactly as it was in the file
//     clean    the same with the background colour made see-through (when bg.on)
//     mode     'auto' (find the sprites) | 'grid' | 'whole' (the picture is one frame)
//     rects    where the pieces are, in the picture's own pixels
//     skipped  the pieces (indexes into rects) the user clicked away
import { cornerColour, cropPicture, hasTransparency, removeColour, resizePicture, visibleBounds, newPicture } from './pixels.js';
import { findSprites, gridRects, isEmptyRect } from './slicing.js';
import { decodeImage } from './dom.js';
import { changed, sanitise, state, toast } from './store.js';

let nextSourceId = 1;

export async function openFiles(files) {
  const list = [...files].filter((f) => f.type.startsWith('image/') || /\.(png|gif|bmp|webp|jpe?g)$/i.test(f.name));
  if (!list.length) { toast('That is not a picture file. Use PNG (best), GIF, BMP, WebP or JPEG.', 'error'); return; }
  list.sort((a, b) => a.name.localeCompare(b.name, 'en', { numeric: true }));
  let added = 0;
  for (const file of list) {
    try {
      const raw = await decodeImage(file);
      state.sources.push(makeSource(file, raw));
      state.active = state.sources.length - 1;
      added++;
    } catch (err) {
      toast('Could not open ' + file.name + ' - is it a damaged picture?', 'error');
    }
  }
  if (added) { refreshPieces(); changed('sources', false); }
}

function makeSource(file, raw) {
  const transparent = hasTransparency(raw);
  const small = raw.width <= 128 && raw.height <= 128;
  const source = {
    id: nextSourceId++, name: file.name, stem: sanitise(file.name, 'picture'), type: file.type, raw, clean: raw,
    bg: { on: !transparent, rgb: cornerColour(raw), tol: 0, outside: false },
    mode: small ? 'whole' : 'auto',
    auto: { merge: 2, minArea: 4 },
    grid: { cellW: 32, cellH: 32, offsetX: 0, offsetY: 0, gapX: 0, gapY: 0, cols: 0, rows: 0, skipEmpty: true },
    rects: [], skipped: new Set(), zoom: 0,
  };
  recompute(source);
  return source;
}

/** a made-up picture for the "try it" button: 3 different little sprites on a magenta background */
export function demoSource() {
  const raw = newPicture(96, 48);
  const paint = (x0, y0, w, h, rgb) => {
    for (let y = y0; y < y0 + h; y++) for (let x = x0; x < x0 + w; x++) {
      const i = (y * raw.width + x) * 4;
      raw.data[i] = rgb[0]; raw.data[i + 1] = rgb[1]; raw.data[i + 2] = rgb[2]; raw.data[i + 3] = 255;
    }
  };
  paint(0, 0, 96, 48, [255, 0, 255]);
  for (let n = 0; n < 3; n++) {                                  // a "walker": body, head, two legs that swing
    const x = 6 + n * 30;
    paint(x + 4, 14, 14, 18, [40, 90, 220]);
    paint(x + 6, 6, 10, 8, [250, 210, 150]);
    paint(x + (n === 1 ? 6 : 3), 32, 5, 9, [30, 30, 80]);
    paint(x + (n === 1 ? 11 : 14), 32, 5, 9, [30, 30, 80]);
  }
  const source = makeSource({ name: 'demo_walker.png', type: 'image/png' }, raw);
  source.mode = 'auto';
  recompute(source);
  return source;
}

/** Work out clean + rects again (after the background settings or the cutting settings changed). */
export function recompute(source, keepSkips = false) {
  source.clean = source.bg.on ? removeColour(source.raw, source.bg.rgb, source.bg.tol, source.bg.outside) : source.raw;
  source.rects = cut(source);
  if (!keepSkips) source.skipped = new Set();
}

function cut(s) {
  if (s.mode === 'whole') return [{ x: 0, y: 0, w: s.clean.width, h: s.clean.height }];
  if (s.mode === 'grid') {
    const rects = gridRects(s.clean.width, s.clean.height, s.grid);
    return s.grid.skipEmpty ? rects.filter((r) => !isEmptyRect(s.clean, r)) : rects;
  }
  return findSprites(s.clean, s.auto);
}

/** Every piece of every source, ready to become a frame: [{ source, index, label, picture, skipped }] */
export function buildPieces() {
  const { scale, smooth, trim } = state.options;
  const out = [];
  for (const s of state.sources) {
    s.rects.forEach((rect, index) => {
      let picture = cropPicture(s.clean, rect);
      if (trim) {
        const bounds = visibleBounds(picture);
        if (bounds) picture = cropPicture(picture, bounds);
      }
      if (scale !== 100) picture = resizePicture(picture, (picture.width * scale) / 100, (picture.height * scale) / 100, smooth);
      out.push({ source: s, index, label: s.mode === 'whole' ? s.stem : s.stem + '_' + index, picture, skipped: s.skipped.has(index) });
    });
  }
  return out;
}

let pending = false;
/** rebuild state.pieces (soon: several changes in a row only cost one rebuild) */
export function refreshPieces() {
  if (pending) return;
  pending = true;
  requestAnimationFrame(() => {
    pending = false;
    state.pieces = buildPieces();
    changed('pieces', false);
  });
}

export function removeSource(index) {
  state.sources.splice(index, 1);
  state.active = Math.max(0, Math.min(state.active, state.sources.length - 1));
  refreshPieces();
  changed('sources', false);
}
