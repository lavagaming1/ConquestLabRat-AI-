// The editor page: header, tabs, shortcuts, opening the level, saving.
import * as api from './api.js';
import { clear, h, select } from './dom.js';
import { Workspace, count, isChanged } from './model.js';
import { Gfx } from './gfx.js';
import { app, emit, level, num, on, paletteRes, toast } from './state.js';
import { mountLayout } from './view_layout.js';
import { mountChunks } from './view_chunks.js';
import { mountBlocks } from './view_blocks.js';
import { mountTiles } from './view_tiles.js';
import { mountCollision } from './view_collision.js';
import { mountPalette } from './view_palette.js';
import { openSaveDialog } from './view_save.js';

const $ = (id) => document.getElementById(id);
const TABS = [['layout', 'Level layout'], ['chunks', 'Chunks'], ['blocks', 'Blocks'], ['tiles', 'Tiles'], ['collision', 'Collision'], ['palette', 'Palettes']];
const views = {};

// ---- the level ---------------------------------------------------------------------------------------------------------------------
export function buildGfx() {
  const lv = level();
  app.gfx = new Gfx(app.ws, lv, paletteRes(), app.animFrame);
}

export function setLevel(key, palettePath = null) {
  app.levelKey = key;
  const lv = level();
  app.palettePath = palettePath || lv.palette.path;
  app.sel.tile = Math.min(app.sel.tile, count.tiles(lv.tiles) - 1);
  app.sel.block = Math.min(app.sel.block, count.blocks(lv.blocks) - 1);
  app.sel.chunk = Math.min(app.sel.chunk, count.chunks(lv.chunks) - 1);
  buildGfx();
  fillHeader();
  showBanner();
  emit('level');
  refreshActive();
}

function showBanner() {
  const b = $('banner');
  const lv = level();
  const notes = [...app.ws.warnings];
  if (lv.problems.length) notes.push('This level already has problems in the original files: ' + lv.problems.join('; ') + ' (the editor still lets you save other changes)');
  b.hidden = !notes.length;
  b.className = 'banner' + (lv.problems.length ? '' : '');
  b.textContent = notes.join('   |   ');
}

// ---- header ------------------------------------------------------------------------------------------------------------------------
const baseName = (p) => p.split('/').pop();

/** the zone box: every zone with a folder and an S3KLVL.ini, in the order of levels.py, with its zone number (hex or decimal, like the rest of the page) */
function fillZones() {
  const box = clear($('zone-select'));
  for (const z of app.zoneList) {
    const number = z.number === null ? '' : num(z.number, 2) + '  ';
    box.append(h('option', { value: z.key, selected: z.key === app.ws.zone }, number + z.key + (z.name !== z.key ? ' - ' + z.name : '')));
  }
  box.disabled = app.zoneList.length < 2;
}

function fillHeader() {
  const ws = app.ws;
  fillZones();
  clear($('level-select'));
  for (const lv of ws.levels) {
    const marks = [lv.gameKey ? 'the game plays this one' : null, lv.problems.length ? 'has problems' : null].filter(Boolean);
    $('level-select').append(h('option', { value: lv.key, selected: lv.key === app.levelKey }, lv.name + (marks.length ? '  (' + marks.join(', ') + ')' : '')));
  }
  clear($('palette-select'));
  for (const p of Object.values(ws.res.palette)) {
    const mine = p === level().palette ? '  - this level\'s' : '';
    $('palette-select').append(h('option', { value: p.path, selected: p.path === app.palettePath }, baseName(p.path) + mine + (isChanged(p) ? '  ●' : '')));
  }
  const anim = ws.animatedTiles(level().tiles);
  clear($('anim-select'));
  $('anim-select').disabled = !anim.length;
  $('anim-select').append(h('option', { value: '-1', selected: app.animFrame < 0 }, 'placeholder art'));
  for (let i = 0; i < (anim.length ? anim[0].pictures.length : 0); i++) $('anim-select').append(h('option', { value: String(i), selected: i === app.animFrame }, 'picture ' + (i + 1)));
  $('hex-select').value = app.hex ? 'hex' : 'dec';
  syncButtons();
}

function syncButtons() {
  const hist = app.history;
  $('btn-undo').disabled = !hist.canUndo;
  $('btn-redo').disabled = !hist.canRedo;
  $('btn-undo').title = hist.canUndo ? 'Undo: ' + hist.undoLabel + ' (Ctrl+Z)' : 'Nothing to undo';
  $('btn-redo').title = hist.canRedo ? 'Redo: ' + hist.redoLabel + ' (Ctrl+Y)' : 'Nothing to redo';
  const changed = app.ws ? app.ws.changed().length : 0;
  $('btn-save').textContent = changed ? 'Save… (' + changed + ' file' + (changed === 1 ? '' : 's') + ')' : 'Save…';
  document.title = (changed ? '● ' : '') + 'Level editor';
}

// ---- tabs ----------------------------------------------------------------------------------------------------------------------------
export function goTo(tab) {
  app.tab = tab;
  for (const [name] of TABS) $('view-' + name).hidden = name !== tab;
  renderTabs();
  views[tab].show();
}

function renderTabs() {
  const nav = clear($('steps'));
  const lv = level();
  for (const [name, label] of TABS) {
    const counts = {
      chunks: count.chunks(lv.chunks), blocks: count.blocks(lv.blocks), tiles: count.tiles(lv.tiles),
      collision: count.shapes(app.ws.collision), palette: count.paletteLines(paletteRes()),          // (shapes, palette lines)
    };
    // the files each screen edits (the layout screen also has the rings and the FGF / BGB settings)
    const edited = {
      layout: [lv.layout, lv.rings, lv.settings], chunks: [lv.chunks], blocks: [lv.blocks], tiles: [lv.tiles],
      collision: [app.ws.collision, lv.colind], palette: [paletteRes()],
    }[name];
    nav.append(h('button', { type: 'button', role: 'tab', 'aria-selected': String(app.tab === name), onclick: () => goTo(name) },
      label, counts[name] !== undefined ? h('span', { class: 'count' }, String(counts[name])) : null,
      edited.some((res) => res && isChanged(res)) ? h('span', { class: 'flag', title: 'You changed something here (not saved yet)' }, '●') : null));
  }
}

function refreshActive() {
  renderTabs();
  syncButtons();
  const view = views[app.tab];
  if (view) view.show();
}

// ---- editing events -----------------------------------------------------------------------------------------------------------------------
app.history.onChange(({ touched }) => {
  app.ws.rev++;
  if (app.gfx) app.gfx.invalidate(touched);
  if (touched.has(app.ws.res.palette[app.palettePath])) fillHeader();
  emit('change', touched);
  renderTabs();
  syncButtons();
  const view = views[app.tab];
  if (view && view.update) view.update(touched);
});

on('goto', ({ tab, sel }) => {
  Object.assign(app.sel, sel || {});
  app.jump = tab;                                    // (the screen it opens can tell it was sent here: it may scroll to what you asked for)
  goTo(tab);
  app.jump = null;
});

on('select', () => { const view = views[app.tab]; if (view && view.update) view.update(null); });

// ---- opening the zone -------------------------------------------------------------------------------------------------------------------
export async function openZone(name, keepLevel = null) {
  const data = await api.zone(name);
  app.ws = new Workspace(data);
  app.history.clear();
  const key = (keepLevel && app.ws.levels.find((l) => l.key === keepLevel)) ? keepLevel : (app.ws.levels.find((l) => l.gameKey) || app.ws.levels[0]).key;
  setLevel(key);
}

async function boot() {
  let info;
  try {
    info = await api.info();
  } catch (err) {
    $('banner').hidden = false;
    $('banner').className = 'banner bad';
    $('banner').textContent = err.message;
    return;
  }
  app.sel.tile = app.sel.block = app.sel.chunk = 1;
  app.zoneList = info.zone_list || info.zones.map((key) => ({ key, number: null, name: key }));       // (an older server only sends the names)
  await openZone(info.zones[0]);                       // (the data first: the screens ask for it the moment they are built)
  views.layout = mountLayout($('view-layout'));
  views.chunks = mountChunks($('view-chunks'));
  views.blocks = mountBlocks($('view-blocks'));
  views.tiles = mountTiles($('view-tiles'));
  views.collision = mountCollision($('view-collision'));
  views.palette = mountPalette($('view-palette'));
  goTo('layout');
}

// ---- header events ------------------------------------------------------------------------------------------------------------------------
$('zone-select').addEventListener('change', async (e) => {
  const box = e.target, name = box.value, open = app.ws.zone;
  const changed = app.ws.changed();
  if (name === open) return;
  if (changed.length) {                                // (opening another zone would throw these edits away: ask for a save or an undo first)
    box.value = open;
    toast('This zone has changes that are not saved (' + changed.length + ' file' + (changed.length === 1 ? '' : 's') + '): save them (Ctrl+S) or undo them (Ctrl+Z) before you open another zone.', 'warn', 7000);
    return;
  }
  try {
    await openZone(name);
  } catch (err) {
    box.value = open;
    toast(err.message, 'bad');
  }
});
$('level-select').addEventListener('change', (e) => setLevel(e.target.value));
$('palette-select').addEventListener('change', (e) => { app.palettePath = e.target.value; buildGfx(); emit('level'); refreshActive(); });
$('anim-select').addEventListener('change', (e) => { app.animFrame = parseInt(e.target.value, 10); app.gfx.setAnimFrame(app.animFrame); refreshActive(); });
$('hex-select').addEventListener('change', (e) => { app.hex = e.target.value === 'hex'; fillZones(); emit('level'); refreshActive(); });
$('btn-undo').addEventListener('click', () => app.history.undo());
$('btn-redo').addEventListener('click', () => app.history.redo());
$('btn-save').addEventListener('click', () => openSaveDialog());
$('btn-quit').addEventListener('click', async () => {
  if (app.ws && app.ws.changed().length && !window.confirm('You have changes that are not saved yet. Close the editor anyway?')) return;
  try { await api.quit(); } catch (err) { /* it is closing */ }
  document.body.innerHTML = '<p style="padding:24px">The editor is closed. You can close this tab.</p>';
});

window.addEventListener('keydown', (e) => {
  const typing = /^(INPUT|SELECT|TEXTAREA)$/.test((e.target.tagName || '')) && e.target.type !== 'checkbox' && e.target.type !== 'button';
  if ((e.ctrlKey || e.metaKey) && !e.altKey) {
    const key = e.key.toLowerCase();
    if (key === 's') { e.preventDefault(); openSaveDialog(); return; }
    if (typing) return;
    if (key === 'z') { e.preventDefault(); if (e.shiftKey) app.history.redo(); else app.history.undo(); return; }
    if (key === 'y') { e.preventDefault(); app.history.redo(); return; }
  }
  if (typing || e.altKey) return;
  const view = views[app.tab];
  if (e.ctrlKey || e.metaKey) {                                           // copy / cut / paste (and select all) are for the screen that has something to do with them
    if (/^[cxva]$/i.test(e.key) && view && view.shortcut && view.shortcut(e)) e.preventDefault();
    return;
  }
  if (view && view.key && view.key(e)) e.preventDefault();
});

// A stray Ctrl+A selects the text of the whole page.  Pressing the mouse on a canvas would then start dragging that selection, and the browser cancels the stroke (or the
// selection rectangle) that was meant.  A canvas is for drawing, not for dragging, so the drag never starts.
document.addEventListener('dragstart', (e) => { if (e.target instanceof HTMLCanvasElement) e.preventDefault(); });

window.addEventListener('beforeunload', (e) => {
  if (app.ws && app.ws.changed().length) { e.preventDefault(); e.returnValue = ''; }
});

on('saved', () => { fillHeader(); renderTabs(); syncButtons(); });
on('reloaded', () => { fillHeader(); showBanner(); renderTabs(); syncButtons(); });

app.actions.openZone = openZone;
app.actions.setLevel = setLevel;
window.__editor = { app, goTo, setLevel, openZone };       // (the browser tests look at the state through this)
boot().catch((err) => { toast(err.message, 'bad'); console.error(err); });
