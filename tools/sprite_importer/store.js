// The one place that holds everything the page knows: the sheet being made, the pictures that were opened, the options.
// The views (view_*.js) read `state`, change it, and call changed() so that the parts of the page that show it redraw.

export const NAME_RE = /^[A-Za-z0-9_]{1,48}$/;        // a sheet name   (the same rule as tools/sprite_importer.py)
export const FRAME_RE = /^[A-Za-z0-9_]{1,60}(@[0-9]{1,3})?$/;   // a frame name.  "@1" at the end = the same frame in palette line 1: the game's own sheets (spring, tonbo ...) have those
export const ANIM_RE = /^[A-Za-z0-9_]{1,64}$/;        // an animation name

export const state = {
  info: null,              // what the server told us: { root, custom_dir, sheets: [...] }
  step: 'pictures',        // which tab is showing: pictures | frames | anims | save
  // ---- the sheet being made ----
  dir: 'objects',          // the folder below assets/ it belongs to
  name: '',                // the sheet's name (the file name without .png / .json)
  existing: null,          // null = a new sheet.  Otherwise { key, from: 'original' | 'custom', hasOriginal, hasCustom } - the sheet it was opened from
  frames: [],              // [{ id, name, picture, ox, oy, fixed, orig, night, cave, mine }]  see makeFrame()
  extra: {},               // the other keys of an opened sheet's json (Sonic's "legacy" list ...) - written back unchanged
  anims: null,             // null = no animation file yet, otherwise { list: [...], comments: {...}, touched: false, foreign: Set }  see sheetio.js
  night: { mode: 'same', amount: 55 },   // what the night picture of the pictures YOU bring in looks like: same | darker
  // ---- the pictures that were opened ----
  sources: [],             // see sources.js
  active: 0,               // the source shown in the viewer
  options: { scale: 100, smooth: false, trim: false, naming: 'number', prefix: '' },
  pieces: [],              // what the sources are cut into right now (sources.js buildPieces)
  // ---- editing ----
  selected: [],            // ids of the selected frames
  activeId: null,          // the one of them the inspector shows
  animSelected: 0,         // index of the animation shown in the animation tab
  dirty: false,            // something was changed that is not saved yet
  lastSave: null,          // what the last save wrote
};

const listeners = new Set();
export function onChange(fn) { listeners.add(fn); }
/** Tell the views that something changed.  `what` says which part ('all' | 'frames' | 'sources' | 'pieces' | 'anims' | 'sheet'). */
export function changed(what = 'all', dirty = true) {
  if (dirty) state.dirty = true;
  for (const fn of listeners) fn(what);
}

// ---- messages -----------------------------------------------------------------------------------------------------------------
export function toast(text, kind = 'info') {
  const box = document.getElementById('toasts');
  const el = document.createElement('div');
  el.className = 'toast ' + kind;
  el.textContent = text;
  box.append(el);
  setTimeout(() => el.remove(), kind === 'error' ? 12000 : 4500);
  el.addEventListener('click', () => el.remove());
}

// ---- names --------------------------------------------------------------------------------------------------------------------
const collator = new Intl.Collator('en', { numeric: true, sensitivity: 'base' });
/** sorts like a person would: walk_2 before walk_10 */
export const naturalCompare = (a, b) => collator.compare(a, b);

/** a legal name made from anything ("My Sprite (2).png" -> "My_Sprite_2") */
export function sanitise(text, fallback = 'frame') {
  const cleaned = String(text).replace(/\.[A-Za-z0-9]+$/, '').replace(/[^A-Za-z0-9_]+/g, '_').replace(/^_+|_+$/g, '');
  return (cleaned || fallback).slice(0, 48);
}

export function frameNames() { return new Set(state.frames.map((f) => f.name)); }

/** `base` if it is free, otherwise base_2, base_3 ... */
export function uniqueName(base, taken = frameNames()) {
  if (!taken.has(base)) return base;
  let n = 2;
  while (taken.has(base + '_' + n)) n++;
  return base + '_' + n;
}

// ---- frames -------------------------------------------------------------------------------------------------------------------
let nextId = 1;

/**
 * A frame of the sheet:
 *   picture   the pixels {width, height, data}         ox, oy  where the object's position is inside the picture
 *   fixed     true for frames the game already has: their names cannot change (the game's code uses them)
 *   orig      the game's own picture of this frame ({picture, ox, oy, night, cave}) - to reset to, and to show as a ghost - or null
 *   night     the night version of the picture (same size) or null
 *   cave      the version in the cave's colours (same size) or null (stage 13: 17 of the game's sheets have one; a picture you bring in has none,
 *             and is drawn in its own colours in the cave)
 *   mine      true when the picture is one YOU brought in during this session (the night option applies to those)
 */
export function makeFrame(fields) {
  return { id: nextId++, fixed: false, orig: null, night: null, cave: null, mine: false, ...fields };
}

export const frameById = (id) => state.frames.find((f) => f.id === id) || null;
/** "up_0@1" is the palette-line-1 version of "up_0": the game's own sheets (spring, springvine, tonbo ...) have such pairs */
export const isVariantName = (name) => /@\d{1,3}$/.test(name);
/** the palette variants of a frame: up_0 -> [up_0@1] */
export function variantsOf(frame) {
  return state.frames.filter((o) => o !== frame && o.name.startsWith(frame.name) && /^@\d{1,3}$/.test(o.name.slice(frame.name.length)));
}
/** the frame the inspector shows: the one last clicked, if it is still selected - otherwise the last of the selection */
export function activeFrame() {
  const chosen = frameById(state.activeId);
  if (chosen && state.selected.includes(chosen.id)) return chosen;
  return state.selected.length ? frameById(state.selected[state.selected.length - 1]) : null;
}

export function defaultOrigin(width, height) {
  return [width >> 1, height >> 1];
}

/** the origin for a picture that replaces `frame`: the same relative place as the old picture's origin (feet stay feet) */
export function matchingOrigin(frame, picture) {
  const old = frame.orig || { picture: frame.picture, ox: frame.ox, oy: frame.oy };
  return [Math.round((old.ox / old.picture.width) * picture.width), Math.round((old.oy / old.picture.height) * picture.height)];
}

// ---- undo for the buttons that move many origins at once ------------------------------------------------------------------------
const originUndo = [];            // newest last: { label, saved: [[frame, ox, oy], ...] }
/** the origins of `frames` as they are right now - take it BEFORE a button changes them */
export const snapshotOrigins = (frames) => [...new Set(frames)].map((f) => [f, f.ox, f.oy]);
/** keep a snapshot, so that the change can be undone; `label` says what is undone ("moved 3 frames") */
export function rememberOrigins(label, saved) {
  originUndo.push({ label, saved });
  if (originUndo.length > 30) originUndo.shift();
}
/** what the next undo would take back, or null */
export const undoLabel = () => (originUndo.length ? originUndo[originUndo.length - 1].label : null);
/** puts the origins back that the last rememberOrigins() kept; returns its label, or null when there is nothing to undo */
export function undoOrigins() {
  const last = originUndo.pop();
  if (!last) return null;
  for (const [frame, ox, oy] of last.saved) if (state.frames.includes(frame)) { frame.ox = ox; frame.oy = oy; }
  return last.label;
}
export function clearOriginUndo() { originUndo.length = 0; }

// ---- what is wrong with the sheet right now ------------------------------------------------------------------------------------
/** [{ step: 'frames', text }] - everything that would make the save fail (the server checks the same things again) */
export function problems() {
  const out = [];
  const add = (step, text) => out.push({ step, text });
  if (!NAME_RE.test(state.name)) add('save', 'Give the sheet a name: 1 to 48 letters, digits or _ (it becomes the file name).');
  else if (!state.existing && state.info) {
    const same = state.info.sheets.find((s) => s.key === state.dir + '/' + state.name);
    if (same && same.original) add('save', 'The game already has a sheet called ' + same.key + '. Pick another name - or choose that sheet under "Start from" to re-draw it.');
    else if (same) add('save', 'You already have a sheet called ' + same.key + ' in assets_custom/. Choose it under "Start from" to continue with it, or pick another name.');
    else if ((state.info.anim_files || []).includes(state.dir + '/' + state.name)) add('save', 'The game already has animations called ' + state.dir + '/' + state.name + '_anims (several sheets share them). Pick another name.');
  }
  if (!state.frames.length) add('pictures', 'The sheet has no frames yet. Open a picture and cut it into pieces.');
  const seen = new Set();
  for (const f of state.frames) {
    if (!FRAME_RE.test(f.name)) add('frames', 'Frame "' + f.name + '": use 1 to 60 letters, digits or _ only.');
    else if (seen.has(f.name)) add('frames', 'Two frames are called "' + f.name + '".');
    seen.add(f.name);
  }
  if (state.anims) {
    const names = new Set(state.anims.list.map((a) => a.name));
    const used = new Set();
    const foreign = state.anims.foreign || new Set();      // frames of ANOTHER sheet that the game's animation file already shows (spring_anims.json plays spring_h's frames)
    for (const a of state.anims.list) {
      if (!ANIM_RE.test(a.name)) add('anims', 'Animation "' + a.name + '": use 1 to 64 letters, digits or _ only.');
      else if (used.has(a.name)) add('anims', 'Two animations are called "' + a.name + '".');
      used.add(a.name);
      if (!a.steps.length) add('anims', 'Animation "' + a.name + '" has no frames.');
      if (a.then && (!names.has(a.then) || a.then === a.name)) add('anims', 'Animation "' + a.name + '" continues with "' + a.then + '", which is not another animation here.');
      for (const s of a.steps) if (!seen.has(s.frame) && !foreign.has(s.frame)) { add('anims', 'Animation "' + a.name + '" shows "' + s.frame + '", which is not a frame of the sheet.'); break; }
    }
  }
  return out;
}
