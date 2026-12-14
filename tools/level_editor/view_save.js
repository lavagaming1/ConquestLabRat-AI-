// The SAVE window: which files will be written, which of them need the PC game's ".wide" format (and why), what is wrong (if anything),
// and the way back to the game's original files.
//
// Before you press Save the window asks the editor's server what a save WOULD do (a dry run: nothing is written).  The server uses the very
// same checks as the real save, so a problem is shown here, with its reason, instead of after you pressed the button.
import * as api from './api.js';
import { button, clear, h } from './dom.js';
import { app, emit, toast } from './state.js';
import { findProblems, wideReasons } from './model.js';

const KIND_NAMES = {
  tiles: 'Tiles (the art)', blocks: 'Blocks', chunks: 'Chunks', layout: 'Level layout (all four layers)', colind: 'Which shape each block has',
  palette: 'Palette', collision: 'Collision shapes', rings: 'Ring positions', settings: 'FGF / BGB settings',
};
const baseName = (p) => p.split('/').pop();

/** a resource the way it was when the editor loaded it (its saved state, with the same name) */
const asLoaded = (res) => (res ? { kind: res.kind, path: res.path, ...res.orig } : res);

/** what is wrong with each level NOW that was not wrong when the editor opened it (problems the original files had do not count) */
export function newProblems(ws) {
  const out = [], loadedCollision = asLoaded(ws.collision);
  for (const lv of ws.levels) {
    const was = new Set(findProblems({
      tiles: asLoaded(lv.tiles), blocks: asLoaded(lv.blocks), chunks: asLoaded(lv.chunks), layout: asLoaded(lv.layout),
      colind: asLoaded(lv.colind), palette: asLoaded(lv.palette),
    }, loadedCollision));
    const fresh = findProblems(lv, ws.collision).filter((p) => !was.has(p));
    if (fresh.length) out.push([lv.name, fresh]);
  }
  return out;
}

/** the files the game is reading from data_custom/ right now: [{ kind, name, paths, res }] */
function customFiles(ws) {
  const out = [];
  let settings = null;
  for (const res of ws.allResources()) {
    if (res.source !== 'custom') continue;
    if (res.kind === 'settings') {                           // all the levels' FGF / BGB settings live in ONE file
      settings = settings || { kind: 'settings', name: 'FGF / BGB settings (layers.json - the settings of every level of the game)', paths: ['layers.json'], res };
      continue;
    }
    out.push({ kind: res.kind, name: res.kind === 'collision' ? 'Collision shapes (3 files, shared by the whole game)' : baseName(res.path), paths: res.kind === 'collision' ? res.paths : [res.path], res });
  }
  if (settings) out.push(settings);
  return out;
}

/** why a file will be a .wide file, as the client's own check sees it ([] = an ordinary file holds it) */
const localReasons = (res) => (wideReasons[res.kind] || (() => []))(res);

export function openSaveDialog() {
  const dlg = document.getElementById('dialog');
  if (!app.ws) return;
  // check = what the server says a save would do: 'busy' while we wait, 'ok' ({ saved, wide }), or 'error' (the reason the save would be refused)
  const state = { busy: false, error: '', saved: null, confirmRevert: false, picked: null, check: { status: 'idle', saved: [], wide: {}, error: '' }, checkId: 0 };

  function users(res) {
    if (res.kind === 'collision') return 'every level of the game';
    const names = app.ws.levelsUsing(res).map((l) => l.name);
    return names.length ? names.join(', ') : '-';
  }

  /** why this file is saved as a .wide file: the server's answer when it has given one, else the client's own check */
  function reasonsOf(res) {
    if (state.check.status !== 'ok') return localReasons(res);
    const paths = res.kind === 'collision' ? res.paths : [res.path];
    for (const p of paths) if (state.check.wide[p]) return state.check.wide[p];
    return [];
  }

  async function runCheck() {
    const id = ++state.checkId, ws = app.ws;
    if (!ws.changed().length) { state.check = { status: 'idle', saved: [], wide: {}, error: '' }; return; }
    state.check = { status: 'busy', saved: [], wide: {}, error: '' };
    try {
      const result = await api.check(ws.payload());
      if (id !== state.checkId || !dlg.open) return;
      state.check = { status: 'ok', saved: result.saved || [], wide: result.wide || {}, error: '' };
    } catch (err) {
      if (id !== state.checkId || !dlg.open) return;
      state.check = { status: 'error', saved: [], wide: {}, error: err.message };
    }
    render();
  }

  function render() {
    const ws = app.ws, changed = ws.changed(), bad = newProblems(ws);
    clear(dlg);
    dlg.append(h('h2', {}, state.saved ? 'Saved' : 'Save your changes'));

    if (state.saved) {
      dlg.append(h('p', { class: 'note good' }, state.saved.length + ' file' + (state.saved.length === 1 ? '' : 's') + ' written. Start the game as usual: it reads data_custom/ first.'),
        h('ul', { class: 'filelist', id: 'saved-list' }, state.saved.map((p) => h('li', {}, h('span', { class: 'mono' }, p)))),
        h('p', { class: 'muted small' }, 'The version that was there before is kept next to each file as <name>.previous. To use the game\'s own files again, use "Go back to the originals" below.'));
    } else if (!changed.length) {
      dlg.append(h('p', {}, 'Nothing has changed since the editor opened (or since the last save).'));
    } else {
      const wideFiles = changed.map((res) => [res, reasonsOf(res)]).filter(([, reasons]) => reasons.length);
      dlg.append(h('p', {}, 'These files will be written into ', h('code', {}, 'data_custom/'), '. The game\'s own ', h('code', {}, 'data/'), ' folder is never touched.'),
        h('ul', { class: 'filelist', id: 'save-list' }, changed.map((res) => {
          const reasons = reasonsOf(res);
          return h('li', {},
            h('strong', {}, res.kind === 'collision' ? 'Collision shapes' : res.kind === 'settings' ? 'layers.json (' + res.gameKey + ')' : baseName(res.path)),
            h('span', { class: 'tag' }, KIND_NAMES[res.kind]),
            reasons.length ? h('span', { class: 'tag wide', title: 'Saved as a .wide file: ' + reasons.join('; ') }, '.wide') : null,
            h('span', { class: 'muted small' }, 'used by: ' + users(res)),
            res.source === 'custom' ? h('span', { class: 'tag', title: 'There already is an edited copy of this file in data_custom/; it is replaced (the old one is kept as .previous)' }, 'replaces your earlier edit') : h('span', { class: 'tag' }, 'new'));
        })));
      if (wideFiles.length) {
        dlg.append(h('div', { class: 'note wide', id: 'save-wide' },
          h('strong', {}, wideFiles.length + ' of these ' + (wideFiles.length === 1 ? 'file does' : 'files do') + ' not fit a Mega Drive file, so ' + (wideFiles.length === 1 ? 'it is' : 'they are') + ' saved in the PC game\'s ".wide" format:'),
          h('ul', {}, wideFiles.map(([res, reasons]) => h('li', {}, h('strong', {}, (res.kind === 'collision' ? 'Collision shapes' : baseName(res.path)) + '.wide'), ' - ' + reasons.join('; ') + '.'))),
          h('p', { class: 'small' }, 'The game reads these. SonLVL and the ROM project only read the ordinary files, so keep a level inside the Mega Drive limits if it must still work there. When a file fits the limits again, saving writes the ordinary file and puts the .wide one aside (as .previous).')));
      }
      if (changed.some((r) => r.kind === 'collision')) dlg.append(h('p', { class: 'note warn' }, 'You changed collision shapes. They are shared: every zone and level reads these same files, so the change shows up everywhere those shapes are used.'));
      if (changed.some((r) => r.kind === 'tiles')) dlg.append(h('p', { class: 'muted small' }, 'Tiles are compressed again when they are saved (KosinskiM, the format the ROM uses). The pictures are exactly what you see; the bytes of the file can differ from the original even for tiles you did not touch.'));
      if (changed.some((r) => r.kind === 'settings')) dlg.append(h('p', { class: 'muted small' }, 'The FGF / BGB settings are saved in data_custom/layers.json (one small text file for the whole game, you can open it in any text editor).'));
      if (bad.length) {
        dlg.append(h('div', { class: 'note bad', id: 'save-problems' }, h('strong', {}, 'This would break a level, so it cannot be saved yet:'),
          h('ul', {}, bad.map(([name, list]) => h('li', {}, name + ': ' + list.join('; '))))));
      }
      if (state.check.status === 'busy') dlg.append(h('p', { class: 'muted small', id: 'save-checking' }, 'Checking what a save would do...'));
      if (state.check.status === 'error') dlg.append(h('div', { class: 'note bad', id: 'save-check-error' }, h('strong', {}, 'A save would be refused: '), state.check.error));
      if (state.error) dlg.append(h('div', { class: 'note bad', id: 'save-error' }, state.error));
    }

    // the way back
    const mine = customFiles(ws);
    const back = h('details', { id: 'save-revert', open: !!state.confirmRevert });
    back.append(h('summary', {}, 'Go back to the originals'));
    if (!mine.length) back.append(h('p', { class: 'muted small' }, 'Nothing is edited in data_custom/ for this zone: the game already uses its own files.'));
    else {
      state.picked = state.picked || new Set(mine.map((_, i) => i));
      back.append(h('p', { class: 'small muted' }, 'These edited files exist in data_custom/. Deleting one makes the game use its own original again. Unsaved changes in the editor are thrown away too.'),
        h('ul', { class: 'filelist' }, mine.map((f, i) => h('li', {},
          h('input', { type: 'checkbox', checked: state.picked.has(i), 'aria-label': 'Go back: ' + f.name, onchange: (e) => { if (e.target.checked) state.picked.add(i); else state.picked.delete(i); } }),
          h('strong', {}, f.name), h('span', { class: 'tag' }, KIND_NAMES[f.kind]), f.res.wide ? h('span', { class: 'tag wide' }, '.wide') : null))));
      back.append(state.confirmRevert
        ? h('div', { class: 'row' }, h('span', { class: 'bad' }, 'Delete the edited copies of the ticked files?'),
          button('Yes, delete them', async () => {
            const paths = [...new Set(mine.filter((_, i) => state.picked.has(i)).flatMap((f) => f.paths))];
            if (!paths.length) { state.confirmRevert = false; render(); return; }
            try {
              await api.revert(paths);
              await app.actions.openZone(ws.zone, app.levelKey);
              emit('reloaded');
              dlg.close();
              toast('The game uses its own files again for ' + paths.length + ' file' + (paths.length === 1 ? '' : 's') + '.', 'good');
            } catch (err) { state.error = err.message; state.confirmRevert = false; render(); }
          }, { class: 'danger', id: 'revert-yes' }),
          button('No', () => { state.confirmRevert = false; render(); }))
        : h('div', { class: 'row' }, button('Go back to the originals...', () => { state.confirmRevert = true; render(); }, { class: 'danger', id: 'revert-start' })));
    }
    dlg.append(back);

    const buttons = h('div', { class: 'buttons' });
    buttons.append(button(state.saved || !changed.length ? 'Close' : 'Cancel', () => dlg.close(), { id: 'save-close' }));
    if (!state.saved && changed.length) {
      const wait = state.check.status === 'busy' || state.check.status === 'idle';
      buttons.append(button(state.busy ? 'Saving...' : 'Save ' + changed.length + ' file' + (changed.length === 1 ? '' : 's'), async () => {
        const written = changed.slice(), wideNow = new Map(written.map((res) => [res, reasonsOf(res).length > 0]));
        state.busy = true; state.error = ''; render();
        try {
          const result = await api.save(ws.payload());
          ws.markSaved();
          for (const [res, wide] of wideNow) res.wide = wide;       // (the editor now knows which of its files are .wide files)
          state.saved = result.saved;
          emit('saved');
        } catch (err) { state.error = err.message; }
        state.busy = false;
        render();
      }, { class: 'primary', id: 'save-go', disabled: state.busy || bad.length > 0 || wait || state.check.status === 'error' }));
    }
    dlg.append(buttons);
  }

  runCheck();                                              // (starts the question to the server; the window is drawn right away and again when the answer is there)
  render();
  if (!dlg.open) dlg.showModal();
}
