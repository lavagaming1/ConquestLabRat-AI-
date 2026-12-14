// Step 1 - Pictures: open a sprite sheet (or several single pictures), make its background see-through, cut it into pieces
// (find the sprites / a grid / the whole picture), and turn the pieces into frames.
import { clear, h, svg, thumb } from './dom.js';
import { checkField, fromHex, hex, numberField, segmented } from './widgets.js';
import { changed, defaultOrigin, frameNames, makeFrame, onChange, sanitise, state, toast, uniqueName } from './store.js';
import { demoSource, openFiles, recompute, refreshPieces, removeSource } from './sources.js';
import { pixelAt } from './pixels.js';

const ZOOMS = [0.25, 0.5, 1, 2, 3, 4, 6, 8, 12, 16];
let picking = false;               // the "pick from the picture" eyedropper is waiting for a click

export function mountPictures(root, goTo) {
  const fileInput = h('input', { type: 'file', multiple: true, accept: 'image/*', hidden: true });
  fileInput.addEventListener('change', async () => { await openFiles(fileInput.files); fileInput.value = ''; });

  const openRow = h('div', { class: 'row' },
    h('button', { class: 'primary', type: 'button', onclick: () => fileInput.click() }, 'Open pictures…'),
    h('button', { type: 'button', onclick: () => { state.sources.push(demoSource()); state.active = state.sources.length - 1; refreshPieces(); changed('sources', false); } }, 'Try with a demo picture'),
    h('span', { class: 'muted' }, 'A sprite sheet, or several single sprites at once. You can also drop files anywhere on this page.'),
    fileInput);
  const tabs = h('div', { class: 'row tight' });
  const body = h('div', { class: 'cols' });
  const left = h('div', { class: 'panel' });
  const right = h('div', { class: 'panel' });
  body.append(left, right);
  const piecesPanel = h('div', { class: 'panel' });
  const empty = h('div', { class: 'empty' },
    h('p', {}, h('strong', {}, 'Start by opening a picture.')),
    h('p', {}, 'Open a sprite sheet and the importer finds the sprites on it - or cut it with a grid. Single PNG files work too.'));
  root.append(openRow, tabs, empty, body, piecesPanel);

  const viewer = h('div', { class: 'viewer checker' });
  const inner = h('div', { class: 'viewer-inner' });
  const canvas = h('canvas');
  const overlay = svg('svg');
  inner.append(canvas, overlay);
  viewer.append(inner);
  const zoomLabel = h('span', { class: 'muted' });
  const zoomBar = h('div', { class: 'zoombar' },
    h('button', { class: 'small', type: 'button', title: 'Zoom out', onclick: () => zoomBy(-1) }, '−'),
    h('button', { class: 'small', type: 'button', title: 'Zoom in', onclick: () => zoomBy(1) }, '+'),
    h('button', { class: 'small', type: 'button', onclick: () => { active().zoom = 0; drawViewer(); } }, 'Fit'),
    zoomLabel,
    h('span', { class: 'muted small' }, 'Click a piece to skip it (click again to bring it back).'));
  right.append(zoomBar, viewer);

  const active = () => state.sources[state.active] || null;

  // ---- viewer -------------------------------------------------------------------------------------------------------------
  function fitZoom(s) {
    const avail = Math.max(300, (viewer.clientWidth || 640) - 24);
    let best = ZOOMS[0];
    for (const z of ZOOMS) if (z * s.clean.width <= avail && z * s.clean.height <= 520) best = z;
    return best;
  }
  function zoomOf(s) { return s.zoom || fitZoom(s); }
  function zoomBy(direction) {
    const s = active();
    const now = zoomOf(s);
    const index = ZOOMS.findIndex((z) => z >= now);
    s.zoom = ZOOMS[Math.max(0, Math.min(ZOOMS.length - 1, (index < 0 ? ZOOMS.length - 1 : index) + direction))];
    drawViewer();
  }

  function drawViewer() {
    const s = active();
    if (!s) return;
    const pic = s.clean;
    if (canvas.width !== pic.width || canvas.height !== pic.height) { canvas.width = pic.width; canvas.height = pic.height; }
    canvas.getContext('2d').putImageData(new ImageData(pic.data, pic.width, pic.height), 0, 0);
    const zoom = zoomOf(s);
    canvas.style.width = pic.width * zoom + 'px';
    canvas.style.height = pic.height * zoom + 'px';
    inner.classList.add('checker');
    zoomLabel.textContent = Math.round(zoom * 100) + ' %   (' + pic.width + ' × ' + pic.height + ' pixels)';
    clear(overlay);
    overlay.setAttribute('viewBox', '0 0 ' + pic.width + ' ' + pic.height);
    overlay.setAttribute('width', pic.width * zoom);
    overlay.setAttribute('height', pic.height * zoom);
    overlay.style.pointerEvents = picking ? 'none' : 'auto';
    viewer.classList.toggle('picking', picking);
    const labels = s.rects.length <= 150 && zoom >= 1;
    s.rects.forEach((r, i) => {
      const skipped = s.skipped.has(i);
      const rect = svg('rect', { x: r.x, y: r.y, width: r.w, height: r.h });
      rect.setAttribute('style', 'vector-effect: non-scaling-stroke; cursor: pointer; fill: ' + (skipped ? 'rgba(255,90,90,.18)' : 'rgba(94,168,255,.07)') +
        '; stroke: ' + (skipped ? '#ff7070' : '#5ea8ff') + '; stroke-width: 1;' + (skipped ? ' stroke-dasharray: 4 3;' : ''));
      rect.addEventListener('click', () => {
        if (s.skipped.has(i)) s.skipped.delete(i); else s.skipped.add(i);
        refreshPieces();
        drawViewer();
      });
      overlay.append(rect);
      if (labels && s.mode !== 'whole') {
        const text = svg('text', { x: r.x + 2 / zoom, y: r.y + 12 / zoom, 'font-size': 11 / zoom });
        text.setAttribute('style', 'fill: #ffd37a; paint-order: stroke; stroke: #000; stroke-width: 2px; pointer-events: none; font-family: system-ui');
        text.textContent = String(i);
        overlay.append(text);
      }
    });
  }

  canvas.addEventListener('click', (event) => {
    if (!picking) return;
    const s = active();
    const box = canvas.getBoundingClientRect();
    const x = Math.floor(((event.clientX - box.left) / box.width) * s.raw.width);
    const y = Math.floor(((event.clientY - box.top) / box.height) * s.raw.height);
    picking = false;
    if (x < 0 || y < 0 || x >= s.raw.width || y >= s.raw.height) return renderControls();
    const [r, g, b, a] = pixelAt(s.raw, x, y);
    if (a === 0) toast('That pixel is already see-through - click a pixel of the background colour.');
    else { s.bg.on = true; s.bg.rgb = [r, g, b]; recompute(s); refreshPieces(); }
    renderControls();
    drawViewer();
  });

  // ---- controls on the left -------------------------------------------------------------------------------------------------------
  function changedCut(s, keepSkips = false) {
    recompute(s, keepSkips);
    refreshPieces();
    drawViewer();
    countLabel.textContent = countText(s);
  }
  const countText = (s) => s.rects.length + (s.rects.length === 1 ? ' piece found' : ' pieces found');
  const countLabel = h('p', { class: 'muted' });

  function renderControls() {
    clear(left);
    const s = active();
    if (!s) return;
    const bgOff = h('input', { type: 'radio', name: 'bg', checked: !s.bg.on });
    const bgOn = h('input', { type: 'radio', name: 'bg', checked: s.bg.on });
    bgOff.addEventListener('change', () => { s.bg.on = false; changedCut(s); renderControls(); });
    bgOn.addEventListener('change', () => { s.bg.on = true; changedCut(s); renderControls(); });
    left.append(h('h2', {}, 'Background'),
      h('label', { class: 'inline' }, bgOff, 'The picture already has a see-through background'),
      h('br'),
      h('label', { class: 'inline', style: { marginTop: '6px' } }, bgOn, 'Make one colour see-through'));
    if (s.bg.on) {
      const colour = h('input', { type: 'color', value: hex(s.bg.rgb), title: 'The background colour' });
      colour.addEventListener('input', () => { s.bg.rgb = fromHex(colour.value); changedCut(s); });
      const tolerance = h('input', { type: 'range', min: 0, max: 100, value: s.bg.tol });
      const toleranceLabel = h('span', { class: 'muted' }, String(s.bg.tol));
      tolerance.addEventListener('input', () => { s.bg.tol = +tolerance.value; toleranceLabel.textContent = tolerance.value; changedCut(s); });
      left.append(h('div', { class: 'row', style: { marginTop: '8px' } }, colour,
        h('button', { type: 'button', class: picking ? 'primary' : '', onclick: () => { picking = !picking; renderControls(); drawViewer(); } },
          picking ? 'Click the background…' : 'Pick from the picture')),
        h('div', { class: 'row', style: { marginTop: '6px' } }, h('label', { class: 'inline', title: 'How much a pixel may differ from the colour and still count as background (good for pictures with blurry edges)' }, 'Tolerance', tolerance, toleranceLabel)),
        h('div', { style: { marginTop: '4px' } }, checkField('Only the outside', s.bg.outside, (v) => { s.bg.outside = v; changedCut(s); },
          'Keep pixels of this colour that are inside the sprite (a hole, an eye) - only remove what touches the picture\'s edge')));
    }
    if (/jpe?g/i.test(s.type || s.name)) left.append(h('p', { class: 'note warn small' }, 'JPEG pictures have blurry edges and noisy colours. A PNG of the sprites is much better; raise the tolerance if you must use this.'));

    left.append(h('h2', { style: { marginTop: '18px' } }, 'Cut into pieces'),
      segmented([['auto', 'Find sprites', 'Looks for the separate sprites on a see-through background'], ['grid', 'Grid', 'Equal cells'], ['whole', 'Whole picture', 'The picture is one frame']], s.mode,
        (mode) => { s.mode = mode; changedCut(s); renderControls(); }));
    if (s.mode === 'auto') {
      left.append(h('div', { class: 'list', style: { marginTop: '8px' } },
        numberField('Join parts up to', s.auto.merge, (v) => { s.auto.merge = v; changedCut(s); }, { name: 'merge', min: 0, max: 64, width: 60, title: 'Parts of a sprite that float a few pixels apart (a spark, a gun) are kept together. 0 = only pixels that touch.' }),
        h('span', { class: 'muted small', style: { marginTop: '-2px' } }, 'pixels apart (rounded up to an even number)'),
        numberField('Ignore specks under', s.auto.minArea, (v) => { s.auto.minArea = v; changedCut(s); }, { name: 'minArea', min: 1, max: 9999, width: 60 }),
        h('span', { class: 'muted small', style: { marginTop: '-2px' } }, 'pixels (dust)')));
    } else if (s.mode === 'grid') {
      const g = s.grid;
      const num = (label, key, min = 0, max = 4096, title = '') => numberField(label, g[key], (v) => { g[key] = v; changedCut(s); }, { name: key, min, max, width: 64, title });
      left.append(h('div', { class: 'list', style: { marginTop: '8px' } },
        h('div', { class: 'row tight' }, num('Cell', 'cellW', 1), '×', num('', 'cellH', 1), h('span', { class: 'muted small' }, 'pixels')),
        h('div', { class: 'row tight' }, num('Start at', 'offsetX'), num('', 'offsetY'), h('span', { class: 'muted small' }, 'x, y')),
        h('div', { class: 'row tight' }, num('Gap', 'gapX'), num('', 'gapY'), h('span', { class: 'muted small' }, 'between cells')),
        h('div', { class: 'row tight' }, num('Columns', 'cols', 0, 999, '0 = as many as fit'), num('Rows', 'rows', 0, 999, '0 = as many as fit')),
        checkField('Skip empty cells', g.skipEmpty, (v) => { g.skipEmpty = v; changedCut(s); })));
    } else {
      left.append(h('p', { class: 'muted', style: { marginTop: '8px' } }, 'This whole picture becomes one frame.'));
    }
    countLabel.textContent = countText(s);
    left.append(countLabel);
  }

  // ---- source tabs ----------------------------------------------------------------------------------------------------------------
  function renderTabs() {
    clear(tabs);
    state.sources.forEach((s, i) => {
      tabs.append(h('span', { class: 'row tight', style: { gap: '0' } },
        h('button', { type: 'button', class: 'seg', 'aria-pressed': String(i === state.active), title: s.name + ' (' + s.raw.width + ' × ' + s.raw.height + ')', onclick: () => { state.active = i; picking = false; render(); } }, s.name),
        h('button', { type: 'button', class: 'seg', title: 'Close this picture (the frames already made stay)', onclick: () => { picking = false; removeSource(i); } }, '×')));
    });
  }

  // ---- pieces + options ---------------------------------------------------------------------------------------------------------------
  function renderPieces() {
    clear(piecesPanel);
    const o = state.options;
    const s = active();
    if (!s) return;
    const chosen = state.pieces.filter((p) => !p.skipped);
    const smooth = h('input', { type: 'radio', name: 'resize-mode', checked: o.smooth });
    const sharp = h('input', { type: 'radio', name: 'resize-mode', checked: !o.smooth });
    smooth.addEventListener('change', () => { o.smooth = true; refreshPieces(); });
    sharp.addEventListener('change', () => { o.smooth = false; refreshPieces(); });
    const naming = h('select', { name: 'naming' }, h('option', { value: 'number' }, 'numbered: name_0, name_1 …'), h('option', { value: 'file' }, 'after the picture\'s file name'));
    naming.value = o.naming;
    naming.addEventListener('change', () => { o.naming = naming.value; });
    const prefix = h('input', { type: 'text', name: 'prefix', value: o.prefix, placeholder: state.name || 'frame', maxLength: 40, spellcheck: false });
    prefix.addEventListener('input', () => { o.prefix = prefix.value; });
    piecesPanel.append(h('h2', {}, 'Pieces'),
      h('div', { class: 'row' },
        numberField('Resize to', o.scale, (v) => { o.scale = v; refreshPieces(); }, { name: 'scale', min: 1, max: 800, width: 64, title: 'Percent of the original size. The game\'s picture is only 400 × 224 pixels, so big pictures usually have to shrink.' }), '%',
        h('label', { class: 'inline', title: 'Sharp keeps pixel art crisp' }, sharp, 'sharp'),
        h('label', { class: 'inline', title: 'Smooth averages the pixels - better for big drawings and renders' }, smooth, 'smooth'),
        checkField('Trim empty edges', o.trim, (v) => { o.trim = v; refreshPieces(); }, 'Cuts away see-through borders. Leave it off for grid cells of an animation, so every frame keeps the same anchor.'),
        h('span', { class: 'row tight' }, 'Names:', naming, prefix)));
    const strip = h('div', { class: 'strip', style: { marginTop: '8px' } });
    state.pieces.slice(0, 400).forEach((p, n) => {
      strip.append(h('div', { class: 'cell' + (p.skipped ? ' skipped' : ''), title: p.label + ' - ' + p.picture.width + ' × ' + p.picture.height + ' px. Click to ' + (p.skipped ? 'bring it back' : 'skip it'),
        onclick: () => { const src = p.source; if (src.skipped.has(p.index)) src.skipped.delete(p.index); else src.skipped.add(p.index); refreshPieces(); drawViewer(); } },
        h('div', { class: 'pic checker' }, thumb(p.picture, 64)),
        h('div', { class: 'label' }, String(n) + '  ' + p.picture.width + '×' + p.picture.height)));
    });
    if (state.pieces.length > 400) strip.append(h('p', { class: 'muted' }, '… and ' + (state.pieces.length - 400) + ' more (all of them are used).'));
    piecesPanel.append(strip);
    const canReplace = state.frames.length > 0 && chosen.length > 0;
    piecesPanel.append(h('div', { class: 'row', style: { marginTop: '10px' } },
      h('button', { class: 'primary', type: 'button', disabled: !chosen.length, onclick: () => addFrames(chosen) },
        chosen.length ? 'Add ' + chosen.length + (chosen.length === 1 ? ' piece' : ' pieces') + ' as new frames' : 'Nothing to add'),
      h('button', { type: 'button', disabled: !canReplace, title: state.frames.length ? 'Go to the Frames tab and put these pieces into frames that already exist' : 'The sheet has no frames yet - add them as new frames, or choose a game sheet under "Start from"', onclick: () => { goTo('frames'); toast('Select a frame, then click a piece below to put it there.'); } },
        'Use them to re-draw existing frames →')));
  }

  function addFrames(chosen) {
    const taken = frameNames();
    const prefix = sanitise(state.options.prefix || state.name || 'frame');
    let counter = 0;
    const added = [];
    for (const piece of chosen) {
      let base;
      if (state.options.naming === 'file') base = sanitise(piece.label);
      else { do { base = prefix + '_' + counter++; } while (taken.has(base)); }
      const name = uniqueName(base, taken);
      taken.add(name);
      const [ox, oy] = defaultOrigin(piece.picture.width, piece.picture.height);
      const frame = makeFrame({ name, picture: piece.picture, ox, oy, mine: true });
      state.frames.push(frame);
      added.push(frame.id);
    }
    state.selected = added;
    state.activeId = added[0];
    changed('frames');
    toast('Added ' + added.length + ' frames. Next: put each frame\'s origin where you want it.', 'good');
    goTo('frames');
  }

  function render(what) {
    const s = active();
    empty.hidden = !!s;
    body.hidden = !s;
    piecesPanel.hidden = !s;
    renderTabs();
    if (!s) return;
    if (what !== 'pieces') { renderControls(); drawViewer(); }
    renderPieces();
  }
  onChange((what) => {
    if (state.step !== 'pictures') return;
    if (what === 'pieces') { renderPieces(); drawViewer(); } else render(what);
  });
  return { render: () => render() };
}
