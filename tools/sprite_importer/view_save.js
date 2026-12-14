// Step 4 - Save: what will be written, the night picture choice, the save button - and your sheets that already are in assets_custom/.
import { atlasPreview, openSheet, removeMyVersion, saveSheet } from './sheetio.js';
import { canvasCopy, clear, h } from './dom.js';
import { onChange, problems, state, toast, changed } from './store.js';

export function mountSave(root, goTo, hooks) {
  const summary = h('div', { class: 'panel' });
  const night = h('div', { class: 'panel' });
  const cave = h('div', { class: 'panel' });
  const result = h('div', { class: 'panel' });
  const mine = h('div', { class: 'panel' });
  root.append(summary, night, cave, result, mine);
  let saving = false;

  function renderSummary() {
    clear(summary);
    const list = problems();
    const fresh = state.frames.filter((f) => !f.fixed).length;
    const redrawn = state.frames.filter((f) => f.fixed && f.mine).length;
    const kept = state.frames.length - fresh - redrawn;
    const target = state.dir + '/' + (state.name || '…');
    summary.append(h('h2', {}, 'Save'),
      h('table', { class: 'plain' },
        h('tr', {}, h('th', {}, 'Sheet'), h('td', {}, h('code', {}, 'assets_custom/' + target + '.png'), ' and ', h('code', {}, '.json'),
          state.existing ? (state.existing.hasOriginal ? h('span', { class: 'muted' }, '  - replaces the game\'s sheet of the same name (the original in assets/ stays untouched)') : h('span', { class: 'muted' }, '  - your own sheet')) : h('span', { class: 'muted' }, '  - a new sheet'))),
        h('tr', {}, h('th', {}, 'Frames'), h('td', {}, state.frames.length + ' in all' + (state.existing && state.existing.hasOriginal ? ' - ' + redrawn + ' re-drawn, ' + fresh + ' new, ' + kept + ' as the game has them' : ''))),
        h('tr', {}, h('th', {}, 'Animations'), h('td', {}, state.anims ? state.anims.list.length + (state.anims.touched ? ' (will be saved as ' + (state.name || 'name') + '_anims.json)' : ' (not changed: the game\'s own file is used)') : 'none'))));
    if (state.frames.length && !list.some((p) => p.step === 'frames' || p.step === 'pictures')) {
      const atlas = atlasPreview();
      summary.append(h('p', { class: 'muted small' }, 'The pictures are packed into one atlas of ' + atlas.width + ' × ' + atlas.height + ' pixels:'),
        h('div', { class: 'checker', style: { overflow: 'auto', maxHeight: '320px', border: '1px solid var(--line)', borderRadius: '6px' } }, canvasCopy(atlas)));
    }
    if (list.length) {
      summary.append(h('div', { class: 'note bad', style: { marginTop: '10px' } }, h('strong', {}, 'Before you can save:'),
        h('ul', { style: { margin: '6px 0 0 18px', padding: 0 } }, list.map((p) => h('li', {}, p.text + ' ', h('a', { href: '#', onclick: (e) => { e.preventDefault(); goTo(p.step); } }, 'Go there'))))));
    }
    summary.append(h('div', { style: { marginTop: '14px' } },
      h('button', { class: 'primary', id: 'do-save', type: 'button', disabled: !!list.length || saving, onclick: doSave }, saving ? 'Saving…' : 'Save to assets_custom/')));
  }

  function renderNight() {
    clear(night);
    const mineCount = state.frames.filter((f) => f.mine).length;
    const kept = state.frames.filter((f) => f.night).length;
    night.hidden = !mineCount;
    if (night.hidden) return;
    const same = h('input', { type: 'radio', name: 'night', checked: state.night.mode === 'same' });
    const darker = h('input', { type: 'radio', name: 'night', checked: state.night.mode === 'darker' });
    same.addEventListener('change', () => { state.night.mode = 'same'; changed('night'); });
    darker.addEventListener('change', () => { state.night.mode = 'darker'; changed('night'); });
    const amount = h('input', { type: 'range', min: 20, max: 100, value: state.night.amount, disabled: state.night.mode !== 'darker' });
    const amountLabel = h('span', { class: 'muted' }, state.night.amount + ' %');
    amount.addEventListener('input', () => { state.night.amount = +amount.value; amountLabel.textContent = amount.value + ' %'; state.dirty = true; });
    night.append(h('h2', {}, 'At night'),
      h('p', { class: 'muted' }, 'In the Sonic 4 boss event the world turns dark, and most of the game\'s sprites have a second, darker picture for that. What should the pictures you brought in look like then?'),
      h('div', { class: 'list' },
        h('label', { class: 'inline' }, same, 'The same as in daylight'),
        h('div', { class: 'row tight' }, h('label', { class: 'inline' }, darker, 'Darker, at'), amount, amountLabel, h('span', { class: 'muted small' }, 'of the brightness'))),
      ...(kept ? [h('p', { class: 'muted small' }, 'Frames you did not touch keep the game\'s own night pictures (' + kept + ' frames).')] : []));
  }

  function renderCave() {
    clear(cave);
    const kept = state.frames.filter((f) => f.cave).length;
    const mineCount = state.frames.filter((f) => f.mine).length;
    cave.hidden = !kept;
    if (cave.hidden) return;
    cave.append(h('h2', {}, 'In the cave'),
      h('p', { class: 'muted' }, 'Section 2 of Arid Valley act 1 (the cave) draws most sprites in its own colours, from a third picture next to the day and the night one (' + state.name + '.cave.png).'),
      h('p', { class: 'muted small' }, 'Frames you did not touch keep the game\'s own cave pictures (' + kept + ' frames)' +
        (mineCount ? '; the ' + mineCount + ' you brought in are drawn in their own colours there.' : '.')));
  }

  async function doSave() {
    saving = true;
    renderSummary();
    try {
      const wasNew = !state.existing;
      await saveSheet();
      toast('Saved ' + state.lastSave.files.length + ' files in assets_custom/.', 'good');
      hooks.refreshStartMenu();
      if (wasNew) toast('From now on this sheet is "yours": choose it under "Start from" to continue with it.');
    } catch (err) {
      toast(err.message, 'error');
    } finally {
      saving = false;
      render();
    }
  }

  function renderResult() {
    clear(result);
    const saved = state.lastSave;
    result.hidden = !saved;
    if (!saved || saved.key !== state.dir + '/' + state.name) { result.hidden = true; return; }
    const [dir, name] = saved.key.split('/');
    const original = state.existing && state.existing.hasOriginal;
    result.append(h('h2', { class: 'good' }, 'Saved'),
      h('ul', {}, saved.files.map((f) => h('li', {}, h('code', {}, f)))),
      original
        ? h('p', {}, 'Start the game as usual (', h('code', {}, 'python main.py'), '). It uses your version of ', h('code', {}, saved.key), ' instead of the game\'s own, and prints ',
          h('em', {}, 'Using your own art from assets_custom/'), ' at the start. The original in ', h('code', {}, 'assets/'), ' was not changed.')
        : h('div', {}, h('p', {}, 'This is a new sheet, so something has to use it. In the code of your object (game/objects/):'),
          h('pre', { class: 'code' }, 'self.sheet = world.assets.sheet("' + saved.key + '")\n' +
            (state.anims && state.anims.list.length ? 'self.anim = ObjAnimator(world.assets.animations("' + dir + '/' + name + '_anims"), "' + state.anims.list[0].name + '")\n# every tick: self.anim.step()   then   self.frame = self.anim.frame\n'
              : '# (no animations) set  self.frame = "' + (state.frames[0] ? state.frames[0].name : 'frame_name') + '"  - GameObject.draw() draws self.frame from self.sheet\n')),
          h('p', { class: 'muted small' }, 'Frames are drawn with their origin on the object\'s x / y. Hitboxes are not part of the sheet - they stay in the object\'s code.')));
  }

  function renderMine() {
    clear(mine);
    const custom = state.info.sheets.filter((s) => s.custom);
    mine.hidden = !custom.length;
    if (!custom.length) return;
    mine.append(h('h2', {}, 'Your sheets in assets_custom/'),
      h('table', { class: 'plain' }, custom.map((s) => h('tr', {},
        h('td', {}, h('code', {}, s.key), s.original ? h('span', { class: 'muted' }, '  replaces the game\'s sheet') : h('span', { class: 'muted' }, '  your own sheet')),
        h('td', { class: 'muted' }, s.frames + ' frames'),
        h('td', {},
          h('button', { type: 'button', class: 'small', onclick: () => edit(s) }, 'Continue editing'), ' ',
          h('button', { type: 'button', class: 'small danger', title: s.original ? 'Deletes your files; the game goes back to its own sheet' : 'Deletes your files', onclick: () => remove(s) }, s.original ? 'Go back to the game\'s own' : 'Delete'))))),
      h('p', { class: 'muted small' }, 'Folder: ', h('code', {}, state.info.custom_dir)));
  }

  async function edit(s) {
    if (state.dirty && !window.confirm('You have changes that are not saved yet. Throw them away?')) return;
    try { await openSheet(s.key, 'custom'); state.dirty = false; hooks.refreshStartMenu(); goTo('frames'); } catch (err) { toast(err.message, 'error'); }
  }

  async function remove(s) {
    const text = s.original ? 'Delete your version of ' + s.key + '? The game will use its own sheet again.' : 'Delete your sheet ' + s.key + ' and its animations? This cannot be undone.';
    if (!window.confirm(text)) return;
    try {
      await removeMyVersion(s.key);
      toast('Removed your files of ' + s.key + '.', 'good');
      hooks.refreshStartMenu();
    } catch (err) { toast(err.message, 'error'); }
    render();
  }

  function render() {
    renderSummary();
    renderNight();
    renderCave();
    renderResult();
    renderMine();
  }
  onChange((what) => { if (state.step === 'save' && what !== 'origin' && what !== 'selection') render(); });
  return { render };
}

