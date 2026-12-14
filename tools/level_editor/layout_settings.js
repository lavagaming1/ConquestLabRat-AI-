// The game settings of a layer of a level: FGF and BGB (switched on or off, how they scroll, how they repeat, how see-through they are, scroll
// bands) and what the game does with an object that is BEHIND FGF or BEHIND the high-priority tiles of the foreground (the white figure).
// The game reads them from levels.py (`layers=dict(...)`) and from data_custom/layers.json - this panel edits the second one.
// (engine/layers.py has the whole story.)  The panel is built once and only its values are updated, so typing in a box is never interrupted.
import { button, checkbox, h, setValue } from './dom.js';
import { app, edit, level, toast } from './state.js';
import { BANDS, LAYER_TITLES, SETTING_NUMBER_LIMIT, freshSettings, isChanged } from './model.js';
import * as ops from './ops.js';

const NUMBERS = [
  ['scroll_x', 'Scroll X', 'How far the layer moves sideways when the camera moves.  1 = like the foreground, 0.5 = half as fast (it is far away), 0 = it stays on the screen, 2 = faster (it is close), a negative number = the other way.'],
  ['scroll_y', 'Scroll Y', 'The same, up and down.'],
  ['auto_x', 'Drift X', 'Pixels the layer drifts sideways by itself every frame (0.5 = one pixel every two frames).  Clouds, fog, rain ...'],
  ['auto_y', 'Drift Y', 'Pixels the layer drifts up or down by itself every frame.'],
];

const INFO = {
  fgf: 'FGF is drawn in front of the foreground.',
  bgb: 'BGB is drawn behind the background and shows through its see-through (colour 0) pixels.',
  fg: 'The foreground is what you play on, so its position and scrolling are not settings.  Here you only choose what the game does with an object that is '
    + 'BEHIND one of its high-priority tiles (a sand fall, the front of a tunnel).',
};
const SILHOUETTE_TIP = {
  fg: 'On: an object or a ring that is behind a high-priority tile of the foreground shows up on that tile as a white shape - the trick the Shadow Sonic object did '
    + 'on the Mega Drive, for every object.  Off: it is simply hidden.  (One object can opt out with `silhouette = False` in its code.)',
  fgf: 'On: an object or a ring that is behind FGF shows up on it as a white shape.  Off: it is simply hidden.  (One object can opt out with `silhouette = False` in its code.)',
};

export function createLayerSettings() {
  let which = 'fgf';
  const el = h('div', { class: 'settings-panel', id: 'layer-settings' });
  const title = h('h2');
  const info = h('p', { class: 'small muted' });
  const body = h('div');
  const settings = () => level().settings;

  function set(key, value) {
    const s = settings();
    if (!s) return;
    edit('Change the ' + LAYER_TITLES[which] + ' setting "' + key + '"', (tx) => ops.setLayerSetting(tx, s, which, key, value));
  }

  // ---- the settings of the layer itself (FGF, BGB) ------------------------------------------------------------------------------------------
  const enabled = checkbox('Draw this layer in the game', false, (c) => set('enabled', c),
    'Off: the game does not draw this layer at all (its picture stays in the level files).  The editor always shows it.');
  const repeatX = checkbox('Repeat sideways', false, (c) => set('repeat_x', c), 'A small picture is repeated left and right so it covers the whole level.');
  const repeatY = checkbox('Repeat up and down', false, (c) => set('repeat_y', c), 'A small picture is repeated up and down so it covers the whole level.');
  const over = checkbox('Draw over Sonic and the objects', true, (c) => set('over_objects', c),
    'On: the layer is drawn over Sonic, the objects and the rings.  Off: right over the foreground, but BEHIND the objects.');
  const numberInputs = {};
  const numberRows = NUMBERS.map(([key, label, tip]) => {
    const input = h('input', { type: 'number', step: 0.05, min: -SETTING_NUMBER_LIMIT, max: SETTING_NUMBER_LIMIT, id: 'setting-' + key, 'aria-label': label, title: tip });
    input.addEventListener('change', () => {
      const n = parseFloat(input.value);
      const ok = Number.isFinite(n) && Math.abs(n) <= SETTING_NUMBER_LIMIT;
      input.setAttribute('aria-invalid', String(!ok));
      if (!ok) { toast(label + ' has to be a number between -' + SETTING_NUMBER_LIMIT + ' and ' + SETTING_NUMBER_LIMIT + '.', 'warn'); return; }
      set(key, n);
    });
    numberInputs[key] = input;
    return h('label', { class: 'inline', title: tip }, label, input);
  });
  const opacity = h('input', { type: 'range', min: 0, max: 255, step: 1, id: 'setting-opacity', 'aria-label': 'Opacity' });
  const opacityText = h('span', { class: 'small muted' });
  opacity.addEventListener('input', () => { opacityText.textContent = opacity.value + ' / 255'; });
  opacity.addEventListener('change', () => set('opacity', parseInt(opacity.value, 10)));
  const layerBox = h('div', { id: 'settings-layer' },
    h('div', { class: 'row' }, enabled),
    h('div', { class: 'row' }, numberRows[0], numberRows[1]),
    h('div', { class: 'row' }, numberRows[2], numberRows[3]),
    h('div', { class: 'row' }, repeatX, repeatY),
    h('div', { class: 'row' }, h('label', { class: 'inline', title: 'How solid the layer is: 255 = solid, 0 = invisible.  A fog over the level is about 100.' }, 'Opacity', opacity, opacityText)),
    h('div', { class: 'row', id: 'settings-over' }, over));

  // ---- scroll bands --------------------------------------------------------------------------------------------------------------------------
  const bandList = h('div', { id: 'band-list', class: 'band-list' });
  const bandNote = h('p', { class: 'small muted', id: 'band-note' });
  let bandRows = [];                                    // [{ row, height, scroll, auto, lines, up, down }] one per band (rebuilt when the number of bands changes)

  function bandNumber(input, label, index, key, allowEmpty) {
    const text = input.value.trim();
    if (text === '' && allowEmpty) { input.setAttribute('aria-invalid', 'false'); return null; }
    const n = key === 'height' ? Number(text) : parseFloat(text);
    const ok = key === 'height' ? (Number.isInteger(n) && n >= 1 && n <= BANDS.maxHeight) : (Number.isFinite(n) && Math.abs(n) <= SETTING_NUMBER_LIMIT);
    input.setAttribute('aria-invalid', String(!ok));
    if (!ok) {
      toast('Band ' + (index + 1) + ': ' + label + (key === 'height' ? ' has to be a whole number of lines from 1 to ' + BANDS.maxHeight + '.'
        : ' has to be a number between -' + SETTING_NUMBER_LIMIT + ' and ' + SETTING_NUMBER_LIMIT + ' (or empty: like the layer).'), 'warn');
      return undefined;
    }
    return n;
  }

  function buildBandRows(count) {
    bandRows = [];
    bandList.replaceChildren();
    for (let i = 0; i < count; i++) {
      const height = h('input', { type: 'number', min: 1, max: BANDS.maxHeight, step: 1, id: 'band-height-' + i, 'aria-label': 'Height of band ' + (i + 1) + ' in lines',
        title: 'How many lines tall this strip of the layer is (the layer\'s own pixels).' });
      const scroll = h('input', { type: 'number', step: 0.05, min: -SETTING_NUMBER_LIMIT, max: SETTING_NUMBER_LIMIT, id: 'band-scroll-' + i, 'aria-label': 'Scroll X of band ' + (i + 1),
        title: 'How far this strip moves sideways when the camera moves (1 = like the foreground, 0 = it stands still on the screen).  Empty = like the layer.' });
      const auto = h('input', { type: 'number', step: 0.05, min: -SETTING_NUMBER_LIMIT, max: SETTING_NUMBER_LIMIT, id: 'band-auto-' + i, 'aria-label': 'Drift X of band ' + (i + 1),
        title: 'Pixels per frame this strip drifts sideways by itself.  Empty = like the layer.' });
      const lines = h('span', { class: 'small muted band-lines' });
      const change = (input, label, key, allowEmpty) => input.addEventListener('change', () => {
        const s = settings();
        const value = bandNumber(input, label, i, key, allowEmpty);
        if (!s || value === undefined) return;
        edit('Change ' + label + ' of band ' + (i + 1) + ' of the ' + LAYER_TITLES[which] + ' layer', (tx) => ops.setBand(tx, s, which, i, key, value));
      });
      change(height, 'the height', 'height', false);
      change(scroll, 'Scroll X', 'scroll_x', true);
      change(auto, 'Drift X', 'auto_x', true);
      const move = (to) => () => {
        const s = settings();
        if (s) edit('Move band ' + (i + 1) + ' of the ' + LAYER_TITLES[which] + ' layer', (tx) => ops.moveBand(tx, s, which, i, to));
      };
      const up = button('\u2191', move(i - 1), { id: 'band-up-' + i, class: 'small', title: 'Move this band up (it covers lines nearer the top of the layer)', 'aria-label': 'Move band ' + (i + 1) + ' up' });
      const down = button('\u2193', move(i + 1), { id: 'band-down-' + i, class: 'small', title: 'Move this band down', 'aria-label': 'Move band ' + (i + 1) + ' down' });
      const del = button('\u2715', () => {
        const s = settings();
        if (s) edit('Remove band ' + (i + 1) + ' of the ' + LAYER_TITLES[which] + ' layer', (tx) => ops.removeBand(tx, s, which, i));
      }, { id: 'band-delete-' + i, class: 'small', title: 'Remove this band', 'aria-label': 'Remove band ' + (i + 1) });
      const row = h('div', { class: 'band', id: 'band-' + i },
        h('div', { class: 'row tight' }, h('strong', {}, 'Band ' + (i + 1)), lines, h('span', { class: 'band-buttons' }, up, down, del)),
        h('div', { class: 'row tight' }, h('label', { class: 'inline small' }, 'Height', height), h('label', { class: 'inline small' }, 'Scroll X', scroll),
          h('label', { class: 'inline small' }, 'Drift X', auto)));
      bandList.append(row);
      bandRows.push({ row, height, scroll, auto, lines, up, down });
    }
  }

  function syncBands(mine) {
    const list = mine.bands || [];
    if (bandRows.length !== list.length) buildBandRows(list.length);           // (the boxes only show numbers: FGF and BGB can use the same ones)
    let top = 0;
    list.forEach((band, i) => {
      const r = bandRows[i];
      setValue(r.height, band.height);
      setValue(r.scroll, 'scroll_x' in band ? band.scroll_x : '');
      setValue(r.auto, 'auto_x' in band ? band.auto_x : '');
      r.scroll.placeholder = String(mine.scroll_x);
      r.auto.placeholder = String(mine.auto_x);
      for (const input of [r.height, r.scroll, r.auto]) if (document.activeElement !== input) input.setAttribute('aria-invalid', 'false');
      r.lines.textContent = 'lines ' + top + ' - ' + (top + band.height - 1);
      r.up.disabled = i === 0;
      r.down.disabled = i === list.length - 1;
      top += band.height;
    });
    const layout = level().layout;
    const lines = (layout[which + 'H'] || 0) * 128;
    bandNote.textContent = !list.length
      ? 'No bands: the layer moves as one picture, with the Scroll and Drift above.'
      : !lines ? 'This level has no ' + LAYER_TITLES[which] + ' picture yet: add the layer first (the bands cut it from its top line down).'
      : top < lines ? 'Below the last band (lines ' + top + ' - ' + (lines - 1) + ') the layer moves with its own Scroll X and Drift X above.  (The layer is ' + lines + ' lines tall.)'
        : top === lines ? 'The bands fill the whole layer (' + lines + ' lines).'
          : 'The bands add up to ' + top + ' lines but the layer is only ' + lines + ' lines tall: what sticks out is ignored.';
    addBand.disabled = list.length >= BANDS.max;
    clearBands.disabled = list.length === 0;
  }

  const addBand = button('Add a band', () => {
    const s = settings();
    if (s) edit('Add a scroll band to the ' + LAYER_TITLES[which] + ' layer', (tx) => ops.addBand(tx, s, which));
  }, { id: 'band-add', title: 'Adds a strip of 32 lines at the bottom of the list; then type its height and speed' });
  const clearBands = button('Remove all bands', () => {
    const s = settings();
    if (s) edit('Remove all scroll bands of the ' + LAYER_TITLES[which] + ' layer', (tx) => ops.setBands(tx, s, which, []));
  }, { id: 'band-clear', title: 'The layer moves as one picture again' });
  const bandsBox = h('div', { id: 'settings-bands' },
    h('h3', {}, 'Scroll bands'),
    h('p', { class: 'small muted' }, 'Cut the layer into strips, from its top line down, that each move sideways at a speed of their own - like the background\'s strips.  '
      + 'Scroll X 0 and Drift X 0 make a strip stand still on the screen; a negative Scroll X moves it the other way.  Leave Scroll X or Drift X empty to use the layer\'s own.'),
    bandList, bandNote,
    h('div', { class: 'row' }, addBand, clearBands));

  // ---- the white figure (FG, FGF) ------------------------------------------------------------------------------------------------------------
  const silhouette = checkbox('Objects behind it show up as a white shape', true, (c) => set('silhouette', c), '');
  const silOpacity = h('input', { type: 'range', min: 0, max: 255, step: 1, id: 'setting-silhouette_opacity', 'aria-label': 'Opacity of the white shape' });
  const silText = h('span', { class: 'small muted' });
  silOpacity.addEventListener('input', () => { silText.textContent = silOpacity.value + ' / 255'; });
  silOpacity.addEventListener('change', () => set('silhouette_opacity', parseInt(silOpacity.value, 10)));
  const silBox = h('div', { id: 'settings-silhouette' },
    h('h3', {}, 'Objects behind this layer'),
    h('div', { class: 'row' }, silhouette),
    h('div', { class: 'row' }, h('label', { class: 'inline', title: 'How solid the white shape is: 255 = pure white.  (On a see-through layer the layer\'s own opacity counts too.)' },
      'White shape opacity', silOpacity, silText)));

  const reset = button('Back to the defaults', () => {
    const s = settings();
    if (!s) return;
    edit('Reset the ' + LAYER_TITLES[which] + ' settings', (tx) => { for (const [key, value] of Object.entries(freshSettings(which))) ops.setLayerSetting(tx, s, which, key, value); });
  }, { id: 'settings-reset', title: 'Puts every setting of this layer back to what the game uses when nobody has changed anything' });

  body.append(layerBox, bandsBox, silBox, h('div', { class: 'row' }, reset));
  el.append(title, info, body);

  function sync() {
    const s = settings();
    title.textContent = 'Game settings of the ' + LAYER_TITLES[which] + ' layer';
    body.hidden = !s;
    if (!s) {
      info.textContent = 'The game does not play this level (it is not in levels.py), so there are no settings to edit here.  The layer\'s picture is still saved with the level.';
      return;
    }
    const mine = s[which];
    const changed = isChanged(s);
    info.textContent = INFO[which]
      + '  These settings are saved with the level in data_custom/layers.json'
      + (changed ? ' (changed, not saved yet).' : s.source === 'custom' ? ' (they are saved there now).' : ' (now they are the defaults or what levels.py says).');
    const extra = which !== 'fg';
    layerBox.hidden = !extra;
    bandsBox.hidden = !extra;
    silBox.hidden = which === 'bgb';
    if (extra) {
      enabled.input.checked = mine.enabled;
      repeatX.input.checked = mine.repeat_x;
      repeatY.input.checked = mine.repeat_y;
      over.input.checked = mine.over_objects !== false;
      el.querySelector('#settings-over').hidden = which !== 'fgf';
      for (const [key] of NUMBERS) { setValue(numberInputs[key], mine[key]); numberInputs[key].setAttribute('aria-invalid', 'false'); }
      if (document.activeElement !== opacity) opacity.value = String(mine.opacity);
      opacityText.textContent = mine.opacity + ' / 255';
      syncBands(mine);
    }
    if (which !== 'bgb') {
      silhouette.input.checked = mine.silhouette !== false;
      silhouette.title = silhouette.input.title = SILHOUETTE_TIP[which];
      if (document.activeElement !== silOpacity) silOpacity.value = String(mine.silhouette_opacity);
      silText.textContent = mine.silhouette_opacity + ' / 255';
    }
  }

  return {
    el,
    /** shows the settings of 'fgf', 'bgb' or 'fg' */
    show(layer) { which = layer; sync(); },
    sync,
    get layer() { return which; },
  };
}

export const settingsAvailable = () => !!(app.ws && level().settings);
