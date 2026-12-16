// Step 2 - Frames: every frame of the sheet as a thumbnail; rename it, put its origin where you want it, and (when you are
// re-drawing a game sheet) put your cut pieces into the frames that exist.
import { bestShift, LINE_UP_METHODS, lineUpOrigin, moveWords, overlap, percent, shapeEdges } from './align.js';
import { clear, h, thumb } from './dom.js';
import { createOriginEditor } from './origin_editor.js';
import { checkField, numberField, segmented, setValue } from './widgets.js';
import { activeFrame, changed, FRAME_RE, frameById, isVariantName, matchingOrigin, onChange, rememberOrigins, snapshotOrigins, state, toast, undoLabel, undoOrigins, variantsOf } from './store.js';

const PRESETS = [   // [label, title, fx, fy]  - where the origin goes, as a fraction of the picture
  ['↖', 'Top left', 0, 0], ['↑', 'Top middle', 0.5, 0], ['↗', 'Top right', 1, 0],
  ['←', 'Left middle', 0, 0.5], ['●', 'Centre (how most objects of the game are placed)', 0.5, 0.5], ['→', 'Right middle', 1, 0.5],
  ['↙', 'Bottom left', 0, 1], ['↓', 'Bottom middle (the feet)', 0.5, 1], ['↘', 'Bottom right', 1, 1],
];

export function mountFrames(root, goTo) {
  const show = { ghost: true, grid: true, compare: 'prev', view: 'overlay', mode: 'origin' };   // what the editor shows (compare: none | prev | next | both | first | id:<frame id>)

  const header = h('div', { class: 'row' });
  const grid = h('div', { class: 'grid', role: 'listbox', 'aria-multiselectable': 'true' });
  const framesPanel = h('div', { class: 'panel' }, header, grid);
  const inspector = h('div', { class: 'panel' });
  const pool = h('div', { class: 'panel' });
  const cols = h('div', { class: 'cols wide-right' }, h('div', { class: 'list', style: { gap: '14px' } }, framesPanel, pool), inspector);
  const empty = h('div', { class: 'empty' },
    h('p', {}, h('strong', {}, 'There are no frames yet.')),
    h('p', {}, 'Cut a picture into pieces on the Pictures tab and add them as frames - or choose one of the game\'s sheets under "Start from" to re-draw it.'),
    h('button', { class: 'primary', type: 'button', onclick: () => goTo('pictures') }, 'Go to Pictures'));
  root.append(empty, cols);

  const editor = createOriginEditor({
    onMove(x, y) { const f = activeFrame(); if (f) { f.ox = x; f.oy = y; state.dirty = true; syncNumbers(); renderReadout(); } },
    onDone() { changed('origin'); },
  });

  // ---- the grid of frames ---------------------------------------------------------------------------------------------------------
  function select(id, event) {
    const ids = state.frames.map((f) => f.id);
    if (event.shiftKey && state.selected.length) {
      const a = ids.indexOf(state.selected[state.selected.length - 1]), b = ids.indexOf(id);
      state.selected = ids.slice(Math.min(a, b), Math.max(a, b) + 1);
      if (a > b) state.selected.reverse();
      state.activeId = id;
    } else if (event.ctrlKey || event.metaKey) {
      state.selected = state.selected.includes(id) ? state.selected.filter((x) => x !== id) : [...state.selected, id];
      state.activeId = state.selected.includes(id) ? id : state.selected[state.selected.length - 1];
    } else {
      state.selected = [id];
      state.activeId = id;
    }
    changed('selection', false);
  }

  function renderGrid() {
    clear(grid);
    const names = new Map();
    for (const f of state.frames) names.set(f.name, (names.get(f.name) || 0) + 1);
    for (const f of state.frames) {
      const changedFrame = f.fixed && f.mine;
      const bad = !FRAME_RE.test(f.name) || names.get(f.name) > 1;
      const cell = h('div', { class: 'cell' + (bad ? ' bad' : ''), role: 'option', 'aria-selected': String(state.selected.includes(f.id)), dataset: { id: f.id }, title: f.name + ' - ' + f.picture.width + ' × ' + f.picture.height + ' pixels', onclick: (e) => select(f.id, e) },
        f.fixed ? h('span', { class: 'badge' + (changedFrame ? '' : ' lock'), title: changedFrame ? 'You re-drew this frame' : 'A frame the game uses: its name is locked' }, changedFrame ? 'new art' : '\u{1f512}') : h('span', { class: 'badge new' }, 'new'),
        h('div', { class: 'pic checker' }, thumb(f.picture, 64)),
        h('div', { class: 'label' }, f.name));
      grid.append(cell);
    }
  }

  function syncSelection() {
    for (const cell of grid.children) cell.setAttribute('aria-selected', String(state.selected.includes(+cell.dataset.id)));
    const f = activeFrame();
    const cell = f && grid.querySelector('[data-id="' + f.id + '"]');
    if (cell && cell.scrollIntoView) cell.scrollIntoView({ block: 'nearest' });
  }

  function renderHeader() {
    clear(header);
    const selected = state.selected.map(frameById).filter(Boolean);
    const deletable = selected.filter((f) => !f.fixed);
    const resettable = selected.filter((f) => f.orig && f.mine);
    header.append(h('h2', { style: { margin: 0 } }, 'Frames (' + state.frames.length + ')'),
      h('button', { type: 'button', class: 'small', onclick: () => { state.selected = state.frames.map((f) => f.id); state.activeId = state.activeId || state.selected[0]; changed('selection', false); } }, 'Select all'),
      h('button', { type: 'button', class: 'small danger', disabled: !deletable.length, title: 'Frames of the game\'s own sheets cannot be deleted (the game uses them)', onclick: () => deleteFrames(deletable) }, 'Delete' + (deletable.length ? ' (' + deletable.length + ')' : '')),
      h('button', { type: 'button', class: 'small', disabled: !resettable.length, title: 'Put the game\'s own picture of the selected frames back', onclick: () => resetFrames(resettable) }, 'Put the game\'s picture back' + (resettable.length ? ' (' + resettable.length + ')' : '')),
      h('button', { type: 'button', class: 'small', name: 'move-earlier', disabled: !canMove(-1), title: MOVE_TITLE, onclick: () => moveFrame(-1) }, '\u25c0 Earlier'),
      h('button', { type: 'button', class: 'small', name: 'move-later', disabled: !canMove(1), title: MOVE_TITLE, onclick: () => moveFrame(1) }, 'Later \u25b6'),
      h('span', { class: 'muted small' }, 'Click selects, Shift-click a range, Ctrl-click adds.'));
  }

  const MOVE_TITLE = 'Move the selected frame one place along the list (new frames only; the game\'s own frames keep their place). "The frame before" below, and "Add all frames in order" on the Animations tab, follow this order.';
  function canMove(delta) {
    if (state.selected.length !== 1) return false;
    const f = frameById(state.selected[0]), at = state.frames.indexOf(f), other = state.frames[at + delta];
    return !!f && !f.fixed && !!other && !other.fixed;
  }
  function moveFrame(delta) {
    if (!canMove(delta)) return;
    const at = state.frames.indexOf(frameById(state.selected[0]));
    [state.frames[at], state.frames[at + delta]] = [state.frames[at + delta], state.frames[at]];
    changed('frames');
  }

  function deleteFrames(list) {
    const ids = new Set(list.map((f) => f.id));
    const at = Math.max(0, state.frames.findIndex((f) => ids.has(f.id)) - 1);
    state.frames = state.frames.filter((f) => !ids.has(f.id));
    state.selected = state.frames.length ? [state.frames[Math.min(at, state.frames.length - 1)].id] : [];
    state.activeId = state.selected[0] || null;
    changed('frames');
  }

  function resetFrames(list) {
    for (const f of list) { f.picture = f.orig.picture; f.ox = f.orig.ox; f.oy = f.orig.oy; f.night = f.orig.night; f.cave = f.orig.cave; f.mine = false; }
    changed('frames');
  }

  // ---- the inspector (name, origin editor, presets) ------------------------------------------------------------------------------------
  let oxField, oyField, nameInput;

  function syncNumbers() {
    const f = activeFrame();
    if (!f || !oxField) return;
    setValue(oxField.input, f.ox);
    setValue(oyField.input, f.oy);
  }

  function setOrigins(list, compute) {
    for (const f of list) { const [x, y] = compute(f); f.ox = x; f.oy = y; }
    changed('origin');
  }

  function renameFrame(f, input) {
    const value = input.value.trim();
    if (value === f.name) return;
    if (!FRAME_RE.test(value) || state.frames.some((o) => o !== f && o.name === value)) {
      toast(!FRAME_RE.test(value) ? 'A frame name is 1 to 60 letters, digits or _ .' : 'Another frame is already called "' + value + '".', 'error');
      input.value = f.name;
      input.setAttribute('aria-invalid', 'false');
      return;
    }
    if (state.anims) for (const a of state.anims.list) for (const s of a.steps) if (s.frame === f.name) { s.frame = value; state.anims.touched = true; }
    f.name = value;
    changed('frames');
  }

  const COMPARE = [['none', 'Nothing'], ['prev', 'The frame before it'], ['next', 'The frame after it'], ['both', 'The frame before and the frame after'], ['first', 'The first frame']];

  /** the frames drawn over `f` to compare it with: [{ frame, tint }] - red for the first, blue for the second */
  function compareFrames(f) {
    const at = state.frames.indexOf(f), out = [];
    const add = (other, tint) => { if (other && other !== f && !out.some((o) => o.frame === other)) out.push({ frame: other, tint }); };
    const how = show.compare;
    if (how === 'prev' || how === 'both') add(state.frames[at - 1], 'red');
    if (how === 'next' || how === 'both') add(state.frames[at + 1], how === 'both' ? 'blue' : 'red');
    if (how === 'first') add(state.frames[0], 'red');
    if (how.startsWith('id:')) add(frameById(+how.slice(3)), 'red');
    return out;
  }

  function compareWords() {
    const how = show.compare;
    if (how === 'prev') return 'the frame before it';
    if (how === 'next') return 'the frame after it';
    if (how === 'both') return 'the frames before and after it';
    if (how === 'first') return 'the first frame';
    const other = how.startsWith('id:') ? frameById(+how.slice(3)) : null;
    return other ? other.name : 'nothing';
  }

  const selectedFrames = () => state.selected.map(frameById).filter(Boolean);

  /** Puts the origins of `list` where the frames lie on their compare frames (method: 'overlap' | 'middle' | 'feet', see align.js).
   *  "The frame before" works down the list, so that every frame goes after the one it follows, which has been moved already. */
  function applyLineUp(list, method) {
    const ordered = [...list].sort((a, b) => state.frames.indexOf(a) - state.frames.indexOf(b));
    if (show.compare === 'next') ordered.reverse();
    const before = snapshotOrigins(ordered);
    let moved = 0, kept = 0, unsure = 0, nothing = 0;
    for (const f of ordered) {
      const others = compareFrames(f).map((r) => r.frame);
      if (!others.length) { nothing++; continue; }
      let to;
      if (method === 'overlap') {
        const best = bestShift(f, others);
        if (best.unsure) { unsure++; continue; }
        to = [f.ox - best.shift[0], f.oy - best.shift[1]];
      } else to = lineUpOrigin(f, others, method);
      if (!to) { nothing++; continue; }
      if (to[0] === f.ox && to[1] === f.oy) { kept++; continue; }
      f.ox = to[0];
      f.oy = to[1];
      moved++;
    }
    if (moved) { rememberOrigins('moved ' + moved + (moved === 1 ? ' frame' : ' frames'), before); changed('origin'); }
    const parts = [moved + (moved === 1 ? ' frame moved' : ' frames moved')];
    if (kept) parts.push(kept + ' already fine');
    if (unsure) parts.push(unsure + ' too different to judge by overlap');
    if (nothing) parts.push(nothing + ' with nothing to line up with');
    toast(parts.join(', ') + '.', moved ? 'good' : 'info');
  }

  function undo() {
    const label = undoOrigins();
    if (label === null) return;
    changed('origin');
    toast('Undone: ' + label + '.', 'info');
  }

  // ---- the numbers under the picture: how well it matches, and what would match better -------------------------------------------------
  let readout = null;

  function renderReadout() {
    if (!readout) return;
    clear(readout);
    const f = activeFrame();
    if (!f) return;
    const refs = compareFrames(f);
    const edges = shapeEdges(f);
    if (!refs.length) {
      readout.append(h('p', { class: 'muted small', style: { margin: 0 } }, show.compare === 'none'
        ? 'Pick a frame to compare with (above). It is drawn over this one, lined up by origin, and you are told how well the two match.'
        : 'There is no such frame to compare with here - pick another one above.'));
    } else {
      const others = refs.map((r) => r.frame);
      const names = others.map((o) => o.name).join(' and ');
      const key = (cls, text) => h('span', {}, h('span', { class: 'swatch key ' + cls }), text);
      readout.append(h('div', { class: 'legend small' }, show.view === 'diff'
        ? [key('same', 'same colour in both'), key('differ', 'both have it, other colour'), key('only-this', 'only this frame'), key('only-other', 'only ' + others[0].name)]
        : refs.map((r) => key(r.tint, r.frame.name + (show.view === 'blink' ? ' (shown in turns with this frame)' : ' (tinted over this frame)')))));
      for (const r of refs) readout.append(h('div', { class: 'small', title: 'How much of the two pictures lies on the same pixels in the same colours, drawn with their origins on one spot (100 % = identical). Parts that move, like legs or wings, keep it under 100 % even when the frames are lined up.' }, 'Overlap with ' + r.frame.name + ': ', h('strong', { dataset: { match: r.frame.name } }, percent(overlap(r.frame, f).score))));
      const best = bestShift(f, others);
      let verdict;
      if (best.unsure) {
        verdict = { state: 'unsure', mark: '?', text: 'These frames look too different to judge by overlap (even the best place only matches ' + percent(best.top) + '). Compare them by eye with Differences or Blink - or line them up by the middle or the feet of the shape.' };
      } else if (best.better) {
        verdict = { state: 'off', mark: '⚠', text: 'Not lined up. The picture matches ' + names + ' best (' + percent(best.score) + ' instead of ' + percent(best.current) + ') when it moves ' + moveWords(best.shift) + '.' };
      } else {
        verdict = { state: 'ok', mark: '✔', text: best.current >= 0.999 ? 'Lined up: the two are exactly the same.' : 'Lined up: no other place matches ' + names + ' better.' };
      }
      readout.append(h('div', { class: 'align-line', dataset: { state: verdict.state, shift: best.shift.join(',') } },
        h('span', { class: 'verdict' }, verdict.mark), h('span', {}, verdict.text),
        best.better ? h('button', { type: 'button', class: 'small', name: 'move-best', onclick: () => applyLineUp([f], 'overlap') }, 'Move it there') : null));
      const count = state.selected.length;
      readout.append(h('div', { class: 'row tight', style: { marginTop: '8px' } },
        h('span', { class: 'muted small' }, 'Line up ' + (count > 1 ? 'the ' + count + ' selected frames' : 'this frame') + ' with ' + compareWords() + ':'),
        ...LINE_UP_METHODS.map(([method, label, title]) => h('button', { type: 'button', class: 'small', name: 'lineup-' + method, title, onclick: () => applyLineUp(selectedFrames(), method) }, label))));
    }
    readout.append(h('div', { class: 'row tight', style: { marginTop: '8px' } },
      h('span', { class: 'muted small' }, edges
        ? 'The visible pixels reach ' + edges.left + ' left, ' + edges.right + ' right, ' + edges.up + ' up and ' + edges.down + ' down from the origin.'
        : 'This picture has nothing visible in it.'),
      h('button', { type: 'button', class: 'small', name: 'undo-origins', disabled: !undoLabel(), title: 'Take back the last line-up (the buttons above, or the ones on the Animations tab)', onclick: undo },
        undoLabel() ? 'Undo: ' + undoLabel() : 'Undo')));
  }

  function renderInspector() {
    clear(inspector);
    const f = activeFrame();
    const count = state.selected.length;
    if (!f) { inspector.append(h('p', { class: 'muted' }, 'Select a frame.')); readout = null; return; }
    if (show.compare.startsWith('id:') && !frameById(+show.compare.slice(3))) show.compare = 'prev';
    const selected = state.selected.map(frameById).filter(Boolean);

    nameInput = h('input', { type: 'text', name: 'frame-name', value: f.name, maxLength: 64, spellcheck: false, disabled: f.fixed, style: { width: '100%' }, title: f.fixed ? 'The game\'s code looks this frame up by its name, so it cannot change' : '' });
    nameInput.addEventListener('input', () => nameInput.setAttribute('aria-invalid', String(!FRAME_RE.test(nameInput.value.trim()))));
    nameInput.addEventListener('change', () => renameFrame(f, nameInput));
    inspector.append(h('div', { class: 'row' }, h('label', { class: 'inline', style: { flex: 1 } }, 'Name', nameInput),
      h('span', { class: 'muted' }, f.picture.width + ' × ' + f.picture.height + ' px')));
    const variants = count === 1 ? variantsOf(f) : [];
    if (variants.length) {
      inspector.append(h('div', { class: 'note small', style: { marginTop: '8px' } },
        'The game also has this frame in another palette line (' + variants.map((v) => v.name).join(', ') + '). ' + (variants.length === 1 ? 'It keeps' : 'They keep') + ' the game\'s old picture until you draw ' + (variants.length === 1 ? 'it' : 'them') + ' too.',
        h('div', { style: { marginTop: '6px' } }, h('button', { type: 'button', class: 'small', name: 'use-for-variants', disabled: !f.mine, title: f.mine ? 'Copy this frame\'s picture and origin into ' + variants.map((v) => v.name).join(', ') : 'First give this frame a new picture',
          onclick: () => copyToVariants(f, variants) }, 'Use this picture for ' + (variants.length === 1 ? 'it' : 'them') + ' too'))));
    }
    if (count > 1) inspector.append(h('p', { class: 'muted small' }, count + ' frames are selected: the buttons below move all of them; clicking in the picture moves only the one shown.'));

    // what to compare with, how to show it, and what the mouse and the arrow keys move
    const compareSelect = h('select', { name: 'compare', title: 'The frame this one is lined up with. It is drawn over the picture, both by their origins - the way the game draws them.' },
      COMPARE.map(([value, label]) => h('option', { value }, label)),
      h('optgroup', { label: 'A frame by name' }, state.frames.filter((o) => o !== f).map((o) => h('option', { value: 'id:' + o.id }, o.name))));
    compareSelect.value = show.compare;
    compareSelect.addEventListener('change', () => { show.compare = compareSelect.value; renderInspector(); });
    inspector.append(h('div', { class: 'row', style: { marginTop: '10px' } },
      h('label', { class: 'inline' }, 'Compare with', compareSelect),
      h('span', { class: 'row tight' }, h('span', { class: 'muted small' }, 'Show'),
        segmented([['overlay', 'Overlay', 'The other frame, tinted, over this one'], ['diff', 'Differences', 'Only where the two frames agree and where they do not: grey = the same, green = only this frame, red = only the other one, yellow = another colour'],
          ['blink', 'Blink', 'This frame and the other one, one after the other. A frame that is not lined up jumps.']], show.view, (value) => { show.view = value; renderInspector(); })),
      h('span', { class: 'row tight' }, h('span', { class: 'muted small' }, 'Mouse and arrow keys move'),
        segmented([['origin', 'The crosshair', 'The picture stays, the crosshair (the origin) moves. Click to put it on a spot of the picture.'],
          ['picture', 'The picture', 'The crosshair - the object\'s position - stays, and you push the picture over the other frame (drag it, or use the arrow keys). The origin moves the other way.']], show.mode, (value) => { show.mode = value; renderInspector(); }))));

    const zoomLabel = h('span', { class: 'muted small' });
    inspector.append(h('div', { class: 'zoombar', style: { marginTop: '10px' } },
      h('button', { class: 'small', type: 'button', title: 'Zoom out', onclick: () => { editor.zoomBy(-1); zoomLabel.textContent = Math.round(editor.zoom() * 100) + ' %'; } }, '−'),
      h('button', { class: 'small', type: 'button', title: 'Zoom in', onclick: () => { editor.zoomBy(1); zoomLabel.textContent = Math.round(editor.zoom() * 100) + ' %'; } }, '+'),
      h('button', { class: 'small', type: 'button', onclick: () => { editor.fit(); zoomLabel.textContent = Math.round(editor.zoom() * 100) + ' %'; } }, 'Fit'),
      zoomLabel,
      h('span', { class: 'muted small', dataset: { hint: show.mode } }, show.mode === 'picture'
        ? 'The crosshair (the object\'s position) stays in the middle. Drag the picture, or use the arrow keys, until it lies right over the other frame.'
        : 'The crosshair is the ORIGIN: the point that sits on the object\'s position. Click or drag to move it.')));
    inspector.append(editor.el);
    readout = h('div', { class: 'align-box' });
    drawEditor();
    zoomLabel.textContent = Math.round(editor.zoom() * 100) + ' %';
    inspector.append(readout);

    oxField = numberField('Origin x', f.ox, (v) => { f.ox = v; state.dirty = true; editor.redraw(); renderReadout(); }, { name: 'ox', min: -9999, max: 9999, width: 70 });
    oyField = numberField('y', f.oy, (v) => { f.oy = v; state.dirty = true; editor.redraw(); renderReadout(); }, { name: 'oy', min: -9999, max: 9999, width: 70 });
    const nudge = (dx, dy, label, title) => h('button', { type: 'button', class: 'small', title, onclick: () => setOrigins(selected, (o) => [o.ox + dx, o.oy + dy]) }, label);
    const presetGrid = h('div', { style: { display: 'grid', gridTemplateColumns: 'repeat(3, 30px)', gap: '3px' } },
      PRESETS.map(([label, title, fx, fy]) => h('button', { type: 'button', class: 'small', title: title + (count > 1 ? ' - for all ' + count + ' selected frames' : ''),
        onclick: () => setOrigins(selected, (o) => [fx === 0.5 ? o.picture.width >> 1 : Math.round(fx * o.picture.width), fy === 0.5 ? o.picture.height >> 1 : Math.round(fy * o.picture.height)]) }, label)));
    inspector.append(h('div', { class: 'row', style: { marginTop: '10px', alignItems: 'flex-start' } },
      h('div', { class: 'list' }, h('div', { class: 'row tight' }, oxField, oyField),
        h('div', { class: 'row tight' }, nudge(-1, 0, '◀', 'Move the origin 1 pixel left'), nudge(1, 0, '▶', 'Move the origin 1 pixel right'), nudge(0, -1, '▲', 'Move the origin 1 pixel up'), nudge(0, 1, '▼', 'Move the origin 1 pixel down'))),
      h('div', {}, h('div', { class: 'muted small' }, 'Put the origin at…'), presetGrid),
      h('div', { class: 'list' },
        f.orig ? checkField('Show the game\'s picture (ghost)', show.ghost, (v) => { show.ghost = v; drawEditor(); }, 'The game\'s old picture of this frame, lined up by origin, to match your drawing to it') : null,
        checkField('Pixel grid', show.grid, (v) => { show.grid = v; drawEditor(); }))));
    inspector.append(h('p', { class: 'muted small' }, 'In the game this picture is ' + f.picture.width + ' × ' + f.picture.height + ' pixels on a 400 × 224 screen. It is drawn with the origin on the object\'s position.'));
  }

  function copyToVariants(f, variants) {
    for (const v of variants) { v.picture = f.picture; v.ox = f.ox; v.oy = f.oy; v.night = null; v.cave = null; v.mine = true; }
    changed('frames');
    toast('Copied into ' + variants.map((v) => v.name).join(', ') + '.', 'good');
  }

  function drawEditor() {
    const f = activeFrame();
    if (!f) return;
    const refs = compareFrames(f).map((r) => ({ picture: r.frame.picture, ox: r.frame.ox, oy: r.frame.oy, tint: r.tint }));
    editor.draw(f, { ghost: show.ghost && f.orig ? f.orig : null, refs, view: show.view, mode: show.mode, grid: show.grid });
    renderReadout();
  }

  // ---- the pieces from the Pictures tab, to put into existing frames --------------------------------------------------------------------
  function renderPool() {
    clear(pool);
    const pieces = state.pieces.filter((p) => !p.skipped);
    pool.hidden = !pieces.length || !state.frames.length;
    if (pool.hidden) return;
    const f = activeFrame();
    pool.append(h('h2', {}, 'Your pieces (' + pieces.length + ')'),
      h('p', { class: 'muted' }, 'Select a frame above, then click a piece to put it into that frame. The old origin is kept in proportion (feet stay feet) - adjust it afterwards.'),
      h('div', { class: 'row' },
        h('button', { type: 'button', disabled: !f, onclick: () => fillInOrder(pieces), title: 'Piece 1 into the selected frame, piece 2 into the next one, and so on (palette variants like up_0@1 are skipped)' }, 'Fill in order, starting at the selected frame'),
        h('button', { type: 'button', onclick: () => matchNames(pieces), title: 'A piece goes into the frame with the same name as the picture file it came from (walk_3.png -> walk_3)' }, 'Match by file name')));
    const strip = h('div', { class: 'strip', style: { marginTop: '8px' } });
    pieces.slice(0, 400).forEach((p, n) => strip.append(h('div', { class: 'cell', title: 'Put this piece into ' + (f ? f.name : 'the selected frame'), onclick: () => assign(p) },
      h('div', { class: 'pic checker' }, thumb(p.picture, 64)), h('div', { class: 'label' }, n + '  ' + p.picture.width + '×' + p.picture.height))));
    pool.append(strip);
  }

  function put(frame, piece) {
    frame.picture = piece.picture;
    [frame.ox, frame.oy] = matchingOrigin(frame, piece.picture);
    frame.night = null;
    frame.cave = null;
    frame.mine = true;
  }

  function assign(piece) {
    const f = activeFrame();
    if (!f) { toast('Select a frame first.'); return; }
    put(f, piece);
    const next = state.frames.slice(state.frames.indexOf(f) + 1).find((o) => isVariantName(f.name) || !isVariantName(o.name));     // (palette variants follow their frame: see the note in the inspector)
    state.selected = next ? [next.id] : [f.id];
    state.activeId = state.selected[0];
    changed('frames');
  }

  function fillInOrder(pieces) {
    const f = activeFrame();
    if (!f) return;
    const start = state.frames.indexOf(f);
    const targets = state.frames.filter((o, i) => i === start || (i > start && (isVariantName(f.name) || !isVariantName(o.name))));   // palette variants (up_0@1) are not in the row
    const count = Math.min(pieces.length, targets.length);
    if (!count) return;
    for (let i = 0; i < count; i++) put(targets[i], pieces[i]);
    const next = targets[count] || targets[count - 1];
    state.selected = [next.id];
    state.activeId = state.selected[0];
    changed('frames');
    const skipped = state.frames.some((o) => isVariantName(o.name));
    toast(count + ' frames re-drawn' + (pieces.length > count ? ' (' + (pieces.length - count) + ' pieces were left over: there were no more frames)' : '') + '.' +
      (skipped ? ' Palette variants such as up_0@1 were skipped: select their frame and use "Use this picture for them too".' : ''), 'good');
  }

  function matchNames(pieces) {
    let done = 0;
    for (const p of pieces) {
      const f = state.frames.find((o) => o.name.toLowerCase() === p.label.toLowerCase());
      if (f) { put(f, p); done++; }
    }
    changed('frames');
    toast(done ? done + ' frames re-drawn.' : 'No piece has the same name as a frame. (Pieces of a single picture are called picture_0, picture_1 …)', done ? 'good' : 'error');
  }

  // ---- put it together ----------------------------------------------------------------------------------------------------------------
  function render(what) {
    const none = !state.frames.length;
    empty.hidden = !none;
    cols.hidden = none;
    if (none) { pool.hidden = true; return; }
    state.selected = state.selected.filter((id) => frameById(id));          // (frames may have been deleted)
    if (!state.selected.length) state.selected = [state.frames[0].id];
    if (what === 'selection') { syncSelection(); renderHeader(); renderInspector(); renderPool(); return; }
    if (what === 'origin') { drawEditor(); syncNumbers(); return; }
    if (what === 'pieces') { renderPool(); return; }
    renderHeader();
    renderGrid();
    renderInspector();
    renderPool();
  }
  onChange((what) => { if (state.step === 'frames' && what !== 'name') render(what); });
  return { render: () => render('all') };
}
