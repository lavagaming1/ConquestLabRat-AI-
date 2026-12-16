// Step 3 - Animations: lists of frames with a speed.  The preview plays them with the game's own timing (animplayer.js is a copy of
// engine/sprites.py ObjAnimator): 1 tick = 1/60 of a second, a frame is shown for `ticks` ticks.
import { bestShift, LINE_UP_METHODS, lineUpFrames, moveWords, percent } from './align.js';
import { buildAnimations, Player } from './animplayer.js';
import { animsToJson, newAnimation } from './sheetio.js';
import { canvasOf, clear, h, svg, thumb, tintedCanvas } from './dom.js';
import { TINTS } from './origin_editor.js';
import { numberField } from './widgets.js';
import { ANIM_RE, changed, onChange, rememberOrigins, snapshotOrigins, state, toast, undoLabel, undoOrigins, uniqueName } from './store.js';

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
  const guideSvg = svg('svg', {});                               // the guide lines over the picture: thin, whatever the zoom
  const stage = h('div', { class: 'stage checker' }, stageCanvas, guideSvg);
  const status = h('span', { class: 'muted small mono' });
  let player = null, playing = true, running = false, last = 0, acc = 0, shownKey = '', stepEls = [], slow = false, showOrigin = false;
  let manual = null;                                             // the step being looked at while paused (null = the preview plays)
  let guides = false, onion = false, faint = false;              // preview aids: guide lines, the frame before (tinted), every frame faintly
  let shownName = null, prevName = null;                         // the frame on the stage, and the one before it, while the preview plays
  let playButton = null, lineUpMethod = 'overlap';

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
    shownName = null;
    prevName = null;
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
    const f = shownFrame(a);
    if (faint) for (const other of uniqueFrames(a)) { ctx.globalAlpha = 0.2; ctx.drawImage(canvasOf(other.picture), size.ox - other.ox, size.oy - other.oy); }
    const before = onion ? frameBefore(a) : null;
    if (before && before !== f) {                               // the frame before, tinted red, under the one shown
      ctx.globalAlpha = 0.65;
      ctx.drawImage(tintedCanvas(before.picture, TINTS.red, 0.55), size.ox - before.ox, size.oy - before.oy);
    }
    ctx.globalAlpha = 1;
    if (f) ctx.drawImage(canvasOf(f.picture), size.ox - f.ox, size.oy - f.oy);
    if (showOrigin) {
      ctx.fillStyle = '#ff3b3b';
      ctx.fillRect(size.ox - 1, size.oy, 3, 1);
      ctx.fillRect(size.ox, size.oy - 1, 1, 3);
    }
    clear(guideSvg);                                            // guide lines through the origin: a part that should stand still, but moves, crosses them
    guideSvg.setAttribute('viewBox', '0 0 ' + size.w + ' ' + size.h);
    guideSvg.setAttribute('width', size.w * size.zoom);
    guideSvg.setAttribute('height', size.h * size.zoom);
    guideSvg.dataset.guides = guides ? 'on' : 'off';
    if (guides) guideSvg.append(svg('line', { class: 'guide', x1: 0, y1: size.oy, x2: size.w, y2: size.oy }), svg('line', { class: 'guide', x1: size.ox, y1: 0, x2: size.ox, y2: size.h }));
  }

  /** the frame on the stage: the step being looked at, or what the preview plays */
  function shownFrame(a) {
    if (manual !== null && a.steps[manual]) return frameNamed(a.steps[manual].frame);
    return player && player.frame ? frameNamed(player.frame) : null;
  }

  /** the frame shown before the one on the stage (the last step is "before" the first one when the animation starts again) */
  function frameBefore(a) {
    if (manual !== null && a.steps[manual]) {
      const at = manual > 0 ? manual - 1 : (!a.then && a.loop !== 'hold' && a.steps.length > 1 ? a.steps.length - 1 : -1);
      return at >= 0 ? frameNamed(a.steps[at].frame) : null;
    }
    return prevName ? frameNamed(prevName) : null;
  }

  /** the frames of the animation, each once, in the order they first appear (frames of other sheets cannot be shown, so they are left out) */
  function uniqueFrames(a) {
    const out = [];
    for (const s of a.steps) { const f = frameNamed(s.frame); if (f && !out.includes(f)) out.push(f); }
    return out;
  }

  /** look at one step, paused */
  function lookAt(i) {
    const a = current();
    if (!a || !a.steps[i]) return;
    manual = i;
    playing = false;
    if (playButton) playButton.textContent = 'Play';
    shownKey = '';
    drawStage();
    stepEls.forEach((el, n) => { el.classList.toggle('viewing', n === i); el.classList.remove('playing'); });
    status.textContent = 'looking at step ' + (i + 1) + ' of ' + a.steps.length + ': ' + a.steps[i].frame;
  }

  /** the step before / after the one shown (from the one that plays, when it plays) */
  function stepBy(direction) {
    const a = current();
    if (!a || !a.steps.length) return;
    let at = manual;
    if (at === null) { at = a.steps.findIndex((s) => player && s.frame === player.frame); if (at < 0) at = direction > 0 ? -1 : 0; }
    lookAt((at + direction + a.steps.length) % a.steps.length);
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
        if (player.frame !== shownName) { prevName = shownName; shownName = player.frame; }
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

  // ---- does every frame lie on the one before it?  (the same overlap check as on the Frames tab, for the order the animation shows them in) ----
  const MAX_CHECKS = 40;

  /** every frame, one name per picture shown: walk_0*2, walk_1 -> [walk_0, walk_0, walk_1] */
  function sequence(a) {
    const out = [];
    for (const s of a.steps) for (let i = 0; i < s.count; i++) out.push(s.frame);
    return out;
  }

  /** the origins changed (here, not on the Frames tab): show it */
  function afterOrigins(a, box) {
    state.dirty = true;
    renderChecks(a, box);
    shownKey = '';
    drawStage();
  }

  function renderChecks(a, box) {
    clear(box);
    const seq = sequence(a);
    const pairs = [], seen = new Set();
    const add = (from, to, seam) => {
      const A = frameNamed(from), B = frameNamed(to);
      if (!A || !B || A === B || seen.has(from + '>' + to)) return;
      seen.add(from + '>' + to);
      pairs.push({ A, B, seam });
    };
    for (let i = 1; i < seq.length; i++) add(seq[i - 1], seq[i], false);
    if (seq.length > 1 && !a.then && a.loop !== 'hold') add(seq[seq.length - 1], seq[Math.min(a.loopFrom || 0, seq.length - 1)], true);   // when it starts again
    if (!pairs.length) {
      box.append(h('p', { class: 'muted small', style: { margin: 0 } }, 'Add at least two different frames to the animation and this lists how well each one lies on the one before it.'));
      return;
    }
    const lines = [];
    let off = 0, unsure = 0;
    for (const { A, B, seam } of pairs.slice(0, MAX_CHECKS)) {
      const best = bestShift(B, [A]);
      let kind, mark, text;
      if (best.unsure) { kind = 'unsure'; mark = '?'; text = 'too different to judge by overlap (at best ' + percent(best.top) + ')'; unsure++; }
      else if (best.better) { kind = 'off'; mark = '\u26a0'; text = B.name + '\'s picture should move ' + moveWords(best.shift) + ' (overlap ' + percent(best.current) + ' now, ' + percent(best.score) + ' then)'; off++; }
      else { kind = 'ok'; mark = '\u2714'; text = 'lined up (overlap ' + percent(best.current) + ')'; }
      lines.push(h('div', { class: 'align-line', dataset: { state: kind, from: A.name, to: B.name } },
        h('span', { class: 'verdict' }, mark), h('strong', {}, A.name + ' \u2192 ' + B.name + (seam ? '  (when it starts again)' : '')), h('span', {}, text),
        best.better ? h('button', { type: 'button', class: 'small', name: 'fix-step', title: 'Move ' + B.name + '\'s origin so that its picture lies where it matches best (this changes every animation that shows ' + B.name + ')',
          onclick: () => { rememberOrigins('moved ' + B.name, snapshotOrigins([B])); B.ox -= best.shift[0]; B.oy -= best.shift[1]; afterOrigins(a, box); } }, 'Fix') : null));
    }
    // (a long animation is only checked as far as the list goes - the summary says so, it must not claim more than was looked at)
    const cut = pairs.length > MAX_CHECKS, checked = Math.min(pairs.length, MAX_CHECKS);
    const summary = cut
      ? (off ? 'Of the first ' + checked + ' changes from one frame to the next, ' + off + ' are not lined up.' : unsure ? 'Nothing is clearly off in the first ' + checked + ' changes, but ' + unsure + ' pairs are too different to judge by overlap.' : 'The first ' + checked + ' changes from one frame to the next are all lined up.')
      : (off ? off + ' of ' + pairs.length + ' changes from one frame to the next are not lined up.' : unsure ? 'Nothing is clearly off, but ' + unsure + ' pairs are too different to judge by overlap.' : 'Every change from one frame to the next is lined up.');
    const shown = [h('p', { class: 'small', style: { margin: '0 0 4px' }, dataset: { summary: off ? 'off' : unsure ? 'unsure' : 'ok' } }, summary), ...lines];
    if (cut) shown.push(h('p', { class: 'muted small' }, '... and ' + (pairs.length - MAX_CHECKS) + ' more changes that are not checked here (the list stops at ' + MAX_CHECKS + ').'));
    if (off) shown.push(h('p', { class: 'muted small', style: { margin: '6px 0 0' }, dataset: { hint: 'on-purpose' } },
      '\u26a0 is not always a mistake: a frame that is meant to move (a body that bobs up and down, a jump) is listed too. Fix only the ones that should stand still - "Line up every frame" below moves all of them, the ones that should move included.'));
    box.append(...shown);
    const method = h('select', { name: 'lineup-method', title: 'How "line up" decides where a frame goes' },
      LINE_UP_METHODS.map(([key, label, title]) => h('option', { value: key, title }, label)));
    method.value = lineUpMethod;
    method.addEventListener('change', () => { lineUpMethod = method.value; });
    const run = (mode) => {
      const frames = uniqueFrames(a);
      const before = snapshotOrigins(frames);
      const moved = frames.length > 1 ? lineUpFrames(frames, lineUpMethod, mode) : 0;
      toast(moved ? moved + (moved === 1 ? ' frame moved.' : ' frames moved.') : 'Nothing to move: the frames already lie where they match best.', moved ? 'good' : 'info');
      if (moved) { rememberOrigins('moved ' + moved + (moved === 1 ? ' frame' : ' frames'), before); afterOrigins(a, box); }
    };
    const undo = () => {
      const label = undoOrigins();
      if (label === null) return;
      toast('Undone: ' + label + '.', 'info');
      afterOrigins(a, box);
    };
    box.append(h('div', { class: 'row tight', style: { marginTop: '8px' } }, h('span', { class: 'muted small' }, 'Line up every frame of this animation by'), method,
      h('button', { type: 'button', class: 'small', name: 'lineup-chain', title: 'The second frame with the first, the third with the second (as moved), and so on', onclick: () => run('chain') }, 'with the one before it'),
      h('button', { type: 'button', class: 'small', name: 'lineup-first', title: 'Every frame with the first frame of the animation', onclick: () => run('first') }, 'with the first one'),
      h('button', { type: 'button', class: 'small', name: 'undo-origins', disabled: !undoLabel(), title: 'Take back the last line-up or fix', onclick: undo }, undoLabel() ? 'Undo: ' + undoLabel() : 'Undo')));
  }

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
      const el = h('div', { class: 'step' + (manual === i ? ' viewing' : '') },
        h('div', { class: 'pic checker', title: f ? 'Look at this step on the stage below (paused)' : '', onclick: () => { if (f) lookAt(i); } }, f ? thumb(f.picture, 64) : state.anims.foreign.has(s.frame) ? h('span', { class: 'muted small', title: 'A frame of another sheet: the game plays it, but it cannot be shown here' }, 'other sheet') : h('span', { class: 'bad' }, 'missing')),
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

    // does every frame lie on the one before it?
    const checks = h('div', { class: 'align-box', id: 'align-checks' });
    editPanel.append(h('h3', {}, 'Alignment check'), checks);
    renderChecks(a, checks);

    // the palette
    editPanel.append(h('h3', {}, 'Add a frame'),
      h('div', { class: 'row tight', style: { marginBottom: '6px' } },
        h('button', { type: 'button', class: 'small', disabled: !state.frames.length, onclick: () => { for (const f of state.frames) a.steps.push({ frame: f.name, count: 1, ticks: null }); touch(); } }, 'Add all frames in order'),
        h('button', { type: 'button', class: 'small', disabled: !a.steps.length, onclick: () => { a.steps = []; touch(); } }, 'Clear')));
    const palette = h('div', { class: 'strip' });
    for (const f of state.frames) palette.append(h('div', { class: 'cell', title: 'Add ' + f.name, onclick: () => addStep(a, f.name) }, h('div', { class: 'pic checker' }, thumb(f.picture, 64)), h('div', { class: 'label' }, f.name)));
    editPanel.append(palette);

    // the preview
    const play = h('button', { type: 'button', class: 'small', name: 'play', onclick: () => {
      playing = !playing;
      if (playing) { manual = null; stepEls.forEach((el) => el.classList.remove('viewing')); }
      play.textContent = playing ? 'Pause' : 'Play';
    } }, playing ? 'Pause' : 'Play');
    playButton = play;
    const aid = (label, title, value, set) => h('label', { class: 'inline small', title }, h('input', { type: 'checkbox', checked: value, onchange: (e) => { set(e.target.checked); shownKey = ''; drawStage(); } }), label);
    editPanel.append(h('h3', {}, 'Preview (the game\'s own timing, 60 ticks a second)'),
      h('div', { class: 'row tight', style: { marginBottom: '6px' } }, play,
        h('button', { type: 'button', class: 'small', onclick: () => { restartPlayer(); manual = null; stepEls.forEach((el) => el.classList.remove('viewing')); playing = true; play.textContent = 'Pause'; } }, 'Restart'),
        h('button', { type: 'button', class: 'small', name: 'step-back', title: 'Pause and show the step before', onclick: () => stepBy(-1) }, '\u25c0 Step'),
        h('button', { type: 'button', class: 'small', name: 'step-forward', title: 'Pause and show the next step', onclick: () => stepBy(1) }, 'Step \u25b6'),
        h('label', { class: 'inline small' }, h('input', { type: 'checkbox', checked: slow, onchange: (e) => { slow = e.target.checked; } }), 'slow motion (¼)'),
        h('label', { class: 'inline small' }, h('input', { type: 'checkbox', checked: showOrigin, onchange: (e) => { showOrigin = e.target.checked; shownKey = ''; drawStage(); } }), 'show the origin'),
        status),
      h('div', { class: 'row tight', style: { marginBottom: '6px' } }, h('span', { class: 'muted small' }, 'Check by eye:'),
        aid('guide lines', 'Thin lines through the origin. A part that should stand still must not cross them from one frame to the next.', guides, (v) => { guides = v; }),
        aid('the frame before (red)', 'The frame shown before this one, tinted red, behind it', onion, (v) => { onion = v; }),
        aid('every frame, faintly', 'All frames of the animation on top of each other. A body that is lined up looks solid, one that is not looks doubled.', faint, (v) => { faint = v; })),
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
