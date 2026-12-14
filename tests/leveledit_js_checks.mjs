// Checks for the level editor page's own code (tools/level_editor/*.js): the data model, drawing, undo / redo, the edit operations,
// collision shapes and picture import.      node tests/leveledit_js_checks.mjs zone.json expected.json [out.json [wide_zone.json [wide_out.json]]]
//
// tests/leveledit_js_checks.py runs this with
//   zone.json      what the editor server sends for the real level (tools/level_editor.py), so the page's reading of it is tested,
//   expected.json  numbers worked out by the GAME'S OWN Python code (the digest of every chunk's picture, check_level_data's answers ...),
// and compares what this file writes to out.json (an edited level, as the page would save it) with what the server and the game make of it.
// Needs Node.js only for this test - the editor itself needs nothing but Python and a web browser.
import assert from 'node:assert/strict';
import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const here = path.dirname(fileURLToPath(import.meta.url));
const page = path.join(here, '..', 'tools', 'level_editor');
const model = await import(path.join(page, 'model.js'));
const { History, EditError } = await import(path.join(page, 'history.js'));
const { Renderer, paletteRgba } = await import(path.join(page, 'render.js'));
const coll = await import(path.join(page, 'collision.js'));
const ops = await import(path.join(page, 'ops.js'));
const quant = await import(path.join(page, 'quantize.js'));
const imp = await import(path.join(page, 'chunk_import.js'));
const sel = await import(path.join(page, 'cell_selection.js'));
const png = await import(path.join(page, 'export_png.js'));
import zlib from 'node:zlib';

const zoneFile = process.argv[2], expectedFile = process.argv[3], outFile = process.argv[4];
const wideZoneFile = process.argv[5], wideOutFile = process.argv[6];       // (the wide level the Python side made, and where to write the wide edit)
const zone = JSON.parse(fs.readFileSync(zoneFile, 'utf8'));
const wideZone = wideZoneFile ? JSON.parse(fs.readFileSync(wideZoneFile, 'utf8')) : null;
const expected = JSON.parse(fs.readFileSync(expectedFile, 'utf8'));
const fresh = () => new model.Workspace(JSON.parse(JSON.stringify(zone)));       // a new copy of the level to damage

const checks = [];
const check = (name, fn) => checks.push([name, fn]);
const sha1 = (typed) => crypto.createHash('sha1').update(Buffer.from(typed.buffer, typed.byteOffset, typed.byteLength)).digest('hex');
const equal = (a, b) => a.length === b.length && a.every((v, i) => v === b[i]);

// ---- reading what the server sends ----------------------------------------------------------------------------------------------
check('the page reads the level exactly as Python does (counts, layout sizes, palette words, collision)', () => {
  const ws = fresh();
  assert.equal(ws.levels.length, expected.levels.length);
  for (const [i, want] of expected.levels.entries()) {
    const lv = ws.levels[i];
    assert.equal(lv.name, want.name);
    assert.equal(model.count.tiles(lv.tiles), want.tiles, lv.name + ' tiles');
    assert.equal(model.count.blocks(lv.blocks), want.blocks, lv.name + ' blocks');
    assert.equal(model.count.chunks(lv.chunks), want.chunks, lv.name + ' chunks');
    assert.deepEqual([lv.layout.fgW, lv.layout.fgH, lv.layout.bgW, lv.layout.bgH], want.layout, lv.name + ' layout size');
    assert.equal(sha1(model.bytesFromU32(lv.layout.fg)), want.fg_sha1, lv.name + ' foreground');
    assert.equal(sha1(model.bytesFromU32(lv.layout.bg)), want.bg_sha1, lv.name + ' background');
    assert.equal(lv.layout.fgf, null, lv.name + ': the original files have no FGF layer');
    assert.equal(lv.layout.bgb, null, lv.name + ': ... and no BGB layer');
    assert.deepEqual([lv.layout.fgfW, lv.layout.fgfH, lv.layout.bgbW, lv.layout.bgbH], [0, 0, 0, 0]);
    assert.deepEqual(Array.from(lv.palette.rgb.slice(0, 24)), want.palette_head.flat());
    assert.equal(model.count.paletteLines(lv.palette), 4);
    if (want.rings !== null) {
      assert.ok(lv.rings, lv.name + ' has a rings file');
      assert.equal(model.count.rings(lv.rings), want.rings.count, lv.name + ' ring count');
      assert.equal(sha1(model.bytesFromU16(lv.rings.xy)), want.rings.sha1, lv.name + ' ring positions');
    }
  }
  assert.equal(sha1(ws.collision.heights), expected.collision.heights_sha1);
  assert.equal(sha1(ws.collision.widths), expected.collision.widths_sha1);
  assert.equal(sha1(ws.collision.angles), expected.collision.angles_sha1);
  assert.equal(ws.changed().length, 0, 'nothing is changed after loading');
  assert.deepEqual(ws.payload().resources, {}, 'so there is nothing to save');
});

// ---- drawing: the same pictures as the game ----------------------------------------------------------------------------------------
check('every chunk of every art set is drawn pixel for pixel like the game (digest of the RGBA picture)', () => {
  const ws = fresh();
  let compared = 0;
  for (const set of expected.art_sets) {
    const lv = ws.levels[set.level];
    const r = new Renderer({ tiles: lv.tiles, blocks: lv.blocks, chunks: lv.chunks, palette: lv.palette });
    assert.equal(model.count.chunks(lv.chunks), set.digests.length);
    for (let c = 0; c < set.digests.length; c++) {
      assert.equal(sha1(r.chunkImage(c)), set.digests[c], `${lv.name}: chunk ${c}`);
      compared++;
    }
  }
  assert.ok(compared > 500, 'compared ' + compared);
});

check('a tile word is drawn with its flips and palette line (all 8 flip / line combinations of a lopsided tile)', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const r = new Renderer({ tiles: lv.tiles, blocks: lv.blocks, chunks: lv.chunks, palette: lv.palette });
  const tiles = lv.tiles;
  tiles.px.fill(0, 5 * 64, 6 * 64);
  tiles.px[5 * 64 + 1] = 3;                     // one pixel at x=1, y=0
  const where = (img) => { for (let i = 0; i < 64; i++) if (img[i * 4 + 3]) return [i & 7, i >> 3, img[i * 4], img[i * 4 + 1], img[i * 4 + 2]]; return null; };
  const rgba = (line, c) => r.rgba.slice((line * 16 + c) * 4, (line * 16 + c) * 4 + 3);
  for (let line = 0; line < 4; line++) {
    for (const [fx, fy, ex, ey] of [[0, 0, 1, 0], [1, 0, 6, 0], [0, 1, 1, 7], [1, 1, 6, 7]]) {
      const got = where(r.tileImage(model.tileWord.make(5, line, fx, fy)));
      assert.deepEqual(got.slice(0, 2), [ex, ey]);
      assert.deepEqual(got.slice(2), Array.from(rgba(line, 3)));
    }
  }
  assert.equal(where(r.tileImage(model.tileWord.make(5, 0, 0, 0)))[0], 1);
});

check('colour 0 of a line is see-through, and a tile number past the end is blank', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const r = new Renderer({ tiles: lv.tiles, blocks: lv.blocks, chunks: lv.chunks, palette: lv.palette });
  assert.ok(!r.tileImage(model.tileWord.make(2000, 1)).some((v) => v), 'tile 2000 does not exist');
  lv.tiles.px.fill(0, 0, 64);
  assert.ok(!r.tileImage(model.tileWord.make(0, 2)).some((v) => v), 'a tile of colour 0 is invisible');
});

check('a flipped block is the mirror image of the block (horizontal, vertical, both) - and flipBlock gives the same picture', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const r = new Renderer({ tiles: lv.tiles, blocks: lv.blocks, chunks: lv.chunks, palette: lv.palette });
  const mirror = (img, fx, fy) => {
    const out = new Uint8ClampedArray(img.length);
    for (let y = 0; y < 16; y++) for (let x = 0; x < 16; x++) {
      const from = ((fy ? 15 - y : y) * 16 + (fx ? 15 - x : x)) * 4;
      out.set(img.subarray(from, from + 4), (y * 16 + x) * 4);
    }
    return out;
  };
  let checked = 0;
  for (let b = 1; b < model.count.blocks(lv.blocks); b += 3) {
    const plain = r.blockImage(model.cell.make(b));
    for (const [fx, fy] of [[1, 0], [0, 1], [1, 1]]) {
      assert.ok(equal(r.blockImage(model.cell.make(b, fx, fy)), mirror(plain, fx, fy)), `block ${b} flip ${fx}${fy}`);
      checked++;
    }
  }
  assert.ok(checked > 100);
  const history = new History();
  const b = 7, before = r.blockImage(model.cell.make(b));
  history.run('flip', (tx) => ops.flipBlock(tx, lv.blocks, b, 'x'));
  assert.ok(equal(r.blockImage(model.cell.make(b)), mirror(before, 1, 0)), 'flipBlock x');
  history.run('flip', (tx) => ops.flipBlock(tx, lv.blocks, b, 'y'));
  assert.ok(equal(r.blockImage(model.cell.make(b)), mirror(before, 1, 1)), 'flipBlock y after x');
});

check('flipChunk mirrors the picture of the chunk', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const r = new Renderer({ tiles: lv.tiles, blocks: lv.blocks, chunks: lv.chunks, palette: lv.palette });
  const history = new History();
  const before = r.chunkImage(20);
  history.run('flip', (tx) => ops.flipChunk(tx, lv.chunks, 20, 'x'));
  const after = r.chunkImage(20);
  for (let y = 0; y < 128; y += 5) for (let x = 0; x < 128; x += 3) {
    const a = (y * 128 + x) * 4, b = (y * 128 + 127 - x) * 4;
    assert.ok(before[a] === after[b] && before[a + 1] === after[b + 1] && before[a + 2] === after[b + 2] && before[a + 3] === after[b + 3], `pixel ${x},${y}`);
  }
});

// ---- undo / redo -----------------------------------------------------------------------------------------------------------------
check('undo and redo put every array back exactly (random edits of every kind: tiles, blocks, chunks, layers, rings, palette, shapes, settings)', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const history = new History(1000);
  let seed = 12345;
  const rnd = (n) => { seed = (seed * 1103515245 + 12345) & 0x7FFFFFFF; return seed % n; };
  const SKIP = new Set(['orig', 'path', 'kind', 'source', 'wide', 'paths', 'gameKey']);
  const snap = () => JSON.stringify(ws.allResources().map((r) => Object.entries(r).filter(([k]) => !SKIP.has(k)).map(([k, v]) => [k, ArrayBuffer.isView(v) ? sha1(v) : v])));
  assert.ok(lv.rings && lv.settings, 'the level has rings and layer settings to edit');
  const start = snap();
  const states = [start];
  for (let step = 0; step < 300; step++) {
    const kind = rnd(19);
    const entries = history.past.length;
    history.run('step ' + step, (tx) => {
      if (kind === 0) ops.setPixel(tx, lv.tiles, rnd(model.count.tiles(lv.tiles)), rnd(8), rnd(8), rnd(16));
      else if (kind === 1) ops.setBlockSlot(tx, lv.blocks, rnd(model.count.blocks(lv.blocks)), rnd(4), model.tileWord.make(rnd(100000), rnd(900), rnd(2), rnd(2), rnd(2)));
      else if (kind === 2) ops.setCell(tx, lv.chunks, rnd(model.count.chunks(lv.chunks)), rnd(64), model.cell.make(rnd(70000), rnd(2), rnd(2), rnd(16)));
      else if (kind === 3) ops.setLayoutCell(tx, lv.layout, ['fg', 'bg', 'fgf', 'bgb'][rnd(4)], rnd(4), rnd(3), rnd(300));
      else if (kind === 4) ops.addTile(tx, lv.tiles);
      else if (kind === 5) ops.addBlock(tx, ws, lv.blocks);
      else if (kind === 6) ops.addChunk(tx, lv.chunks);
      else if (kind === 7) ops.resizeLayer(tx, lv.layout, 'bg', 3 + rnd(6), 4 + rnd(6), rnd(3) - 1, rnd(3) - 1);
      else if (kind === 8) ops.setShape(tx, ws.collision, 1 + rnd(255), Int8Array.from({ length: 16 }, () => rnd(33) - 16), null, rnd(256));
      else if (kind === 9) ops.addRing(tx, lv.rings, rnd(3000), rnd(1000));
      else if (kind === 10) ops.moveRings(tx, lv.rings, [rnd(model.count.rings(lv.rings))], rnd(41) - 20, rnd(41) - 20);
      else if (kind === 11) ops.removeRings(tx, lv.rings, [rnd(model.count.rings(lv.rings)), rnd(model.count.rings(lv.rings))]);
      else if (kind === 12) ops.setColour(tx, lv.palette, rnd(model.count.colours(lv.palette)), [rnd(256), rnd(256), rnd(256)]);
      else if (kind === 13) ops.addPaletteLines(tx, lv.palette, 1 + rnd(3), rnd(2) ? rnd(4) : null);
      else if (kind === 14) { const which = ['fgf', 'bgb'][step & 1]; if (lv.layout[which]) ops.removeLayer(tx, lv.layout, which); else ops.addLayer(tx, lv.layout, which, 3 + rnd(4), 3 + rnd(4)); }
      else if (kind === 15) ops.addShape(tx, ws.collision, rnd(2) ? rnd(256) : null);
      else if (kind === 16) ops.setLayerSetting(tx, lv.settings, ['fgf', 'bgb'][rnd(2)], ['scroll_x', 'auto_y', 'opacity'][rnd(3)], rnd(100));
      else if (kind === 17) ops.setBlockShape(tx, lv.colind, rnd(model.count.blocks(lv.blocks)), rnd(2), rnd(300));
      else ops.flipChunk(tx, lv.chunks, rnd(model.count.chunks(lv.chunks)), rnd(2) ? 'x' : 'y');
    });
    if (history.past.length > entries) states.push(snap());          // (an edit that changes nothing is no undo step)
  }
  assert.ok(states.length > 200, 'most of the random edits changed something: ' + states.length);
  assert.equal(history.past.length, states.length - 1);
  assert.notEqual(states[states.length - 1], start);
  assert.ok(ws.changed().length >= 8, 'the random edits touched many kinds of file: ' + ws.changed().map((r) => r.kind).join(','));
  for (let step = states.length - 2; step >= 0; step--) { assert.ok(history.undo()); assert.equal(snap(), states[step], 'undo to step ' + step); }
  assert.ok(!history.undo(), 'nothing left to undo');
  assert.equal(ws.changed().length, 0, 'undoing everything makes every file "unchanged" again');
  for (let step = 1; step < states.length; step++) { assert.ok(history.redo()); assert.equal(snap(), states[step], 'redo to step ' + step); }
  assert.ok(!history.redo());
});

check('a new edit throws the redo list away; an edit that fails (or changes nothing) leaves no step behind', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  h.run('a', (tx) => ops.setPixel(tx, lv.tiles, 1, 0, 0, 5));
  h.run('b', (tx) => ops.setPixel(tx, lv.tiles, 1, 1, 0, 5));
  h.undo();
  assert.ok(h.canRedo);
  h.run('c', (tx) => ops.setPixel(tx, lv.tiles, 1, 2, 0, 5));
  assert.ok(!h.canRedo);
  const steps = h.past.length;
  h.run('nothing', (tx) => ops.setPixel(tx, lv.tiles, 1, 2, 0, 5));
  assert.equal(h.past.length, steps, 'setting a pixel to the colour it has changes nothing');
  const before = lv.tiles.px.slice();
  assert.throws(() => h.run('boom', (tx) => { ops.setPixel(tx, lv.tiles, 2, 0, 0, 9); throw new EditError('no'); }), /no/);
  assert.ok(equal(lv.tiles.px, before), 'a failed edit is taken back');
  assert.equal(h.past.length, steps);
});

check('the listeners hear which tiles / blocks / chunks changed', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const heard = [];
  h.onChange((e) => heard.push(e));
  h.run('pixel', (tx) => { ops.setPixel(tx, lv.tiles, 9, 1, 1, 4); ops.setPixel(tx, lv.tiles, 12, 1, 1, 4); });
  assert.deepEqual([...heard[0].touched.get(lv.tiles)].sort((a, b) => a - b), [9, 12]);
  h.run('block', (tx) => ops.setBlockSlot(tx, lv.blocks, 3, 2, 77));
  assert.deepEqual([...heard[1].touched.get(lv.blocks)], [3]);
  h.run('add', (tx) => ops.addChunk(tx, lv.chunks));
  assert.equal(heard[2].touched.get(lv.chunks), 'all');
  h.undo();
  assert.equal(heard[3].how, 'undo');
});

// ---- the edit operations -----------------------------------------------------------------------------------------------------------
check('new tiles, blocks and chunks are added at the end; a new block also gets collision index entries (every level that shares the blocks)', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const nt = model.count.tiles(lv.tiles), nb = model.count.blocks(lv.blocks), nc = model.count.chunks(lv.chunks);
  assert.equal(h.run('t', (tx) => ops.addTile(tx, lv.tiles)), nt);
  assert.equal(h.run('b', (tx) => ops.addBlock(tx, ws, lv.blocks, [1, 2, 3, 4])), nb);
  assert.equal(h.run('c', (tx) => ops.addChunk(tx, lv.chunks)), nc);
  assert.equal(model.count.tiles(lv.tiles), nt + 1);
  assert.deepEqual(Array.from(lv.blocks.w.slice(nb * 4)), [1, 2, 3, 4]);
  assert.ok(lv.colind.b.length >= (nb + 1) * 2);
  assert.deepEqual(model.findProblems(lv, ws.collision), []);
  // the other levels that share these blocks use the same colind in Act 1 - and a level with a different colind file grows it too
  for (const other of ws.levels) if (other.blocks === lv.blocks) assert.ok(other.colind.b.length >= (nb + 1) * 2, other.name);
});

check('there is no limit at the Mega Drive numbers (2047 tiles, 1024 blocks, 2000 chunks, 32 rows, 256 shapes, 4 palette lines); what is left is sanity', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const nt = model.count.tiles(lv.tiles);
  h.run('tiles', (tx) => { for (let i = 0; i < 2500; i++) ops.addTile(tx, lv.tiles); });
  assert.equal(model.count.tiles(lv.tiles), nt + 2500, 'more than 2047 tiles');
  h.run('blocks', (tx) => { for (let i = 0; i < 700; i++) ops.addBlock(tx, ws, lv.blocks, [model.tileWord.make(2600 + i, 5 + i), 0, 0, 0]); });
  assert.ok(model.count.blocks(lv.blocks) > 1024, 'more than 1024 blocks');
  assert.ok(lv.colind.b.length >= model.count.blocks(lv.blocks) * 2, 'the collision index grew with the blocks');
  h.run('chunks', (tx) => { for (let i = 0; i < 1800; i++) ops.addChunk(tx, lv.chunks); });
  assert.ok(model.count.chunks(lv.chunks) > 2000, 'more than 2000 chunks');
  h.run('rows', (tx) => ops.resizeLayer(tx, lv.layout, 'bg', 10, 90));
  assert.equal(lv.layout.bgH, 90, 'a layer of 90 rows');
  h.run('shapes', (tx) => { for (let i = 0; i < 100; i++) ops.addShape(tx, ws.collision); });
  assert.equal(model.count.shapes(ws.collision), 356);
  assert.equal(ws.collision.heights.length, 356 * 16);
  assert.equal(ws.collision.widths.length, 356 * 16);
  h.run('lines', (tx) => ops.addPaletteLines(tx, lv.palette, 40, 1));
  assert.equal(model.count.paletteLines(lv.palette), 44);
  for (let i = 0; i < 6; i++) h.undo();
  assert.equal(ws.changed().length, 0, 'all of it can be taken back');
  // what stops it: a level can not be empty, a layer is 1 chunk or bigger, the foreground is at most 256 chunks each way (16 bit positions), the others 1024
  assert.throws(() => h.run('x', (tx) => ops.removeLastTiles(tx, lv.tiles, model.count.tiles(lv.tiles))), EditError);
  assert.throws(() => h.run('x', (tx) => ops.removeLastBlocks(tx, lv.blocks, model.count.blocks(lv.blocks))), EditError);
  assert.throws(() => h.run('x', (tx) => ops.removeLastPaletteLines(tx, lv.palette, 4)), EditError);
  assert.throws(() => h.run('x', (tx) => ops.removeLastShapes(tx, ws.collision, 256)), EditError);
  assert.throws(() => h.run('x', (tx) => ops.resizeLayer(tx, lv.layout, 'fg', 0, 5)), EditError);
  assert.throws(() => h.run('x', (tx) => ops.resizeLayer(tx, lv.layout, 'fg', 257, 5)), /256/);
  assert.throws(() => h.run('x', (tx) => ops.resizeLayer(tx, lv.layout, 'fg', 5, 257)), /256/);
  h.run('big fg', (tx) => ops.resizeLayer(tx, lv.layout, 'fg', 256, 256));
  assert.equal(lv.layout.fg.length, 65536);
  assert.throws(() => h.run('x', (tx) => ops.resizeLayer(tx, lv.layout, 'bg', 1025, 5)), /1024/);
  h.run('big bg', (tx) => ops.resizeLayer(tx, lv.layout, 'bg', 1024, 1024));
  assert.equal(lv.layout.bg.length, 1024 * 1024);
  assert.throws(() => h.run('x', (tx) => ops.addPaletteLines(tx, lv.palette, 5000)), /4096/);
  // the sanity cap of a million (tested with arrays of that size, not by adding a million one at a time)
  const big = { kind: 'tiles', px: new Uint8Array(model.MAX.items * 64) };
  assert.throws(() => h.run('x', (tx) => ops.addTile(tx, big)), /1048576 tiles/);
  const bigBlocks = { kind: 'blocks', w: new Float64Array(model.MAX.items * 4) };
  assert.throws(() => h.run('x', (tx) => ops.addBlock(tx, ws, bigBlocks)), /1048576 blocks/);
  const bigShapes = { kind: 'collision', heights: new Int8Array(0), widths: new Int8Array(0), angles: new Uint8Array(model.MAX.items) };
  assert.throws(() => h.run('x', (tx) => ops.addShape(tx, bigShapes)), /1048576 collision shapes/);
});

check('the wideReasons of the page say what engine/wide.py says: when a file stops fitting an ordinary Mega Drive file, and why (same words)', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  assert.deepEqual(ws.changed(), []);
  for (const res of [lv.tiles, lv.blocks, lv.chunks, lv.layout, lv.palette, lv.colind, ws.collision]) assert.deepEqual(model.wideReasons[res.kind](res), [], res.kind + ' of the original level fits an ordinary file');
  // exactly the cases the Python side listed (engine/wide.py *_reasons)
  for (const c of expected.wide_cases) {
    const reasons = (() => {
      if (c.kind === 'tiles') return model.wideReasons.tiles({ px: new Uint8Array(c.count * 64) });
      if (c.kind === 'blocks') { const w = new Float64Array(c.count * 4); if (c.word) w[3] = model.tileWord.make(c.word[0], c.word[1]); return model.wideReasons.blocks({ w }); }
      if (c.kind === 'chunks') { const w = new Uint32Array(c.count * 64); if (c.word) w[5] = model.cell.make(c.word[0]); return model.wideReasons.chunks({ w }); }
      if (c.kind === 'palette') { const rgb = new Uint8Array(c.lines * 48); c.colours.forEach((v, i) => { rgb[i] = v; }); return model.wideReasons.palette({ rgb }); }
      if (c.kind === 'colind') { const b = new Uint32Array(c.count * 2); b[c.at] = c.shape; return model.wideReasons.colind({ b }); }
      if (c.kind === 'collision') return model.wideReasons.collision({ angles: new Uint8Array(c.shapes) });
      if (c.kind === 'layout') {
        const [fgW, fgH, bgW, bgH] = c.sizes;
        const res = { fgW, fgH, bgW, bgH, fg: new Uint32Array(fgW * fgH), bg: new Uint32Array(bgW * bgH), fgf: null, bgb: null };
        if (c.fgf) res.fgf = new Uint32Array(4);
        if (c.big_chunk) res.fg[0] = c.big_chunk;
        return model.wideReasons.layout(res);
      }
      throw new Error('unknown case ' + c.kind);
    })();
    assert.deepEqual(reasons, c.reasons, JSON.stringify(c));
  }
  assert.ok(expected.wide_cases.length > 40 && expected.wide_cases.some((c) => c.reasons.length) && expected.wide_cases.some((c) => !c.reasons.length), 'the cases reach both sides of every border');
});

check('resizeLayer keeps the picture (moved by dx / dy) and fills new cells with chunk 0', () => {
  const ws = fresh();
  const lv = ws.levels[0], lay = lv.layout;
  const h = new History();
  const w0 = lay.fgW, h0 = lay.fgH, old = lay.fg.slice();
  h.run('wider', (tx) => ops.resizeLayer(tx, lay, 'fg', w0 + 3, h0, 3, 0));      // three new columns on the LEFT
  assert.equal(lay.fgW, w0 + 3);
  for (let y = 0; y < h0; y++) {
    for (let x = 0; x < 3; x++) assert.equal(lay.fg[y * lay.fgW + x], 0);
    for (let x = 0; x < w0; x++) assert.equal(lay.fg[y * lay.fgW + x + 3], old[y * w0 + x]);
  }
  h.run('shorter', (tx) => ops.resizeLayer(tx, lay, 'fg', w0 + 3, h0 - 2, 0, 0));
  assert.equal(lay.fg.length, (w0 + 3) * (h0 - 2));
  h.undo(); h.undo();
  assert.ok(equal(lay.fg, old) && lay.fgW === w0 && lay.fgH === h0);
});

check('usage counts: every tile / block / chunk that is used counts at least once; the unused ones are the ones nothing points at', () => {
  const ws = fresh();
  const use = ops.usage(ws);
  const lv = ws.levels[0];
  const tu = use.tiles.get(lv.tiles), bu = use.blocks.get(lv.blocks), cu = use.chunks.get(lv.chunks);
  assert.equal(tu.length, model.count.tiles(lv.tiles));
  for (let b = 0; b < model.count.blocks(lv.blocks); b++) for (let s = 0; s < 4; s++) assert.ok(tu[model.tileWord.number(lv.blocks.w[b * 4 + s])] > 0);
  for (let i = 0; i < lv.layout.fg.length; i++) assert.ok(cu[lv.layout.fg[i]] > 0);
  assert.equal(Array.from(bu).filter((n) => n === 0).length, expected.levels[0].unused_blocks);
  assert.equal(Array.from(cu).filter((n) => n === 0).length, expected.levels[0].unused_chunks);
  assert.equal(Array.from(tu).filter((n) => n === 0).length, expected.levels[0].unused_tiles);
});

// ---- does it fit together? ----------------------------------------------------------------------------------------------------------
check('findProblems says what the game\'s check_level_data says', () => {
  for (const { name, want } of expected.problem_cases) {
    const ws = fresh();
    const lv = ws.levels[0];
    if (name === 'tile') lv.blocks.w[5 * 4 + 1] = model.tileWord.make(model.count.tiles(lv.tiles) + 3);
    else if (name === 'block') lv.chunks.w[9 * 64 + 17] = model.cell.make(model.count.blocks(lv.blocks) + 1);
    else if (name === 'chunk') lv.layout.fg[10] = model.count.chunks(lv.chunks) + 5;
    else if (name === 'bgchunk') lv.layout.bg[3] = model.count.chunks(lv.chunks);
    else if (name === 'colind') lv.colind.b = lv.colind.b.slice(0, 10);
    assert.deepEqual(model.findProblems(lv, ws.collision), want, name);
  }
});

check('findProblems: a palette line has to exist only for a block the level really draws - through the foreground, the background, the FGF or the BGB', () => {
  const ws = fresh();
  const lv = ws.levels[0], h = new History();
  const far = model.count.paletteLines(lv.palette) + 3;
  const mention = () => model.findProblems(lv, ws.collision).filter((p) => /palette line/.test(p));
  assert.deepEqual(mention(), [], 'the real level has no such problem');
  let block = -1, chunk = -1;
  h.run('a block on a palette line that does not exist, in a chunk', (tx) => {
    block = ops.addBlock(tx, ws, lv.blocks, [model.tileWord.make(0, far), 0, 0, 0]);
    const words = new Uint32Array(64);
    words[0] = model.cell.make(block);
    chunk = ops.addChunk(tx, lv.chunks, words);
  });
  assert.deepEqual(mention(), [], 'no layer draws that chunk: the palette does not need the line');
  for (const which of ['fg', 'bg', 'fgf', 'bgb']) {
    h.run('draw it in ' + which, (tx) => {
      if (which === 'fgf' || which === 'bgb') ops.addLayer(tx, lv.layout, which, 2, 2, chunk);
      else ops.setLayoutCell(tx, lv.layout, which, 0, 0, chunk);
    });
    const found = mention();
    assert.equal(found.length, 1, 'the ' + which + ' layer draws the block, so the line is needed: ' + JSON.stringify(found));
    assert.match(found[0], new RegExp('^block ' + block + ' uses palette line ' + far + ' but the palette has only ' + (far - 3) + ' lines'));
    assert.deepEqual(Array.from(model.linesUsed(lv).keys()).includes(far), true, 'the palette screen shows the line as used');
    h.undo();
    assert.deepEqual(mention(), [], 'taken back again');
    assert.equal(model.linesUsed(lv).has(far), false);
  }
});

// ---- collision shapes ----------------------------------------------------------------------------------------------------------------
check('shape pictures: heights <-> bitmap and widths <-> bitmap agree with the real shapes of the hack', () => {
  const ws = fresh();
  const c = ws.collision;
  let agree = 0, disagree = [];
  for (let s = 0; s < 256; s++) {
    const h = Int8Array.from(c.heights.subarray(s * 16, s * 16 + 16));
    assert.ok(equal(coll.bitmapHeights(coll.heightsBitmap(h)), h), 'heights of shape ' + s + ' survive a trip through a picture');
    const w = Int8Array.from(c.widths.subarray(s * 16, s * 16 + 16));
    assert.ok(equal(coll.bitmapWidths(coll.widthsBitmap(w)), w), 'widths of shape ' + s);
    (coll.shapesAgree(c.heights, c.widths, s) ? agree++ : disagree.push(s));
  }
  assert.deepEqual(disagree, expected.disagreeing_shapes);
  assert.equal(agree, 256 - disagree.length);
});

check('a drawn picture is turned into heights AND widths; floating pixels are refused by representable()', () => {
  const bm = new Uint8Array(256);
  for (let y = 8; y < 16; y++) for (let x = 0; x < 16; x++) bm[y * 16 + x] = 1;       // the lower half: solid floor
  assert.deepEqual(Array.from(coll.bitmapHeights(bm)), Array(16).fill(8));
  assert.deepEqual(Array.from(coll.bitmapWidths(bm)), [0, 0, 0, 0, 0, 0, 0, 0, 16, 16, 16, 16, 16, 16, 16, 16]);
  assert.ok(coll.representable(bm));
  bm[3 * 16 + 4] = 1;                                                                  // a lonely pixel in mid air
  assert.ok(!coll.representable(bm));
  const ceiling = new Uint8Array(256);
  for (let y = 0; y < 5; y++) for (let x = 0; x < 16; x++) ceiling[y * 16 + x] = 1;
  assert.deepEqual(Array.from(coll.bitmapHeights(ceiling)), Array(16).fill(-5));
});

check('mirrored shapes: left-right and upside-down, twice = the same shape; angles flip the way engine/collision.py flips them', () => {
  const ws = fresh();
  const c = ws.collision;
  for (let s = 1; s < 256; s++) {
    const h = Int8Array.from(c.heights.subarray(s * 16, s * 16 + 16)), w = Int8Array.from(c.widths.subarray(s * 16, s * 16 + 16));
    const x = coll.mirrorShapeX(h, w), xx = coll.mirrorShapeX(x.heights, x.widths);
    assert.ok(equal(xx.heights, h) && equal(xx.widths, w), 'x twice ' + s);
    const y = coll.mirrorShapeY(h, w), yy = coll.mirrorShapeY(y.heights, y.widths);
    assert.ok(equal(yy.heights, h) && equal(yy.widths, w), 'y twice ' + s);
    if (coll.shapesAgree(c.heights, c.widths, s)) {                 // a mirrored shape still agrees with itself - and IS the mirrored picture
      assert.ok(equal(coll.heightsBitmap(x.heights), coll.widthsBitmap(x.widths)), 'x agrees ' + s);
      assert.ok(equal(coll.heightsBitmap(y.heights), coll.widthsBitmap(y.widths)), 'y agrees ' + s);
      assert.ok(equal(coll.heightsBitmap(x.heights), coll.blockShapeBitmap(c, s, 1, 0)), 'x is the flipped block picture ' + s);
      assert.ok(equal(coll.heightsBitmap(y.heights), coll.blockShapeBitmap(c, s, 0, 1)), 'y is the flipped block picture ' + s);
    }
  }
  // a whole row / column is written +16 like in the hack's files (they never contain -16): the mirror of the 45 degree slope $02 is the hack's own shape $C5, numbers and all
  const num = (s) => [Array.from(c.heights.subarray(s * 16, s * 16 + 16)), Array.from(c.widths.subarray(s * 16, s * 16 + 16))];
  const m = coll.mirrorShapeX(...num(2).map((a) => Int8Array.from(a)));
  assert.deepEqual([Array.from(m.heights), Array.from(m.widths)], num(0xC5), 'mirror of shape $02 is shape $C5');
  assert.equal(coll.mirrorAngleX(c.angles[2]), c.angles[0xC5], 'and its angle too');
  for (let s = 1; s < 256; s++) {
    for (const f of [coll.mirrorShapeX, coll.mirrorShapeY]) {
      const r = f(Int8Array.from(num(s)[0]), Int8Array.from(num(s)[1]));
      assert.ok(!Array.from(r.heights).includes(-16) && !Array.from(r.widths).includes(-16), 'no -16 after mirroring shape ' + s);
    }
  }
  assert.equal(coll.columnHeightAt(15, 'top'), 16, 'a column filled from the top to the bottom is written +16');
  assert.equal(coll.columnHeightAt(0, 'bottom'), 16);
  assert.equal(coll.rowWidthAt(15, 'left'), 16);
  assert.equal(coll.columnHeightAt(4, 'top'), -5);
  for (const a of expected.angle_flips) {
    assert.equal(coll.mirrorAngleX(a[0]), a[1], 'x flip of angle ' + a[0]);
    assert.equal(coll.mirrorAngleY(a[0]), a[2], 'y flip of angle ' + a[0]);
  }
});

check('angles: a slope that rises to the right is $E0, falls to the right is $20; guessAngle finds the ones the hack uses (within 8 units)', () => {
  assert.equal(coll.angleOfSlope(1, 1), 0xE0);
  assert.equal(coll.angleOfSlope(1, -1), 0x20);
  assert.equal(coll.angleOfSlope(1, 0), 0);
  assert.equal(coll.angleDegrees(0xE0), 45, 'ground that rises to the right turns the line 45 degrees up');
  assert.equal(coll.angleDegrees(0x20), 315);
  assert.equal(coll.angleDegrees(0), 0);
  const ws = fresh();
  const c = ws.collision;
  let tried = 0;
  for (let s = 1; s < 247; s++) {
    const g = coll.guessAngle(c.heights, s), a = c.angles[s];
    if (g === null || (a & 1)) continue;
    let d = Math.abs(g - a); d = Math.min(d, 256 - d);
    if (d <= 8) tried++;
  }
  assert.ok(tried > 20, 'guessAngle was close for ' + tried + ' real shapes');
});

// ---- importing pictures -------------------------------------------------------------------------------------------------------------------
check('pictures become tiles with the nearest colour of the chosen palette line; see-through pixels become colour 0; a tile sheet round-trips', () => {
  const ws = fresh();
  const line = Array.from({ length: 16 }, (_, i) => Array.from(ws.levels[0].palette.rgb.slice(i * 3, i * 3 + 3)));
  const picture = { width: 16, height: 8, data: new Uint8ClampedArray(16 * 8 * 4) };
  for (let i = 0; i < 128; i++) {
    const c = 1 + (i % 15);
    picture.data.set([line[c][0], line[c][1], line[c][2], i % 7 === 0 ? 0 : 255], i * 4);
  }
  const { cols, rows, px } = quant.pictureToTiles(picture, line);
  assert.deepEqual([cols, rows], [2, 1]);
  for (let i = 0; i < 128; i++) {
    const tx = i % 16 >= 8 ? 1 : 0;
    const want = i % 7 === 0 ? 0 : 1 + (i % 15);
    const got = px[tx * 64 + (i >> 4) * 8 + (i % 16) % 8];
    // (colours of the line that are the same RGB are interchangeable: compare colours, not numbers)
    assert.deepEqual(got === 0 ? null : line[got], want === 0 ? null : line[want], 'pixel ' + i);
  }
  const back = quant.tilesToPicture(px, 2, line);
  assert.deepEqual([back.width, back.height], [16, 8]);
  assert.equal(quant.nearestColour(255, 255, 255, line) >= 1, true);
  const odd = quant.pictureToTiles({ width: 9, height: 3, data: new Uint8ClampedArray(9 * 3 * 4).fill(255) }, line);
  assert.deepEqual([odd.cols, odd.rows], [2, 1], 'sizes that are not a multiple of 8 are padded');
});

// ---- pictures -> chunks ---------------------------------------------------------------------------------------------------------------------------
const makeRnd = (seed) => () => { seed = (seed * 1103515245 + 12345) & 0x7FFFFFFF; return seed / 0x80000000; };
const lineColours = (rgb, line) => Array.from({ length: 16 }, (_, i) => Array.from(rgb.slice((line * 16 + i) * 3, (line * 16 + i) * 3 + 3)));
const importLines = (lv, lines) => lines.map((line) => ({ line, colours: lineColours(lv.palette.rgb, line) }));
const importRegistry = (ws, lv) => {
  const anim = ws.animatedNumbers(lv.tiles);
  return imp.buildRegistry({ tiles: lv.tiles.px, blocks: lv.blocks.w, rgba: paletteRgba(lv.palette.rgb), skipTile: (n) => anim.has(n) });
};
const rendererOf = (lv) => new Renderer({ tiles: lv.tiles, blocks: lv.blocks, chunks: lv.chunks, palette: lv.palette });
const planOf = (ws, lv, picture, extra = {}) => imp.planChunkImport(picture, {
  candidates: importLines(lv, [0, 1, 2, 3]), tileBase: model.count.tiles(lv.tiles), blockBase: model.count.blocks(lv.blocks), registry: importRegistry(ws, lv), ...extra,
});
/** carries a plan out the way the page does: one undo step.  Returns the number of the first new chunk. */
const applyPlan = (h, ws, lv, plan) => h.run('import', (tx) => {
  ops.addTiles(tx, lv.tiles, plan.newTiles);
  ops.addBlocks(tx, ws, lv.blocks, plan.newBlocks);
  return ops.addChunks(tx, lv.chunks, plan.chunks);
});
/** an independent, brute-force version of what the importer promises: every 8 x 8 piece takes the palette line whose colours are nearest in total (the
 *  first line when two are equal), every solid pixel its nearest colour 1-15 of that line.  RGBA of the whole padded picture. */
const oracleLook = (picture, lines, cutoff = 128) => {
  const { width, height, data } = picture;
  const W = Math.ceil(width / 128) * 128, H = Math.ceil(height / 128) * 128;
  const out = new Uint8ClampedArray(W * H * 4);
  for (let ty = 0; ty < H / 8; ty++) {
    for (let tx = 0; tx < W / 8; tx++) {
      let best = null;
      for (const line of lines) {
        let total = 0;
        const picked = [];
        for (let y = 0; y < 8; y++) {
          for (let x = 0; x < 8; x++) {
            const sx = tx * 8 + x, sy = ty * 8 + y;
            if (sx >= width || sy >= height || data[(sy * width + sx) * 4 + 3] < cutoff) { picked.push(null); continue; }
            const o = (sy * width + sx) * 4;
            let bd = Infinity, bc = null;
            for (let i = 1; i < 16; i++) {
              const c = line.colours[i];
              const d = 3 * (data[o] - c[0]) ** 2 + 4 * (data[o + 1] - c[1]) ** 2 + 2 * (data[o + 2] - c[2]) ** 2;
              if (d < bd) { bd = d; bc = c; }
            }
            total += bd;
            picked.push(bc);
          }
        }
        if (!best || total < best.total) best = { total, picked };
      }
      best.picked.forEach((c, i) => {
        if (!c) return;
        out.set([c[0], c[1], c[2], 255], ((ty * 8 + (i >> 3)) * W + tx * 8 + (i & 7)) * 4);
      });
    }
  }
  return { width: W, height: H, data: out };
};
const cropChunk = (look, cx, cy) => {
  const out = new Uint8ClampedArray(128 * 128 * 4);
  for (let y = 0; y < 128; y++) out.set(look.data.subarray(((cy * 128 + y) * look.width + cx * 128) * 4, ((cy * 128 + y) * look.width + cx * 128 + 128) * 4), y * 128 * 4);
  return out;
};
const noisePicture = (rnd, width, height, alpha) => {
  const data = new Uint8ClampedArray(width * height * 4);
  for (let i = 0; i < width * height; i++) data.set([Math.floor(rnd() * 256), Math.floor(rnd() * 256), Math.floor(rnd() * 256), alpha === 'solid' ? 255 : alpha === 'holes' ? (rnd() < 0.25 ? 0 : 255) : Math.floor(rnd() * 256)], i * 4);
  return { width, height, data };
};
/** art that is exactly in the colours of the palette lines, a few different 8 x 8 pieces repeated and mirrored all over the picture */
const patternPicture = (rnd, lv, width, height, pieces = 6) => {
  const lines = [0, 1, 2, 3].map((l) => lineColours(lv.palette.rgb, l));
  const library = Array.from({ length: pieces }, () => {
    const colours = lines[Math.floor(rnd() * 4)];
    return Array.from({ length: 64 }, () => (rnd() < 0.2 ? null : colours[1 + Math.floor(rnd() * 15)]));
  });
  const data = new Uint8ClampedArray(width * height * 4);
  for (let ty = 0; ty < Math.ceil(height / 8); ty++) {
    for (let tx = 0; tx < Math.ceil(width / 8); tx++) {
      const piece = library[Math.floor(rnd() * pieces)], fx = rnd() < 0.5, fy = rnd() < 0.5;
      for (let y = 0; y < 8; y++) {
        for (let x = 0; x < 8; x++) {
          const sx = tx * 8 + x, sy = ty * 8 + y;
          if (sx >= width || sy >= height) continue;
          const c = piece[(fy ? 7 - y : y) * 8 + (fx ? 7 - x : x)];
          if (c) data.set([c[0], c[1], c[2], 255], (sy * width + sx) * 4);
        }
      }
    }
  }
  return { width, height, data };
};

check('chunk import: a chunk of the level, drawn as a picture and imported again, is the same chunk - its tiles and blocks are found again, nothing new is added', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const r = rendererOf(lv);
  const anim = ws.animatedNumbers(lv.tiles);
  const reg = importRegistry(ws, lv);
  const h = new History();
  const before = sha1(lv.tiles.px) + sha1(lv.blocks.w) + sha1(lv.chunks.w);
  let exact = 0, priority = 0, sand = 0;
  for (let n = 0; n < model.count.chunks(lv.chunks); n += 3) {
    const picture = { width: 128, height: 128, data: r.chunkImage(n) };
    const plan = planOf(ws, lv, picture, { registry: reg });
    assert.ok(!plan.problem, plan.problem);
    let usesPriority = false, usesSand = false;
    for (let i = 0; i < 64; i++) {
      const b = model.cell.block(lv.chunks.w[n * 64 + i]);
      for (let s = 0; s < 4; s++) {
        const w = lv.blocks.w[b * 4 + s];
        if (model.tileWord.priority(w)) usesPriority = true;
        if (anim.has(model.tileWord.number(w))) usesSand = true;
      }
    }
    if (!usesPriority && !usesSand) {           // (a picture cannot say which tiles are in front of the sprites, or that a tile is the sand)
      assert.equal(plan.stats.newTiles + plan.stats.newBlocks, 0, 'chunk ' + n + ' adds nothing');
      assert.equal(plan.stats.reusedCells, 64, 'chunk ' + n + ' reuses all 64 blocks');
      exact++;
    } else if (usesSand) sand++; else priority++;
    assert.equal(plan.stats.inexact, 0, 'the colours of the level are in the level');
    assert.ok(equal(plan.preview.data, picture.data), 'chunk ' + n + ': the preview is the picture');
    const first = applyPlan(h, ws, lv, plan);
    assert.ok(equal(rendererOf(lv).chunkImage(first), picture.data), 'chunk ' + n + ' looks the same after the import');
    assert.deepEqual(model.findProblems(lv, ws.collision), [], 'chunk ' + n + ': the level is still fine');
    h.undo();
  }
  assert.ok(exact > 40, 'chunks that came back without a single new tile or block: ' + exact + ' (priority: ' + priority + ', sand: ' + sand + ')');
  assert.equal(sha1(lv.tiles.px) + sha1(lv.blocks.w) + sha1(lv.chunks.w), before, 'undo gave everything back');
});

check('chunk import: art in other colours takes the nearest colour of the best palette line for every tile (checked against a brute-force version), with or without reuse', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const lines = importLines(lv, [0, 1, 2, 3]);
  const rnd = makeRnd(77);
  let chunks = 0;
  for (const [width, height, alpha] of [[128, 128, 'solid'], [128, 128, 'holes'], [100, 70, 'holes'], [256, 128, 'solid'], [129, 129, 'holes'], [40, 300, 'soft']]) {
    const picture = noisePicture(rnd, width, height, alpha);
    const look = oracleLook(picture, lines);
    for (const reuse of [true, false]) {
      const plan = planOf(ws, lv, picture, reuse ? {} : { registry: null });
      assert.ok(!plan.problem, plan.problem);
      assert.deepEqual([plan.wide, plan.high, plan.chunks.length], [Math.ceil(width / 128), Math.ceil(height / 128), Math.ceil(width / 128) * Math.ceil(height / 128)]);
      assert.ok(equal(plan.preview.data, look.data), `${width} x ${height} ${alpha}: the preview is the nearest colours`);
      const first = applyPlan(h, ws, lv, plan);
      const r = rendererOf(lv);
      for (let k = 0; k < plan.chunks.length; k++) {
        assert.ok(equal(r.chunkImage(first + k), cropChunk(look, k % plan.wide, Math.floor(k / plan.wide))), `${width} x ${height} ${alpha} reuse ${reuse}: chunk ${k}`);
        chunks++;
      }
      assert.deepEqual(model.findProblems(lv, ws.collision), []);
      h.undo();
    }
  }
  assert.ok(chunks > 20);
});

check('chunk import: one line only, the alpha cutoff, padding and the biggest picture', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const rnd = makeRnd(5);
  // one line: every tile uses it
  const picture = noisePicture(rnd, 128, 128, 'solid');
  for (const only of [0, 2]) {
    const lines = importLines(lv, [only]);
    const plan = planOf(ws, lv, picture, { candidates: lines });
    assert.ok(equal(plan.preview.data, oracleLook(picture, lines).data), 'line ' + only);
    for (const words of plan.newBlocks) for (const w of words) if (model.tileWord.number(w) !== 0 || model.tileWord.line(w)) assert.equal(model.tileWord.line(w), only, 'every tile of the new blocks uses line ' + only);
  }
  // pixels less opaque than 128 are see-through, 128 and more are solid; nothing of the solid colour leaks into the see-through ones
  const edge = { width: 128, height: 128, data: new Uint8ClampedArray(128 * 128 * 4) };
  for (let i = 0; i < 128 * 128; i++) edge.data.set([255, 255, 255, i % 2 ? 128 : 127], i * 4);
  const plan = planOf(ws, lv, edge);
  assert.equal(plan.stats.opaque, 128 * 128 / 2);
  for (let i = 0; i < 128 * 128; i++) assert.equal(plan.preview.data[i * 4 + 3], i % 2 ? 255 : 0, 'pixel ' + i);
  const strict = planOf(ws, lv, edge, { alphaCutoff: 200 });
  assert.equal(strict.stats.opaque, 0);
  assert.ok(strict.preview.data.every((v) => v === 0), 'nothing is solid at cutoff 200');
  // a picture smaller than a chunk sits in the top-left corner; the rest is see-through
  const small = noisePicture(rnd, 64, 40, 'solid');
  const planSmall = planOf(ws, lv, small);
  assert.deepEqual([planSmall.wide, planSmall.high, planSmall.width, planSmall.height], [1, 1, 128, 128]);
  const first = applyPlan(h, ws, lv, planSmall);
  const shown = rendererOf(lv).chunkImage(first);
  for (let y = 0; y < 128; y++) for (let x = 0; x < 128; x++) assert.equal(shown[(y * 128 + x) * 4 + 3], x < 64 && y < 40 ? 255 : 0, `(${x}, ${y})`);
  h.undo();
  // sizes: 2 x 1, 3 x 2 and the limit
  const two = planOf(ws, lv, noisePicture(rnd, 256, 128, 'solid'));
  assert.deepEqual([two.wide, two.high, two.chunks.length], [2, 1, 2]);
  const six = planOf(ws, lv, noisePicture(rnd, 300, 200, 'holes'));
  assert.deepEqual([six.wide, six.high, six.chunks.length], [3, 2, 6]);
  assert.equal(imp.chunkGrid(1, 1).wide, 1);
  assert.deepEqual(imp.chunkGrid(129, 256), { wide: 2, high: 2 });
  const biggest = planOf(ws, lv, { width: 1024, height: 1024, data: new Uint8ClampedArray(1024 * 1024 * 4) });
  assert.ok(!biggest.problem && biggest.chunks.length === 64, '8 x 8 chunks is fine (and all see-through: nothing is added)');
  assert.equal(biggest.stats.newTiles + biggest.stats.newBlocks, 0);
  const tooBig = planOf(ws, lv, { width: 1025, height: 1024, data: new Uint8ClampedArray(1025 * 1024 * 4) });
  assert.match(tooBig.problem, /72 chunks.*64 is the most/);
  assert.match(planOf(ws, lv, { width: 0, height: 5, data: new Uint8ClampedArray(0) }).problem, /empty/);
  assert.match(planOf(ws, lv, small, { candidates: [] }).problem, /palette line/);
});

check('chunk import: what repeats in a picture (also mirrored) is added once; mirrored blocks and tiles use the flip bits', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const rnd = makeRnd(31);
  const lines = importLines(lv, [0, 1, 2, 3]);
  // one block drawn 64 times, in all four mirror images
  const block = noisePicture(rnd, 16, 16, 'solid');
  const picture = { width: 128, height: 128, data: new Uint8ClampedArray(128 * 128 * 4) };
  for (let c = 0; c < 64; c++) {
    const fx = c & 1, fy = (c >> 1) & 1, cx = c & 7, cy = c >> 3;
    for (let y = 0; y < 16; y++) for (let x = 0; x < 16; x++) {
      const from = ((fy ? 15 - y : y) * 16 + (fx ? 15 - x : x)) * 4;
      picture.data.set(block.data.subarray(from, from + 4), ((cy * 16 + y) * 128 + cx * 16 + x) * 4);
    }
  }
  const plan = planOf(ws, lv, picture, { registry: null });
  assert.equal(plan.newBlocks.length, 1, 'one block, flipped');
  assert.ok(plan.newTiles.length <= 4);
  const flips = new Set(Array.from(plan.chunks[0], (w) => model.cell.flipX(w) + 2 * model.cell.flipY(w)));
  assert.equal(flips.size, 4, 'all four flips are used');
  const first = applyPlan(h, ws, lv, plan);
  assert.ok(equal(rendererOf(lv).chunkImage(first), oracleLook(picture, lines).data.subarray(0, 128 * 128 * 4)));
  h.undo();
  // one 8 x 8 piece everywhere: one tile, one block
  const piece = noisePicture(rnd, 8, 8, 'solid');
  const tiled = { width: 128, height: 128, data: new Uint8ClampedArray(128 * 128 * 4) };
  for (let y = 0; y < 128; y++) for (let x = 0; x < 128; x++) tiled.data.set(piece.data.subarray(((y & 7) * 8 + (x & 7)) * 4, ((y & 7) * 8 + (x & 7)) * 4 + 4), (y * 128 + x) * 4);
  const planTiled = planOf(ws, lv, tiled, { registry: null });
  assert.deepEqual([planTiled.newTiles.length, planTiled.newBlocks.length], [1, 1]);
  // the same picture a second time, now that the first import is in the level: it adds nothing
  const firstTiled = applyPlan(h, ws, lv, planTiled);
  const again = planOf(ws, lv, tiled);
  assert.deepEqual([again.stats.newTiles, again.stats.newBlocks, again.stats.reusedCells], [0, 0, 64]);
  assert.ok(equal(rendererOf(lv).chunkImage(firstTiled), oracleLook(tiled, lines).data.subarray(0, 128 * 128 * 4)));
  h.undo();
});

check('chunk import: tiles that are drawn in front (priority), the solid bits of the new cells, and tiles with nothing in them', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const rnd = makeRnd(9);
  const picture = noisePicture(rnd, 128, 128, 'holes');
  for (let y = 0; y < 16; y++) for (let x = 0; x < 128; x++) picture.data[(y * 128 + x) * 4 + 3] = 0;          // the top two rows of tiles: nothing
  const plain = planOf(ws, lv, picture, { registry: null });
  const front = planOf(ws, lv, picture, { registry: null, priority: true, solid: 6 });
  assert.equal(plain.newBlocks.length, front.newBlocks.length);
  for (const words of plain.newBlocks) for (const w of words) assert.equal(model.tileWord.priority(w), 0);
  let inFront = 0, empty = 0;
  for (const words of front.newBlocks) for (const w of words) {
    const number = model.tileWord.number(w);
    if (model.tileWord.priority(w)) inFront++;
    else { empty++; assert.ok(front.newTiles[number - model.count.tiles(lv.tiles)].every((v) => v === 0) || number < model.count.tiles(lv.tiles), 'only an empty tile can be left behind'); }
  }
  assert.ok(inFront > 0 && empty > 0);
  for (const cells of front.chunks) for (const w of cells) assert.equal(model.cell.solid(w), 6);
  for (const cells of plain.chunks) for (const w of cells) assert.equal(model.cell.solid(w), 15, 'the solid bits default to all, like the Chunks screen\'s brush');
  // priority is a different block: a level block without priority does not match a block with it
  const r = rendererOf(lv);
  const chunk = { width: 128, height: 128, data: r.chunkImage(40) };
  const reg = importRegistry(ws, lv);
  const back = planOf(ws, lv, chunk, { registry: reg });
  const frontAgain = planOf(ws, lv, chunk, { registry: reg, priority: true });
  assert.ok(frontAgain.stats.reusedCells <= back.stats.reusedCells, 'tiles in front are not the level\'s blocks');
  assert.ok(frontAgain.stats.newBlocks > back.stats.newBlocks);
  // a picture with nothing in it adds nothing but a look-up of the empty tile and block
  const blank = planOf(ws, lv, { width: 128, height: 128, data: new Uint8ClampedArray(128 * 128 * 4) });
  assert.deepEqual([blank.stats.newTiles, blank.stats.newBlocks, blank.stats.reusedCells], [0, 0, 64]);
  assert.ok(Array.from(blank.chunks[0]).every((w) => w === blank.chunks[0][0]) && model.cell.block(blank.chunks[0][0]) < model.count.blocks(lv.blocks));
});

check('chunk import: the tiles the game replaces while it runs (the sand) are never used again, and the other tiles can be', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const anim = ws.animatedNumbers(lv.tiles);
  assert.ok(anim.size > 0, 'this level has animated tiles');
  const r = rendererOf(lv);
  const tileBase = model.count.tiles(lv.tiles), blockBase = model.count.blocks(lv.blocks);
  const blockUsesSand = (b) => [0, 1, 2, 3].some((s) => anim.has(model.tileWord.number(lv.blocks.w[b * 4 + s])));
  let tried = 0;
  for (let n = 0; n < model.count.chunks(lv.chunks) && tried < 6; n++) {
    let uses = false;
    for (let i = 0; i < 64; i++) if (blockUsesSand(model.cell.block(lv.chunks.w[n * 64 + i]))) uses = true;
    if (!uses) continue;
    tried++;
    const plan = planOf(ws, lv, { width: 128, height: 128, data: r.chunkImage(n) });
    for (const cells of plan.chunks) for (const w of cells) if (model.cell.block(w) < blockBase) assert.ok(!blockUsesSand(model.cell.block(w)), 'chunk ' + n + ' reuses no block that has sand in it');
    for (const words of plan.newBlocks) for (const w of words) if (model.tileWord.number(w) < tileBase) assert.ok(!anim.has(model.tileWord.number(w)), 'chunk ' + n + ' reuses no sand tile');
    assert.ok(plan.stats.newBlocks > 0, 'the sand blocks are made new, as ordinary tiles');
  }
  assert.ok(tried >= 3, 'chunks with sand: ' + tried);
});

check('chunk import: a tile or block the level has is found by how it looks - on whichever palette line it was drawn, mirrored or not', () => {
  // two palette lines with the same two colours in the other order, so the same picture can be tile 1 on line 1 or its mirror image on line 0
  const A = [255, 0, 0], B = [0, 0, 255];
  const lineOf = (swap, fill) => Array.from({ length: 16 }, (_, i) => (i === 0 ? [0, 0, 0] : i === 1 ? (swap ? B : A) : i === 2 ? (swap ? A : B) : [fill, i * 12, 40 + i]));
  const candidates = [{ line: 0, colours: lineOf(false, 30) }, { line: 1, colours: lineOf(true, 90) }];
  const rgb = new Uint8Array(32 * 3);
  candidates.forEach((c, l) => c.colours.forEach((col, i) => rgb.set(col, (l * 16 + i) * 3)));
  const T = new Uint8Array(64);
  for (let y = 0; y < 8; y++) for (let x = 0; x < 8; x++) T[y * 8 + x] = x < 4 ? 1 : 2;
  const tiles = new Uint8Array(128);
  tiles.set(T, 64);                                                    // tile 0 = nothing, tile 1 = left half colour 1, right half colour 2
  const blocks = Float64Array.from([0, 0, 0, 0, model.tileWord.make(1, 1), 0, 0, 0]);       // block 0 = nothing, block 1 = tile 1 on line 1 at the top left
  const existing = { tiles, blocks, rgba: paletteRgba(rgb), skipTile: () => false };
  const registry = imp.buildRegistry(existing);
  const look = (cols) => {            // a 16 x 16 picture from a function (x, y) -> [r, g, b] | null
    const data = new Uint8ClampedArray(16 * 16 * 4);
    for (let y = 0; y < 16; y++) for (let x = 0; x < 16; x++) { const c = cols(x, y); if (c) data.set([c[0], c[1], c[2], 255], (y * 16 + x) * 4); }
    return { width: 16, height: 16, data };
  };
  // tile 1 on line 1 shows colour 1 = B on the left, colour 2 = A on the right
  const blockLook = (x, y) => (x < 4 && y < 8 ? B : x >= 4 && x < 8 && y < 8 ? A : null);
  const opts = { candidates, tileBase: 2, blockBase: 2, registry };
  const same = imp.planChunkImport(look(blockLook), opts);
  assert.deepEqual([same.stats.newTiles, same.stats.newBlocks, same.stats.reusedCells], [0, 0, 64], 'the block that looks like this is block 1');
  assert.equal(model.cell.block(same.chunks[0][0]), 1);
  assert.equal(model.cell.block(same.chunks[0][1]), 0, 'and the empty block is block 0');
  // the same block mirrored left-right: block 1 with the flip bit
  const mirrored = imp.planChunkImport(look((x, y) => blockLook(15 - x, y)), opts);
  assert.deepEqual([mirrored.stats.newTiles, mirrored.stats.newBlocks], [0, 0]);
  const word = mirrored.chunks[0][0];
  assert.deepEqual([model.cell.block(word), model.cell.flipX(word), model.cell.flipY(word)], [1, 1, 0]);
  const upside = imp.planChunkImport(look((x, y) => blockLook(x, 15 - y)), opts);
  assert.deepEqual([model.cell.block(upside.chunks[0][0]), model.cell.flipX(upside.chunks[0][0]), model.cell.flipY(upside.chunks[0][0])], [1, 0, 1]);
  // a new block next to the tile: the tile is still tile 1 (line 0 or line 1, flipped or not - it looks the same), only the block is new
  const different = imp.planChunkImport(look((x, y) => blockLook(x, y) || (x >= 8 && x < 12 && y < 8 ? [255, 255, 0] : null)), opts);
  assert.equal(different.newBlocks.length, 1);
  assert.equal(model.tileWord.number(different.newBlocks[0][0]), 1, 'the tile of the level is used again');
  assert.equal(different.newTiles.length, 1, 'only the yellow tile is new');
  assert.equal(model.tileWord.number(different.newBlocks[0][1]), 2, 'new tiles are numbered from tileBase');
  // the registry knows only ordinary tiles: with the tile marked as animated nothing of it is used again
  const skipped = imp.buildRegistry({ ...existing, skipTile: (n) => n === 1 });
  const noTile = imp.planChunkImport(look(blockLook), { ...opts, registry: skipped });
  assert.deepEqual([noTile.stats.newTiles, noTile.stats.newBlocks], [1, 1]);
  // nearestColourWithError is nearestColour plus how far off it is
  for (const [r, g, b] of [[255, 0, 0], [250, 3, 9], [0, 0, 255], [10, 200, 10], [128, 128, 128]]) {
    const v = quant.nearestColourWithError(r, g, b, candidates[0].colours);
    assert.equal(v & 15, quant.nearestColour(r, g, b, candidates[0].colours));
    const c = candidates[0].colours[v & 15];
    assert.equal(v >> 4, 3 * (r - c[0]) ** 2 + 4 * (g - c[1]) ** 2 + 2 * (b - c[2]) ** 2);
  }
});

// ---- a tiny level made by hand: the checks below know exactly what the importer has to find in it -----------------------------------------------
const RED = [255, 0, 0], BLUE = [0, 0, 255], GREEN = [0, 255, 0], YELLOW = [255, 255, 0], ORANGE = [255, 128, 0], PINK = [250, 10, 10];
/** a palette line: colour 0 black, then `colours`, then fillers that are nowhere near the colours the checks draw */
const handLine = (colours, filler = 40) => Array.from({ length: 16 }, (_, i) => (i === 0 ? [0, 0, 0] : colours[i - 1] || [filler, 30 + i * 9, 120 + i * 5]));
/** a palette line of 15 different colours (every line number gives other ones) */
const spreadLine = (line) => Array.from({ length: 16 }, (_, i) => (i === 0 ? [0, 0, 0] : [(i * 37 + line * 11) % 256, (i * 91 + line * 23) % 256, (i * 151 + line * 47) % 256]));
/** a tile from a list of [x, y, colour number] dots - everything else is see-through (colour 0) */
const dotTile = (dots) => { const px = new Uint8Array(64); for (const [x, y, v] of dots) px[y * 8 + x] = v; return px; };
const blankPicture = (width = 128, height = 128) => ({ width, height, data: new Uint8ClampedArray(width * height * 4) });
/** draws a tile (64 colour numbers, seen through `colours`, mirrored the way the flip bits say) with its top-left corner at pixel (x, y) */
const stamp = (pic, x, y, px, colours, fx = 0, fy = 0) => {
  for (let j = 0; j < 8; j++) {
    for (let i = 0; i < 8; i++) {
      const v = px[(fy ? 7 - j : j) * 8 + (fx ? 7 - i : i)];
      if (v) pic.data.set([colours[v][0], colours[v][1], colours[v][2], 255], ((y + j) * pic.width + x + i) * 4);
    }
  }
  return pic;
};
const tw = (number, line = 0, fx = 0, fy = 0, priority = 0) => model.tileWord.make(number, line, fx, fy, priority);
const cellOf = (word) => [model.cell.block(word), model.cell.flipX(word), model.cell.flipY(word)];
const tileOfWord = (word) => [model.tileWord.number(word), model.tileWord.line(word), model.tileWord.flipX(word), model.tileWord.flipY(word), model.tileWord.priority(word)];
/** a hand-made level: lines (16 colours each), tiles (64 colour numbers each; tile 0 empty), blocks (4 tile words each; block 0 empty) */
function miniWorld({ lines, tiles, blocks }) {
  const rgb = new Uint8Array(lines.length * 16 * 3);
  lines.forEach((colours, l) => colours.forEach((c, i) => rgb.set(c, (l * 16 + i) * 3)));
  const px = new Uint8Array(tiles.length * 64);
  tiles.forEach((t, n) => px.set(t, n * 64));
  const words = Float64Array.from(blocks.flat());
  const existing = { tiles: px, blocks: words, rgba: paletteRgba(rgb), skipTile: () => false };
  const candidates = lines.map((colours, line) => ({ line, colours }));
  const registry = imp.buildRegistry(existing);
  return {
    candidates, registry, tileBase: tiles.length, blockBase: blocks.length,
    plan: (picture, extra = {}) => imp.planChunkImport(picture, { candidates, tileBase: tiles.length, blockBase: blocks.length, registry, ...extra }),
    /** the chunks of a plan as they look once the plan is in the level: one 128 x 128 RGBA picture for each */
    show: (plan) => {
      const allTiles = new Uint8Array(px.length + plan.newTiles.length * 64);
      allTiles.set(px);
      plan.newTiles.forEach((t, i) => allTiles.set(t, px.length + i * 64));
      const allBlocks = new Float64Array(words.length + plan.newBlocks.length * 4);
      allBlocks.set(words);
      plan.newBlocks.forEach((b, i) => allBlocks.set(b, words.length + i * 4));
      const allChunks = new Uint32Array(plan.chunks.length * 64);
      plan.chunks.forEach((c, i) => allChunks.set(c, i * 64));
      const r = new Renderer({ tiles: { px: allTiles }, blocks: { w: allBlocks }, chunks: { w: allChunks }, palette: { rgb } });
      return plan.chunks.map((_, k) => r.chunkImage(k));
    },
  };
}
const P_TILE = dotTile([[0, 0, 1], [3, 5, 2]]);                   // a tile that is not the same as any of its mirror images
const EMPTY_TILE = new Uint8Array(64);

check('chunk import: palette lines - a tie goes to the first line, a tile of the level is used on whichever line looks the same, a line with other colours is no alternative', () => {
  const T3 = dotTile([[2, 2, 3]]);
  const lines = [handLine([RED, BLUE, YELLOW], 40), handLine([BLUE, RED, YELLOW], 90), handLine([GREEN, ORANGE, PINK], 140)];
  // lines 0 and 1 have red and blue in swapped places, so P looks the same on line 1 as its colour-swapped twin does on line 0; line 2 has nothing in common
  const world = miniWorld({ lines, tiles: [EMPTY_TILE, P_TILE, T3], blocks: [[0, 0, 0, 0], [tw(1, 1), 0, 0, 0]] });
  const picture = blankPicture();
  stamp(picture, 0, 0, P_TILE, lines[1]);                          // = tile 1 on line 1 (the same as the level's block 1 so far)
  stamp(picture, 8, 0, dotTile([[1, 1, 3]]), lines[0]);            // yellow: line 0 and line 1 both have it as colour 3
  stamp(picture, 0, 8, dotTile([[2, 2, 1]]), lines[0]);            // red: colour 1 of line 0, colour 2 of line 1 - and line 2's pink (3) is the closest it has, which is T3
  const plan = world.plan(picture);
  assert.ok(!plan.problem, plan.problem);
  assert.equal(plan.stats.inexact, 0);
  assert.equal(plan.newBlocks.length, 1, 'the block is new (it has more in it than block 1)');
  assert.deepEqual(plan.newBlocks[0].map(tileOfWord), [
    [1, 1, 0, 0, 0],                                               // tile 1 again - on line 1, the line it fits (line 0 would show other colours)
    [world.tileBase, 0, 0, 0, 0],                                  // a new tile for the yellow dot, on line 0: the first of the lines that look the same
    [world.tileBase + 1, 0, 0, 0, 0],                              // a new tile for the red dot: T3 only fits line 2, whose pink is not red
    [0, 0, 0, 0, 0],
  ]);
  assert.deepEqual(plan.newTiles.map((t) => Array.from(t)), [Array.from(dotTile([[1, 1, 3]])), Array.from(dotTile([[2, 2, 1]]))]);
  assert.ok(equal(world.show(plan)[0], plan.preview.data), 'it looks like the picture (the preview)');
  // "the first line" is the first one in the list, not the lowest number: with line 1 first, line 1 gets the new tiles
  const reversed = miniWorld({ lines, tiles: [EMPTY_TILE, P_TILE, T3], blocks: [[0, 0, 0, 0], [tw(1, 1), 0, 0, 0]] });
  const back = imp.planChunkImport(picture, { candidates: [reversed.candidates[1], reversed.candidates[0]], tileBase: reversed.tileBase, blockBase: reversed.blockBase, registry: reversed.registry });
  assert.deepEqual(back.newBlocks[0].map(tileOfWord).map((w) => w[1]), [1, 1, 1, 0], 'the first line of the list wins the tie: tile 1 (line 1), the new tiles on line 1');
  assert.ok(equal(reversed.show(back)[0], back.preview.data));
});

check('chunk import: a block of the level is found again in every mirror image, also when its tiles are in front (priority) - and the same block behind is another block', () => {
  const world = miniWorld({
    lines: [handLine([RED, BLUE, YELLOW])],
    tiles: [EMPTY_TILE, P_TILE],
    blocks: [[0, 0, 0, 0], [tw(1, 0, 0, 0, 1), 0, 0, 0], [tw(1), 0, 0, 0]],        // block 1: P in front of the sprites; block 2: P behind them
  });
  const colours = world.candidates[0].colours;
  for (const [fx, fy] of [[0, 0], [1, 0], [0, 1], [1, 1]]) {
    const picture = stamp(blankPicture(), fx * 8, fy * 8, P_TILE, colours, fx, fy);
    for (const [priority, block] of [[true, 1], [false, 2]]) {
      const plan = world.plan(picture, { priority });
      assert.deepEqual([plan.stats.newTiles, plan.stats.newBlocks], [0, 0], `mirror ${fx}${fy}, in front ${priority}: nothing is new`);
      assert.deepEqual(cellOf(plan.chunks[0][0]), [block, fx, fy], `mirror ${fx}${fy}, in front ${priority}`);
      assert.ok(equal(world.show(plan)[0], plan.preview.data));
      for (let i = 1; i < 64; i++) assert.deepEqual(cellOf(plan.chunks[0][i]), [0, 0, 0], 'the empty cells are the empty block, without flip bits');
    }
  }
  // and without the block of the level the same picture adds a block that is in front only where something is drawn
  const alone = world.plan(stamp(blankPicture(), 0, 0, P_TILE, colours), { registry: null, priority: true });
  assert.deepEqual(alone.newBlocks.map((words) => words.map((w) => model.tileWord.priority(w))).slice(0, 1), [[1, 0, 0, 0]], 'tiles with nothing in them are never in front');
});

check('chunk import: when the level has the same tile or block twice the first one is used, and what fits without a flip never gets one', () => {
  const FLIPPED = imp.flipTilePixels(P_TILE, 1, 0);
  const S = Uint8Array.from({ length: 64 }, (_, i) => 1 + (((i >> 3) * 5 + Math.min(i & 7, 7 - (i & 7)) * 3) % 14));       // the same left and right, not up and down
  const world = miniWorld({
    lines: [handLine([RED, BLUE, YELLOW]), spreadLine(1)],
    tiles: [EMPTY_TILE, P_TILE, P_TILE, FLIPPED, S],
    blocks: [[0, 0, 0, 0], [tw(1), 0, 0, 0], [tw(2), 0, 0, 0], [0, tw(3), 0, 0], [tw(4, 1), tw(4, 1), 0, 0]],
  });
  const colours = world.candidates[0].colours;
  // blocks: block 1 and block 2 look the same; block 3 is block 1 mirrored left-right (and is also how block 1 looks mirrored)
  const plain = world.plan(stamp(blankPicture(), 0, 0, P_TILE, colours));
  assert.deepEqual(cellOf(plain.chunks[0][0]), [1, 0, 0], 'the first of two blocks that look the same');
  const mirrored = world.plan(stamp(blankPicture(), 8, 0, P_TILE, colours, 1, 0));
  assert.deepEqual(cellOf(mirrored.chunks[0][0]), [3, 0, 0], 'a block that has this look as it is is used without a flip, not block 1 mirrored');
  const symmetric = world.plan((() => { const p = blankPicture(); stamp(p, 0, 0, S, world.candidates[1].colours); stamp(p, 8, 0, S, world.candidates[1].colours); return p; })());
  assert.deepEqual(cellOf(symmetric.chunks[0][0]), [4, 0, 0], 'a block that is the same mirrored left-right is used without a flip');
  assert.equal(symmetric.stats.newBlocks, 0);
  const blank = world.plan(blankPicture());
  for (let i = 0; i < 64; i++) assert.deepEqual(cellOf(blank.chunks[0][i]), [0, 0, 0], 'the empty block, no flips');
  // tiles: a block that is new, made of tiles the level has
  const picture = blankPicture();
  stamp(picture, 0, 0, P_TILE, colours);                           // = tile 1 (not tile 2, which is the same)
  stamp(picture, 8, 0, P_TILE, colours, 1, 0);                     // = tile 3 as it is (not tile 1 mirrored)
  stamp(picture, 0, 8, dotTile([[1, 1, 3]]), colours);             // new
  stamp(picture, 8, 8, S, world.candidates[1].colours);            // = tile 4 on line 1, symmetric: no flip
  const plan = world.plan(picture);
  assert.equal(plan.newBlocks.length, 1);
  assert.deepEqual(plan.newBlocks[0].map(tileOfWord), [[1, 0, 0, 0, 0], [3, 0, 0, 0, 0], [world.tileBase, 0, 0, 0, 0], [4, 1, 0, 0, 0]]);
  assert.equal(plan.newTiles.length, 1);
  assert.ok(equal(world.show(plan)[0], plan.preview.data));
});

check('chunk import: a tile of the level is found again in all four mirror images, and so is a tile that a block before it just added', () => {
  const world = miniWorld({ lines: [handLine([RED, BLUE, YELLOW])], tiles: [EMPTY_TILE, P_TILE], blocks: [[0, 0, 0, 0], [tw(1), 0, 0, 0]] });
  const colours = world.candidates[0].colours;
  // all four images of tile 1 in one block: the block is new, the tile is not
  const picture = blankPicture();
  stamp(picture, 0, 0, P_TILE, colours);
  stamp(picture, 8, 0, P_TILE, colours, 1, 0);
  stamp(picture, 0, 8, P_TILE, colours, 0, 1);
  stamp(picture, 8, 8, P_TILE, colours, 1, 1);
  const plan = world.plan(picture);
  assert.equal(plan.newTiles.length, 0, 'no new tile');
  assert.deepEqual(plan.newBlocks.map((words) => words.map(tileOfWord)), [[[1, 0, 0, 0, 0], [1, 0, 1, 0, 0], [1, 0, 0, 1, 0], [1, 0, 1, 1, 0]]]);
  assert.ok(equal(world.show(plan)[0], plan.preview.data));
  // a tile that is new: the next block has it mirrored, and only needs a flip bit
  const Q = dotTile([[1, 2, 1], [6, 3, 2], [2, 6, 3]]);
  const second = blankPicture();
  stamp(second, 0, 0, Q, colours);                                 // block A: [Q, -, -, -]
  stamp(second, 16, 0, Q, colours, 1, 0);                          // block B: [Q mirrored, yellow, -, -]: not a mirror image of block A
  stamp(second, 24, 0, dotTile([[1, 1, 3]]), colours);
  const plan2 = world.plan(second);
  assert.equal(plan2.newBlocks.length, 2);
  assert.equal(plan2.newTiles.length, 2, 'Q once (not once for each way round) and the yellow dot');
  assert.deepEqual(plan2.newBlocks[1].map(tileOfWord).slice(0, 2), [[world.tileBase, 0, 1, 0, 0], [world.tileBase + 1, 0, 0, 0, 0]]);
  assert.ok(equal(world.show(plan2)[0], plan2.preview.data));
});

check('chunk import: a new tile or block that is the same mirrored (symmetric) is used again without flip bits', () => {
  const lines = [spreadLine(0)];
  const world = miniWorld({ lines, tiles: [EMPTY_TILE], blocks: [[0, 0, 0, 0]] });
  const S = Uint8Array.from({ length: 64 }, (_, i) => 1 + (((i >> 3) * 5 + Math.min(i & 7, 7 - (i & 7)) * 3) % 14));
  const picture = blankPicture();
  for (let ty = 0; ty < 16; ty++) for (let tx = 0; tx < 16; tx++) stamp(picture, tx * 8, ty * 8, S, lines[0]);
  const plan = world.plan(picture);
  assert.deepEqual([plan.newTiles.length, plan.newBlocks.length], [1, 1]);
  for (const word of plan.newBlocks[0]) assert.deepEqual(tileOfWord(word), [1, 0, 0, 0, 0], 'every tile of the block is tile 1, as it is');
  for (const word of plan.chunks[0]) assert.deepEqual(cellOf(word), [1, 0, 0], 'every cell is block 1, as it is');
  assert.ok(equal(world.show(plan)[0], plan.preview.data));
});

check('chunk import: the number of cells that use a block the level already has is exact - a new block never counts, the first new block either', () => {
  const world = miniWorld({ lines: [handLine([RED, BLUE, YELLOW])], tiles: [EMPTY_TILE, P_TILE], blocks: [[0, 0, 0, 0], [tw(1), 0, 0, 0]] });
  const colours = world.candidates[0].colours;
  const picture = blankPicture();
  stamp(picture, 0, 0, P_TILE, colours);                            // cell 0: block 1
  stamp(picture, 17, 2, dotTile([[0, 0, 3]]), colours);             // cell 1: something the level does not have
  const plan = world.plan(picture);
  assert.deepEqual([plan.stats.newBlocks, plan.stats.reusedCells, plan.stats.cells], [1, 63, 64], '62 empty cells (block 0) and the cell of block 1');
  assert.equal(model.cell.block(plan.chunks[0][1]), world.blockBase, 'the new block is numbered right after the last block of the level');
  const alone = world.plan(picture, { registry: null });
  assert.deepEqual([alone.stats.newBlocks, alone.stats.reusedCells], [3, 0], 'without the level\'s blocks nothing is reused: the P block, the dot, and the empty block are all new');
});

check('chunk import: the bulk adds stop at exactly the limit - not one before it, not one after it', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const was = model.MAX.items;
  const zeros = (length) => ({ length, forEach() {} });                 // a list of `length` things that are all zeros
  try {
    for (const [what, add, now] of [
      ['tiles', (tx, list) => ops.addTiles(tx, lv.tiles, list), model.count.tiles(lv.tiles)],
      ['blocks', (tx, list) => ops.addBlocks(tx, ws, lv.blocks, list), model.count.blocks(lv.blocks)],
      ['chunks', (tx, list) => ops.addChunks(tx, lv.chunks, list), model.count.chunks(lv.chunks)],
    ]) {
      model.MAX.items = now + 3;
      assert.equal(h.run('three', (tx) => add(tx, zeros(3))), now, `${what}: three more fit exactly`);
      h.undo();
      assert.throws(() => h.run('four', (tx) => add(tx, zeros(4))), EditError, `${what}: four more are one too many`);
      assert.deepEqual(ws.changed(), [], `${what}: nothing changed`);
    }
  } finally {
    model.MAX.items = was;
  }
  assert.equal(model.MAX.items, 1 << 20);
});

check('chunk import: many blocks added at once grow the collision index of every level that shares the blocks, exactly as adding them one by one does', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const reference = fresh();
  const rl = reference.levels[0];
  const nb = model.count.blocks(lv.blocks);
  const added = 400;                                                // (the collision files have room for 768 blocks; the level has fewer - 400 more go beyond that)
  assert.ok(lv.colind.b.length < (nb + added) * 2, 'the collision index has to grow for this');
  const list = Array.from({ length: added }, (_, i) => [tw(1 + (i % 5)), 0, 0, tw(2, 1)]);
  const h = new History(), hr = new History();
  h.run('bulk', (tx) => ops.addBlocks(tx, ws, lv.blocks, list));
  for (const words of list) hr.run('one', (tx) => ops.addBlock(tx, reference, rl.blocks, words));
  const got = ws.colindsOf(lv.blocks), want = reference.colindsOf(rl.blocks);
  assert.ok(got.length >= 2 && got.length === want.length, 'more than one collision file belongs to these blocks');
  got.forEach((colind, i) => {
    assert.equal(colind.b.length, (nb + added) * 2, 'an entry for every block, not one more or less');
    assert.equal(sha1(colind.b), sha1(want[i].b), 'collision file ' + i + ' is what single adds make of it');
  });
  h.undo();
  assert.deepEqual(ws.changed(), [], 'undone: nothing is changed');
});

check('chunk import: Replace can reach the very last chunk, but not one beyond it', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const nc = model.count.chunks(lv.chunks);
  const cells = (block) => Uint32Array.from({ length: 64 }, () => model.cell.make(block, 0, 0, 15));
  const blocksOf = (chunk) => Array.from({ length: 64 }, (_, i) => model.cell.block(lv.chunks.w[chunk * 64 + i]));
  h.run('the last chunk', (tx) => ops.replaceChunks(tx, lv.chunks, nc - 1, [cells(5)]));
  assert.deepEqual(blocksOf(nc - 1), Array(64).fill(5));
  h.run('the last two', (tx) => ops.replaceChunks(tx, lv.chunks, nc - 2, [cells(6), cells(7)]));
  assert.deepEqual([blocksOf(nc - 2)[0], blocksOf(nc - 1)[0]], [6, 7]);
  assert.throws(() => h.run('after the last', (tx) => ops.replaceChunks(tx, lv.chunks, nc, [cells(1)])), EditError);
  assert.throws(() => h.run('one too many', (tx) => ops.replaceChunks(tx, lv.chunks, nc - 1, [cells(1), cells(1)])), EditError);
  assert.equal(model.count.chunks(lv.chunks), nc);
});

check('chunk import: the flips of a block picture and of its four priority bits are the flips the game draws (render.js blockTileWords)', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const r = rendererOf(lv);
  const pack = (img) => Uint32Array.from({ length: 256 }, (_, i) => (img[i * 4 + 3] ? 1 + ((img[i * 4] << 16) | (img[i * 4 + 1] << 8) | img[i * 4 + 2]) : 0));
  let checked = 0;
  for (let b = 1; b < model.count.blocks(lv.blocks); b += 7) {
    const plain = pack(r.blockImage(model.cell.make(b)));
    const prio = [0, 1, 2, 3].map((s) => model.tileWord.priority(lv.blocks.w[b * 4 + s]));
    for (const [fx, fy] of [[0, 0], [1, 0], [0, 1], [1, 1]]) {
      assert.deepEqual(Array.from(imp.flipBlockPicture(plain, fx, fy)), Array.from(pack(r.blockImage(model.cell.make(b, fx, fy)))), `block ${b} picture ${fx}${fy}`);
      const words = r.blockTileWords(model.cell.make(b, fx, fy));
      assert.deepEqual(imp.flipBlockPriority(prio, fx, fy), words.map((w) => model.tileWord.priority(w)), `block ${b} priority ${fx}${fy}`);
      checked++;
    }
  }
  assert.ok(checked > 50);
  const lopsided = Uint8Array.from({ length: 64 }, (_, i) => (i === 1 ? 3 : 0));
  assert.equal(imp.flipTilePixels(lopsided, 1, 0)[6], 3);
  assert.equal(imp.flipTilePixels(lopsided, 0, 1)[57], 3);
  assert.equal(imp.flipTilePixels(lopsided, 1, 1)[62], 3);
});

check('chunk import: it is ONE undo step, the bulk adds equal the single adds, Replace keeps the solid bits and refuses chunks that are not there', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const rnd = makeRnd(404);
  // addTiles / addBlocks / addChunks = the same as adding one at a time
  const reference = fresh();
  const rl = reference.levels[0];
  const tiles = Array.from({ length: 5 }, () => Uint8Array.from({ length: 64 }, () => Math.floor(rnd() * 16)));
  const blocks = Array.from({ length: 4 }, (_, i) => [model.tileWord.make(i + 1, 1), model.tileWord.make(i, 2, 1), 0, model.tileWord.make(70000 + i, 0, 1, 1, 1)]);
  const chunks = Array.from({ length: 3 }, (_, i) => Uint32Array.from({ length: 64 }, (_, k) => model.cell.make((i * 64 + k) % 9, k & 1, (k >> 1) & 1, k & 15)));
  const hr = new History();
  for (const px of tiles) hr.run('t', (tx) => ops.addTile(tx, rl.tiles, px));
  for (const words of blocks) hr.run('b', (tx) => ops.addBlock(tx, reference, rl.blocks, words));
  for (const words of chunks) hr.run('c', (tx) => ops.addChunk(tx, rl.chunks, words));
  const nt = model.count.tiles(lv.tiles), nb = model.count.blocks(lv.blocks), nc = model.count.chunks(lv.chunks), steps = h.past.length;
  const got = h.run('bulk', (tx) => [ops.addTiles(tx, lv.tiles, tiles), ops.addBlocks(tx, ws, lv.blocks, blocks), ops.addChunks(tx, lv.chunks, chunks)]);
  assert.deepEqual(got, [nt, nb, nc], 'the numbers of the first new tile, block and chunk');
  assert.equal(h.past.length, steps + 1, 'one undo step');
  assert.equal(sha1(lv.tiles.px), sha1(rl.tiles.px));
  assert.equal(sha1(lv.blocks.w), sha1(rl.blocks.w));
  assert.equal(sha1(lv.chunks.w), sha1(rl.chunks.w));
  for (const other of ws.levels) if (other.blocks === lv.blocks) assert.ok(other.colind.b.length >= (nb + 4) * 2, other.name + ' collision index grew with the blocks');
  assert.equal(sha1(lv.colind.b), sha1(rl.colind.b), 'the collision index grew like it does for single adds');
  h.undo();
  assert.deepEqual([model.count.tiles(lv.tiles), model.count.blocks(lv.blocks), model.count.chunks(lv.chunks)], [nt, nb, nc]);
  assert.deepEqual(ws.changed(), [], 'undone: nothing is changed');
  assert.equal(h.run('nothing', (tx) => ops.addTiles(tx, lv.tiles, [])), nt, 'an empty list changes nothing');
  assert.equal(h.past.length, steps, 'and is no undo step');
  assert.throws(() => h.run('too many', (tx) => ops.addTiles(tx, lv.tiles, { length: model.MAX.items })), EditError);
  assert.throws(() => h.run('too many', (tx) => ops.addBlocks(tx, ws, lv.blocks, { length: model.MAX.items })), EditError);
  assert.throws(() => h.run('too many', (tx) => ops.addChunks(tx, lv.chunks, { length: model.MAX.items })), EditError);
  // Replace: new blocks, the old solid bits
  const n = 40;
  h.run('bits', (tx) => { for (let i = 0; i < 64; i++) ops.setCell(tx, lv.chunks, n, i, model.cell.withSolidBits(lv.chunks.w[n * 64 + i], i & 15)); });
  const bitsBefore = Array.from({ length: 64 }, (_, i) => model.cell.solid(lv.chunks.w[n * 64 + i]));
  const picture = noisePicture(rnd, 128, 128, 'holes');
  const plan = planOf(ws, lv, picture);
  const look = oracleLook(picture, importLines(lv, [0, 1, 2, 3]));
  const done = h.past.length;
  h.run('replace', (tx) => {
    ops.addTiles(tx, lv.tiles, plan.newTiles);
    ops.addBlocks(tx, ws, lv.blocks, plan.newBlocks);
    ops.replaceChunks(tx, lv.chunks, n, plan.chunks);
  });
  assert.equal(h.past.length, done + 1);
  assert.deepEqual(Array.from({ length: 64 }, (_, i) => model.cell.solid(lv.chunks.w[n * 64 + i])), bitsBefore, 'the solid bits stayed');
  assert.ok(equal(rendererOf(lv).chunkImage(n), look.data), 'the picture is the new art');
  assert.equal(model.count.chunks(lv.chunks), nc, 'no chunk was added');
  h.run('replace again', (tx) => ops.replaceChunks(tx, lv.chunks, n, plan.chunks, false));
  assert.ok(Array.from({ length: 64 }, (_, i) => model.cell.solid(lv.chunks.w[n * 64 + i])).every((v) => v === 15), 'keepSolid = false: the planned bits');
  assert.throws(() => h.run('beyond', (tx) => ops.replaceChunks(tx, lv.chunks, nc - 1, plan.chunks.concat(plan.chunks))), EditError);
  assert.throws(() => h.run('before', (tx) => ops.replaceChunks(tx, lv.chunks, -1, plan.chunks)), EditError);
  assert.deepEqual(model.findProblems(lv, ws.collision), []);
});

check('chunk import: random pictures (sizes, alpha, art in the palette colours or not, any lines, reuse on or off) always look like the brute-force version, and the level stays valid', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const rnd = makeRnd(2024);
  const reg = importRegistry(ws, lv);
  let chunks = 0, reused = 0;
  for (let round = 0; round < 40; round++) {
    const width = 1 + Math.floor(rnd() * 300), height = 1 + Math.floor(rnd() * 200);
    const picture = rnd() < 0.5 ? noisePicture(rnd, width, height, ['solid', 'holes', 'soft'][Math.floor(rnd() * 3)]) : patternPicture(rnd, lv, width, height, 2 + Math.floor(rnd() * 8));
    const which = [[0, 1, 2, 3], [0], [1, 2], [3], [2, 0]][Math.floor(rnd() * 5)];
    const lines = importLines(lv, which);
    const plan = planOf(ws, lv, picture, { candidates: lines, registry: rnd() < 0.5 ? reg : null, priority: rnd() < 0.3, solid: Math.floor(rnd() * 16) });
    assert.ok(!plan.problem, plan.problem);
    const look = oracleLook(picture, lines);
    assert.ok(equal(plan.preview.data, look.data), 'round ' + round + ': the preview');
    const first = applyPlan(h, ws, lv, plan);
    const r = rendererOf(lv);
    for (let k = 0; k < plan.chunks.length; k++) assert.ok(equal(r.chunkImage(first + k), cropChunk(look, k % plan.wide, Math.floor(k / plan.wide))), `round ${round} (${width} x ${height}) chunk ${k}`);
    assert.deepEqual(model.findProblems(lv, ws.collision), [], 'round ' + round);
    assert.equal(plan.stats.cells, plan.chunks.length * 64);
    for (const words of plan.newBlocks) for (const w of words) assert.ok(model.tileWord.number(w) < model.count.tiles(lv.tiles), 'a block uses a tile that exists');
    chunks += plan.chunks.length; reused += plan.stats.reusedCells;
    h.undo();
  }
  assert.ok(chunks > 60 && reused > 0, `${chunks} chunks, ${reused} cells reused blocks of the level`);
});

// ---- what the page saves ------------------------------------------------------------------------------------------------------------------
check('payload(): only what changed goes to the server, in the wire format; markSaved() makes the level "clean" again', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  h.run('a', (tx) => ops.setPixel(tx, lv.tiles, 3, 3, 3, 9));
  h.run('b', (tx) => ops.setColour(tx, lv.palette, 5, model.genesisRgb(model.genesisWord(1, 2, 3))));
  assert.deepEqual(ws.changed().map((r) => r.kind).sort(), ['palette', 'tiles']);
  const p = ws.payload();
  assert.deepEqual(Object.keys(p.resources).sort(), ['palette', 'tiles']);
  assert.equal(p.zone, 'avz');
  assert.deepEqual(Object.keys(p.resources.tiles), [lv.tiles.path]);
  assert.ok(equal(model.bytesFromB64(p.resources.tiles[lv.tiles.path].data), lv.tiles.px));
  h.undo(); h.undo();
  assert.equal(ws.changed().length, 0, 'undoing everything makes the level unchanged again');
  h.redo();
  ws.markSaved();
  assert.equal(ws.changed().length, 0);
  assert.equal(lv.tiles.source, 'custom');
});

check('colour words: 3 bits per channel, the same 8-bit numbers as the game', () => {
  assert.deepEqual(model.genesisRgb(0x0EEE), [255, 255, 255]);
  assert.deepEqual(model.genesisRgb(0x0000), [0, 0, 0]);
  assert.deepEqual(model.genesisRgb(model.genesisWord(1, 2, 3)), [36, 73, 109]);
  assert.equal(model.nearestGenesis(255, 0, 128), model.genesisWord(7, 0, 4));
  for (let r = 0; r < 8; r++) assert.equal(model.nearestGenesis(...model.genesisRgb(model.genesisWord(r, 7 - r, r))), model.genesisWord(r, 7 - r, r));
});

// ---- an edited level for the Python side ---------------------------------------------------------------------------------------------
// ---- the collision view (white / yellow / black like SonLVL, stripes for cells that switch a block's collision off) ------------------
const pixelAt = (img, x, y, w = 128) => Array.from(img.subarray((y * w + x) * 4, (y * w + x) * 4 + 4));
const same = (a, b) => a.length === b.length && a.every((v, i) => v === b[i]);

check('collision view colours: white = top, yellow = sides, black = all, stripes = switched off; block 0 and empty shapes show nothing; flips follow the block', () => {
  const heights = new Int8Array(256 * 16), widths = new Int8Array(256 * 16);
  const give = (shape, h, w) => { heights.fill(h, shape * 16, shape * 16 + 16); widths.fill(w, shape * 16, shape * 16 + 16); };
  give(10, 16, 16);                    // a whole block
  give(11, 0, 0);                      // an empty shape
  give(12, 8, 8);                      // the bottom half (heights 8 = solid from the bottom up)
  const collision = { heights, widths, angles: new Uint8Array(256) };
  const colind = new Uint8Array(32);
  colind.set([10, 10], 1 * 2);         // block 1: shape 10 on both paths
  colind.set([11, 0], 2 * 2);          // block 2: an empty shape on path 1, none on path 2
  colind.set([10, 0], 3 * 2);          // block 3: a shape on path 1 only
  colind.set([12, 12], 4 * 2);         // block 4: the bottom half
  const T = 1 << 12, S = 2 << 12, A = 3 << 12, T2 = 1 << 14, A2 = 3 << 14;
  const words = new Uint16Array(64);
  words[0] = 1 | T; words[1] = 1 | S; words[2] = 1 | A; words[3] = 1;                // top, sides, all, off
  words[4] = 0 | A;                                                                  // block 0 with solid bits: nothing
  words[5] = 2 | A;                                                                  // an empty shape: nothing
  words[6] = 3;                                                                      // block 3 on path 1: off
  words[7] = 1 | A2;                                                                 // path 1: off, path 2: all
  words[8] = 4 | A | 0x800;                                                          // the bottom half flipped upside down = the top half
  words[9] = 4 | A;                                                                  // the bottom half
  const WHITE = [255, 255, 255, 255], YELLOW = [255, 255, 0, 255], BLACK = [0, 0, 0, 255], CLEAR = [0, 0, 0, 0];
  assert.deepEqual(coll.COLLISION_COLOURS.top, WHITE);
  assert.deepEqual(coll.COLLISION_COLOURS.sides, YELLOW);
  assert.deepEqual(coll.COLLISION_COLOURS.all, BLACK);
  const kinds = (path) => Array.from(words, (w) => coll.cellCollisionKind(w, path, colind, collision));
  assert.deepEqual(kinds(1).slice(0, 10), ['top', 'sides', 'all', 'off', null, null, 'off', 'off', 'all', 'all']);
  assert.deepEqual(kinds(2).slice(0, 10), ['off', 'off', 'off', 'off', null, null, null, 'all', 'off', 'off']);
  const img = coll.collisionChunkRgba(words, 1, colind, collision, true);
  const mid = (cellIndex, dx = 8, dy = 8) => pixelAt(img, (cellIndex & 7) * 16 + dx, (cellIndex >> 3) * 16 + dy);
  assert.deepEqual(mid(0), WHITE); assert.deepEqual(mid(1), YELLOW); assert.deepEqual(mid(2), BLACK);
  assert.deepEqual(mid(4), CLEAR, 'block 0 never has collision'); assert.deepEqual(mid(5), CLEAR, 'an empty shape shows nothing');
  const painted = (cellIndex) => { let n = 0; for (let y = 0; y < 16; y++) for (let x = 0; x < 16; x++) if (mid(cellIndex, x, y)[3]) n++; return n; };
  assert.equal(painted(0), 256); assert.equal(painted(3), 128, 'stripes cover half of the shape'); assert.equal(painted(6), 128); assert.equal(painted(7), 128);
  const magenta = coll.COLLISION_COLOURS.off;
  for (let y = 0; y < 16; y++) for (let x = 0; x < 16; x++) {
    const p = mid(3, x, y);
    if (p[3]) assert.deepEqual(p, magenta);
    assert.equal(p[3] !== 0, ((x + y) & 7) < 4, 'stripes run diagonally, 4 pixels on and 4 off');
  }
  assert.equal(painted(9), 16 * 8, 'the bottom half');
  assert.deepEqual(mid(9, 8, 4), CLEAR); assert.deepEqual(mid(9, 8, 12), BLACK);
  assert.deepEqual(mid(8, 8, 4), BLACK, 'flipped upside down the solid half is the top'); assert.deepEqual(mid(8, 8, 12), CLEAR);
  const quiet = coll.collisionChunkRgba(words, 1, colind, collision, false);               // without the stripes
  assert.equal(pixelAt(quiet, 3 * 16 + 8, 8)[3], 0); assert.deepEqual(pixelAt(quiet, 8, 8), WHITE);
  const two = coll.collisionChunkRgba(words, 2, colind, collision, true);
  assert.deepEqual(pixelAt(two, 7 * 16 + 8, 8), BLACK, 'path 2 reads its own solid bits and its own shape');
  assert.equal(pixelAt(two, 6 * 16 + 8, 8)[3], 0, 'block 3 has no shape on path 2');
  const one = coll.collisionBlockRgba(10, 0, 0, collision);                                // a block alone is shown solid from every side
  assert.deepEqual(pixelAt(one, 5, 5, 16), BLACK);
  assert.ok(!coll.collisionBlockRgba(0, 0, 0, collision).some((v) => v), 'shape 0 shows nothing');
});

check('the collision view of the real levels is what the game does with every chunk cell (worked out from engine/collision.py in Python)', () => {
  const ws = fresh();
  assert.ok(expected.collision_kinds.length >= 1);
  let cells = 0;
  const CODE = { top: 't', sides: 's', all: 'a', off: 'o' };
  for (const want of expected.collision_kinds) {
    const lv = ws.levels[want.level];
    let text = '';
    for (const path of [1, 2]) {
      for (let c = 0; c < model.count.chunks(lv.chunks); c++) {
        const words = lv.chunks.w.subarray(c * 64, c * 64 + 64);
        const img = coll.collisionChunkRgba(words, path, lv.colind.b, ws.collision, true);
        for (let i = 0; i < 64; i++) {
          const kind = coll.cellCollisionKind(words[i], path, lv.colind.b, ws.collision);
          text += kind ? CODE[kind] : '.';
          cells++;
          // the picture agrees with the kind: only that colour (stripes for 'off'), and nothing at all for '.'
          if (c % 7 === 0 && i % 5 === 0) {
            const colour = kind ? coll.COLLISION_COLOURS[kind] : null;
            for (let y = 0; y < 16; y += 3) for (let x = 0; x < 16; x += 3) {
              const p = pixelAt(img, (i & 7) * 16 + x, (i >> 3) * 16 + y);
              if (!p[3]) continue;
              assert.ok(colour && same(p, colour), `${lv.name} chunk ${c} cell ${i} path ${path}: ${p} is not ${colour}`);
            }
          }
        }
      }
    }
    for (const k of 'tsao') assert.ok(want.counts[k] > 0, lv.name + ': the level has cells of kind ' + k + ', so the comparison means something');
    assert.equal(sha1(Buffer.from(text)), want.sha1, lv.name + ': the editor and the game disagree about a cell (first 64: ' + text.slice(0, 64) + ' / ' + want.head + ')');
    for (const k of '.tsao') assert.equal(text.split(k).length - 1, want.counts[k], lv.name + ' kind ' + k);
  }
  assert.ok(cells > 100000, 'compared ' + cells + ' cells');
});

// ---- the wide words ---------------------------------------------------------------------------------------------------------------------
check('tile words and block words: made and read exactly like engine/wide.py, for random numbers up to the biggest possible (53 bit words)', () => {
  assert.ok(expected.tile_words.length > 3000 && expected.cell_words.length > 3000);
  for (const [number, line, fx, fy, pr, word] of expected.tile_words) {
    assert.equal(model.tileWord.make(number, line, fx, fy, pr), word, `make(${number}, ${line}, ${fx}, ${fy}, ${pr})`);
    assert.equal(model.tileWord.number(word), number, 'number of ' + word);
    assert.equal(model.tileWord.line(word), line, 'line of ' + word);
    assert.deepEqual([model.tileWord.flipX(word), model.tileWord.flipY(word), model.tileWord.priority(word)], [fx, fy, pr]);
    // (XOR would lose everything above bit 31 of the word: the flips use toggleBit)
    assert.equal(model.flipTileX(word), model.tileWord.make(number, line, fx ^ 1, fy, pr), 'flip x of ' + word);
    assert.equal(model.flipTileY(word), model.tileWord.make(number, line, fx, fy ^ 1, pr), 'flip y of ' + word);
    assert.equal(model.flipTileY(model.flipTileY(word)), word);
  }
  assert.ok(expected.tile_words.some((w) => w[5] === 2 ** 53 - 1), 'the biggest word is among them');
  for (const [block, fx, fy, solid, word] of expected.cell_words) {
    assert.equal(model.cell.make(block, fx, fy, solid), word, `cell(${block}, ${fx}, ${fy}, ${solid})`);
    assert.equal(model.cell.block(word), block);
    assert.deepEqual([model.cell.flipX(word), model.cell.flipY(word), model.cell.solid(word)], [fx, fy, solid]);
    assert.equal(model.cell.withSolid(word, 1, 2), model.cell.make(block, fx, fy, (solid & 12) | 2), 'withSolid keeps the block number above bit 15');
    assert.equal(model.cell.withSolid(word, 2, 3), model.cell.make(block, fx, fy, (solid & 3) | 12));
    assert.equal(model.cell.withSolidBits(word, 5), model.cell.make(block, fx, fy, 5));
  }
  assert.ok(expected.cell_words.some((w) => w[4] === 2 ** 32 - 1), 'the biggest cell is among them');
  assert.equal(model.tileWord.make(0), 0);
  assert.equal(model.tileWord.make(5, 2, 1, 0, 1), 5 | (2 << 13) | (1 << 11) | (1 << 15), 'a word that fits the Mega Drive format IS the Mega Drive word');
  assert.equal(model.cell.make(7, 1, 0, 3), 7 | (1 << 10) | (3 << 12));
});

check('bytes <-> words: 16, 32 and 64 bit big endian words round-trip (up to the largest values), and base64 too', () => {
  let seed = 99;
  const rnd = () => { seed = (seed * 1103515245 + 12345) & 0x7FFFFFFF; return seed; };
  const u32 = Uint32Array.from({ length: 5000 }, (_, i) => (i < 4 ? [0, 1, 0xFFFF, 0xFFFFFFFF][i] : ((rnd() << 1) ^ rnd()) >>> 0));
  assert.ok(equal(model.u32FromBytes(model.bytesFromU32(u32)), u32));
  assert.ok(equal(model.u32FromBytes(model.bytesFromB64(model.b64FromBytes(model.bytesFromU32(u32)))), u32));
  assert.deepEqual(Array.from(model.bytesFromU32(Uint32Array.of(0x01020304))), [1, 2, 3, 4], 'big endian');
  const u64 = Float64Array.from(expected.tile_words.map((w) => w[5]));
  assert.ok(equal(model.u64FromBytes(model.bytesFromU64(u64)), u64), 'every tile word survives');
  assert.deepEqual(Array.from(model.bytesFromU64(Float64Array.of(2 ** 53 - 1))), [0, 0x1F, 255, 255, 255, 255, 255, 255]);
  assert.equal(model.u64FromBytes(Uint8Array.of(0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF))[0], 2 ** 53 - 1, 'a word above 2^53 is cut off (the server never sends one)');
  const u16 = Uint16Array.from({ length: 1000 }, (_, i) => (i === 0 ? 0xFFFF : rnd() & 0xFFFF));
  assert.ok(equal(model.u16FromBytes(model.bytesFromU16(u16)), u16));
});

check('the numbers the page uses (what an ordinary file holds, where the editor stops, the layer settings) are the numbers of the game', () => {
  assert.deepEqual(
    [model.CLASSIC.tiles, model.CLASSIC.blocks, model.CLASSIC.chunks, model.CLASSIC.layoutRows, model.CLASSIC.paletteLines, model.CLASSIC.shapes],
    [zone.limits.tiles, zone.limits.blocks, zone.limits.chunks, zone.limits.layout_rows, zone.limits.palette_lines, zone.limits.shapes]);
  assert.deepEqual(
    [model.MAX.items, model.MAX.paletteLines, model.MAX.layerAxis, model.MAX.fgAxis, model.MAX.ringX, model.MAX.ringY],
    [zone.max.items, zone.max.palette_lines, zone.max.layer_axis, zone.max.fg_axis, zone.max.ring_x, zone.max.ring_y]);
  assert.deepEqual(model.LAYER_DEFAULTS, expected.layer_defaults, 'the default settings of FGF, BGB and the foreground');
  assert.deepEqual(Object.keys(model.LAYER_DEFAULTS), Object.keys(expected.layer_defaults), '(the layers in the same order ...)');
  for (const name of Object.keys(expected.layer_defaults)) {
    assert.deepEqual(Object.keys(model.LAYER_DEFAULTS[name]), Object.keys(expected.layer_defaults[name]), '(... and the settings of ' + name + ' in the same order, so the saved file looks the same)');
  }
  assert.deepEqual(model.SETTING_LAYERS, Object.keys(expected.layer_defaults));
  assert.deepEqual(model.BANDS, { max: expected.band_limits.max, maxHeight: expected.band_limits.max_height, keys: expected.band_limits.keys }, 'the limits of scroll bands');
  assert.equal(model.SETTING_NUMBER_LIMIT, expected.setting_number_limit);
  assert.deepEqual(model.LAYERS, expected.layer_names, 'the four layers of a layout');
  assert.deepEqual(model.GENESIS_LEVELS, expected.genesis_levels, 'the 8 levels of a Mega Drive colour channel');
  assert.ok(model.isGenesisColour(0, 36, 255) && !model.isGenesisColour(1, 36, 255));
});

// ---- a wide level ---------------------------------------------------------------------------------------------------------------------
check('a wide level (tile numbers above 2047, blocks above 1023, chunks above 2000, palette lines up to 303, a 76 row foreground, FGF and BGB, 700 more shapes) is read, drawn and checked exactly like the ordinary one', () => {
  assert.ok(wideZone, 'the Python side gave a wide zone');
  const wz = new model.Workspace(JSON.parse(JSON.stringify(wideZone)));
  const lv = wz.levels[0], w = expected.wide_level;
  for (const res of [lv.tiles, lv.blocks, lv.chunks, lv.layout, lv.palette, lv.colind]) assert.ok(res.wide && res.source === 'custom', res.kind + ' comes from a wide file');
  assert.ok(wz.collision.wide);
  assert.equal(model.count.tiles(lv.tiles), w.tiles);
  assert.equal(model.count.blocks(lv.blocks), w.blocks);
  assert.equal(model.count.chunks(lv.chunks), w.chunks);
  assert.equal(model.count.paletteLines(lv.palette), w.palette_lines);
  assert.equal(model.count.shapes(wz.collision), w.shapes);
  assert.deepEqual([lv.layout.fgW, lv.layout.fgH, lv.layout.bgW, lv.layout.bgH, lv.layout.fgfW, lv.layout.fgfH, lv.layout.bgbW, lv.layout.bgbH], w.layout);
  assert.equal(sha1(model.bytesFromU32(lv.layout.fgf)), w.fgf_sha1, 'FGF');
  assert.equal(sha1(model.bytesFromU32(lv.layout.bgb)), w.bgb_sha1, 'BGB');
  assert.equal(sha1(model.bytesFromU64(lv.blocks.w)), w.blocks_sha1, 'the 53 bit tile words arrive whole');
  assert.equal(sha1(model.bytesFromU32(lv.chunks.w)), w.chunks_sha1);
  assert.deepEqual(wz.changed(), [], 'nothing is changed after loading');
  assert.deepEqual(wz.payload().resources, {});
  assert.deepEqual(model.findProblems(lv, wz.collision), [], 'the page finds nothing wrong');
  for (const res of [lv.tiles, lv.blocks, lv.chunks, lv.layout, lv.palette, lv.colind, wz.collision]) assert.ok(model.wideReasons[res.kind](res).length, res.kind + ' needs a .wide file');
  const r = new Renderer({ tiles: lv.tiles, blocks: lv.blocks, chunks: lv.chunks, palette: lv.palette });
  const ordinary = expected.art_sets[0].digests;
  assert.equal(w.chunk_map.length, ordinary.length);
  for (let c = 0; c < ordinary.length; c++) assert.equal(sha1(r.chunkImage(w.chunk_map[c])), ordinary[c], `chunk ${c} (number ${w.chunk_map[c]} in the wide level) looks like the ordinary one`);
  // a tile whose palette line the palette does not have is drawn in magenta, like the game does
  const wh = wz.levels[0].tiles;
  const lone = model.count.tiles(wh) - 1;
  wh.px.fill(1, lone * 64, lone * 64 + 64);
  assert.deepEqual(Array.from(r.tileImage(model.tileWord.make(lone, 99999)).slice(0, 4)), [255, 0, 255, 255], 'missing palette line');
  assert.deepEqual(Array.from(r.tileImage(model.tileWord.make(lone, 301)).slice(0, 3)), Array.from(lv.palette.rgb.slice((301 * 16 + 1) * 3, (301 * 16 + 1) * 3 + 3)), 'palette line 301');
  // the problem finder: a block that uses a palette line the palette does not have, a layer that uses a chunk that does not exist
  lv.blocks.w[3] = model.tileWord.make(5, model.count.paletteLines(lv.palette) + 2);
  assert.match(model.findProblems(lv, wz.collision)[0], /block 0 uses palette line \d+ but the palette has only 304 lines/);
  lv.blocks.w[3] = 0;
  lv.layout.bgb[0] = model.count.chunks(lv.chunks);
  assert.match(model.findProblems(lv, wz.collision)[0], /the BGB layer uses chunk \d+ but there are only \d+ chunks/);
});

// ---- rings --------------------------------------------------------------------------------------------------------------------------------
check('rings: add, move, delete; kept inside 0-32767; every action one undo step; any number of them; sent as 16 bit pairs', () => {
  const ws = fresh();
  const lv = ws.levels[0], rings = lv.rings, h = new History();
  const n = model.count.rings(rings);
  assert.equal(n, expected.levels[0].rings.count);
  const before = rings.xy.slice();
  assert.equal(h.run('add', (tx) => ops.addRing(tx, rings, 100.4, 200.6)), n, 'the new ring is the last one');
  assert.deepEqual(Array.from(rings.xy.slice(n * 2)), [100, 201], 'rounded to whole pixels');
  h.run('far away', (tx) => ops.addRing(tx, rings, -50, 99999));
  assert.deepEqual(Array.from(rings.xy.slice(n * 2 + 2)), [0, 32767], 'kept inside what the file format holds');
  assert.equal(h.run('three', (tx) => ops.addRings(tx, rings, [[1, 2], [3, 4], [5, 6]])), n + 2);
  assert.equal(model.count.rings(rings), n + 5);
  h.run('move', (tx) => ops.moveRings(tx, rings, [0, 1], 5, -7));
  assert.deepEqual(Array.from(rings.xy.slice(0, 4)), [before[0] + 5, Math.max(0, before[1] - 7), before[2] + 5, Math.max(0, before[3] - 7)]);
  h.run('move far', (tx) => ops.moveRings(tx, rings, [2], -100000, 100000));
  assert.deepEqual(Array.from(rings.xy.slice(4, 6)), [0, 32767]);
  h.run('move far the other way', (tx) => ops.moveRings(tx, rings, [2], 100000, -100000));
  assert.deepEqual(Array.from(rings.xy.slice(4, 6)), [32767, 0], 'x and y are each kept between 0 and 32767, from both sides (a 16 bit number would wrap round)');
  h.run('negative y alone', (tx) => ops.setRing(tx, rings, 2, 9, -3));
  assert.deepEqual(Array.from(rings.xy.slice(4, 6)), [9, 0]);
  assert.equal(h.run('delete', (tx) => ops.removeRings(tx, rings, [3, n + 1, 3, 99999999])), 2, 'a number that is not a ring is ignored');
  assert.equal(model.count.rings(rings), n + 3);
  assert.deepEqual(Array.from(rings.xy.slice(6, 8)), Array.from(before.slice(8, 10)), 'the others keep their order');
  const steps = h.past.length;
  assert.equal(h.run('nothing', (tx) => ops.removeRings(tx, rings, [])), 0);
  h.run('nothing 2', (tx) => ops.setRing(tx, rings, 0, rings.xy[0], rings.xy[1]));
  assert.equal(h.past.length, steps, 'an action that changes nothing is no undo step');
  const p = ws.payload();
  assert.deepEqual(Object.keys(p.resources), ['rings']);
  assert.ok(equal(model.u16FromBytes(model.bytesFromB64(p.resources.rings[rings.path].data)), rings.xy));
  while (h.canUndo) h.undo();
  assert.ok(equal(rings.xy, before));
  assert.deepEqual(ws.changed(), []);
  // no limit: a quarter of a million rings
  const many = Array.from({ length: 250000 }, (_, i) => [i % 32768, (i * 7) % 32768]);
  h.run('many', (tx) => ops.addRings(tx, rings, many));
  assert.equal(model.count.rings(rings), n + 250000);
  assert.equal(rings.xy[(n + 249999) * 2], 249999 % 32768);
  assert.throws(() => h.run('too many', (tx) => ops.addRings(tx, { xy: new Uint16Array(model.MAX.items * 2 - 2) }, [[1, 1], [2, 2]])), /1048576 rings/);
});

// ---- the four layers ------------------------------------------------------------------------------------------------------------------
check('layers: FGF and BGB can be added, drawn on, resized and taken away; the foreground and the background cannot', () => {
  const ws = fresh();
  const lv = ws.levels[0], lay = lv.layout, h = new History();
  assert.equal(model.layerOf(lay, 'fgf'), null);
  assert.deepEqual(ops.layerSize(lay, 'bgb'), [0, 0]);
  ops.setLayoutCell({ set: () => assert.fail('drawing on a layer that is not there changes nothing') }, lay, 'fgf', 0, 0, 5);
  h.run('add', (tx) => ops.addLayer(tx, lay, 'fgf', 12, 7, 3));
  assert.deepEqual([lay.fgfW, lay.fgfH, lay.fgf.length], [12, 7, 84]);
  assert.ok(lay.fgf.every((n) => n === 3), 'new cells get the chunk that was asked for');
  assert.throws(() => h.run('again', (tx) => ops.addLayer(tx, lay, 'fgf', 5, 5)), /already has/);
  assert.throws(() => h.run('fg', (tx) => ops.addLayer(tx, lay, 'fg', 5, 5)), /FGF and the BGB/);
  assert.throws(() => h.run('remove', (tx) => ops.removeLayer(tx, lay, 'bg')), /cannot be removed/);
  assert.throws(() => h.run('remove', (tx) => ops.removeLayer(tx, lay, 'fg')), /cannot be removed/);
  assert.throws(() => h.run('big', (tx) => ops.addLayer(tx, lay, 'bgb', 1025, 4)), /1024/);
  h.run('paint', (tx) => { ops.setLayoutCell(tx, lay, 'fgf', 11, 6, 9); ops.setLayoutCell(tx, lay, 'fgf', 12, 6, 9); ops.setLayoutCell(tx, lay, 'fgf', 0, -1, 9); });
  assert.equal(lay.fgf[6 * 12 + 11], 9);
  assert.equal(lay.fgf.filter((n) => n === 9).length, 1, 'outside the layer is ignored');
  h.run('resize', (tx) => ops.resizeLayer(tx, lay, 'fgf', 14, 6, 2, 0));
  assert.deepEqual([lay.fgfW, lay.fgfH, lay.fgf.length], [14, 6, 84]);
  assert.equal(lay.fgf[0], 0, 'new cells are chunk 0');
  assert.equal(lay.fgf[2], 3, 'the old picture moved two cells to the right');
  assert.throws(() => h.run('resize', (tx) => ops.resizeLayer(tx, lay, 'bgb', 3, 3)), /no BGB layer/);
  assert.deepEqual(model.wideReasons.layout(lay), ['the level has an FGF or BGB layer (an ordinary Layout.bin has only the foreground and the background)']);
  const p = ws.payload().resources.layout[lay.path].layers;
  assert.deepEqual(Object.keys(p), ['fg', 'bg', 'fgf', 'bgb']);
  assert.equal(p.bgb, null);
  assert.deepEqual([p.fgf.w, p.fgf.h], [14, 6]);
  assert.ok(equal(model.u32FromBytes(model.bytesFromB64(p.fgf.data)), lay.fgf));
  assert.deepEqual([p.fg.w, p.fg.h], [lay.fgW, lay.fgH]);
  h.run('remove', (tx) => ops.removeLayer(tx, lay, 'fgf'));
  assert.deepEqual([lay.fgf, lay.fgfW, lay.fgfH], [null, 0, 0]);
  h.undo();
  assert.equal(lay.fgf.length, 84, 'taking a layer away can be undone');
  while (h.canUndo) h.undo();
  assert.deepEqual(ws.changed(), []);
  assert.deepEqual(model.wideReasons.layout(lay), []);
});

// ---- palette, collision shapes, layer settings ---------------------------------------------------------------------------------------------------
check('palette: any RGB colour, any number of lines; the Mega Drive helpers; tiles of a far palette line are drawn from it', () => {
  const ws = fresh();
  const lv = ws.levels[0], pal = lv.palette, h = new History();
  assert.equal(model.count.colours(pal), 64);
  h.run('colour', (tx) => ops.setColour(tx, pal, 17, [201, 17, 99]));
  assert.deepEqual(Array.from(pal.rgb.slice(17 * 3, 17 * 3 + 3)), [201, 17, 99]);
  assert.deepEqual(model.wideReasons.palette(pal), ['colours the Mega Drive cannot show (it has 8 levels per colour channel)']);
  h.run('snap', (tx) => ops.setColour(tx, pal, 17, model.snapToGenesis(201, 17, 99)));
  assert.deepEqual(Array.from(pal.rgb.slice(17 * 3, 17 * 3 + 3)), [219, 0, 109], 'snapped to the nearest colour the console has');
  assert.deepEqual(model.wideReasons.palette(pal), []);
  assert.equal(h.run('lines', (tx) => ops.addPaletteLines(tx, pal, 6, 2)), 4, 'the first new line is line 4');
  assert.equal(model.count.paletteLines(pal), 10);
  assert.ok(equal(pal.rgb.slice(4 * 48, 5 * 48), pal.rgb.slice(2 * 48, 3 * 48)), 'copies of line 2');
  assert.match(model.wideReasons.palette(pal)[0], /^10 palette lines \(the Mega Drive has 4\)$/);
  h.run('black', (tx) => ops.addPaletteLines(tx, pal, 1));
  assert.ok(pal.rgb.slice(10 * 48, 11 * 48).every((v) => v === 0), 'black lines when no line is copied');
  const r = new Renderer({ tiles: lv.tiles, blocks: lv.blocks, chunks: lv.chunks, palette: pal });
  r.refreshPalette();
  lv.tiles.px.fill(0, 5 * 64, 6 * 64); lv.tiles.px[5 * 64] = 3;
  h.run('colour 7', (tx) => ops.setColour(tx, pal, 7 * 16 + 3, [12, 34, 56]));
  r.refreshPalette();
  assert.deepEqual(Array.from(r.tileImage(model.tileWord.make(5, 7)).slice(0, 4)), [12, 34, 56, 255], 'line 7 of the palette');
  assert.deepEqual(Array.from(r.tileImage(model.tileWord.make(5, 11)).slice(0, 4)), [255, 0, 255, 255], 'line 11 does not exist: magenta, like in the game');
  assert.throws(() => h.run('x', (tx) => ops.removeLastPaletteLines(tx, pal, 11)), EditError);
  h.run('trim', (tx) => ops.removeLastPaletteLines(tx, pal, 7));
  assert.equal(model.count.paletteLines(pal), 4);
  assert.equal(model.nearestGenesis(201, 17, 99), model.genesisWord(6, 0, 3));
  assert.deepEqual(model.snapToGenesis(0, 0, 0), [0, 0, 0]);
  assert.equal(model.hexColour(255, 0, 16), '#ff0010');
  const p = ws.payload();
  assert.ok(equal(model.bytesFromB64(p.resources.palette[pal.path].data), pal.rgb), 'sent as plain RGB bytes');
});

check('collision shapes: new shapes are added at the end (three files grow together), copies are exact, and a block can use shape 300', () => {
  const ws = fresh();
  const lv = ws.levels[0], c = ws.collision, h = new History();
  assert.equal(model.count.shapes(c), 256);
  const n = h.run('copy', (tx) => ops.addShape(tx, c, 10));
  assert.equal(n, 256);
  assert.equal(model.count.shapes(c), 257);
  assert.ok(equal(c.heights.slice(256 * 16), c.heights.slice(10 * 16, 11 * 16)) && equal(c.widths.slice(256 * 16), c.widths.slice(10 * 16, 11 * 16)) && c.angles[256] === c.angles[10]);
  assert.equal(h.run('blank', (tx) => ops.addShape(tx, c)), 257);
  assert.ok(c.heights.slice(257 * 16).every((v) => v === 0) && c.angles[257] === 0);
  assert.equal(c.heights.length, 258 * 16); assert.equal(c.widths.length, 258 * 16); assert.equal(c.angles.length, 258);
  h.run('give', (tx) => ops.setBlockShape(tx, lv.colind, 5, 0, 257));
  assert.equal(lv.colind.b[10], 257, 'a collision index entry above 255');
  assert.deepEqual(model.findProblems(lv, c), []);
  assert.match(model.wideReasons.colind(lv.colind)[0], /above 255/);
  assert.match(model.wideReasons.collision(c)[0], /^258 collision shapes/);
  const p = ws.payload();
  assert.equal(model.bytesFromB64(p.resources.collision.heights).length, 258 * 16, 'the three collision files go together, with every shape');
  assert.equal(model.bytesFromB64(p.resources.collision.widths).length, 258 * 16);
  assert.equal(model.bytesFromB64(p.resources.collision.angles).length, 258);
  assert.ok(equal(model.u32FromBytes(model.bytesFromB64(p.resources.colind[lv.colind.path].data)), lv.colind.b), 'the collision index goes as 32 bit numbers');
  h.run('trim', (tx) => ops.removeLastShapes(tx, c, 2));
  assert.match(model.findProblems(lv, c)[0], /points at shape 257 but there are only 256 collision shapes/, 'a shape cannot be taken away while a block uses it');
  assert.equal(ws.payload().resources.collision, undefined, 'back at the 256 shapes the files started with: nothing to send for them');
  assert.throws(() => h.run('x', (tx) => ops.setLayerSetting(tx, { fgf: { enabled: false } }, 'fgf', 'sparkle', 1)), EditError);
});

check('layer settings (FGF / BGB): the defaults and levels.py / layers.json values arrive; each change is an undo step; only a changed level is sent', () => {
  const ws = fresh();
  const lv = ws.levels[0], s = lv.settings, h = new History();
  assert.ok(s && lv.gameKey === 'avz1', 'Act 1 is a level the game plays');
  assert.deepEqual(s.fgf, expected.layer_settings.fgf);
  assert.deepEqual(s.bgb, expected.layer_settings.bgb);
  assert.deepEqual(s.fg, expected.layer_settings.fg, 'the foreground has settings too (what it does with objects behind its high tiles)');
  assert.deepEqual(Object.keys(s.fg), ['silhouette', 'silhouette_opacity']);
  assert.equal(ws.levels.filter((l) => l.settings).length, ws.levels.filter((l) => l.gameKey).length, 'only levels the game plays have settings');
  assert.deepEqual(Object.keys(ws.payload()), ['zone', 'resources'], 'nothing is sent when nothing changed');
  h.run('on', (tx) => ops.setLayerSetting(tx, s, 'fgf', 'enabled', true));
  h.run('speed', (tx) => ops.setLayerSetting(tx, s, 'fgf', 'scroll_x', 1.5));
  h.run('speed same', (tx) => ops.setLayerSetting(tx, s, 'fgf', 'scroll_x', 1.5));
  assert.equal(h.past.length, 2, 'the same value again is no step');
  assert.deepEqual(Object.keys(s.fgf), Object.keys(model.LAYER_DEFAULTS.fgf), 'the keys stay in the same order');
  assert.equal(s.bgb.scroll_x, 0.5, 'the other layer is not touched');
  const p = ws.payload();
  assert.deepEqual(Object.keys(p.layer_settings), ['avz1']);
  assert.deepEqual(Object.keys(p.layer_settings.avz1), ['fgf', 'bgb', 'fg'], 'all three layers go together');
  assert.deepEqual(p.layer_settings.avz1.fgf.enabled, true);
  assert.deepEqual(p.layer_settings.avz1.fgf.scroll_x, 1.5);
  assert.deepEqual(p.resources, {}, 'and no level file');
  assert.deepEqual(ws.changed().map((r) => r.kind), ['settings']);
  h.undo(); h.undo();
  assert.deepEqual(ws.changed(), [], 'set back to what it was = unchanged');
  h.run('on', (tx) => ops.setLayerSetting(tx, s, 'bgb', 'repeat_x', true));
  ws.markSaved();
  assert.deepEqual(ws.changed(), []);
  assert.equal(s.source, 'custom');
});

check('the white figure settings (silhouette, silhouette_opacity) of FGF and the foreground: changed, undone, sent; BGB has none', () => {
  const ws = fresh();
  const s = ws.levels[0].settings, h = new History();
  assert.equal(s.fgf.silhouette, true); assert.equal(s.fgf.silhouette_opacity, 255); assert.equal(s.fg.silhouette, true);
  assert.equal('silhouette' in s.bgb, false, 'BGB is behind everything: nothing can be behind it');
  h.run('fg off', (tx) => ops.setLayerSetting(tx, s, 'fg', 'silhouette', false));
  h.run('fgf opacity', (tx) => ops.setLayerSetting(tx, s, 'fgf', 'silhouette_opacity', 100));
  h.run('fgf opacity same', (tx) => ops.setLayerSetting(tx, s, 'fgf', 'silhouette_opacity', 100));
  assert.equal(h.past.length, 2);
  const p = ws.payload();
  assert.equal(p.layer_settings.avz1.fg.silhouette, false);
  assert.equal(p.layer_settings.avz1.fgf.silhouette_opacity, 100);
  assert.equal(p.layer_settings.avz1.fgf.silhouette, true);
  assert.throws(() => h.run('bgb', (tx) => ops.setLayerSetting(tx, s, 'bgb', 'silhouette', true)), EditError);
  assert.throws(() => h.run('fg', (tx) => ops.setLayerSetting(tx, s, 'fg', 'scroll_x', 1)), EditError, 'the foreground has no scroll setting');
  h.undo(); h.undo();
  assert.deepEqual(ws.changed(), []);
  assert.deepEqual(s.fg, model.LAYER_DEFAULTS.fg);
  s.fg.silhouette = 'x';
  assert.equal(model.LAYER_DEFAULTS.fg.silhouette, true, 'the defaults of the page are separate from the level\'s settings');
});

check('scroll bands: the page judges every list like the game; add / change / move / remove are undo steps and reach the payload; nothing is shared', () => {
  for (const c of expected.band_cases) {
    const got = model.cleanBands(c.raw);
    assert.equal(!got.problem, c.ok, 'the verdict on ' + JSON.stringify(c.raw).slice(0, 90) + ' (' + (got.problem || 'fine') + ')');
    if (c.ok) assert.deepEqual(got.bands, c.clean, 'the cleaned copy of ' + JSON.stringify(c.raw).slice(0, 90));
    else assert.match(got.problem, /./, 'a refusal says why');
  }
  const ws = fresh();
  const s = ws.levels[0].settings, h = new History();
  assert.deepEqual(s.fgf.bands, []);
  assert.equal(h.run('add', (tx) => ops.addBand(tx, s, 'fgf')), 0);
  assert.deepEqual(s.fgf.bands, [{ height: 32 }]);
  h.run('add 2', (tx) => ops.addBand(tx, s, 'fgf', null, { height: 64, scroll_x: 0.5 }));
  assert.equal(h.run('add first', (tx) => ops.addBand(tx, s, 'fgf', 0, { height: 8, scroll_x: 0, auto_x: 0 })), 0);
  assert.deepEqual(s.fgf.bands, [{ height: 8, scroll_x: 0, auto_x: 0 }, { height: 32 }, { height: 64, scroll_x: 0.5 }]);
  h.run('height', (tx) => ops.setBand(tx, s, 'fgf', 1, 'height', 100));
  h.run('speed', (tx) => ops.setBand(tx, s, 'fgf', 1, 'scroll_x', -1.5));
  h.run('drift', (tx) => ops.setBand(tx, s, 'fgf', 1, 'auto_x', 0.25));
  h.run('speed away', (tx) => ops.setBand(tx, s, 'fgf', 2, 'scroll_x', null));
  assert.deepEqual(s.fgf.bands, [{ height: 8, scroll_x: 0, auto_x: 0 }, { height: 100, scroll_x: -1.5, auto_x: 0.25 }, { height: 64 }]);
  const steps = h.past.length;
  h.run('same', (tx) => ops.setBand(tx, s, 'fgf', 1, 'height', 100));
  h.run('same away', (tx) => ops.setBand(tx, s, 'fgf', 2, 'auto_x', null));
  assert.equal(h.past.length, steps, 'the same value again, or taking away what is not there, is no step');
  h.run('move', (tx) => ops.moveBand(tx, s, 'fgf', 0, 2));
  assert.deepEqual(s.fgf.bands.map((b) => b.height), [100, 64, 8]);
  h.run('move nowhere', (tx) => ops.moveBand(tx, s, 'fgf', 1, 1));
  h.run('move out of the list', (tx) => ops.moveBand(tx, s, 'fgf', 1, 7));
  assert.deepEqual(s.fgf.bands.map((b) => b.height), [100, 64, 8], 'a move that goes nowhere changes nothing');
  h.run('remove', (tx) => ops.removeBand(tx, s, 'fgf', 1));
  assert.deepEqual(s.fgf.bands.map((b) => b.height), [100, 8]);
  // what is refused leaves no step and no change
  const before = JSON.stringify(s.fgf.bands), count = h.past.length;
  const refused = [
    (tx) => ops.setBand(tx, s, 'fgf', 0, 'height', 0), (tx) => ops.setBand(tx, s, 'fgf', 0, 'height', 1.5), (tx) => ops.setBand(tx, s, 'fgf', 0, 'height', 131073),
    (tx) => ops.setBand(tx, s, 'fgf', 0, 'height', null), (tx) => ops.setBand(tx, s, 'fgf', 0, 'scroll_x', 65), (tx) => ops.setBand(tx, s, 'fgf', 0, 'auto_x', NaN),
    (tx) => ops.setBand(tx, s, 'fgf', 0, 'scroll_x', '1'), (tx) => ops.setBand(tx, s, 'fgf', 0, 'speed', 1), (tx) => ops.setBand(tx, s, 'fgf', 5, 'height', 3),
    (tx) => ops.removeBand(tx, s, 'fgf', 9), (tx) => ops.removeBand(tx, s, 'fgf', -1), (tx) => ops.addBand(tx, s, 'fgf', null, { height: 0 }),
    (tx) => ops.addBand(tx, s, 'fgf', null, { height: 5, wobble: 1 }), (tx) => ops.setBands(tx, s, 'fgf', 'oops'), (tx) => ops.setBands(tx, s, 'fgf', [{ height: 5 }, null]),
    (tx) => ops.addBand(tx, s, 'fg'), (tx) => ops.setBands(tx, s, 'fg', []), (tx) => ops.setBand(tx, s, 'fg', 0, 'height', 5),
  ];
  for (const [i, fn] of refused.entries()) assert.throws(() => h.run('refused ' + i, fn), EditError, 'refused case ' + i);
  assert.equal(JSON.stringify(s.fgf.bands), before);
  assert.equal(h.past.length, count, 'nothing refused is an undo step');
  // 256 bands are the most
  h.run('many', (tx) => ops.setBands(tx, s, 'bgb', Array.from({ length: model.BANDS.max }, () => ({ height: 1 }))));
  assert.equal(s.bgb.bands.length, 256);
  assert.throws(() => h.run('one more', (tx) => ops.addBand(tx, s, 'bgb')), EditError);
  assert.equal(s.bgb.bands.length, 256);
  // the payload carries them, as copies
  const p = ws.payload();
  assert.deepEqual(p.layer_settings.avz1.fgf.bands, s.fgf.bands);
  assert.equal(p.layer_settings.avz1.bgb.bands.length, 256);
  p.layer_settings.avz1.fgf.bands[0].height = 4242;
  assert.equal(s.fgf.bands[0].height, 100, 'the payload is a copy');
  // the defaults are never touched, undo puts everything back
  assert.deepEqual(model.LAYER_DEFAULTS.fgf.bands, []);
  assert.deepEqual(model.LAYER_DEFAULTS.bgb.bands, []);
  const fresh1 = model.freshSettings('fgf');
  fresh1.bands.push({ height: 3 });
  assert.deepEqual(model.freshSettings('fgf').bands, [], 'freshSettings gives a new copy every time');
  assert.deepEqual(ws.levels[1] && ws.levels[1].settings ? ws.levels[1].settings.fgf.bands : [], [], 'another level has its own list');
  while (h.past.length) h.undo();
  assert.deepEqual(s.fgf.bands, []);
  assert.deepEqual(s.bgb.bands, []);
  assert.deepEqual(ws.changed(), [], 'every band edit undone = unchanged');
  while (h.future.length) h.redo();
  assert.equal(s.bgb.bands.length, 256);
  assert.deepEqual(s.fgf.bands.map((b) => b.height), [100, 8]);
  assert.deepEqual(ws.changed().map((r) => r.kind), ['settings']);
  ws.markSaved();
  assert.deepEqual(ws.changed(), []);
});

check('scroll bands: a list or a band that is handed to the operations is copied (changing it later changes nothing)', () => {
  const ws = fresh();
  const s = ws.levels[0].settings, h = new History();
  const mine = [{ height: 12, scroll_x: 2 }];
  h.run('setBands', (tx) => ops.setBands(tx, s, 'fgf', mine));
  mine.push({ height: 3 });
  mine[0].height = 99;
  assert.deepEqual(s.fgf.bands, [{ height: 12, scroll_x: 2 }], 'setBands copied the list and its bands');
  const raw = [{ height: 5 }];
  h.run('setLayerSetting', (tx) => ops.setLayerSetting(tx, s, 'bgb', 'bands', raw));
  raw.push({ height: 6 });
  raw[0].height = 77;
  assert.deepEqual(s.bgb.bands, [{ height: 5 }], 'setLayerSetting copied the list and its bands');
  const band = { height: 40 };
  h.run('addBand', (tx) => ops.addBand(tx, s, 'fgf', null, band));
  band.height = 41;
  assert.deepEqual(s.fgf.bands, [{ height: 12, scroll_x: 2 }, { height: 40 }], 'addBand copied the band');
  while (h.past.length) h.undo();
  assert.deepEqual([s.fgf.bands, s.bgb.bands], [[], []]);
});

check('(builds an edited level through the same functions the page uses; the Python side saves it and loads it in the game)', () => {
  if (!outFile) return;
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const tile = h.run('tile', (tx) => ops.addTile(tx, lv.tiles, Uint8Array.from({ length: 64 }, (_, i) => (i % 8 === i >> 3 ? 5 : 0))));
  const block = h.run('block', (tx) => ops.addBlock(tx, ws, lv.blocks, [model.tileWord.make(tile, 1), model.tileWord.make(tile, 1, 1), model.tileWord.make(tile, 2, 0, 1), model.tileWord.make(tile, 3, 1, 1, 1)]));
  h.run('shape', (tx) => { ops.setBlockShape(tx, lv.colind, block, 0, 2); ops.setBlockShape(tx, lv.colind, block, 1, 5); });
  const chunk = h.run('chunk', (tx) => {
    const n = ops.addChunk(tx, lv.chunks);
    for (let i = 0; i < 64; i++) ops.setCell(tx, lv.chunks, n, i, model.cell.make(block, i & 1, (i >> 1) & 1, i % 16));
    return n;
  });
  h.run('layout', (tx) => { ops.setLayoutCell(tx, lv.layout, 'fg', 0, 0, chunk); ops.setLayoutCell(tx, lv.layout, 'bg', 1, 1, chunk); });
  h.run('layout size', (tx) => ops.resizeLayer(tx, lv.layout, 'bg', lv.layout.bgW + 1, lv.layout.bgH, 0, 0));
  h.run('pixel', (tx) => ops.setPixel(tx, lv.tiles, 100, 2, 2, 11));
  h.run('palette', (tx) => ops.setColour(tx, lv.palette, 20, model.genesisRgb(model.genesisWord(7, 3, 1))));
  h.run('collision', (tx) => ops.setShape(tx, ws.collision, 247, Int8Array.from({ length: 16 }, (_, i) => i + 1), Int8Array.from({ length: 16 }, (_, i) => (i < 15 ? 0 : 16)), 0xE0));
  assert.deepEqual(model.findProblems(lv, ws.collision), []);
  const r = new Renderer({ tiles: lv.tiles, blocks: lv.blocks, chunks: lv.chunks, palette: lv.palette });
  fs.writeFileSync(outFile, JSON.stringify({ payload: ws.payload(), tile, block, chunk, level: 0, digest: sha1(r.chunkImage(chunk)), edited_digests: [3, 20, 100].map((c) => sha1(r.chunkImage(c))) }));
});

check('(builds a WIDE edited level through the same functions the page uses: more than 2047 tiles, 1024 blocks, 2000 chunks, palette lines, FGF and BGB, rings, settings ...)', () => {
  if (!wideOutFile) return;
  const ws = fresh();
  const lv = ws.levels[0], c = ws.collision;
  const h = new History();
  const out = { level: 0 };
  // tiles: more than 2047 (the first new one is a diagonal line, the others have a pattern of their own)
  const diagonal = Uint8Array.from({ length: 64 }, (_, i) => (i % 8 === i >> 3 ? 6 : 0));
  out.tile = h.run('tiles', (tx) => {
    const first = ops.addTile(tx, lv.tiles, diagonal);
    for (let i = 0; i < 1500; i++) ops.addTile(tx, lv.tiles, Uint8Array.from({ length: 64 }, (_, k) => ((k * 3 + i) % 16 === 0 ? 1 + (i % 15) : 0)));
    return first;
  });
  out.lastTile = model.count.tiles(lv.tiles) - 1;
  // palette: 6 more lines, one colour the Mega Drive cannot show
  out.firstNewLine = h.run('lines', (tx) => ops.addPaletteLines(tx, lv.palette, 6, 2));
  h.run('colours', (tx) => { ops.setColour(tx, lv.palette, 7 * 16 + 5, [201, 17, 99]); ops.setColour(tx, lv.palette, 9 * 16 + 3, [10, 250, 40]); });
  // blocks: more than 1024
  out.block = h.run('blocks', (tx) => {
    let last = 0;
    for (let i = 0; i < 700; i++) last = ops.addBlock(tx, ws, lv.blocks, [model.tileWord.make(out.lastTile - i, 7, 0, 0, 1), model.tileWord.make(out.tile, 9, 1, 0), model.tileWord.make(out.lastTile, 5, 0, 1), model.tileWord.make(out.tile, 8, 1, 1)]);
    return last;
  });
  // chunks: more than 2000
  out.chunk = h.run('chunks', (tx) => {
    let last = 0;
    for (let i = 0; i < 1800; i++) last = ops.addChunk(tx, lv.chunks);
    for (let i = 0; i < 64; i++) ops.setCell(tx, lv.chunks, last, i, model.cell.make(out.block - (i % 5), i & 1, (i >> 1) & 1, i % 16));
    return last;
  });
  // the layout: a 76 row foreground, FGF and BGB layers
  h.run('layout', (tx) => {
    ops.resizeLayer(tx, lv.layout, 'fg', lv.layout.fgW, lv.layout.fgH + 40, 0, 0);
    ops.setLayoutCell(tx, lv.layout, 'fg', 0, 0, out.chunk);
    ops.setLayoutCell(tx, lv.layout, 'bg', 1, 1, out.chunk);
    ops.addLayer(tx, lv.layout, 'fgf', 5, 3);
    ops.setLayoutCell(tx, lv.layout, 'fgf', 1, 2, out.chunk);
    ops.addLayer(tx, lv.layout, 'bgb', 4, 4, 1);
    ops.setLayoutCell(tx, lv.layout, 'bgb', 3, 0, out.chunk);
  });
  // collision: 100 more shapes, a block that uses the last one
  out.shape = h.run('shapes', (tx) => { let last = 0; for (let i = 0; i < 100; i++) last = ops.addShape(tx, c); return last; });
  h.run('shape', (tx) => { ops.setShape(tx, c, out.shape, Int8Array.from({ length: 16 }, (_, i) => i + 1), Int8Array.from({ length: 16 }, (_, i) => (i < 15 ? 0 : 16)), 0xE0); ops.setBlockShape(tx, lv.colind, out.block, 0, out.shape); ops.setBlockShape(tx, lv.colind, out.block, 1, 5); });
  // rings
  const ringCount = model.count.rings(lv.rings);
  h.run('rings', (tx) => { ops.addRing(tx, lv.rings, 1234, 567); ops.moveRings(tx, lv.rings, [2], 10, -3); ops.removeRings(tx, lv.rings, [4]); });
  out.rings = Array.from(lv.rings.xy);
  assert.equal(model.count.rings(lv.rings), ringCount, 'one added, one removed');
  // layer settings
  h.run('settings', (tx) => { ops.setLayerSetting(tx, lv.settings, 'fgf', 'enabled', true); ops.setLayerSetting(tx, lv.settings, 'fgf', 'scroll_x', 1.5); ops.setLayerSetting(tx, lv.settings, 'fgf', 'opacity', 128); ops.setLayerSetting(tx, lv.settings, 'bgb', 'enabled', true); ops.setLayerSetting(tx, lv.settings, 'bgb', 'repeat_x', true); });
  out.settings = { fgf: { ...lv.settings.fgf }, bgb: { ...lv.settings.bgb } };
  assert.deepEqual(model.findProblems(lv, c), [], 'the page finds nothing wrong');
  const r = new Renderer({ tiles: lv.tiles, blocks: lv.blocks, chunks: lv.chunks, palette: lv.palette });
  out.digest = sha1(r.chunkImage(out.chunk));
  out.old_digests = [3, 20, 100].map((n) => sha1(r.chunkImage(n)));
  out.counts = { tiles: model.count.tiles(lv.tiles), blocks: model.count.blocks(lv.blocks), chunks: model.count.chunks(lv.chunks), lines: model.count.paletteLines(lv.palette), shapes: model.count.shapes(c) };
  out.layout = { fgW: lv.layout.fgW, fgH: lv.layout.fgH, fgfW: lv.layout.fgfW, fgfH: lv.layout.fgfH, bgbW: lv.layout.bgbW, bgbH: lv.layout.bgbH };
  // what the page says about each file (the server says it too: the two have to agree)
  out.reasons = {};
  for (const res of ws.changed()) {
    if (!(res.kind in model.wideReasons)) continue;
    const why = model.wideReasons[res.kind](res);
    if (why.length) out.reasons[res.kind === 'collision' ? 'collision' : res.path] = why;
  }
  out.changed = ws.changed().map((res) => res.kind).sort();
  out.payload = ws.payload();
  fs.writeFileSync(wideOutFile, JSON.stringify(out));
});

// ---- several cells of a chunk at once (the Select tool of the Chunks screen) ---------------------------------------------------------------------------------
const sample = (rnd, set, k) => { const out = new Set(); while (out.size < k) out.add(set[Math.floor(rnd() * set.length)]); return out; };

check('chunk selection: the rectangle between two cells, and how Shift (add) and Ctrl (toggle) join it to what was chosen before - against a brute-force version', () => {
  const inside = (a, b, i) => (i & 7) >= Math.min(a & 7, b & 7) && (i & 7) <= Math.max(a & 7, b & 7) && (i >> 3) >= Math.min(a >> 3, b >> 3) && (i >> 3) <= Math.max(a >> 3, b >> 3);
  for (let a = 0; a < 64; a++) {
    for (let b = 0; b < 64; b++) {
      const got = sel.rectCells(a, b);
      let n = 0;
      for (let i = 0; i < 64; i++) { assert.equal(got.has(i), inside(a, b, i), `cells ${a} - ${b}, cell ${i}`); if (inside(a, b, i)) n++; }
      assert.equal(got.size, n);
      assert.deepEqual([...sel.rectCells(b, a)].sort((x, y) => x - y), [...got].sort((x, y) => x - y), 'the corners can be given either way round');
    }
  }
  assert.deepEqual([...sel.rectCells(27, 27)], [27], 'one cell');
  assert.equal(sel.rectCells(0, 63).size, 64);
  assert.equal(sel.rectCells(7, 56).size, 64, 'the other diagonal');
  assert.deepEqual([...sel.rectCells(9, 18)].sort((x, y) => x - y), [9, 10, 17, 18]);
  const rnd = makeRnd(61);
  const every = Array.from({ length: 64 }, (_, i) => i);
  for (let round = 0; round < 300; round++) {
    const before = sample(rnd, every, Math.floor(rnd() * 40)), rect = sel.rectCells(Math.floor(rnd() * 64), Math.floor(rnd() * 64));
    const replaced = sel.combineSelection(before, rect, 'replace'), added = sel.combineSelection(before, rect, 'add'), toggled = sel.combineSelection(before, rect, 'toggle');
    for (let i = 0; i < 64; i++) {
      assert.equal(replaced.has(i), rect.has(i));
      assert.equal(added.has(i), before.has(i) || rect.has(i));
      assert.equal(toggled.has(i), before.has(i) !== rect.has(i));
    }
    assert.deepEqual([...sel.combineSelection(toggled, rect, 'toggle')].sort((x, y) => x - y), [...before].sort((x, y) => x - y), 'toggling the same rectangle twice is no change');
    assert.ok(before.size === 0 || before !== added, 'the cells chosen before are not changed in place');
  }
  assert.equal(sel.selectionMode({}), 'replace');
  assert.equal(sel.selectionMode({ shiftKey: true }), 'add');
  assert.equal(sel.selectionMode({ ctrlKey: true }), 'toggle');
  assert.equal(sel.selectionMode({ metaKey: true }), 'toggle');
  assert.equal(sel.selectionMode({ ctrlKey: true, shiftKey: true }), 'toggle');
  assert.equal(sel.allCells().size, 64);
  assert.deepEqual(sel.cellList(new Set([9, 3, 40, 0])), [0, 3, 9, 40]);
});

check('chunk selection: the solid bits of the chosen cells change, path by path, and nothing else in the chunk does', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const n = 40, word = (i) => lv.chunks.w[n * 64 + i];
  const original = Array.from({ length: 64 }, (_, i) => word(i));
  const list = [0, 9, 10, 63, 31];
  const noSolid = (w) => (w & ~0xF000) >>> 0;
  const startSteps = h.past.length;
  // a path-1 change keeps path 2 (and the other way round)
  h.run('p1', (tx) => ops.setCellsSolid(tx, lv.chunks, n, list, 2, null));
  for (let i = 0; i < 64; i++) {
    if (list.includes(i)) assert.equal(word(i), ((original[i] & ~0x3000) | (2 << 12)) >>> 0, `cell ${i}: path 1 sides, path 2 as it was`);
    else assert.equal(word(i), original[i], `cell ${i} is not chosen`);
  }
  h.run('p2', (tx) => ops.setCellsSolid(tx, lv.chunks, n, list, null, 3));
  for (const i of list) assert.deepEqual([model.cell.solid(word(i)) & 3, model.cell.solid(word(i)) >> 2], [2, 3]);
  h.run('both', (tx) => ops.setCellsSolid(tx, lv.chunks, n, list, 1, 0));
  for (const i of list) assert.deepEqual([model.cell.solid(word(i)) & 3, model.cell.solid(word(i)) >> 2], [1, 0]);
  h.run('none', (tx) => ops.setCellsSolid(tx, lv.chunks, n, list, 0, 0));
  for (const i of list) assert.equal(model.cell.solid(word(i)), 0);
  for (let i = 0; i < 64; i++) assert.equal(noSolid(word(i)), noSolid(original[i]), 'the blocks and flips never change');
  assert.equal(h.past.length, startSteps + 4, 'one undo step each');
  // nothing to change = no undo step
  h.run('same', (tx) => ops.setCellsSolid(tx, lv.chunks, n, list, 0, null));
  h.run('keep', (tx) => ops.setCellsSolid(tx, lv.chunks, n, list, null, null));
  h.run('nobody', (tx) => ops.setCellsSolid(tx, lv.chunks, n, [], 3, 3));
  assert.equal(h.past.length, startSteps + 4);
  // a block number above 10 bits (a wide level) survives
  h.run('wide', (tx) => ops.setCell(tx, lv.chunks, n, 5, model.cell.make(70000, 1, 1, 5)));
  h.run('wide solid', (tx) => ops.setCellsSolid(tx, lv.chunks, n, [5], 3, null));
  assert.deepEqual([model.cell.block(word(5)), model.cell.flipX(word(5)), model.cell.flipY(word(5)), model.cell.solid(word(5))], [70000, 1, 1, 5 | 3]);
  // refusals change nothing at all
  const before = sha1(lv.chunks.w), steps = h.past.length;
  for (const [what, call] of [
    ['path 1 = 4', (tx) => ops.setCellsSolid(tx, lv.chunks, n, [1, 2], 4, null)],
    ['path 2 = -1', (tx) => ops.setCellsSolid(tx, lv.chunks, n, [1, 2], 0, -1)],
    ['a fraction', (tx) => ops.setCellsSolid(tx, lv.chunks, n, [1, 2], 1.5, null)],
    ['text', (tx) => ops.setCellsSolid(tx, lv.chunks, n, [1, 2], '1', null)],
    ['cell 64', (tx) => ops.setCellsSolid(tx, lv.chunks, n, [1, 64], 1, 1)],
    ['cell -1', (tx) => ops.setCellsSolid(tx, lv.chunks, n, [-1], 1, 1)],
    ['cell 2.5', (tx) => ops.setCellsSolid(tx, lv.chunks, n, [2.5], 1, 1)],
    ['no such chunk', (tx) => ops.setCellsSolid(tx, lv.chunks, model.count.chunks(lv.chunks), [1], 1, 1)],
    ['chunk -1', (tx) => ops.setCellsSolid(tx, lv.chunks, -1, [1], 1, 1)],
  ]) assert.throws(() => h.run(what, call), EditError, what);
  assert.equal(sha1(lv.chunks.w), before, 'a refused change leaves the chunks as they were');
  assert.equal(h.past.length, steps);
  while (h.canUndo) h.undo();
  assert.deepEqual(ws.changed(), [], 'everything undone');
});

check('chunk selection: fill and clear the chosen cells only (one undo step), refusing cells that do not exist', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const n = 41, original = Array.from(lv.chunks.w.subarray(n * 64, n * 64 + 64));
  const word = model.cell.make(7, 1, 0, 6);
  h.run('fill', (tx) => ops.setCells(tx, lv.chunks, n, [2, 3, 60], word));
  for (let i = 0; i < 64; i++) assert.equal(lv.chunks.w[n * 64 + i], [2, 3, 60].includes(i) ? word : original[i]);
  h.run('clear', (tx) => ops.setCells(tx, lv.chunks, n, [3, 4], 0));
  assert.deepEqual([lv.chunks.w[n * 64 + 2], lv.chunks.w[n * 64 + 3], lv.chunks.w[n * 64 + 4]], [word, 0, 0]);
  assert.equal(h.past.length, 2);
  assert.throws(() => h.run('bad', (tx) => ops.setCells(tx, lv.chunks, n, [1, 64], word)), EditError);
  assert.throws(() => h.run('bad chunk', (tx) => ops.setCells(tx, lv.chunks, 100000, [1], word)), EditError);
  assert.equal(lv.chunks.w[n * 64 + 1], original[1], 'a refusal changes nothing, not even the cells before the bad one');
  h.undo(); h.undo();
  assert.deepEqual(ws.changed(), []);
});

check('chunk selection: which blocks the cells hold, and who else uses them (in every chunk file of every level that has these blocks)', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  // two levels with the same blocks but their own chunk files, to show that the count reaches into the other file
  const extra = fresh();
  extra.levels[3].blocks = extra.levels[0].blocks;
  const brute = (w, blocksRes, chunksRes, n, list) => {
    const mine = new Set(list.map((i) => model.cell.block(chunksRes.w[n * 64 + i])).filter((b) => b > 0));
    const per = new Map();
    let other = 0;
    const files = new Set(w.levels.filter((l) => l.blocks === blocksRes).map((l) => l.chunks));
    const inChunks = new Set();
    for (const file of files) {
      for (let c = 0; c < model.count.chunks(file); c++) {
        for (let i = 0; i < 64; i++) {
          if (file === chunksRes && c === n && list.includes(i)) continue;
          const b = model.cell.block(file.w[c * 64 + i]);
          if (mine.has(b)) { other++; per.set(b, (per.get(b) || 0) + 1); inChunks.add(file.path + '#' + c); }
        }
      }
    }
    return { blocks: [...mine].sort((a, b) => a - b), per, other, chunks: inChunks.size };
  };
  const rnd = makeRnd(88);
  const every = Array.from({ length: 64 }, (_, i) => i);
  for (const [w, label] of [[ws, 'the level'], [extra, 'two chunk files']]) {
    const level = w.levels[0];
    for (let round = 0; round < 12; round++) {
      const n = Math.floor(rnd() * model.count.chunks(level.chunks)), list = [...sample(rnd, every, 1 + Math.floor(rnd() * 20))].sort((a, b) => a - b);
      const want = brute(w, level.blocks, level.chunks, n, list), got = ops.blockSharing(w, level.blocks, level.chunks, n, list);
      assert.deepEqual(got.blocks, want.blocks, `${label}, round ${round}: the blocks`);
      assert.equal(got.otherCells, want.other, `${label}, round ${round}: other cells`);
      assert.equal(got.otherChunks, want.chunks, `${label}, round ${round}: other chunks`);
      assert.deepEqual([...got.perBlock].sort((a, b) => a[0] - b[0]), [...want.per].sort((a, b) => a[0] - b[0]), `${label}, round ${round}: per block`);
      assert.deepEqual(ops.blocksOfCells(level.chunks, n, list), want.blocks);
    }
  }
  assert.ok(brute(extra, extra.levels[0].blocks, extra.levels[0].chunks, 40, [0, 1, 2, 3]).other > brute(ws, lv.blocks, lv.chunks, 40, [0, 1, 2, 3]).other, 'the other chunk file really adds cells');
  // the empty block is never counted; cells of the chunk that are not chosen are other cells; the chosen ones are not
  const h = new History();
  h.run('setup', (tx) => { ops.setCells(tx, lv.chunks, 40, [0, 1, 2, 3], model.cell.make(0)); ops.setCells(tx, lv.chunks, 40, [4], model.cell.make(9)); ops.setCells(tx, lv.chunks, 40, [5], model.cell.make(9, 1, 0, 3)); });
  assert.deepEqual(ops.blocksOfCells(lv.chunks, 40, [0, 1, 2, 3]), [], 'only empty cells: no blocks');
  assert.equal(ops.blockSharing(ws, lv.blocks, lv.chunks, 40, [0, 1, 2, 3]).otherCells, 0);
  const inChunk = [4, 5].map((i) => ops.blockSharing(ws, lv.blocks, lv.chunks, 40, [i]));
  assert.deepEqual(inChunk[0].blocks, [9]);
  assert.ok(inChunk[0].perBlock.get(9) >= 1, 'cell 5 holds block 9 too');
  const bothChosen = ops.blockSharing(ws, lv.blocks, lv.chunks, 40, [4, 5]);
  assert.equal(bothChosen.perBlock.get(9) || 0, inChunk[0].perBlock.get(9) - 1, 'the other chosen cell is not "somebody else"');
});

check('chunk selection: own copies of the blocks other cells use - same tiles, same collision (in every level that has the blocks), the cells keep flips and solidity, nothing else looks or collides differently', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const n = 40;
  const shared = (() => { const use = ops.usage(ws).blocks.get(lv.blocks); let best = 1; for (let b = 1; b < use.length; b++) if (use[b] > use[best]) best = b; return best; })();
  const unique = h.run('a block of their own', (tx) => ops.addBlock(tx, ws, lv.blocks, [model.tileWord.make(1, 1), model.tileWord.make(2, 2, 1), 0, model.tileWord.make(3, 0, 0, 1, 1)]));
  h.run('setup', (tx) => {
    ops.setCell(tx, lv.chunks, n, 0, model.cell.make(unique, 1, 0, 5));
    ops.setCell(tx, lv.chunks, n, 1, model.cell.make(unique, 0, 0, 15));
    ops.setCell(tx, lv.chunks, n, 2, model.cell.make(shared, 0, 1, 9));
    ops.setCell(tx, lv.chunks, n, 3, model.cell.make(shared, 1, 1, 6));
    ops.setCell(tx, lv.chunks, n, 4, model.cell.make(shared, 0, 0, 3));          // (not chosen)
    for (const colind of ws.colindsOf(lv.blocks)) { ops.setBlockShape(tx, colind, shared, 0, 11); ops.setBlockShape(tx, colind, shared, 1, 12); }
    ops.setBlockShape(tx, ws.levels[2].colind, shared, 1, 77);                    // (the other collision file differs on path 2)
  });
  const list = [0, 1, 2, 3];
  const blocksBefore = model.count.blocks(lv.blocks), steps = h.past.length;
  const look = (w) => w.levels.map((level) => sha1(model.bytesFromU32(rendererOf(level).chunkImage(n))));
  const picturesBefore = look(ws);
  const cellsBefore = Array.from(lv.chunks.w);
  const tilesOf = (b) => Array.from(lv.blocks.w.subarray(b * 4, b * 4 + 4));
  const colindsBefore = ws.colindsOf(lv.blocks).map((c) => Array.from(c.b));
  const copies = h.run('own', (tx) => ops.ownBlocksForCells(tx, ws, lv, n, list));
  assert.equal(h.past.length, steps + 1, 'one undo step');
  assert.deepEqual([...copies], [[shared, blocksBefore]], 'only the block that other cells use is copied, and it is the first new block');
  assert.equal(model.count.blocks(lv.blocks), blocksBefore + 1);
  assert.deepEqual(tilesOf(blocksBefore), tilesOf(shared), 'the copy has the same tiles');
  ws.colindsOf(lv.blocks).forEach((colind, k) => {
    assert.deepEqual([colind.b[blocksBefore * 2], colind.b[blocksBefore * 2 + 1]], [colindsBefore[k][shared * 2], colindsBefore[k][shared * 2 + 1]], 'the copy has the original\'s shapes in collision file ' + k);
  });
  assert.notEqual(ws.levels[2].colind.b[blocksBefore * 2 + 1], ws.levels[0].colind.b[blocksBefore * 2 + 1], 'each collision file keeps its own numbers for the copy');
  assert.deepEqual([...Array(5).keys()].map((i) => [model.cell.block(lv.chunks.w[n * 64 + i]), model.cell.flipX(lv.chunks.w[n * 64 + i]), model.cell.flipY(lv.chunks.w[n * 64 + i]), model.cell.solid(lv.chunks.w[n * 64 + i])]), [
    [unique, 1, 0, 5], [unique, 0, 0, 15], [blocksBefore, 0, 1, 9], [blocksBefore, 1, 1, 6], [shared, 0, 0, 3]], 'the chosen cells that held the shared block hold the copy now, flips and solid bits kept; the others are as they were');
  for (let i = 0; i < lv.chunks.w.length; i++) if (!(i >= n * 64 && i < n * 64 + 4)) assert.equal(lv.chunks.w[i], cellsBefore[i], 'cell ' + i + ' of the chunk file');
  assert.deepEqual(look(ws), picturesBefore, 'every picture is the same');
  assert.deepEqual(model.findProblems(lv, ws.collision), []);
  h.undo();
  assert.equal(model.count.blocks(lv.blocks), blocksBefore);
  assert.deepEqual(Array.from(lv.chunks.w), cellsBefore, 'undo gives the cells back');
  ws.colindsOf(lv.blocks).forEach((colind, k) => assert.deepEqual(Array.from(colind.b), colindsBefore[k], 'undo gives collision file ' + k + ' back'));
  // nothing is shared: nothing is copied
  h.run('lonely', (tx) => ops.setCells(tx, lv.chunks, n, [0, 1], model.cell.make(unique, 0, 0, 15)));
  const quiet = h.past.length;
  assert.equal(h.run('own again', (tx) => ops.ownBlocksForCells(tx, ws, lv, n, [0, 1])).size, 0);
  assert.equal(h.past.length, quiet, 'no change, no undo step');
  // only empty cells
  assert.equal(h.run('empty', (tx) => ops.ownBlocksForCells(tx, ws, lv, 0, [0, 1, 2])).size, 0);
  assert.throws(() => h.run('bad', (tx) => ops.ownBlocksForCells(tx, ws, lv, n, [64])), EditError);
  assert.throws(() => h.run('bad chunk', (tx) => ops.ownBlocksForCells(tx, ws, lv, -1, [1])), EditError);
});

check('chunk selection: the collision shapes of blocks - path by path, never the empty block, any block of a long level, refusing numbers that are not shapes', () => {
  const ws = fresh();
  const lv = ws.levels[0];
  const h = new History();
  const shapes = model.count.shapes(ws.collision);
  const at = (b, path) => lv.colind.b[b * 2 + path];
  const was = [5, 6, 7].map((b) => [at(b, 0), at(b, 1)]);
  h.run('both', (tx) => ops.setBlocksShapes(tx, lv.colind, [5, 6], 3, 4, shapes));
  assert.deepEqual([[5, 6].map((b) => [at(b, 0), at(b, 1)]), [at(7, 0), at(7, 1)]], [[[3, 4], [3, 4]], was[2]]);
  h.run('path 1 only', (tx) => ops.setBlocksShapes(tx, lv.colind, [5, 7], 9, null, shapes));
  assert.deepEqual([[at(5, 0), at(5, 1)], [at(6, 0), at(6, 1)], [at(7, 0), at(7, 1)]], [[9, 4], [3, 4], [9, was[2][1]]]);
  h.run('path 2 only', (tx) => ops.setBlocksShapes(tx, lv.colind, [6], null, shapes - 1, shapes));
  assert.deepEqual([at(6, 0), at(6, 1)], [3, shapes - 1], 'the highest shape is allowed');
  const old0 = [at(0, 0), at(0, 1)];
  h.run('empty block', (tx) => ops.setBlocksShapes(tx, lv.colind, [0, 5], 8, 8, shapes));
  assert.deepEqual([at(0, 0), at(0, 1), at(5, 0), at(5, 1)], [...old0, 8, 8], 'block 0 never gets a shape');
  // a block beyond the collision file's end: the file grows
  const far = Math.floor(lv.colind.b.length / 2) + 40;
  h.run('far', (tx) => ops.setBlocksShapes(tx, lv.colind, [far], 2, 1, shapes));
  assert.ok(lv.colind.b.length >= (far + 1) * 2);
  assert.deepEqual([at(far, 0), at(far, 1)], [2, 1]);
  const steps = h.past.length;
  h.run('nothing', (tx) => ops.setBlocksShapes(tx, lv.colind, [5], null, null, shapes));
  h.run('nobody', (tx) => ops.setBlocksShapes(tx, lv.colind, [], 3, 3, shapes));
  assert.equal(h.past.length, steps, 'nothing to change, no undo step');
  const before = sha1(lv.colind.b);
  for (const [what, p1, p2] of [['path 1 = the number of shapes', shapes, null], ['path 2 = -1', null, -1], ['a fraction', 1.5, null], ['text', null, '3']]) {
    assert.throws(() => h.run(what, (tx) => ops.setBlocksShapes(tx, lv.colind, [5, 6], p1, p2, shapes)), EditError, what);
  }
  assert.equal(sha1(lv.colind.b), before, 'a refusal changes nothing');
  while (h.canUndo) h.undo();
  assert.deepEqual(ws.changed(), []);
});

check('chunk selection: "set the shapes of the chosen cells" (own copies or not) changes the collision of those cells and of nothing else', () => {
  const rnd = makeRnd(1234);
  const every = Array.from({ length: 64 }, (_, i) => i);
  const shapesOf = (w) => w.levels.map((level) => Array.from({ length: level.chunks.w.length }, (_, i) => { const b = model.cell.block(level.chunks.w[i]); return (level.colind.b[b * 2] || 0) + ',' + (level.colind.b[b * 2 + 1] || 0); }));
  for (const own of [true, false]) {
    for (let round = 0; round < 6; round++) {
      const ws = fresh(), lv = ws.levels[0], h = new History();
      const shapes = model.count.shapes(ws.collision);
      const n = Math.floor(rnd() * model.count.chunks(lv.chunks)), list = [...sample(rnd, every, 1 + Math.floor(rnd() * 30))].sort((a, b) => a - b);
      const p1 = rnd() < 0.2 ? null : Math.floor(rnd() * shapes), p2 = p1 === null || rnd() < 0.7 ? Math.floor(rnd() * shapes) : null;
      const before = shapesOf(ws), chosenBefore = new Set(ops.blocksOfCells(lv.chunks, n, list)), wordsBefore = Array.from(lv.chunks.w);
      const pictures = ws.levels.map((level) => sha1(model.bytesFromU32(rendererOf(level).chunkImage(n))));
      h.run('shapes', (tx) => {
        if (own) ops.ownBlocksForCells(tx, ws, lv, n, list);
        ops.setBlocksShapes(tx, lv.colind, ops.blocksOfCells(lv.chunks, n, list), p1, p2, shapes);
      });
      assert.equal(h.past.length, 1, 'one undo step');
      const after = shapesOf(ws);
      ws.levels.forEach((level, l) => {
        for (let i = 0; i < level.chunks.w.length; i++) {
          const [a, b] = before[l][i].split(',').map(Number);
          const blockBefore = model.cell.block(level.chunks === lv.chunks ? wordsBefore[i] : level.chunks.w[i]);
          const picked = level.chunks === lv.chunks && i >= n * 64 && i < n * 64 + 64 && list.includes(i - n * 64);
          let want = before[l][i];
          if (level.colind === lv.colind && blockBefore > 0 && (picked || (!own && chosenBefore.has(blockBefore)))) want = (p1 === null ? a : p1) + ',' + (p2 === null ? b : p2);
          assert.equal(after[l][i], want, `own ${own}, round ${round}, level ${l}, cell ${i} (block ${blockBefore}, chosen ${picked})`);
        }
      });
      assert.deepEqual(ws.levels.map((level) => sha1(model.bytesFromU32(rendererOf(level).chunkImage(n)))), pictures, 'the pictures are the same');
      assert.deepEqual(model.findProblems(lv, ws.collision), []);
      h.undo();
      assert.deepEqual(ws.changed(), [], 'undone');
    }
  }
});

// ---- the layer as a PNG file --------------------------------------------------------------------------------------------------------
/** reads a PNG back with Node's own zlib: [{ width, height, colourType, rows: Buffer of the scanlines without their filter bytes, chunks: ['IHDR', 'IDAT' ...] }] */
function readPng(bytes) {
  assert.deepEqual(Array.from(bytes.subarray(0, 8)), [137, 80, 78, 71, 13, 10, 26, 10], 'the PNG signature');
  let pos = 8, header = null;
  const idat = [], names = [];
  while (pos < bytes.length) {
    const length = bytes.readUInt32BE(pos), type = bytes.toString('latin1', pos + 4, pos + 8);
    const data = bytes.subarray(pos + 8, pos + 8 + length);
    const crc = bytes.readUInt32BE(pos + 8 + length);
    const own = typeof zlib.crc32 === 'function' ? zlib.crc32(bytes.subarray(pos + 4, pos + 8 + length)) : png.crc32(bytes.subarray(pos + 4, pos + 8 + length));
    assert.equal(crc, own >>> 0, 'the CRC of the ' + type + ' chunk');
    names.push(type);
    if (type === 'IHDR') header = { width: data.readUInt32BE(0), height: data.readUInt32BE(4), depth: data[8], colourType: data[9], rest: Array.from(data.subarray(10)) };
    if (type === 'IDAT') idat.push(data);
    pos += 12 + length;
  }
  assert.equal(pos, bytes.length, 'no bytes left over');
  assert.equal(names[0], 'IHDR'); assert.equal(names[names.length - 1], 'IEND');
  assert.ok(names.slice(1, -1).every((n) => n === 'IDAT'), 'only IDAT chunks between the header and the end: ' + names.join(','));
  const bpp = header.colourType === 6 ? 4 : 3;
  const raw = zlib.inflateSync(Buffer.concat(idat));
  assert.equal(raw.length, header.height * (1 + header.width * bpp), 'the decompressed size');
  const rows = Buffer.alloc(header.height * header.width * bpp);
  for (let y = 0; y < header.height; y++) {
    const at = y * (1 + header.width * bpp);
    assert.equal(raw[at], 0, 'filter byte of row ' + y);
    raw.copy(rows, y * header.width * bpp, at + 1, at + 1 + header.width * bpp);
  }
  return { ...header, bpp, rows, names };
}

check('PNG export: standard CRC and chunks; a layer comes out as a valid PNG with the Renderer\'s chunk pictures in the places of the layout (opaque with the backdrop colour, or see-through), one progress call per row, any chunk number', async () => {
  assert.equal(png.crc32(Buffer.from('123456789')), 0xCBF43926, 'the CRC-32 check value every PNG library knows');
  assert.equal(png.crc32(Buffer.from('6789'), png.crc32(Buffer.from('12345'))), 0xCBF43926, 'carrying on from an earlier piece');
  assert.deepEqual(Array.from(png.pngChunk('IEND', new Uint8Array(0))), [0, 0, 0, 0, 73, 69, 78, 68, 0xAE, 0x42, 0x60, 0x82], 'the last 12 bytes of every PNG');
  assert.equal(png.pngFileName('avz1', 'foreground'), 'avz1_foreground.png');
  assert.equal(png.pngFileName('avz:0', 'fgf'), 'avz_0_fgf.png', 'a name the file system accepts');
  assert.equal(png.pictureSize(null), null);
  assert.deepEqual(png.pictureSize({ w: 156, h: 24 }), { width: 19968, height: 3072 });
  await assert.rejects(() => png.layerToPng(null, null), /no such layer/);

  const lv = fresh().levels[0];
  const r = new Renderer({ tiles: lv.tiles, blocks: lv.blocks, chunks: lv.chunks, palette: lv.palette });
  const missing = model.count.chunks(lv.chunks) + 40;                        // a chunk number the level does not have
  const grid = Uint32Array.of(5, 0, 77, 1, 20, missing);
  const layer = { w: 3, h: 2, grid };
  for (const transparent of [false, true]) {
    const calls = [];
    const made = await png.layerToPng(r, layer, { transparent, onProgress: async (done, rows) => { calls.push([done, rows]); } });
    assert.deepEqual(calls, [[1, 2], [2, 2]], 'one call after every row of chunks');
    assert.equal(made.width, 384); assert.equal(made.height, 256);
    const file = readPng(Buffer.concat(made.parts));
    assert.equal(file.width, 384); assert.equal(file.height, 256);
    assert.equal(file.depth, 8); assert.deepEqual(file.rest, [0, 0, 0], 'deflate, ordinary filter, no interlacing');
    assert.equal(file.colourType, transparent ? 6 : 2);
    const back = r.backdrop;
    let holes = 0, drawn = 0;
    for (let y = 0; y < 256; y++) {
      for (let x = 0; x < 384; x++) {
        const number = grid[(y >> 7) * 3 + (x >> 7)];
        const pic = r.chunkImage(number), o = ((y & 127) * 128 + (x & 127)) * 4, p = (y * 384 + x) * file.bpp;
        let want;
        if (pic[o + 3]) { want = [pic[o], pic[o + 1], pic[o + 2]]; drawn++; }
        else { want = transparent ? [0, 0, 0] : [back[0], back[1], back[2]]; holes++; }
        if (transparent) want.push(pic[o + 3] ? 255 : 0);
        for (let k = 0; k < file.bpp; k++) assert.equal(file.rows[p + k], want[k], `pixel (${x}, ${y}) channel ${k}`);
      }
    }
    assert.ok(holes > 1000 && drawn > 1000, 'both kinds of pixel are in the picture: ' + holes + ' / ' + drawn);
  }
  // the chunk the level does not have is left empty; the same chunk twice gives the same pixels
  const both = await png.layerToPng(r, { w: 2, h: 1, grid: Uint32Array.of(20, 20) });
  const twice = readPng(Buffer.concat(both.parts));
  for (let y = 0; y < 128; y++) {
    const row = twice.rows.subarray(y * 256 * 3, (y + 1) * 256 * 3);
    assert.equal(Buffer.compare(row.subarray(0, 128 * 3), row.subarray(128 * 3)), 0, 'row ' + y);
  }
});

// CHECK_ONLY=word runs just the checks whose name has that word in it (handy while writing one; the edited-level checks that the Python side
// verifies afterwards need the whole run, so tests/leveledit_js_checks.py never sets it)
const only = process.env.CHECK_ONLY || '';
let failed = 0;
for (const [name, fn] of checks) {
  if (only && !name.includes(only)) continue;
  try {
    await fn();
    console.log('OK  ' + name);
  } catch (err) {
    failed++;
    console.log('FAIL ' + name + '\n' + (err && err.stack ? err.stack : err));
  }
}
console.log('\n' + checks.length + ' checks run, ' + failed + ' failed');
process.exit(failed ? 1 : 0);
