// The origin editor: a zoomed view of one frame where you click (or drag) to put the ORIGIN - the point of the picture that sits on the
// object's x / y position in the game.  The crosshair marks it.  A frame is drawn at (object x - ox, object y - oy), so an origin at
// the bottom middle of a character puts his feet on the object's position.
//
// Shown behind / over the frame when asked for: the game's old picture of this frame (a "ghost", aligned by origin - to line a new
// drawing up with the old one), and the previous frame of the sheet (the "onion skin", to keep an animation steady).
import { canvasCopy, clear, h, svg } from './dom.js';

export const ZOOMS = [0.25, 0.5, 1, 2, 3, 4, 6, 8, 12, 16, 24, 32];
const MARGIN = 12;                 // pixels of room around the picture, so the origin can be put just outside of it

export function createOriginEditor({ onMove, onDone }) {
  const el = h('div', { class: 'editor' });
  const stack = h('div', { class: 'stack checker', tabindex: 0, title: 'Click or drag to put the origin here. Arrow keys move it by 1 pixel (Shift: 8).' });
  el.append(stack);
  let zoomSetting = 0;             // 0 = fit
  let frame = null, geo = null, last = null;
  let placed = [];                 // the pictures in the stack: { canvas, self, ox, oy }  (self = the frame's own picture)

  function geometry(f, ghost, onion) {
    const rects = [{ x: 0, y: 0, w: f.picture.width, h: f.picture.height }];
    const add = (other) => { if (other) rects.push({ x: f.ox - other.ox, y: f.oy - other.oy, w: other.picture.width, h: other.picture.height }); };
    add(ghost);
    add(onion);
    const minX = Math.min(f.ox, ...rects.map((r) => r.x)) - MARGIN, maxX = Math.max(f.ox, ...rects.map((r) => r.x + r.w)) + MARGIN;
    const minY = Math.min(f.oy, ...rects.map((r) => r.y)) - MARGIN, maxY = Math.max(f.oy, ...rects.map((r) => r.y + r.h)) + MARGIN;
    const w = maxX - minX, hh = maxY - minY;
    let zoom = zoomSetting;
    if (!zoom) {
      zoom = ZOOMS[0];
      for (const z of ZOOMS) if (z * w <= 560 && z * hh <= 420) zoom = z;
    }
    return { minX, minY, w, h: hh, zoom };
  }

  /** (re)draw the editor.  opts = { ghost, onion, grid }, each of ghost / onion = { picture, ox, oy } or null */
  function draw(f, opts = {}) {
    frame = f;
    last = opts;
    clear(stack);
    if (!f) return;
    const g = (geo = geometry(f, opts.ghost, opts.onion));
    stack.style.width = g.w * g.zoom + 'px';
    stack.style.height = g.h * g.zoom + 'px';
    placed = [];
    const place = (picture, ox, oy, opacity, self) => {
      const canvas = canvasCopy(picture, picture.width * g.zoom, picture.height * g.zoom);
      if (opacity < 1) canvas.style.opacity = String(opacity);
      canvas.style.pointerEvents = 'none';
      stack.append(canvas);
      placed.push({ canvas, self, ox, oy });
    };
    if (opts.onion) place(opts.onion.picture, opts.onion.ox, opts.onion.oy, 0.3, false);
    place(f.picture, f.ox, f.oy, 1, true);
    if (opts.ghost) place(opts.ghost.picture, opts.ghost.ox, opts.ghost.oy, 0.45, false);
    movePictures();

    const overlay = svg('svg', { viewBox: g.minX + ' ' + g.minY + ' ' + g.w + ' ' + g.h, width: g.w * g.zoom, height: g.h * g.zoom });
    overlay.style.pointerEvents = 'none';
    if (opts.grid && g.zoom >= 6) {
      const lines = svg('g', { class: 'pixgrid' });
      for (let x = Math.ceil(g.minX); x <= g.minX + g.w; x++) lines.append(svg('line', { x1: x, y1: g.minY, x2: x, y2: g.minY + g.h }));
      for (let y = Math.ceil(g.minY); y <= g.minY + g.h; y++) lines.append(svg('line', { x1: g.minX, y1: y, x2: g.minX + g.w, y2: y }));
      overlay.append(lines);
    }
    overlay.append(svg('rect', { class: 'outline', x: 0, y: 0, width: f.picture.width, height: f.picture.height }));
    const cross = svg('g', { class: 'cross' });
    cross.append(svg('line', { x1: g.minX, y1: f.oy, x2: g.minX + g.w, y2: f.oy }), svg('line', { x1: f.ox, y1: g.minY, x2: f.ox, y2: g.minY + g.h }),
      svg('circle', { cx: f.ox, cy: f.oy, r: 5 / g.zoom }));
    overlay.append(cross);
    stack.append(overlay);
  }

  function pointToOrigin(event) {
    const box = stack.getBoundingClientRect();
    const x = Math.round((event.clientX - box.left) / geo.zoom + geo.minX);
    const y = Math.round((event.clientY - box.top) / geo.zoom + geo.minY);
    return [Math.max(Math.round(geo.minX), Math.min(Math.round(geo.minX + geo.w), x)), Math.max(Math.round(geo.minY), Math.min(Math.round(geo.minY + geo.h), y))];
  }

  let dragging = false;
  stack.addEventListener('pointerdown', (event) => {
    if (!frame || event.button !== 0) return;
    dragging = true;
    stack.setPointerCapture(event.pointerId);
    stack.focus();
    const [x, y] = pointToOrigin(event);
    onMove(x, y, true);
    redrawCross();
  });
  stack.addEventListener('pointermove', (event) => {
    if (!dragging) return;
    const [x, y] = pointToOrigin(event);
    if (x !== frame.ox || y !== frame.oy) { onMove(x, y, true); redrawCross(); }
  });
  const stop = () => { if (dragging) { dragging = false; onDone(); } };
  stack.addEventListener('pointerup', stop);
  stack.addEventListener('pointercancel', stop);
  stack.addEventListener('keydown', (event) => {
    const step = event.shiftKey ? 8 : 1;
    const move = { ArrowLeft: [-step, 0], ArrowRight: [step, 0], ArrowUp: [0, -step], ArrowDown: [0, step] }[event.key];
    if (!move || !frame) return;
    event.preventDefault();
    onMove(frame.ox + move[0], frame.oy + move[1], false);
    onDone();
  });

  /** The frame stays where it is; the ghost and the onion skin are lined up by ORIGIN, so they slide when the origin moves. */
  function movePictures() {
    for (const p of placed) {
      p.canvas.style.left = ((p.self ? 0 : frame.ox - p.ox) - geo.minX) * geo.zoom + 'px';
      p.canvas.style.top = ((p.self ? 0 : frame.oy - p.oy) - geo.minY) * geo.zoom + 'px';
    }
  }

  /** while dragging nothing is rebuilt: the crosshair and the lined-up pictures just move */
  function redrawCross() {
    movePictures();
    const cross = stack.querySelector('.cross');
    if (!cross || !frame) return;
    const [h1, v1, circle] = cross.children;
    h1.setAttribute('y1', frame.oy); h1.setAttribute('y2', frame.oy);
    v1.setAttribute('x1', frame.ox); v1.setAttribute('x2', frame.ox);
    circle.setAttribute('cx', frame.ox); circle.setAttribute('cy', frame.oy);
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
