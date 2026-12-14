// Small things several screens need.
import { h, segmented } from './dom.js';
import { app, paletteRes } from './state.js';
import { MAX, cell, count, wideReasons } from './model.js';
import * as ops from './ops.js';

let usageCache = { rev: -1, value: null };
/** how often every tile / block / chunk is used (ops.usage), remembered until the next edit */
export function getUsage() {
  if (usageCache.rev !== app.ws.rev || !usageCache.value) usageCache = { rev: app.ws.rev, value: ops.usage(app.ws) };
  return usageCache.value;
}

/** the 16 [r, g, b] colours of a palette line of the palette that is in use (magenta for a line the palette does not have, like the game) */
export function lineColours(line) {
  const rgba = app.gfx.renderer.rgba;
  return Array.from({ length: 16 }, (_, i) => {
    const o = (line * 16 + i) * 4;
    return o + 2 < rgba.length ? [rgba[o], rgba[o + 1], rgba[o + 2]] : [255, 0, 255];
  });
}

export const usedText = (n) => (n ? 'used ' + n + ' time' + (n === 1 ? '' : 's') : 'not used');

// What a path's two "solid" bits mean (see model.js `cell`): 0 = nothing, 1 = top, 2 = sides and bottom (LRB), 3 = all.
export const SOLID_LABELS = ['None', 'Top', 'Sides', 'All'];
export const SOLID_TITLES = [
  'Not solid: Sonic walks through it',
  'Solid from the TOP only: a platform you can jump up through, but stand on',
  'Solid from the left, right and bottom only: walls and ceilings, but you fall through the top',
  'Solid from every side',
];
export const PATH_COLOURS = { 1: [255, 80, 80, 170], 2: [80, 150, 255, 170] };
export const solidOf = (word, path) => (word >> (12 + (path - 1) * 2)) & 3;
export const withSolid = (word, path, value) => cell.withSolid(word, path, value);

/** a number box that takes "$2F" / "2F" / "47" and calls onCommit(number) when the person presses Enter or leaves the box;
 *  `min`, `max` limit it (the box turns red when the typed number does not fit) */
export function numberFieldValue(input, parse, min, max) {
  const n = parse(input.value);
  const ok = Number.isFinite(n) && n >= min && n <= max;
  input.setAttribute('aria-invalid', String(!ok));
  return ok ? n : null;
}

/** A small note for a screen: "this file is saved as a .wide file because ..." - or nothing when an ordinary Mega Drive file can hold it.
 *  (The Save window says the same, worked out by the server.) */
export function wideNote(res, what) {
  const reasons = wideReasons[res.kind](res);
  if (!reasons.length) return null;
  return h('div', { class: 'note wide', title: 'The game reads these files; SonLVL and the ROM project only read the ordinary ones.' },
    h('strong', {}, what + ' will be saved as a .wide file: '), reasons.join('; ') + '.');
}

/** A way to choose a palette line when a palette can have any number of them: buttons while there are 8 lines or fewer, else a number box
 *  with - and +.  Next to it the 16 colours of the line (magenta for a line the palette does not have: the game draws it that way too). */
export function lineChooser(current, onPick, id = 'line-chooser') {
  const lines = count.paletteLines(paletteRes());
  const box = h('span', { class: 'line-chooser', id });
  if (lines <= 8) {
    box.append(segmented(Array.from({ length: lines }, (_, i) => [i, String(i)]), current, onPick));
  } else {
    const input = h('input', { type: 'number', min: 0, max: MAX.paletteLines - 1, step: 1, value: String(current), id: id + '-number', 'aria-label': 'Palette line' });
    const go = (n) => { if (Number.isInteger(n) && n >= 0 && n < MAX.paletteLines) onPick(n); else input.value = String(current); };
    input.addEventListener('change', () => go(parseInt(input.value, 10)));
    box.append(h('button', { type: 'button', class: 'small', title: 'The line before', disabled: current <= 0, onclick: () => go(current - 1) }, '\u2212'), input,
      h('button', { type: 'button', class: 'small', title: 'The next line', disabled: current >= lines - 1, onclick: () => go(current + 1) }, '+'),
      h('span', { class: 'small muted' }, 'of ' + lines));
  }
  box.append(h('span', { class: 'swatch-strip', title: 'The 16 colours of this palette line' },
    ...lineColours(current).map((c) => h('i', { style: { background: 'rgb(' + c.join(',') + ')' } }))));
  if (current >= lines) box.append(h('span', { class: 'small warn' }, 'This palette has only ' + lines + ' lines: the game draws this line magenta.'));
  return box;
}
