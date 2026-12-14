// The PALETTES editor: as many lines of 16 colours as you like, and every colour can be any RGB colour (0-255 per channel).
// The Mega Drive had 4 lines and 8 shades per channel; a palette that fits those limits is still saved as an ordinary Palette.bin
// (so SonLVL and the ROM project can read it).  Anything bigger is saved as a .wide file that only the PC game reads.
//
//   "Mega Drive colours only" rounds every colour you pick to one the console could show - switch it on to stay compatible.
import { button, canvas, checkbox, checkerFill, clear, h, pixelContext } from './dom.js';
import { app, edit, level, num, paletteRes, toast } from './state.js';
import { count, genesisRgb, hexColour, isGenesisColour, linesUsed, nearestGenesis, snapToGenesis } from './model.js';
import { wideNote } from './shared.js';
import * as ops from './ops.js';

const PAGE_LINES = 16;                                     // lines shown at a time (a palette can have thousands)
const hex2 = (n) => n.toString(16).padStart(2, '0');
const wordText = (w) => '$' + (w & 0x0EEE).toString(16).toUpperCase().padStart(4, '0');
const clamp255 = (n) => Math.max(0, Math.min(255, Math.round(n)));

/** "$0E86", "E86", "0x0E86" -> the Mega Drive colour word, or null.  Odd digits are not possible on the Mega Drive; they are dropped. */
export function parseWord(text) {
  const t = String(text).trim().replace(/^(\$|0x)/i, '');
  if (!/^[0-9a-f]{3,4}$/i.test(t)) return null;
  return parseInt(t, 16) & 0x0EEE;
}

/** "#E8A030", "E8A030", "#EA3", "232, 160, 48" -> [r, g, b], or null */
export function parseWeb(text) {
  const t = String(text).trim();
  let m = /^#?([0-9a-f]{6})$/i.exec(t);
  if (m) return [0, 2, 4].map((o) => parseInt(m[1].slice(o, o + 2), 16));
  m = /^#([0-9a-f]{3})$/i.exec(t);
  if (m) return [...m[1]].map((d) => parseInt(d + d, 16));
  m = /^(\d{1,3})\s*[, ]\s*(\d{1,3})\s*[, ]\s*(\d{1,3})$/.exec(t);
  if (m) { const c = [+m[1], +m[2], +m[3]]; return c.every((v) => v <= 255) ? c : null; }
  return null;
}

/** a colour as the palette will really get it: whole numbers 0-255, and rounded to a Mega Drive colour when that is switched on */
export function fitColour([r, g, b]) {
  const c = [clamp255(r), clamp255(g), clamp255(b)];
  return app.snapColours ? snapToGenesis(...c) : c;
}

export function mountPalette(root) {
  root.classList.add('cols2');
  const v = { tx: null, page: 0, used: null, usedKey: '' };
  const index = () => app.sel.colourLine * 16 + app.sel.colourIndex;
  const colourAt = (i, pal = paletteRes()) => [pal.rgb[i * 3], pal.rgb[i * 3 + 1], pal.rgb[i * 3 + 2]];
  /** the colour as it was when the file was loaded, or null for a colour that did not exist then (a line that was added) */
  const savedAt = (i, pal = paletteRes()) => (i * 3 + 2 < pal.orig.rgb.length ? [pal.orig.rgb[i * 3], pal.orig.rgb[i * 3 + 1], pal.orig.rgb[i * 3 + 2]] : null);
  const isChanged = (i, pal = paletteRes()) => {
    const was = savedAt(i, pal), now = colourAt(i, pal);
    return !was || was[0] !== now[0] || was[1] !== now[1] || was[2] !== now[2];
  };
  const pages = () => Math.max(1, Math.ceil(count.paletteLines(paletteRes()) / PAGE_LINES));

  // ---- left: the colours -----------------------------------------------------------------------------------------------------------
  const title = h('h2');
  const usedBy = h('p', { class: 'muted small' });
  const wideBox = h('div', { id: 'palette-wide' });
  const pageBar = h('div', { class: 'row', id: 'palette-pages' });
  const gridBox = h('div', { id: 'palette-grid' });
  const lineHowMany = h('input', { type: 'number', min: 1, max: 256, step: 1, value: '1', id: 'line-count', class: 'num', 'aria-label': 'How many lines' });
  const lineBar = h('div', { class: 'row', id: 'palette-lines' },
    'Lines:', lineHowMany,
    button('Add black', () => addLines(false), { id: 'line-add-black', title: 'New lines at the end of the palette, all black' }),
    button('Add copies of this line', () => addLines(true), { id: 'line-add-copy', title: 'New lines at the end, each a copy of the selected line' }),
    button('Remove from the end', () => removeLines(), { id: 'line-remove', title: 'Takes lines away from the end of the palette (Undo brings them back)' }));
  const previewBox = h('div', { class: 'row', style: { alignItems: 'flex-start' } });
  root.append(h('div', { class: 'pane' }, title, usedBy, wideBox, pageBar, gridBox, lineBar,
    h('h3', {}, 'What it looks like'), previewBox,
    h('p', { class: 'muted small' }, 'The pictures use the palette picked at the top of the page. The first colour of every line (the crossed one) is see-through when the game draws a tile; the first colour of line 0 is also the colour of the empty background. A dot after a line number means the blocks this level draws use that line.')));

  // ---- right: the colour -----------------------------------------------------------------------------------------------------------
  const colourTitle = h('h2');
  const big = canvas(96, 48, 'pix');
  big.style.width = '192px'; big.style.height = '96px'; big.style.borderRadius = '6px'; big.style.border = '1px solid var(--line)';
  const snapBox = checkbox('Mega Drive colours only (8 shades per channel)', app.snapColours, (on) => { app.snapColours = on; toast(on ? 'Colours you pick are rounded to ones the Mega Drive can show.' : 'Any colour is allowed.', 'info', 2000); }, 'Round every colour you pick to one the console could show, so the palette stays an ordinary Palette.bin that SonLVL and the ROM can read');
  snapBox.input.id = 'colour-snap';
  const sliders = [];
  const sliderRows = ['Red', 'Green', 'Blue'].map((name, ch) => {
    const input = h('input', { type: 'range', min: 0, max: 255, step: 1, value: 0, 'aria-label': name, id: 'colour-' + name.toLowerCase(), style: { flex: 1 } });
    const out = h('input', { type: 'number', min: 0, max: 255, step: 1, value: 0, class: 'num', id: 'colour-' + name.toLowerCase() + '-number', 'aria-label': name + ' (0 to 255)', style: { width: '4.5em' } });
    input.addEventListener('input', () => { const c = colourAt(index()); c[ch] = +input.value; live(c); });
    input.addEventListener('change', endLive);
    out.addEventListener('change', () => { const n = parseInt(out.value, 10); if (!(n >= 0 && n <= 255)) { toast('A colour channel is a number from 0 to 255.', 'warn'); syncEditor(); return; } const c = colourAt(index()); c[ch] = n; setColour(c); });
    sliders.push({ input, out });
    return h('div', { class: 'row tight', style: { flexWrap: 'nowrap' } }, h('span', { style: { width: '44px' } }, name), input, out);
  });
  const webInput = h('input', { type: 'text', class: 'num', id: 'colour-web', 'aria-label': 'Colour as #RRGGBB', title: 'The colour as a web colour: #RRGGBB (or #RGB, or three numbers like 232, 160, 48)', style: { width: '8em' } });
  webInput.addEventListener('change', () => {
    const c = parseWeb(webInput.value);
    webInput.setAttribute('aria-invalid', String(c === null));
    if (c === null) { toast('Type the colour like #E8A030 (or three numbers 0-255 like 232, 160, 48).', 'warn'); return; }
    setColour(c);
  });
  const picker = h('input', { type: 'color', id: 'colour-picker', 'aria-label': 'Pick any colour' });
  picker.addEventListener('input', () => live(parseWeb(picker.value)));
  picker.addEventListener('change', endLive);
  const wordInput = h('input', { type: 'text', class: 'num', id: 'colour-word', 'aria-label': 'Mega Drive colour word', title: 'The colour as the Mega Drive stores it: $0BGR, each digit 0 2 4 6 8 A C E', style: { width: '6em' } });
  wordInput.addEventListener('change', () => {
    const w = parseWord(wordInput.value);
    wordInput.setAttribute('aria-invalid', String(w === null));
    if (w === null) { toast('Type the colour as 3 or 4 hex digits, blue-green-red, like $0E86.', 'warn'); return; }
    setColour(genesisRgb(w));
  });
  const info = h('div', { class: 'small muted', id: 'colour-info' });
  const fadeTo = h('input', { type: 'text', class: 'num', value: '0', id: 'fade-to', 'aria-label': 'Fade to colour number', style: { width: '3em' } });
  root.append(h('div', { class: 'pane' }, colourTitle,
    h('div', { class: 'stage center', style: { flex: 'none', minHeight: '0', marginBottom: '10px' } }, big),
    h('div', { class: 'row' }, snapBox),
    ...sliderRows,
    h('div', { class: 'row' }, 'Web colour', webInput, picker),
    h('div', { class: 'row' }, 'Mega Drive word', wordInput, h('span', { class: 'muted small' }, '(blue green red; rounds the colour)')),
    info,
    h('h3', {}, 'This colour'),
    h('div', { class: 'row' },
      button('Copy', () => { app.clipboard.colour = colourAt(index()); toast('Colour copied.', 'info', 1500); }, { id: 'colour-copy' }),
      button('Paste', () => { if (!app.clipboard.colour) { toast('Copy a colour first.', 'warn'); return; } setColour(app.clipboard.colour); }, { id: 'colour-paste' }),
      button('Back to the saved colour', () => { const was = savedAt(index()); if (!was) { toast('This colour is on a line that was added: there is no saved colour to go back to.', 'info'); return; } setColour(was); }, { id: 'colour-reset' })),
    h('h3', {}, 'This line (16 colours)'),
    h('div', { class: 'row' },
      button('Copy line', () => { app.clipboard.line = Array.from(paletteRes().rgb.slice(app.sel.colourLine * 48, app.sel.colourLine * 48 + 48)); toast('Line ' + app.sel.colourLine + ' copied.', 'info', 1500); }, { id: 'line-copy' }),
      button('Paste line', () => {
        if (!app.clipboard.line) { toast('Copy a line first.', 'warn'); return; }
        const L = app.sel.colourLine, line = app.clipboard.line;
        edit('Paste line ' + L, (tx) => { for (let i = 0; i < 16; i++) ops.setColour(tx, paletteRes(), L * 16 + i, fitColour(line.slice(i * 3, i * 3 + 3))); });
      }, { id: 'line-paste' })),
    h('div', { class: 'row' }, 'Fill the colours between this one and colour', fadeTo,
      button('Fade', () => fade(), { title: 'Makes a smooth ramp from this colour to the other one, on the same line (0 to F)', id: 'colour-fade' }))));

  // ---- editing -----------------------------------------------------------------------------------------------------------------------
  function setColour(rgb) {
    endLive();
    const c = fitColour(rgb), i = index();
    edit('Change colour ' + num(i), (tx) => ops.setColour(tx, paletteRes(), i, c));
  }

  /** while a slider is dragged: change the colour at once, but make it ONE undo step when the slider is let go */
  function live(rgb) {
    const pal = paletteRes(), i = index(), c = fitColour(rgb);
    if (!v.tx || v.tx.finished) v.tx = app.history.begin('Change colour ' + num(i));
    for (let k = 0; k < 3; k++) v.tx.set(pal, 'rgb', i * 3 + k, c[k]);
    app.gfx.invalidate(new Map([[pal, new Set([i])]]));
    drawGrid(); drawPreview(); syncEditor(false);
  }
  function endLive() {
    const tx = v.tx;
    v.tx = null;
    if (tx && !tx.finished) tx.commit();
  }

  function fade() {
    const to = parseInt(fadeTo.value, 16);
    const from = app.sel.colourIndex;
    if (!(to >= 0 && to <= 15) || to === from) { toast('Type another colour number from 0 to F (the ramp goes from this colour to that one).', 'warn'); return; }
    const L = app.sel.colourLine, pal = paletteRes();
    const a = colourAt(L * 16 + from), b = colourAt(L * 16 + to);
    const lo = Math.min(from, to), hi = Math.max(from, to);
    edit('Fade colours ' + num(L * 16 + from) + ' to ' + num(L * 16 + to), (tx) => {
      for (let i = lo + 1; i < hi; i++) {
        const t = (i - from) / (to - from);
        ops.setColour(tx, pal, L * 16 + i, fitColour(a.map((x, k) => x + (b[k] - x) * t)));
      }
    });
  }

  function selectLine(L) {
    const lines = count.paletteLines(paletteRes());
    app.sel.colourLine = Math.max(0, Math.min(lines - 1, L));
    v.page = Math.floor(app.sel.colourLine / PAGE_LINES);
  }

  function howMany() {
    const n = parseInt(lineHowMany.value, 10);
    return Number.isInteger(n) && n >= 1 ? n : 1;
  }

  function addLines(copy) {
    endLive();
    const pal = paletteRes(), n = howMany(), from = copy ? app.sel.colourLine : null;
    const first = edit('Add ' + n + ' palette line' + (n === 1 ? '' : 's'), (tx) => ops.addPaletteLines(tx, pal, n, from));
    if (first === undefined) return;
    selectLine(first);
    app.sel.colourIndex = Math.min(app.sel.colourIndex, 15);
    update();
    toast(n + ' new line' + (n === 1 ? '' : 's') + ' (from line ' + first + ').  Blocks and tiles can use them now.', 'good');
  }

  function removeLines() {
    endLive();
    const pal = paletteRes(), lines = count.paletteLines(pal);
    const n = Math.min(howMany(), lines - 1);
    if (n < 1) { toast('A palette needs at least one line.', 'warn'); return; }
    const used = linesUsed(level()), stillUsed = [];
    for (let L = lines - n; L < lines; L++) if (used.has(L)) stillUsed.push(L);
    const done = edit('Remove ' + n + ' palette line' + (n === 1 ? '' : 's'), (tx) => ops.removeLastPaletteLines(tx, pal, n));
    if (done === undefined && count.paletteLines(pal) === lines) return;
    selectLine(app.sel.colourLine);
    update();
    toast(stillUsed.length ? 'Removed - but this level\'s blocks still use line' + (stillUsed.length === 1 ? ' ' : 's ') + stillUsed.join(', ') + ': the game draws those magenta (Undo brings the lines back).' : n + ' line' + (n === 1 ? '' : 's') + ' removed from the end.', stillUsed.length ? 'warn' : 'good');
  }

  // ---- drawing -----------------------------------------------------------------------------------------------------------------------
  /** which lines the blocks of this level use (remembered until the next edit) */
  function usedLines() {
    const key = app.ws.rev + '|' + app.levelKey;
    if (v.used === null || v.usedKey !== key) { v.used = linesUsed(level()); v.usedKey = key; }
    return v.used;
  }

  function drawPages() {
    clear(pageBar);
    const lines = count.paletteLines(paletteRes()), total = pages();
    pageBar.hidden = total < 2;
    if (total < 2) return;
    const first = v.page * PAGE_LINES, last = Math.min(lines, first + PAGE_LINES) - 1;
    const go = h('input', { type: 'number', min: 0, max: lines - 1, step: 1, value: String(app.sel.colourLine), class: 'num', id: 'palette-goto', 'aria-label': 'Go to line', style: { width: '5em' } });
    go.addEventListener('change', () => { const n = parseInt(go.value, 10); if (!(n >= 0 && n < lines)) { toast('This palette has the lines 0 to ' + (lines - 1) + '.', 'warn'); go.value = String(app.sel.colourLine); return; } endLive(); selectLine(n); update(); });
    pageBar.append(
      button('◀', () => { endLive(); v.page = Math.max(0, v.page - 1); update(); }, { id: 'palette-prev', disabled: v.page === 0, title: 'The 16 lines before' }),
      h('span', { class: 'small', id: 'palette-range' }, 'Lines ' + first + ' - ' + last + ' of ' + lines),
      button('▶', () => { endLive(); v.page = Math.min(total - 1, v.page + 1); update(); }, { id: 'palette-next', disabled: v.page >= total - 1, title: 'The 16 lines after' }),
      h('span', { class: 'small muted' }, 'Go to line'), go);
  }

  function drawGrid() {
    const pal = paletteRes(), lines = count.paletteLines(pal), used = usedLines();
    clear(gridBox);
    const first = v.page * PAGE_LINES, last = Math.min(lines, first + PAGE_LINES);
    for (let L = first; L < last; L++) {
      const row = h('div', { class: 'swatches', style: { gridTemplateColumns: '72px repeat(16, 1fr)', marginBottom: '4px', alignItems: 'center' } },
        h('span', { class: 'small muted', title: used.has(L) ? used.get(L) + ' block' + (used.get(L) === 1 ? '' : 's') + ' this level draws use this line' : 'No block this level draws uses this line' }, 'Line ' + L + (used.has(L) ? ' ●' : '')));
      for (let i = 0; i < 16; i++) {
        const n = L * 16 + i, rgb = colourAt(n, pal), changed = isChanged(n, pal);
        const picked = L === app.sel.colourLine && i === app.sel.colourIndex;
        row.append(h('button', {
          type: 'button', class: 'swatch' + (i === 0 ? ' clear' : '') + (changed ? ' changed' : ''),
          'aria-pressed': String(picked), title: 'Colour ' + num(n) + '  (line ' + L + ', number ' + i.toString(16).toUpperCase() + ')  ' + hexColour(...rgb).toUpperCase() + (changed ? (savedAt(n, pal) ? '  - changed' : '  - new') : ''),
          style: { background: `rgb(${rgb[0]},${rgb[1]},${rgb[2]})` },
          onclick: () => { endLive(); app.sel.colourLine = L; app.sel.colourIndex = i; app.sel.colour = i; update(); },
        }));
      }
      gridBox.append(row);
    }
  }

  function drawPreview() {
    clear(previewBox);
    const lv = level();
    const chunk = Math.min(app.sel.chunk, count.chunks(lv.chunks) - 1);
    const c = canvas(128, 128, 'pix');
    c.style.width = '256px'; c.style.height = '256px';
    const ctx = pixelContext(c);
    ctx.fillStyle = `rgb(${app.gfx.backdrop.join(',')})`;
    ctx.fillRect(0, 0, 128, 128);
    ctx.drawImage(app.gfx.chunk(chunk), 0, 0);
    const b = canvas(16, 16, 'pix');
    b.style.width = '64px'; b.style.height = '64px';
    const bctx = pixelContext(b);
    bctx.fillStyle = `rgb(${app.gfx.backdrop.join(',')})`;
    bctx.fillRect(0, 0, 16, 16);
    bctx.drawImage(app.gfx.block(Math.min(app.sel.block, count.blocks(lv.blocks) - 1)), 0, 0);
    previewBox.append(h('div', {}, h('div', { class: 'small muted' }, 'Chunk ' + num(chunk, 3) + ' (the selected one)'), c),
      h('div', {}, h('div', { class: 'small muted' }, 'Block ' + num(app.sel.block, 3)), b));
  }

  function syncEditor(full = true) {
    const pal = paletteRes(), i = index(), rgb = colourAt(i, pal);
    const bctx = pixelContext(big);
    if (app.sel.colourIndex === 0) { checkerFill(bctx, 0, 0, 96, 6); }
    bctx.fillStyle = `rgb(${rgb[0]},${rgb[1]},${rgb[2]})`;
    bctx.globalAlpha = app.sel.colourIndex === 0 ? 0.55 : 1;
    bctx.fillRect(0, 0, 96, 48);
    bctx.globalAlpha = 1;
    colourTitle.textContent = 'Colour ' + num(i) + '  -  line ' + app.sel.colourLine + ', number ' + app.sel.colourIndex.toString(16).toUpperCase();
    sliders.forEach(({ input, out }, k) => {
      if (app.snapColours || document.activeElement !== input) input.value = String(rgb[k]);     // (not under the finger that drags it)
      if (document.activeElement !== out) out.value = String(rgb[k]);
    });
    if (document.activeElement !== webInput) { webInput.value = hexColour(...rgb).toUpperCase(); webInput.setAttribute('aria-invalid', 'false'); }
    picker.value = hexColour(...rgb);
    const word = nearestGenesis(...rgb);
    if (document.activeElement !== wordInput) { wordInput.value = wordText(word); wordInput.setAttribute('aria-invalid', 'false'); }
    const exact = isGenesisColour(...rgb), was = savedAt(i, pal);
    info.textContent = 'As the game draws it: ' + hexColour(...rgb).toUpperCase() + '   (red ' + rgb[0] + ', green ' + rgb[1] + ', blue ' + rgb[2] + ')   '
      + (exact ? 'A Mega Drive colour (' + wordText(word) + ').' : 'The Mega Drive cannot show this colour exactly; the nearest one is ' + wordText(word) + '.')
      + (!was ? '   - on a line that was added' : isChanged(i, pal) ? '   - changed from the saved colour ' + hexColour(...was).toUpperCase() : '');
    if (full) snapBox.input.checked = app.snapColours;
  }

  function update() {
    const pal = paletteRes(), lines = count.paletteLines(pal);
    app.sel.colourLine = Math.max(0, Math.min(lines - 1, app.sel.colourLine));
    v.page = Math.max(0, Math.min(pages() - 1, v.page));
    const users = app.ws.levels.filter((l) => l.palette === pal || l.nightPalette === pal);
    title.textContent = 'Palette ' + pal.path.split('/').pop() + '  -  ' + lines + ' line' + (lines === 1 ? '' : 's') + ' (' + lines * 16 + ' colours)';
    usedBy.textContent = users.length ? 'Used by: ' + users.map((l) => l.name + (l.nightPalette === pal ? ' (night)' : '')).join(', ') + '.' : 'No level of this zone lists this palette (the game may load it by name).';
    clear(wideBox);
    const wide = wideNote(pal, 'The palette');
    wideBox.append(wide || h('p', { class: 'muted small' }, 'This is still an ordinary Mega Drive palette (' + lines + ' lines of Mega Drive colours): SonLVL and the ROM project can read it.'));
    drawPages();
    drawGrid();
    drawPreview();
    syncEditor();
  }

  return {
    show() { selectLine(app.sel.colourLine); update(); },
    update,
    key(e) {
      const k = e.key, lines = count.paletteLines(paletteRes());
      let { colourLine: L, colourIndex: i } = app.sel;
      if (k === 'ArrowRight') i = (i + 1) % 16;
      else if (k === 'ArrowLeft') i = (i + 15) % 16;
      else if (k === 'ArrowDown') L = (L + 1) % lines;
      else if (k === 'ArrowUp') L = (L + lines - 1) % lines;
      else if (k === 'PageDown') L = Math.min(lines - 1, L + PAGE_LINES);
      else if (k === 'PageUp') L = Math.max(0, L - PAGE_LINES);
      else return false;
      endLive();
      app.sel.colourIndex = i; app.sel.colour = i;
      selectLine(L);
      update();
      return true;
    },
  };
}
