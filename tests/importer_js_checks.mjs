// Checks for the pure picture / animation code of the sprite importer page (tools/sprite_importer/*.js).
//     node tests/importer_js_checks.mjs [cases.json]
// Needs Node.js only to run these checks - the importer itself needs nothing but Python and a web browser.
// tests/importer_js_checks.py runs this with animation cases computed by the game's own Python code (engine/sprites.py), so the
// preview's timing is compared with the real thing.
import assert from 'node:assert/strict';
import fs from 'node:fs';
import { fileURLToPath } from 'node:url';
import path from 'node:path';

const here = path.dirname(fileURLToPath(import.meta.url));
const page = path.join(here, '..', 'tools', 'sprite_importer');
const pixels = await import(path.join(page, 'pixels.js'));
const slicing = await import(path.join(page, 'slicing.js'));
const atlas = await import(path.join(page, 'atlas.js'));
const anim = await import(path.join(page, 'animplayer.js'));

const checks = [];
const check = (name, fn) => checks.push([name, fn]);

/** a picture from rows of text: '.' = see-through, letters = colours (R red, G green, B blue, M magenta, K black) */
const COLOURS = { R: [255, 0, 0], G: [0, 255, 0], B: [0, 0, 255], M: [255, 0, 255], K: [0, 0, 0], W: [255, 255, 255] };
function picture(rows, transparentChar = '.') {
  const p = pixels.newPicture(rows[0].length, rows.length);
  rows.forEach((row, y) => [...row].forEach((ch, x) => {
    const i = (y * p.width + x) * 4;
    if (ch === transparentChar) return;
    const [r, g, b] = COLOURS[ch];
    p.data[i] = r; p.data[i + 1] = g; p.data[i + 2] = b; p.data[i + 3] = 255;
  }));
  return p;
}
const alphas = (p) => Array.from({ length: p.height }, (_, y) => Array.from({ length: p.width }, (_, x) => (p.data[(y * p.width + x) * 4 + 3] ? '#' : '.')).join(''));

check('removeColour: everywhere / outside only / tolerance', () => {
  const p = picture(['MMMMMMM',
                     'MRRRRRM',
                     'MRMMMRM',      // a hole in the sprite that has the background colour
                     'MRRRRRM',
                     'MMMMMMM']);
  assert.equal(pixels.hasTransparency(p), false);
  assert.deepEqual(pixels.cornerColour(p), [255, 0, 255]);
  assert.deepEqual(alphas(pixels.removeColour(p, [255, 0, 255], 0, false)),
                   ['.......', '.#####.', '.#...#.', '.#####.', '.......']);
  assert.deepEqual(alphas(pixels.removeColour(p, [255, 0, 255], 0, true)),
                   ['.......', '.#####.', '.#MMM#.'.replace(/M/g, '#'), '.#####.', '.......']);        // the hole stays
  const near = picture(['MRK']);
  near.data[0] = 250; near.data[2] = 245;                                    // (250, 0, 245): close to magenta
  assert.equal(pixels.removeColour(near, [255, 0, 255], 0, false).data[3], 255);
  assert.equal(pixels.removeColour(near, [255, 0, 255], 10, false).data[3], 0);
  assert.equal(p.data[3], 255, 'the original picture is not changed');
  assert.equal(pixels.hasTransparency(pixels.removeColour(p, [255, 0, 255], 0, false)), true);
});

check('visibleBounds / cropPicture', () => {
  const p = picture(['......', '..RR..', '..RG..', '......']);
  assert.deepEqual(pixels.visibleBounds(p), { x: 2, y: 1, w: 2, h: 2 });
  assert.equal(pixels.visibleBounds(picture(['...', '...'])), null);
  const c = pixels.cropPicture(p, { x: 2, y: 1, w: 2, h: 2 });
  assert.deepEqual([c.width, c.height], [2, 2]);
  assert.deepEqual(pixels.pixelAt(c, 1, 1), [0, 255, 0, 255]);
  assert.deepEqual(pixels.visibleBounds(p, { x: 0, y: 0, w: 2, h: 4 }), null);
});

check('darkenPicture / samePicture', () => {
  const p = picture(['W.']);
  const d = pixels.darkenPicture(p, 0.5);
  assert.deepEqual(pixels.pixelAt(d, 0, 0), [128, 128, 128, 255]);
  assert.deepEqual(pixels.pixelAt(d, 1, 0), [0, 0, 0, 0]);
  assert.equal(pixels.samePicture(p, pixels.copyPicture(p)), true);
  assert.equal(pixels.samePicture(p, d), false);
});

check('resizePicture: sharp keeps colours, smooth averages and does not tint with see-through pixels', () => {
  const p = picture(['RG', 'BW']);
  const sharp = pixels.resizePicture(p, 4, 4, false);
  assert.deepEqual(pixels.pixelAt(sharp, 1, 1), [255, 0, 0, 255]);
  assert.deepEqual(pixels.pixelAt(sharp, 2, 1), [0, 255, 0, 255]);
  assert.deepEqual(pixels.pixelAt(sharp, 3, 3), [255, 255, 255, 255]);
  const half = pixels.resizePicture(picture(['RG', 'BW']), 1, 1, false);
  assert.equal(half.width, 1);
  const avg = pixels.resizePicture(picture(['RG', 'BW']), 1, 1, true);
  assert.deepEqual(pixels.pixelAt(avg, 0, 0), [128, 128, 128, 255].map((v, i) => (i === 3 ? 255 : pixels.pixelAt(avg, 0, 0)[i])));
  assert.ok(Math.abs(pixels.pixelAt(avg, 0, 0)[0] - 128) <= 1 && Math.abs(pixels.pixelAt(avg, 0, 0)[1] - 128) <= 1);
  // red next to nothing: the result is half see-through RED (not dark red)
  const edge = pixels.resizePicture(picture(['R.']), 1, 1, true);
  assert.deepEqual(pixels.pixelAt(edge, 0, 0), [255, 0, 0, 128]);
  // 3 -> 2 columns: weights 1 and 0.5 / 0.5 and 1
  const wide = pixels.resizePicture(picture(['RGB']), 2, 1, true);
  assert.deepEqual(pixels.pixelAt(wide, 0, 0).slice(0, 3), [170, 85, 0]);
  assert.deepEqual(pixels.pixelAt(wide, 1, 0).slice(0, 3), [0, 85, 170]);
});

check('gridRects', () => {
  assert.equal(slicing.gridRects(64, 32, { cellW: 16, cellH: 16, offsetX: 0, offsetY: 0, gapX: 0, gapY: 0, cols: 0, rows: 0 }).length, 8);
  const r = slicing.gridRects(100, 50, { cellW: 16, cellH: 16, offsetX: 2, offsetY: 1, gapX: 2, gapY: 1, cols: 0, rows: 0 });
  assert.equal(r.length, 5 * 2);                                                      // (100-2+2)/18 = 5 columns, (50-1+1)/17 = 2 rows
  assert.deepEqual(r[0], { x: 2, y: 1, w: 16, h: 16 });
  assert.deepEqual(r[5], { x: 2, y: 18, w: 16, h: 16 });
  assert.equal(slicing.gridRects(64, 32, { cellW: 16, cellH: 16, offsetX: 0, offsetY: 0, gapX: 0, gapY: 0, cols: 3, rows: 1 }).length, 3);
  assert.equal(slicing.gridRects(10, 10, { cellW: 16, cellH: 16, offsetX: 0, offsetY: 0, gapX: 0, gapY: 0, cols: 0, rows: 0 }).length, 0);
  assert.equal(slicing.gridRects(10, 10, { cellW: 0, cellH: 0, offsetX: 0, offsetY: 0, gapX: 0, gapY: 0, cols: 0, rows: 0 }).length, 100, 'a cell size of 0 is treated as 1');
  const p = picture(['R.', '..']);
  assert.equal(slicing.isEmptyRect(p, { x: 1, y: 0, w: 1, h: 2 }), true);
  assert.equal(slicing.isEmptyRect(p, { x: 0, y: 0, w: 1, h: 1 }), false);
});

check('findSprites: separate sprites, merging, specks, reading order', () => {
  const p = picture(['..................',
                     '.RR..GGG...BB.....',
                     '.RR..GGG...BB..R..',        // the lone R at x=15 is a one-pixel speck
                     '.RR..GGG..........',
                     '..................',
                     '..................',
                     '..................',
                     '..................',
                     '..................',
                     '..KKKK............',
                     '..KKKK....W.W.....',
                     '..................']);
  const found = slicing.findSprites(p, { merge: 0, minArea: 1 });
  assert.equal(found.length, 7, JSON.stringify(found));
  const real = slicing.findSprites(p, { merge: 0, minArea: 2 });
  assert.deepEqual(real, [{ x: 1, y: 1, w: 2, h: 3 }, { x: 5, y: 1, w: 3, h: 3 }, { x: 11, y: 1, w: 2, h: 2 }, { x: 2, y: 9, w: 4, h: 2 }]);
  // gaps: R-G 2 pixels, G-B 3, B-speck 2, K-W 4, W-W 1, and 5 rows between the top group and the bottom one
  assert.equal(slicing.findSprites(p, { merge: 1, minArea: 1 }).length, 4, 'gaps of up to 2: [R G] [B speck] [K] [W W]');
  assert.equal(slicing.findSprites(p, { merge: 2, minArea: 1 }).length, 4);
  assert.deepEqual(slicing.findSprites(p, { merge: 3, minArea: 1 }), [{ x: 1, y: 1, w: 15, h: 3 }, { x: 2, y: 9, w: 11, h: 2 }]);
  assert.equal(slicing.findSprites(p, { merge: 4, minArea: 1 }).length, 2);
  assert.equal(slicing.findSprites(p, { merge: 6, minArea: 1 }).length, 1, 'gaps of up to 6 join everything');
  // a diagonal touch is one sprite
  assert.equal(slicing.findSprites(picture(['R..', '.R.', '..R']), { merge: 0, minArea: 1 }).length, 1);
  // nothing at all
  assert.deepEqual(slicing.findSprites(picture(['...', '...']), { merge: 0, minArea: 1 }), []);
});

check('readingOrder: rows by their middle, then left to right', () => {
  const order = slicing.readingOrder([
    { x: 40, y: 2, w: 8, h: 30 },       // tall, third in the first row
    { x: 0, y: 12, w: 8, h: 10 },       // short, first in the first row (sits on the same middle line)
    { x: 20, y: 5, w: 8, h: 24 },
    { x: 30, y: 60, w: 8, h: 8 },       // second row
    { x: 2, y: 62, w: 8, h: 8 },
  ]);
  assert.deepEqual(order.map((r) => r.x), [0, 20, 40, 2, 30]);
});

check('shelfPack: nothing overlaps, nothing sticks out, tallest first', () => {
  const items = [];
  for (let i = 0; i < 60; i++) items.push({ name: 'f' + String(i).padStart(2, '0'), w: 10 + ((i * 7) % 40), h: 8 + ((i * 13) % 50) });
  const packed = atlas.shelfPack(items, 256, 1);
  for (const a of items) {
    const pa = packed.places[a.name];
    assert.ok(pa.x >= 0 && pa.y >= 0 && pa.x + a.w <= packed.width && pa.y + a.h <= packed.height, a.name);
    assert.ok(pa.x + a.w <= 256);
    for (const b of items) {
      if (a === b) continue;
      const pb = packed.places[b.name];
      const apart = pa.x + a.w <= pb.x || pb.x + b.w <= pa.x || pa.y + a.h <= pb.y || pb.y + b.h <= pa.y;
      assert.ok(apart, a.name + ' overlaps ' + b.name);
    }
  }
  const tall = items.slice().sort((a, b) => b.h - a.h)[0];
  assert.deepEqual(packed.places[tall.name], { x: 0, y: 0 });
  assert.deepEqual(atlas.shelfPack([{ name: 'a', w: 3000, h: 5 }], 1024, 1), { width: 3000, height: 5, places: { a: { x: 0, y: 0 } } });
  const one = atlas.shelfPack([{ name: 'x', w: 7, h: 9 }]);
  assert.deepEqual([one.width, one.height], [7, 9]);
});

check('animations: the preview follows the same rules as the game', () => {
  const doc = { _about: 'comment', go: { ticks: 2, frames: ['a', 'b*2', { frame: 'c', ticks: 3 }], then: 'rest' }, rest: { ticks: 4, frames: ['z'], loop: 'hold' } };
  const anims = anim.buildAnimations(doc);
  assert.deepEqual(Object.keys(anims), ['go', 'rest']);
  assert.deepEqual(anims.go.steps, [['a', 2], ['b', 2], ['b', 2], ['c', 3]]);
  const player = new anim.Player(anims, 'go');
  const seen = [];
  for (let i = 0; i < 20; i++) { player.step(); seen.push(player.frame); }
  // a a b b b b c c c (last frame, shown for its whole time) + one idle tick, then 'rest' starts: z held for ever
  assert.deepEqual(seen, ['a', 'a', 'b', 'b', 'b', 'b', 'c', 'c', 'c', 'c', 'z', 'z', 'z', 'z', 'z', 'z', 'z', 'z', 'z', 'z']);
  assert.equal(player.finished, true);
  assert.deepEqual(anim.parseStep('main_00*17'), { frame: 'main_00', count: 17, ticks: null });
  assert.deepEqual(anim.parseStep({ frame: 'c', ticks: 3 }), { frame: 'c', count: 1, ticks: 3 });
  assert.deepEqual(anim.stepToJson({ frame: 'a', count: 1, ticks: null }), ['a']);
  assert.deepEqual(anim.stepToJson({ frame: 'a', count: 3, ticks: null }), ['a*3']);
  assert.deepEqual(anim.stepToJson({ frame: 'a', count: 2, ticks: 5 }), [{ frame: 'a', ticks: 5 }, { frame: 'a', ticks: 5 }]);
  assert.throws(() => new anim.Player(anims, 'nope').step(), /no animation called nope/);
});

let casesFile = process.argv[2];
let failed = 0;
for (const [name, fn] of checks) {
  try {
    fn();
    console.log('OK  ' + name);
  } catch (err) {
    failed++;
    console.log('FAIL ' + name + '\n' + (err && err.stack ? err.stack : err));
  }
}

// the animation cases computed by the game's own Python code: [{ doc, start, plays: [[tick, name, restart]], frames: [...] }]
if (casesFile) {
  const cases = JSON.parse(fs.readFileSync(casesFile, 'utf8'));
  const results = cases.map((c) => {
    const player = new anim.Player(anim.buildAnimations(c.doc), c.start);
    const out = [];
    for (let tick = 0; tick < c.ticks; tick++) {
      for (const [at, name, restart] of c.plays) if (at === tick) player.play(name, restart);
      player.step();
      out.push([player.frame, player.advanced, player.finished]);
    }
    return out;
  });
  fs.writeFileSync(casesFile + '.out', JSON.stringify(results));
  console.log('ran ' + cases.length + ' animation cases for the Python side to compare');
}
console.log('\n' + checks.length + ' checks run, ' + failed + ' failed');
process.exit(failed ? 1 : 0);
