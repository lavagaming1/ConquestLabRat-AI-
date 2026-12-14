// The importer page: header, tabs, drag & drop - and the four views (one file each).
import * as api from './api.js';
import { clear, h } from './dom.js';
import { changed, onChange, problems, state, toast, NAME_RE } from './store.js';
import { openFiles } from './sources.js';
import { openSheet, startNew } from './sheetio.js';
import { mountPictures } from './view_pictures.js';
import { mountFrames } from './view_frames.js';
import { mountAnims } from './view_anims.js';
import { mountSave } from './view_save.js';

const $ = (id) => document.getElementById(id);
const STEPS = [['pictures', '1  Pictures'], ['frames', '2  Frames'], ['anims', '3  Animations'], ['save', '4  Save']];
const views = {};

// ---- tabs -----------------------------------------------------------------------------------------------------------------------
export function goTo(step) {
  state.step = step;
  for (const [name] of STEPS) $('view-' + name).hidden = name !== step;
  renderSteps();
  views[step].render();
}

function renderSteps() {
  const bad = new Set(state.frames.length ? problems().map((p) => p.step) : []);            // (no red dots on a page that is still empty)
  const nav = clear($('steps'));
  for (const [name, label] of STEPS) {
    const count = name === 'frames' ? state.frames.length : name === 'anims' && state.anims ? state.anims.list.length : null;
    nav.append(h('button', { type: 'button', role: 'tab', 'aria-selected': String(state.step === name), onclick: () => goTo(name) },
      label, count !== null ? h('span', { class: 'count' }, String(count)) : null,
      bad.has(name) && name !== 'pictures' ? h('span', { class: 'flag', title: 'Something here needs fixing before you can save' }, '●') : null));
  }
}

// ---- header ---------------------------------------------------------------------------------------------------------------------
function fillStartMenu() {
  const select = clear($('start'));
  select.append(h('option', { value: 'new' }, 'A new, empty sheet'));
  const game = h('optgroup', { label: 'Re-draw one of the game\'s own sheets' });
  const mine = h('optgroup', { label: 'Continue with my own (assets_custom/)' });
  for (const s of state.info.sheets) {
    if (s.original) game.append(h('option', { value: 'sheet:' + s.key + ':original' }, s.key + '  (' + s.frames + ' frames' + (s.custom ? ', you changed it' : '') + ')'));
    if (s.custom) mine.append(h('option', { value: 'sheet:' + s.key + ':custom' }, s.key + (s.original ? '  - my version' : '') + '  (' + s.frames + ' frames)'));
  }
  if (game.children.length) select.append(game);
  if (mine.children.length) select.append(mine);
  syncStartMenu();
}

function syncStartMenu() {
  const value = state.existing ? 'sheet:' + state.existing.key + ':' + state.existing.from : 'new';
  if ([...$('start').options].some((o) => o.value === value)) $('start').value = value;
  else $('start').value = state.existing ? [...$('start').options].find((o) => o.value.startsWith('sheet:' + state.existing.key))?.value || 'new' : 'new';
}

function fillDirMenu() {
  const dirs = [...new Set(['objects', ...state.info.sheets.map((s) => s.dir)])];
  const select = clear($('sheet-dir'));
  for (const d of dirs) select.append(h('option', { value: d }, d));
  select.value = state.dir;
}

function syncHeader() {
  const name = $('sheet-name'), dir = $('sheet-dir');
  if (document.activeElement !== name) name.value = state.name;
  name.readOnly = !!state.existing;
  name.title = state.existing ? 'The name of a sheet that already exists cannot change - the game looks it up by this name' : 'The file name of the new sheet: letters, digits and _';
  name.setAttribute('aria-invalid', String(!!state.name && !NAME_RE.test(state.name)));
  dir.disabled = !!state.existing;
  if (dir.value !== state.dir) dir.value = state.dir;
  syncStartMenu();
}

async function confirmDiscard() {
  return !state.dirty || window.confirm('You have changes that are not saved yet. Throw them away?');
}

async function chooseStart(value) {
  if (!(await confirmDiscard())) { syncStartMenu(); return; }
  try {
    if (value === 'new') startNew();
    else { const [, key, from] = value.split(':'); await openSheet(key, from); toast('Opened ' + key + ' (' + state.frames.length + ' frames).', 'good'); }
    state.dirty = false;
    goTo(value === 'new' ? 'pictures' : 'frames');
  } catch (err) {
    toast(err.message, 'error');
    syncStartMenu();
  }
}

// ---- start ----------------------------------------------------------------------------------------------------------------------
async function boot() {
  try {
    state.info = await api.info();
  } catch (err) {
    document.querySelector('main').append(h('div', { class: 'note bad' }, h('strong', {}, 'The importer is not running. '), err.message));
    return;
  }
  fillStartMenu();
  fillDirMenu();
  views.pictures = mountPictures($('view-pictures'), goTo);
  views.frames = mountFrames($('view-frames'), goTo);
  views.anims = mountAnims($('view-anims'), goTo);
  views.save = mountSave($('view-save'), goTo, { refreshStartMenu: () => { fillStartMenu(); fillDirMenu(); syncHeader(); } });

  $('start').addEventListener('change', () => chooseStart($('start').value));
  $('sheet-name').addEventListener('input', () => { state.name = $('sheet-name').value.trim(); syncHeader(); changed('name'); });
  $('sheet-dir').addEventListener('change', () => { state.dir = $('sheet-dir').value; changed('name'); });
  $('btn-save').addEventListener('click', () => goTo('save'));
  $('btn-quit').addEventListener('click', async () => {
    if (!(await confirmDiscard())) return;
    state.dirty = false;
    try { await api.quit(); } catch (err) { /* already gone */ }
    document.body.replaceChildren(h('main', {}, h('div', { class: 'note good' }, h('strong', {}, 'The importer has stopped. '), 'You can close this tab. Your saved sheets are in the assets_custom folder; start the game as usual.')));
  });
  onChange(() => { syncHeader(); renderSteps(); });

  // drag & drop of pictures anywhere on the page
  let depth = 0;
  const hasFiles = (e) => e.dataTransfer && [...e.dataTransfer.types].includes('Files');
  window.addEventListener('dragenter', (e) => { if (hasFiles(e)) { depth++; $('drop').hidden = false; } });
  window.addEventListener('dragleave', (e) => { if (hasFiles(e) && --depth <= 0) { depth = 0; $('drop').hidden = true; } });
  window.addEventListener('dragover', (e) => { if (hasFiles(e)) e.preventDefault(); });
  window.addEventListener('drop', async (e) => {
    if (!hasFiles(e)) return;
    e.preventDefault();
    depth = 0;
    $('drop').hidden = true;
    goTo('pictures');
    await openFiles(e.dataTransfer.files);
  });
  window.addEventListener('beforeunload', (e) => { if (state.dirty) { e.preventDefault(); e.returnValue = ''; } });

  syncHeader();
  goTo('pictures');
}

boot();
