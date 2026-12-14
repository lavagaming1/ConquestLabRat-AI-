// The collision view that the layout, chunks and blocks screens share: which path is shown, how it looks, and the legend that says what
// every colour means.  It is drawn like SonLVL draws it: flat silhouettes of the collision shapes,
//
//     white   solid from the TOP only (a platform)
//     yellow  solid from the left, right and bottom only (SonLVL says "LRB": walls and ceilings)
//     black   solid from every side
//     stripes the block HAS a shape on this path, but the chunk cell has its solid bits switched off, so Sonic walks through it
//
// Every screen has its own path and look (the layout starts with the plain picture and shows flat colours when switched on, the chunks
// screen starts on path 1 over the picture); the backdrop and the stripes are one setting for all of them.  It is all in `app.col`
// (state.js).
import { checkbox, h, segmented } from './dom.js';
import { app } from './state.js';
import { COLLISION_COLOURS, COLLISION_NAMES } from './collision.js';

export const GREY = [120, 120, 136];
const OVER_ALPHA = 0.6;                                       // how solid the silhouettes are over the picture (the art stays readable beneath)
const css = (c) => 'rgb(' + c.slice(0, 3).join(',') + ')';

const LEGEND_TEXT = { top: 'top only', sides: 'sides and bottom only', all: 'solid all around', off: 'has a shape, switched off in the chunk' };

function legendItem(kind) {
  const style = kind === 'off' ? {} : { background: css(COLLISION_COLOURS[kind]) };
  return h('span', { class: 'legend-item', title: COLLISION_NAMES[kind] }, h('i', { class: 'legend-swatch ' + kind, style }), LEGEND_TEXT[kind]);
}

/** The collision view of one screen ('layout', 'chunks' or 'blocks'): its path, the drawing helpers and the controls. */
export function collisionView(screen) {
  const col = () => app.col;
  const mine = () => app.col[screen];                          // { path, look } of this screen
  const path = () => mine().path;

  return {
    /** 0 = off (the plain picture), 1 or 2 = the path that is shown */
    path,

    /** what a picture is filled with before the chunks are drawn on it: the level's colour 0 (what the game and SonLVL show behind the
     *  art) or - when the person asks, in the colours-only look - a grey in which black, white and yellow all stand out.
     *  `plain` = the picture without collision (the background layer has none). */
    backdrop(plain = false) {
      const c = col();
      return css(!plain && path() && mine().look === 'colours' && c.backdrop === 'grey' ? GREY : app.gfx.backdrop);
    },

    /** draws chunk `n` into the box (x, y, w, hh) of a canvas the way the view asks: the picture, only the collision, or the collision
     *  over the picture.  The caller fills the backdrop first. */
    chunk(ctx, n, x, y, w, hh, plain = false) {
      const c = col();
      if (plain || !path()) { ctx.drawImage(app.gfx.chunk(n), x, y, w, hh); return; }
      const alpha = ctx.globalAlpha;                           // (the caller may be drawing dimmed)
      if (mine().look === 'over') { ctx.drawImage(app.gfx.chunk(n), x, y, w, hh); ctx.globalAlpha = alpha * OVER_ALPHA; }
      ctx.drawImage(app.gfx.collisionChunk(n, path(), c.showOff), x, y, w, hh);
      ctx.globalAlpha = alpha;
    },

    /** the same for one block (16 x 16 pixels).  A block alone has no solid bits, so its shape is drawn as "solid from every side". */
    block(ctx, blockWord, shape, x, y, w, hh) {
      const c = col();
      if (!path()) { ctx.drawImage(app.gfx.block(blockWord), x, y, w, hh); return; }
      const alpha = ctx.globalAlpha;
      if (mine().look === 'over') { ctx.drawImage(app.gfx.block(blockWord), x, y, w, hh); ctx.globalAlpha = alpha * OVER_ALPHA; }
      ctx.drawImage(app.gfx.collisionBlock(shape, (blockWord >> 10) & 1, (blockWord >> 11) & 1, 'all'), x, y, w, hh);
      ctx.globalAlpha = alpha;
    },

    /** The controls and the legend as one element.  `onChange` redraws the screen that asked for them.
     *  `cells: false` is for the blocks screen, where there are no chunk cells (so nothing can be "switched off"). */
    bar(onChange, { cells = true } = {}) {
      const c = col();
      const change = (patch) => { Object.assign(c, patch); onChange(); };
      const row = h('div', { class: 'row' }, 'Collision',
        segmented([[0, 'Off', 'Show the level picture (key C steps through Off, Path 1, Path 2)'],
          [1, 'Path 1', 'The collision Sonic uses normally'],
          [2, 'Path 2', 'The collision Sonic uses after a path switcher (the other half of a loop)']], path(), (p) => { mine().path = p; onChange(); }));
      const box = h('div', { class: 'collbar', id: 'collision-bar-' + screen }, row);
      if (!path()) return box;
      row.append(segmented([['colours', 'Colours only', 'Flat silhouettes on the backdrop, like SonLVL'], ['over', 'Over the picture', 'The silhouettes drawn over the level art']], mine().look, (look) => { mine().look = look; onChange(); }));
      if (mine().look === 'colours') row.append('Backdrop', segmented([['level', 'Level colour', 'Colour 0 of the palette, like the game'], ['grey', 'Grey', 'A grey that shows black, white and yellow equally well']], c.backdrop, (backdrop) => change({ backdrop })));
      if (cells) row.append(checkbox('Show cells that switch it off', c.showOff, (showOff) => change({ showOff }), 'A block has a collision shape on this path, but its chunk cell has the solid bits off: Sonic walks through it. Shown as stripes.'));
      box.append(h('div', { class: 'small muted legend' }, legendItem('top'), legendItem('sides'), legendItem('all'), cells && c.showOff ? legendItem('off') : null));
      return box;
    },

    /** the key C: Off, Path 1, Path 2, Off ... */
    cycle(onChange) {
      mine().path = (path() + 1) % 3;
      onChange();
    },
  };
}
