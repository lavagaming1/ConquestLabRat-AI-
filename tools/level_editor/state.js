// The state of the page: the level data (a Workspace), the undo history, what is selected, and a small event bus the views listen to.
import { EditError, History } from './history.js';

export const app = {
  ws: null,                    // model.js Workspace (the zone that is open)
  zoneList: [],                // the zones the page can open: [{ key, number, name }] in the order of levels.py (the server's /api/info)
  history: new History(),
  levelKey: null,
  palettePath: null,           // the palette the pictures are drawn with (and the palette tab edits)
  tab: 'layout',
  hex: true,                   // numbers as $2F (true) or 47 (false)
  snapColours: false,          // the Palettes screen: round every colour to one the Mega Drive can show (false = any colour)
  animFrame: 0,                // which picture the animated tiles (the sand) show: 0-3, or -1 for the placeholder art that is in Tiles.bin
  sel: { tile: 0, block: 0, chunk: 0, shape: 1, slot: 0, colour: 1, colourLine: 0, colourIndex: 1 },
  gfx: null,                   // gfx.js, rebuilt when the level or palette changes
  clipboard: { tile: null, layout: null, chunk: null, shape: null, colour: null, line: null },   // colour = [r, g, b], line = 48 numbers
  col: {                       // the collision view (collview.js): every screen has its own path (0 = off, 1, 2) and look, the rest is shared
    layout: { path: 0, look: 'colours' }, chunks: { path: 1, look: 'over' }, blocks: { path: 0, look: 'over' },
    backdrop: 'level', showOff: true,
  },
  jump: null,                  // the tab that was just opened by a 'goto' (so it can scroll to what it was sent to show)
  actions: {},                 // functions main.js offers the other screens (openZone ...), so they need not import main.js
};

const listeners = new Map();
export function on(name, fn) {
  if (!listeners.has(name)) listeners.set(name, new Set());
  listeners.get(name).add(fn);
  return () => listeners.get(name).delete(fn);
}
export function emit(name, data) {
  for (const fn of listeners.get(name) || []) fn(data);
}

export const level = () => app.ws.level(app.levelKey);
export const paletteRes = () => app.ws.res.palette[app.palettePath];

/** a number as the person wants to read it: $2F or 47 */
export function num(n, width = 2) {
  return app.hex ? '$' + n.toString(16).toUpperCase().padStart(width, '0') : String(n);
}

/** a number the person typed: "$2F", "0x2F", "47" (decimal, or hex when the page shows hex) -> number, or NaN */
export function parseNum(text) {
  const t = String(text).trim();
  if (!t) return NaN;
  if (/^\$[0-9a-f]+$/i.test(t)) return parseInt(t.slice(1), 16);
  if (/^0x[0-9a-f]+$/i.test(t)) return parseInt(t.slice(2), 16);
  if (app.hex ? /^[0-9a-f]+$/i.test(t) : /^[0-9]+$/.test(t)) return parseInt(t, app.hex ? 16 : 10);
  return NaN;
}

// ---- toasts -----------------------------------------------------------------------------------------------------------------------
export function toast(message, kind = 'info', ms = 4000) {
  const box = document.getElementById('toasts');
  if (!box) return;
  const el = document.createElement('div');
  el.className = 'toast ' + kind;
  el.textContent = message;
  box.append(el);
  setTimeout(() => el.remove(), kind === 'bad' ? Math.max(ms, 7000) : ms);
}

/** runs an edit as one undo step; a refusal (EditError) is shown as a message instead of an exception */
export function edit(label, fn) {
  try {
    return app.history.run(label, fn);
  } catch (err) {
    if (err instanceof EditError) { toast(err.message, 'warn'); return undefined; }
    throw err;
  }
}
