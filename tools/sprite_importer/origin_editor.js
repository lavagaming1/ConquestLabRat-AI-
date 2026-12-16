// The origin editor: a zoomed view of one frame where you put the ORIGIN - the point of the picture that sits on the object's x / y
// position in the game.  The crosshair marks it.  A frame is drawn at (object x - ox, object y - oy), so an origin at the bottom
// middle of a character puts his feet on the object's position.
//
// Two ways to move it (opts.mode):
//   'origin'   the picture stays where it is and the crosshair moves: click or drag to put the origin on a spot of the picture.
//   'picture'  the crosshair (the object's position) stays in the middle of the view and the PICTURE moves: drag it, or use the arrow
//              keys, and the origin moves the other way.  That is what the game will show, so it is the natural way to line a frame
//              up with another one.
//
// Shown with the frame when asked for, all lined up by ORIGIN (opts.refs, each { picture, ox, oy, tint }):
//   view 'overlay'  the other frame, tinted red (or blue), over the picture      view 'diff'   only where the two agree and where not
//   view 'blink'    the picture and the other frame, one after the other - a jump is easy to see
// and the game's old picture of this frame (opts.ghost): to line a new drawing up with the old one.
import { diffMap } from './align.js';
import { canvasCopy, clear, h, svg, tintedCanvas } from './dom.js';

export const ZOOMS = [0.25, 0.5, 1, 2, 3, 4, 6, 8, 12, 16, 24, 32];
export const TINTS = { red: [255, 70, 70], blue: [70, 140, 255] };
export const BLINK_MS = 450;       // how long the picture / the other frame stays when blinking
const MARGIN = 12;                 // pixels of room around the picture, so the origin can be put just outside of it
const ROOM = 20;                   // more room in 'picture' mode: the picture is pushed around, it needs somewhere to go

export function createOriginEditor({ onMove, onDone }) {
  const el = h('div', { class: 'editor' });
  const stack = h('div', { class: 'stack checker', tabindex: 0 });
  el.append(stack);
  let zoomSetting = 0;             // 0 = fit
  let frame = null, geo = null, last = null;
  let placed = [];                 // the pictures in the stack: { canvas, kind: 'self' | 'ref' | 'ghost' | 'diff', other, x, y }
  let refs = [], view = 'overlay', outline = null;
  let blinkTimer = null, blinkOn = false;

  const pictureMode = () => !!geo && geo.picture;
  /** where the view's (0, 0) lies against the picture's own coordinates: in 'picture' mode the origin is the middle of the view */
  const shiftX = () => (pictureMode() && frame ? -frame.ox : 0);
  const shiftY = () => (pictureMode() && frame ? -frame.oy : 0);

  function geometry(f, others, picture) {
    const sx = picture ? -f.ox : 0, sy = picture ? -f.oy : 0;
    const rects = [{ x: sx, y: sy, w: f.picture.width, h: f.picture.height }];
    for (const o of others) rects.push({ x: f.ox - o.ox + sx, y: f.oy - o.oy + sy, w: o.picture.width, h: o.picture.height });
    const room = MARGIN + (picture ? ROOM : 0);
    let minX = Math.min(f.ox + sx, ...rects.map((r) => r.x)) - room, maxX = Math.max(f.ox + sx, ...rects.map((r) => r.x + r.w)) + room;
    let minY = Math.min(f.oy + sy, ...rects.map((r) => r.y)) - room, maxY = Math.max(f.oy + sy, ...rects.map((r) => r.y + r.h)) + room;
    if (picture) {                 // the object's position stays in the middle of the view, whatever the pictures do
      const rx = Math.max(-minX, maxX), ry = Math.max(-minY, maxY);
      minX = -rx; maxX = rx; minY = -ry; maxY = ry;
    }
    const w = maxX - minX, hh = maxY - minY;
    let zoom = zoomSetting;
    if (!zoom) {
      zoom = ZOOMS[0];
      for (const z of ZOOMS) if (z * w <= 560 && z * hh <= 420) zoom = z;
    }
    return { minX, minY, w, h: hh, zoom, picture };
  }

  /** the picture of where this frame and the first other frame agree (align.js diffMap), as a canvas and where it lies */
  function diffCanvas() {
    const d = diffMap(frame, refs[0]);
    const canvas = document.createElement('canvas');
    canvas.width = d.width;
    canvas.height = d.height;
    canvas.getContext('2d').putImageData(new ImageData(d.data, d.width, d.height), 0, 0);
    canvas.style.width = d.width * geo.zoom + 'px';
    canvas.style.height = d.height * geo.zoom + 'px';
    canvas.dataset.kind = 'diff';
    canvas.style.pointerEvents = 'none';
    return { canvas, x: d.x, y: d.y };
  }

  /** (re)draw the editor.  opts = { ghost, refs, view, mode, grid }; ghost and each of refs = { picture, ox, oy } (refs also { tint: 'red' | 'blue' }) */
  function draw(f, opts = {}) {
    frame = f;
    last = opts;
    stopBlink();
    clear(stack);
    placed = [];
    outline = null;
    if (!f) return;
    refs = opts.refs || [];
    view = refs.length ? opts.view || 'overlay' : 'overlay';
    const ghost = opts.ghost || null;
    const g = (geo = geometry(f, ghost ? [...refs, ghost] : refs, opts.mode === 'picture'));
    stack.style.width = g.w * g.zoom + 'px';
    stack.style.height = g.h * g.zoom + 'px';
    stack.dataset.mode = g.picture ? 'picture' : 'origin';
    stack.dataset.view = view;
    stack.classList.toggle('move-picture', g.picture);
    stack.title = g.picture ? 'Drag the picture, or use the arrow keys (1 pixel, Shift: 8), to move it. The crosshair is the object\'s position: the origin moves the other way.'
                            : 'Click or drag to put the origin here. Arrow keys move it by 1 pixel (Shift: 8).';
    const add = (canvas, kind, other, at) => {
      canvas.dataset.kind = kind;
      canvas.style.pointerEvents = 'none';
      stack.append(canvas);
      placed.push({ canvas, kind, other, x: at ? at.x : 0, y: at ? at.y : 0 });
    };
    const own = canvasCopy(f.picture, f.picture.width * g.zoom, f.picture.height * g.zoom);
    if (view === 'diff') own.style.visibility = 'hidden';
    add(own, 'self');
    if (view === 'diff') {
      const d = diffCanvas();
      add(d.canvas, 'diff', null, d);
    } else {
      for (const r of refs) {
        const canvas = tintedCanvas(r.picture, TINTS[r.tint] || TINTS.red, 0.55, r.picture.width * g.zoom, r.picture.height * g.zoom);
        canvas.style.opacity = view === 'blink' ? '1' : '0.7';
        add(canvas, 'ref', r);
      }
    }
    if (ghost) {
      const canvas = canvasCopy(ghost.picture, ghost.picture.width * g.zoom, ghost.picture.height * g.zoom);
      canvas.style.opacity = '0.45';
      add(canvas, 'ghost', ghost);
    }
    movePictures();

    const overlay = svg('svg', { viewBox: g.minX + ' ' + g.minY + ' ' + g.w + ' ' + g.h, width: g.w * g.zoom, height: g.h * g.zoom });
    overlay.style.pointerEvents = 'none';
    if (opts.grid && g.zoom >= 6) {
      const lines = svg('g', { class: 'pixgrid' });
      for (let x = Math.ceil(g.minX); x <= g.minX + g.w; x++) lines.append(svg('line', { x1: x, y1: g.minY, x2: x, y2: g.minY + g.h }));
      for (let y = Math.ceil(g.minY); y <= g.minY + g.h; y++) lines.append(svg('line', { x1: g.minX, y1: y, x2: g.minX + g.w, y2: y }));
      overlay.append(lines);
    }
    outline = svg('rect', { class: 'outline', x: shiftX(), y: shiftY(), width: f.picture.width, height: f.picture.height });
    overlay.append(outline);
    const ox = f.ox + shiftX(), oy = f.oy + shiftY();
    const cross = svg('g', { class: 'cross' });
    cross.append(svg('line', { x1: g.minX, y1: oy, x2: g.minX + g.w, y2: oy }), svg('line', { x1: ox, y1: g.minY, x2: ox, y2: g.minY + g.h }),
      svg('circle', { cx: ox, cy: oy, r: 5 / g.zoom }));
    overlay.append(cross);
    stack.append(overlay);
    if (view === 'blink') startBlink();
  }

  function pointToOrigin(event) {
    const box = stack.getBoundingClientRect();
    const x = Math.round((event.clientX - box.left) / geo.zoom + geo.minX);
    const y = Math.round((event.clientY - box.top) / geo.zoom + geo.minY);
    return [Math.max(Math.round(geo.minX), Math.min(Math.round(geo.minX + geo.w), x)), Math.max(Math.round(geo.minY), Math.min(Math.round(geo.minY + geo.h), y))];
  }

  let dragging = false, grab = null;
  stack.addEventListener('pointerdown', (event) => {
    if (!frame || !geo || event.button !== 0) return;
    dragging = true;
    stack.setPointerCapture(event.pointerId);
    stack.focus();
    if (geo.picture) {             // 'picture' mode: take hold of the picture where it is
      grab = { x: event.clientX, y: event.clientY, ox: frame.ox, oy: frame.oy };
      stack.classList.add('grabbing');
      return;
    }
    const [x, y] = pointToOrigin(event);
    onMove(x, y, true);
    redrawCross();
  });
  stack.addEventListener('pointermove', (event) => {
    if (!dragging) return;
    if (geo.picture) {             // the picture follows the pointer, so the origin goes the other way
      const x = grab.ox - Math.round((event.clientX - grab.x) / geo.zoom), y = grab.oy - Math.round((event.clientY - grab.y) / geo.zoom);
      if (x !== frame.ox || y !== frame.oy) { onMove(x, y, true); redrawCross(); }
      return;
    }
    const [x, y] = pointToOrigin(event);
    if (x !== frame.ox || y !== frame.oy) { onMove(x, y, true); redrawCross(); }
  });
  const stop = () => {
    if (!dragging) return;
    dragging = false;
    grab = null;
    stack.classList.remove('grabbing');
    onDone();
  };
  stack.addEventListener('pointerup', stop);
  stack.addEventListener('pointercancel', stop);
  stack.addEventListener('keydown', (event) => {
    const step = event.shiftKey ? 8 : 1;
    const move = { ArrowLeft: [-step, 0], ArrowRight: [step, 0], ArrowUp: [0, -step], ArrowDown: [0, step] }[event.key];
    if (!move || !frame) return;
    event.preventDefault();
    const sign = pictureMode() ? -1 : 1;          // in 'picture' mode the arrows move the PICTURE: its origin goes the other way
    onMove(frame.ox + sign * move[0], frame.oy + sign * move[1], false);
    onDone();
  });

  /** Puts every picture where it belongs.  'origin' mode: the frame stays, the other pictures are lined up by ORIGIN and slide when the
   *  origin moves.  'picture' mode: the other pictures stay, the frame slides. */
  function movePictures() {
    const sx = shiftX(), sy = shiftY();
    for (const p of placed) {
      let x, y;
      if (p.kind === 'self') { x = sx; y = sy; }
      else if (p.kind === 'diff') { x = p.x + sx; y = p.y + sy; }
      else { x = frame.ox - p.other.ox + sx; y = frame.oy - p.other.oy + sy; }
      p.canvas.style.left = (x - geo.minX) * geo.zoom + 'px';
      p.canvas.style.top = (y - geo.minY) * geo.zoom + 'px';
    }
  }

  /** while dragging nothing is rebuilt: the crosshair and the lined-up pictures just move (the difference picture is made again) */
  function redrawCross() {
    if (view === 'diff') {
      const slot = placed.find((p) => p.kind === 'diff');
      if (slot) {
        const d = diffCanvas();
        slot.canvas.replaceWith(d.canvas);
        slot.canvas = d.canvas; slot.x = d.x; slot.y = d.y;
      }
    }
    movePictures();
    const cross = stack.querySelector('.cross');
    if (!cross || !frame) return;
    if (outline) { outline.setAttribute('x', shiftX()); outline.setAttribute('y', shiftY()); }
    const ox = frame.ox + shiftX(), oy = frame.oy + shiftY();
    const [h1, v1, circle] = cross.children;
    h1.setAttribute('y1', oy); h1.setAttribute('y2', oy);
    v1.setAttribute('x1', ox); v1.setAttribute('x2', ox);
    circle.setAttribute('cx', ox); circle.setAttribute('cy', oy);
  }

  // ---- blinking: the picture, then the other frame, then the picture ... -----------------------------------------------------------
  function applyBlink() {
    for (const p of placed) {
      if (p.kind === 'self') p.canvas.style.visibility = blinkOn ? 'hidden' : 'visible';
      else if (p.kind === 'ref') p.canvas.style.visibility = blinkOn ? 'visible' : 'hidden';
    }
    stack.dataset.blink = blinkOn ? 'other' : 'this';
  }
  function startBlink() {
    blinkOn = false;
    applyBlink();
    blinkTimer = setInterval(() => {
      if (!stack.isConnected) { stopBlink(); return; }
      if (!stack.offsetParent) return;             // (its tab is not showing: nothing to flip)
      blinkOn = !blinkOn;
      applyBlink();
    }, BLINK_MS);
  }
  function stopBlink() {
    if (blinkTimer) clearInterval(blinkTimer);
    blinkTimer = null;
    delete stack.dataset.blink;
  }

  return {
    el,
    draw,
    redraw: () => draw(frame, last || {}),
    zoomBy(direction) {
      if (!geo) return;
      const index = ZOOMS.findIndex((z) => z >= geo.zoom);
      zoomSetting = ZOOMS[Math.max(0, Math.min(ZOOMS.length - 1, (index < 0 ? ZOOMS.length - 1 : index) + direction))];
      draw(frame, last || {});
    },
    fit() { zoomSetting = 0; draw(frame, last || {}); },
    zoom: () => (geo ? geo.zoom : 1),
  };
}
