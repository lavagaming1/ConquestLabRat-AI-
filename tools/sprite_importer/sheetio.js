// Reading the game's sheets into the editor, and turning the editor's sheet back into files for the server to save.
import * as api from './api.js';
import { shelfPack } from './atlas.js';
import { parseStep, stepToJson } from './animplayer.js';
import { decodeImage, encodePng, paste } from './dom.js';
import { cropPicture, darkenPicture, newPicture } from './pixels.js';
import { changed, clearOriginUndo, makeFrame, naturalCompare, problems, state, toast } from './store.js';

const KNOWN_KEYS = new Set(['image', 'night_image', 'cave_image', 'frames']);

// ---- starting points -----------------------------------------------------------------------------------------------------------
/** an empty new sheet */
export function startNew() {
  Object.assign(state, {
    dir: state.dir || 'objects', name: '', existing: null, frames: [], extra: {}, anims: null, selected: [], activeId: null, animSelected: 0, lastSave: null,
    night: { mode: 'same', amount: 55 },
  });
  clearOriginUndo();
  changed('sheet', false);
}

async function loadSheetFiles(root, dir, name) {
  const doc = await api.gameFile(root, dir, name + '.json');
  if (!doc || typeof doc.frames !== 'object') throw new Error(root + '/' + dir + '/' + name + '.json is not a sheet');
  const png = await api.gameFile(root, dir, doc.image);
  if (!png) throw new Error('the picture ' + doc.image + ' is missing');
  const atlas = await decodeImage(png);
  let night = null;
  if (doc.night_image) {
    const nightPng = await api.gameFile(root, dir, doc.night_image);
    if (nightPng) night = await decodeImage(nightPng);
  }
  let cave = null;
  if (doc.cave_image) {
    const cavePng = await api.gameFile(root, dir, doc.cave_image);
    if (cavePng) cave = await decodeImage(cavePng);
  }
  return { doc, atlas, night, cave };
}

function cutFrame(sheet, name) {
  const f = sheet.doc.frames[name];
  const rect = { x: f.x, y: f.y, w: f.w, h: f.h };
  if (!(rect.w > 0 && rect.h > 0 && rect.x >= 0 && rect.y >= 0 && rect.x + rect.w <= sheet.atlas.width && rect.y + rect.h <= sheet.atlas.height)) return null;
  return {
    picture: cropPicture(sheet.atlas, rect), ox: f.ox, oy: f.oy,
    night: sheet.night && rect.x + rect.w <= sheet.night.width && rect.y + rect.h <= sheet.night.height ? cropPicture(sheet.night, rect) : null,
    cave: sheet.cave && rect.x + rect.w <= sheet.cave.width && rect.y + rect.h <= sheet.cave.height ? cropPicture(sheet.cave, rect) : null,
  };
}

/** Open a sheet of the game (from: 'original' = the one in assets/, 'custom' = your version in assets_custom/) for editing. */
export async function openSheet(key, from) {
  const entry = state.info.sheets.find((s) => s.key === key);
  if (!entry) throw new Error('there is no sheet ' + key);
  const [dir, name] = key.split('/');
  const base = await loadSheetFiles(from === 'custom' ? 'assets_custom' : 'assets', dir, name);
  const original = from === 'original' ? base : entry.original ? await loadSheetFiles('assets', dir, name) : null;
  const frames = [];
  const skipped = [];
  for (const frameName of Object.keys(base.doc.frames).sort(naturalCompare)) {
    const mine = cutFrame(base, frameName);
    if (!mine) { skipped.push(frameName); continue; }
    const theirs = original && original.doc.frames[frameName] ? cutFrame(original, frameName) : null;
    frames.push(makeFrame({
      name: frameName, picture: mine.picture, ox: mine.ox, oy: mine.oy, night: mine.night, cave: mine.cave,
      fixed: !!(original && original.doc.frames[frameName]),
      orig: theirs,
    }));
  }
  if (skipped.length) toast('These frames lie outside their picture and were left out: ' + skipped.join(', '), 'error');
  const anims = await loadAnimations(dir, name, from, entry);
  if (anims) {                                   // frames the file shows that this sheet does not have: they belong to another sheet (spring_anims.json also plays spring_h)
    const own = new Set(frames.map((f) => f.name));
    for (const a of anims.list) for (const s of a.steps) if (!own.has(s.frame)) anims.foreign.add(s.frame);
  }
  Object.assign(state, {
    dir, name, existing: { key, from, hasOriginal: entry.original, hasCustom: entry.custom }, frames,
    extra: Object.fromEntries(Object.entries(base.doc).filter(([k]) => !KNOWN_KEYS.has(k))),
    anims, selected: frames.length ? [frames[0].id] : [], activeId: frames.length ? frames[0].id : null, animSelected: 0, lastSave: null, night: { mode: 'same', amount: 55 },
  });
  clearOriginUndo();
  changed('sheet', false);
}

async function loadAnimations(dir, name, from, entry) {
  const file = name + '_anims.json';
  // (only ask for files the server says exist: a missing file would show up as a 404 in the browser's console)
  const doc = (from === 'custom' && entry.anims_custom ? await api.gameFile('assets_custom', dir, file) : null)
    || (entry.anims_original ? await api.gameFile('assets', dir, file) : null);
  return doc ? animsFromJson(doc) : null;
}

// ---- animations: *_anims.json <-> what the editor edits ----------------------------------------------------------------------
export function animsFromJson(doc) {
  const comments = {};
  const list = [];
  for (const [name, spec] of Object.entries(doc)) {
    if (name.startsWith('_')) { comments[name] = spec; continue; }
    const extra = {};
    for (const [k, v] of Object.entries(spec)) if (!['ticks', 'frames', 'loop', 'loop_from', 'then', 'speed_driven'].includes(k)) extra[k] = v;
    list.push({
      name, ticks: spec.ticks === undefined ? null : spec.ticks, loop: spec.loop === undefined ? 'repeat' : spec.loop,
      loopFrom: spec.loop_from === undefined ? null : spec.loop_from, then: spec.then || '', speedDriven: !!spec.speed_driven,
      steps: spec.frames.map(parseStep), extra,
    });
  }
  return { list, comments, touched: false, foreign: new Set() };
}

export function animsToJson(anims) {
  const doc = { ...anims.comments };
  for (const a of anims.list) {
    const spec = {};
    if (a.ticks !== null) spec.ticks = a.ticks;
    spec.frames = a.steps.flatMap(stepToJson);
    if (a.loop !== 'repeat') spec.loop = a.loop;
    if (a.loopFrom) spec.loop_from = a.loopFrom;
    if (a.then) spec.then = a.then;
    if (a.speedDriven) spec.speed_driven = true;
    Object.assign(spec, a.extra);
    doc[a.name] = spec;
  }
  return doc;
}

export function newAnimation(name, frame) {
  return { name, ticks: 6, loop: 'repeat', loopFrom: null, then: '', speedDriven: false, steps: frame ? [{ frame, count: 1, ticks: null }] : [], extra: {} };
}

// ---- saving ------------------------------------------------------------------------------------------------------------------
/** the night picture of a frame, or null when it has none (then the day picture is used at night, too) */
function nightPicture(frame) {
  if (frame.night) return frame.night;
  if (frame.mine && state.night.mode === 'darker') return darkenPicture(frame.picture, state.night.amount / 100);
  return null;
}

/** Everything the server needs: { dir, name, files, remove } plus facts for the "what will be written" summary. */
export async function buildPayload() {
  const frames = state.frames;
  const nights = frames.map(nightPicture);
  const useNight = nights.some((n) => n !== null);
  const caves = frames.map((f) => f.cave || null);     // (no "darker" option here: a picture you bring in is drawn in its own colours in the cave)
  const useCave = caves.some((c) => c !== null);
  const packed = shelfPack(frames.map((f) => ({ name: f.name, w: f.picture.width, h: f.picture.height })), 1024, 1);
  const day = newPicture(packed.width, packed.height);
  const night = useNight ? newPicture(packed.width, packed.height) : null;
  const cave = useCave ? newPicture(packed.width, packed.height) : null;
  const table = {};
  frames.forEach((f, i) => {
    const at = packed.places[f.name];
    paste(day, f.picture, at.x, at.y);
    if (night) paste(night, nights[i] || f.picture, at.x, at.y);
    if (cave) paste(cave, caves[i] || f.picture, at.x, at.y);
    table[f.name] = { x: at.x, y: at.y, w: f.picture.width, h: f.picture.height, ox: f.ox, oy: f.oy };
  });
  const name = state.name;
  const doc = { image: name + '.png' };
  if (useNight) doc.night_image = name + '.night.png';
  if (useCave) doc.cave_image = name + '.cave.png';
  doc.frames = table;
  Object.assign(doc, state.extra);
  const files = { [name + '.png']: await encodePng(day), [name + '.json']: JSON.stringify(doc) };
  if (night) files[name + '.night.png'] = await encodePng(night);
  if (cave) files[name + '.cave.png'] = await encodePng(cave);
  const remove = [];
  if (state.anims && state.anims.touched) {
    if (state.anims.list.length) files[name + '_anims.json'] = JSON.stringify(animsToJson(state.anims));
    else remove.push(name + '_anims.json');
  }
  return { payload: { dir: state.dir, name, files, remove }, facts: { width: packed.width, height: packed.height, night: useNight, cave: useCave, frames: frames.length } };
}

/** The picture the saved atlas will have (without PNG encoding) - for the preview on the save tab. */
export function atlasPreview() {
  const packed = shelfPack(state.frames.map((f) => ({ name: f.name, w: f.picture.width, h: f.picture.height })), 1024, 1);
  const day = newPicture(packed.width, packed.height);
  for (const f of state.frames) paste(day, f.picture, packed.places[f.name].x, packed.places[f.name].y);
  return day;
}

export async function saveSheet() {
  const list = problems();
  if (list.length) throw new Error(list[0].text);
  const { payload, facts } = await buildPayload();
  const result = await api.save(payload);
  state.info = await api.info();
  const entry = state.info.sheets.find((s) => s.key === state.dir + '/' + state.name);
  state.existing = { key: state.dir + '/' + state.name, from: 'custom', hasOriginal: !!(entry && entry.original), hasCustom: true };
  if (!state.existing.hasOriginal) for (const f of state.frames) { f.fixed = false; f.orig = null; }
  if (state.anims) state.anims.touched = false;
  state.lastSave = { files: result.saved, facts, key: state.existing.key };
  state.dirty = false;
  changed('sheet', false);
  return result;
}

export async function removeMyVersion(key) {
  const [dir, name] = key.split('/');
  await api.revert(dir, name);
  state.info = await api.info();
  if (state.existing && state.existing.key === key) {
    const entry = state.info.sheets.find((s) => s.key === key);
    if (entry) await openSheet(key, 'original');
    else startNew();
  }
  changed('sheet', false);
}

