// Step 3 - Animations: lists of frames with a speed.  The preview plays them with the game's own timing (animplayer.js is a copy of
// engine/sprites.py ObjAnimator): 1 tick = 1/60 of a second, a frame is shown for `ticks` ticks.
import { buildAnimations, Player } from './animplayer.js';
import { animsToJson, newAnimation } from './sheetio.js';
import { clear, h, thumb } from './dom.js';
import { numberField } from './widgets.js';
import { ANIM_RE, changed, onChange, state, toast, uniqueName } from './store.js';

const TICK_MS = 1000 / 60;

export function mountAnims(root) {
  const intro = h('div', { class: 'panel' });
  const body = h('div', { class: 'cols wide-right' });
  const listPanel = h('div', { class: 'panel' });
  const editPanel = h('div', { class: 'panel' });
  body.append(editPanel, listPanel);
  root.append(intro, body);

  // ---- the preview --------------------------------------------------------------------------------------------------------------
  const stageCanvas = h('canvas');
  const stage = h('div', { class: 'stage checker' }, stageCanvas);
  const status = h('span', { class: 'muted small mono' });
  let player = null, playing = true, running = false, last = 0, acc = 0, shownKey = '', stepEls = [], slow = false, showOrigin = false;

  const current = () => (state.anims && state.anims.list[state.animSelected]) || null;
  const frameNamed = (name) => state.frames.find((f) => f.name === name) || null;

  function restartPlayer() {
    const a = current();
    if (!a || !a.steps.length) { player = null; return; }
    try {
      player = new Player(buildAnimations(animsToJson({ comments: {}, list: state.anims.list })), a.name);
    } catch (err) { player = null; }
    acc = 0;
    shownKey = '';
  }

  function stageSize(a) {
    let minX = 0, maxX = 1, minY = 0, maxY = 1;
    for (const s of a.steps) {
      const f = frameNamed(s.frame);
      if (!f) continue;
      minX = Math.min(minX, -f.ox); maxX = Math.max(maxX, f.picture.width - f.ox);
      minY = Math.min(minY, -f.oy); maxY = Math.max(maxY, f.picture.height - f.oy);
    }
    // frames of other animations of a chain (then) matter too
    for (const other of state.anims.list) for (const s of other.steps) {
      const f = frameNamed(s.frame);
      if (!f) continue;
      minX = Math.min(minX, -f.ox); maxX = Math.max(maxX, f.picture.width - f.ox);
      minY = Math.min(minY, -f.oy); maxY = Math.max(maxY, f.picture.height - f.oy);
    }
    const pad = 8;
    const w = Math.min(600, Math.max(48, maxX - minX + 2 * pad)), hh = Math.min(400, Math.max(48, maxY - minY + 2 * pad));
    return { w, h: hh, ox: pad - minX, oy: pad - minY, zoom: Math.max(1, Math.min(8, Math.floor(Math.min(440 / w, 300 / hh)))) };
  }

  function drawStage() {
    const a = current();
    if (!a) return;
    const size = stageSize(a);
    if (stageCanvas.width !== size.w || stageCanvas.height !== size.h) { stageCanvas.width = size.w; stageCanvas.height = size.h; }
    stageCanvas.style.width = size.w * size.zoom + 'px';
    stageCanvas.style.height = size.h * size.zoom + 'px';
    const ctx = stageCanvas.getContext('2d');
    ctx.clearRect(0, 0, size.w, size.h);
    const f = player && player.frame ? frameNamed(player.frame) : null;
    if (f) {
      const copy = document.createElement('canvas');
      copy.width = f.picture.width; copy.height = f.picture.height;
      copy.getContext('2d').putImageData(new ImageData(f.picture.data, f.picture.width, f.picture.height), 0, 0);
      ctx.drawImage(copy, size.ox - f.ox, size.oy - f.oy);
    }
    if (showOrigin) {
      ctx.fillStyle = '#ff3b3b';
      ctx.fillRect(size.ox - 1, size.oy, 3, 1);
      ctx.fillRect(size.ox, size.oy - 1, 1, 3);
    }
  }

  function tick(now) {
    if (state.step !== 'anims') { running = false; return; }
    requestAnimationFrame(tick);
    const dt = Math.min(250, now - last);
    last = now;
    if (!player || !playing) return;
    acc += dt * (slow ? 0.25 : 1);
    let steps = 0;
    while (acc >= TICK_MS && steps < 10) { player.step(); acc -= TICK_MS; steps++; }
    if (steps) {
      const key = player.frame + '|' + player.anim + '|' + player.index;
      if (key !== shownKey) {
        shownKey = key;
        drawStage();
        const a = current();
        const at = player.anim === a.name ? player.index - 1 : -1;
        stepEls.forEach((el, i) => el.classList.toggle('playing', i === at));
        status.textContent = (player.anim !== a.name ? 'continues in "' + player.anim + '"   ' : '') + (player.finished ? 'stopped on the last frame (hold)' : 'frame ' + player.frame);
      }
    }
  }
  function startLoop() {
    if (running) return;
    running = true;
    last = performance.now();
    requestAnimationFrame(tick);
  }

  // ---- editing ------------------------------------------------------------------------------------------------------------------
  function touch() {
    state.anims.touched = true;
    changed('anims');
  }

  function renameAnimation(a, input) {
    const value = input.value.trim();
    if (value === a.name) return;
    if (!ANIM_RE.test(value) || state.anims.list.some((o) => o !== a && o.name === value)) {
      toast(!ANIM_RE.test(value) ? 'An animation name is 1 to 64 letters, digits or _ .' : 'There already is an animation called "' + value + '".', 'error');
      input.value = a.name;
      return;
    }
    for (const o of state.anims.list) if (o.then === a.name) o.then = value;
    a.name = value;
    touch();
  }

  function addStep(a, frameName) {
    a.steps.push({ frame: frameName, count: 1, ticks: null });
    touch();
  }

  function renderIntro() {
    clear(intro);
    if (state.anims) { intro.hidden = true; return; }
    intro.hidden = false;
    intro.append(h('h2', {}, 'This sheet has no animations yet'),
      h('p', {}, 'An animation is a list of frames and how long each one is shown. The game\'s code plays them by name. Animations are optional: an object that only ever shows one picture does not need any.'),
      h('div', { class: 'row' },
        h('button', { class: 'primary', type: 'button', disabled: !state.frames.length, onclick: () => {
          state.anims = { list: [], comments: { _about: 'Made with the sprite importer: every frame is shown for `ticks` ticks (1 tick = 1/60 s).' }, touched: true, foreign: new Set() };
          state.anims.list.push(newAnimation('idle', state.frames[0] && state.frames[0].name));
          state.animSelected = 0;
          changed('anims');
        } }, 'Make the first animation'),
        state.frames.length ? null : h('span', { class: 'muted' }, 'Add some frames first.')));
  }

  function renderList() {
    clear(listPanel);
    if (!state.anims) return;
    const list = h('div', { class: 'list' });
    state.anims.list.forEach((a, i) => list.append(h('button', { type: 'button', 'aria-pressed': String(i === state.animSelected), onclick: () => { state.animSelected = i; restartPlayer(); changed('anims', false); } },
      a.name + '  ', h('span', { class: 'muted small' }, a.steps.reduce((n, s) => n + s.count, 0) + ' frames'))));
    listPanel.append(h('h2', {}, 'Animations (' + state.anims.list.length + ')'), list,
      h('div', { class: 'row', style: { marginTop: '10px' } },
        h('button', { type: 'button', class: 'small', onclick: () => {
          const name = uniqueName('anim', new Set(state.anims.list.map((x) => x.name)));
          state.anims.list.push(newAnimation(name, state.frames[0] && state.frames[0].name));
          state.animSelected = state.anims.list.length - 1;
          touch();
        } }, 'New animation'),
        h('button', { type: 'button', class: 'small', disabled: !current(), onclick: () => {
          const a = current();
          const copy = JSON.parse(JSON.stringify(a));
          copy.name = uniqueName(a.name + '_copy', new Set(state.anims.list.map((x) => x.name)));
          state.anims.list.splice(state.animSelected + 1, 0, copy);
          state.animSelected += 1;
          touch();
        } }, 'Duplicate'),
        h('button', { type: 'button', class: 'small danger', disabled: !current(), onclick: () => {
          const a = current();
          for (const o of state.anims.list) if (o.then === a.name) o.then = '';
          state.anims.list.splice(state.animSelected, 1);
          state.animSelected = Math.max(0, Math.min(state.animSelected, state.anims.list.length - 1));
          touch();
        } }, 'Delete')),
      h('p', { class: 'muted small', style: { marginTop: '14px' } }, 'The file is saved as ', h('code', {}, state.name + '_anims.json'),
        '. The game loads it with ', h('code', {}, 'assets.animations("' + state.dir + '/' + (state.name || 'name') + '_anims")'), '.'));
  }

  function endValue(a) { return a.then ? 'then:' + a.then : a.loop; }

  function renderEditor() {
    clear(editPanel);
    editPanel.hidden = !state.anims;
    const a = current();
    if (!state.anims) return;
    if (!a) { editPanel.append(h('p', { class: 'muted' }, 'Make an animation with "New animation".')); return; }

    const name = h('input', { type: 'text', name: 'anim-name', value: a.name, maxLength: 64, spellcheck: false });
    name.addEventListener('change', () => renameAnimation(a, name));
    const speed = numberField('Show each frame for', a.ticks === null ? 4 : a.ticks, (v) => { a.ticks = Math.max(1, v); updateFps(); touchQuiet(); }, { name: 'ticks', min: 1, max: 600, width: 64, title: 'ticks; the game runs 60 per second' });
    const fps = h('span', { class: 'muted small' });
    const updateFps = () => { fps.textContent = 'ticks   (= ' + (60 / (a.ticks === null ? 4 : a.ticks)).toFixed(1).replace(/\.0$/, '') + ' pictures a second)'; };
    updateFps();
    const end = h('select', {},
      h('option', { value: 'repeat' }, 'start again from the beginning'),
      h('option', { value: 'hold' }, 'stay on the last frame'),
      ...state.anims.list.filter((o) => o !== a).map((o) => h('option', { value: 'then:' + o.name }, 'continue with "' + o.name + '"')));
    end.value = endValue(a);
    end.addEventListener('change', () => {
      if (end.value.startsWith('then:')) { a.then = end.value.slice(5); a.loop = 'repeat'; } else { a.then = ''; a.loop = end.value; }
      touch();
    });
    const loopFrom = numberField('start again from step', a.loopFrom || 0, (v) => { a.loopFrom = v || null; touchQuiet(); }, { min: 0, max: 9999, width: 56, title: 'The step (0 = the first) the animation jumps back to when it starts again' });
    editPanel.append(h('div', { class: 'row' }, h('label', { class: 'inline', style: { flex: 1 } }, 'Name', name)),
      h('div', { class: 'row', style: { marginTop: '8px' } }, speed, fps),
      h('div', { class: 'row', style: { marginTop: '8px' } }, h('label', { class: 'inline' }, 'When it ends:', end), a.then || a.loop === 'hold' ? null : loopFrom),
      ...(a.speedDriven ? [h('p', { class: 'note small' }, 'The game\'s code sets this animation\'s speed itself (speed_driven). The numbers here are the starting values.')] : []));

    // the steps
    editPanel.append(h('h3', {}, 'Frames of the animation (' + a.steps.reduce((n, s) => n + s.count, 0) + ')'));
    const steps = h('div', { class: 'steplist' });
    stepEls = [];
    a.steps.forEach((s, i) => {
      const f = frameNamed(s.frame);
      const times = h('input', { type: 'number', min: 1, max: 999, value: String(s.count), title: 'How many times in a row (the game writes it as name*3)' });
      times.addEventListener('input', () => { const v = parseInt(times.value, 10); if (v >= 1) { s.count = v; touchQuiet(); } });
      const own = h('input', { type: 'number', min: 1, max: 600, value: s.ticks === null ? '' : String(s.ticks), placeholder: String(a.ticks === null ? 4 : a.ticks), title: 'Ticks for this frame only (empty = the animation\'s speed)' });
      own.addEventListener('input', () => { const v = parseInt(own.value, 10); s.ticks = v >= 1 ? v : null; touchQuiet(); });
      const el = h('div', { class: 'step' },
        h('div', { class: 'pic checker' }, f ? thumb(f.picture, 64) : state.anims.foreign.has(s.frame) ? h('span', { class: 'muted small', title: 'A frame of another sheet: the game plays it, but it cannot be shown here' }, 'other sheet') : h('span', { class: 'bad' }, 'missing')),
        h('div', { class: 'small mono', style: { maxWidth: '84px', overflow: 'hidden', textOverflow: 'ellipsis', whiteSpace: 'nowrap' }, title: s.frame }, s.frame),
        h('div', { class: 'row tight small' }, '×', times),
        h('div', { class: 'row tight small' }, 'ticks', own),
        h('div', { class: 'tools' },
          h('button', { type: 'button', class: 'small', disabled: i === 0, title: 'Move earlier', onclick: () => { [a.steps[i - 1], a.steps[i]] = [a.steps[i], a.steps[i - 1]]; touch(); } }, '◀'),
          h('button', { type: 'button', class: 'small', disabled: i === a.steps.length - 1, title: 'Move later', onclick: () => { [a.steps[i + 1], a.steps[i]] = [a.steps[i], a.steps[i + 1]]; touch(); } }, '▶'),
          h('button', { type: 'button', class: 'small danger', title: 'Remove', onclick: () => { a.steps.splice(i, 1); touch(); } }, '✕')));
      stepEls.push(el);
      steps.append(el);
    });
    if (!a.steps.length) steps.append(h('p', { class: 'muted' }, 'No frames yet - click frames below to add them.'));
    editPanel.append(steps);
    const others = [...new Set(a.steps.map((s) => s.frame).filter((n) => state.anims.foreign.has(n) && !frameNamed(n)))];
    if (others.length) editPanel.append(h('p', { class: 'note small' }, 'This animation also plays frames that belong to another sheet (' + others.join(', ') + '). The game shows them; they cannot be previewed here, and you can reorder or retime them but not draw them.'));

    // the palette
    editPanel.append(h('h3', {}, 'Add a frame'),
      h('div', { class: 'row tight', style: { marginBottom: '6px' } },
        h('button', { type: 'button', class: 'small', disabled: !state.frames.length, onclick: () => { for (const f of state.frames) a.steps.push({ frame: f.name, count: 1, ticks: null }); touch(); } }, 'Add all frames in order'),
        h('button', { type: 'button', class: 'small', disabled: !a.steps.length, onclick: () => { a.steps = []; touch(); } }, 'Clear')));
    const palette = h('div', { class: 'strip' });
    for (const f of state.frames) palette.append(h('div', { class: 'cell', title: 'Add ' + f.name, onclick: () => addStep(a, f.name) }, h('div', { class: 'pic checker' }, thumb(f.picture, 64)), h('div', { class: 'label' }, f.name)));
    editPanel.append(palette);

    // the preview
    const play = h('button', { type: 'button', class: 'small', onclick: () => { playing = !playing; play.textContent = playing ? 'Pause' : 'Play'; } }, playing ? 'Pause' : 'Play');
    editPanel.append(h('h3', {}, 'Preview (the game\'s own timing, 60 ticks a second)'),
      h('div', { class: 'row tight', style: { marginBottom: '6px' } }, play,
        h('button', { type: 'button', class: 'small', onclick: () => { restartPlayer(); playing = true; play.textContent = 'Pause'; } }, 'Restart'),
        h('label', { class: 'inline small' }, h('input', { type: 'checkbox', checked: slow, onchange: (e) => { slow = e.target.checked; } }), 'slow motion (¼)'),
        h('label', { class: 'inline small' }, h('input', { type: 'checkbox', checked: showOrigin, onchange: (e) => { showOrigin = e.target.checked; shownKey = ''; drawStage(); } }), 'show the origin'),
        status),
      stage);
  }

  /** an edit that changes numbers only: keep the editor (and the focus in its fields), just restart the preview */
  function touchQuiet() {
    state.anims.touched = true;
    state.dirty = true;
    restartPlayer();
    const a = current();
    const total = a.steps.reduce((n, s) => n + s.count, 0);
    editPanel.querySelector('h3').textContent = 'Frames of the animation (' + total + ')';
  }

  function render(what) {
    renderIntro();
    if (!state.anims) { body.hidden = true; return; }
    body.hidden = false;
    state.animSelected = Math.max(0, Math.min(state.animSelected, state.anims.list.length - 1));
    renderEditor();
    renderList();
    restartPlayer();
    drawStage();
    startLoop();
  }
  onChange((what) => { if (state.step === 'anims' && what !== 'name' && what !== 'origin' && what !== 'selection') render(what); });
  return { render: () => render() };
}
