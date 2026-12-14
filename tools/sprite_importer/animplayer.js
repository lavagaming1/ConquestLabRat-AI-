// The animation preview.  This is a line-by-line copy of engine/sprites.py (Animation + ObjAnimator), so what you see in the
// preview is what the game shows: every frame is on screen for its `ticks` (1 tick = 1/60 s), and "then" / "hold" / "loop_from"
// behave exactly like the asm's $FD / $FE / $FF animation codes.

/** One animation entry of an *_anims.json file -> { steps: [[frame, ticks], ...], loop, loopFrom, then }  (engine/sprites.py Animation) */
export function buildAnimation(spec) {
  const fallback = spec.ticks === undefined ? 4 : spec.ticks;
  const steps = [];
  for (const item of spec.frames) {
    if (item !== null && typeof item === 'object') {
      steps.push([item.frame, item.ticks === undefined ? fallback : item.ticks]);
      continue;
    }
    const m = /^(.*)\*(\d+)$/.exec(item);                       // "main_00*17" = 17 copies in a row
    const frame = m ? m[1] : item, count = m ? parseInt(m[2], 10) : 1;
    for (let i = 0; i < count; i++) steps.push([frame, fallback]);
  }
  return {
    steps,
    loop: spec.loop === undefined ? 'repeat' : spec.loop,
    loopFrom: spec.loop_from === undefined ? 0 : spec.loop_from,
    then: spec.then === undefined ? null : spec.then,
  };
}

/** a whole *_anims.json document -> { name: animation }   (keys starting with "_" are comments) */
export function buildAnimations(doc) {
  const out = {};
  for (const [name, spec] of Object.entries(doc)) if (!name.startsWith('_')) out[name] = buildAnimation(spec);
  return out;
}

/** engine/sprites.py ObjAnimator.  Call step() once per tick; `frame` is the frame name to draw. */
export class Player {
  constructor(anims, start = null) {
    this.anims = anims;
    this.anim = start;       // what the object WANTS to play
    this.prev = null;        // what is being played
    this.index = 0;
    this.timer = 0;
    this.frame = null;
    this.finished = false;
    this.advanced = false;
  }

  play(name, restart = false) {
    this.anim = name;
    if (restart) this.prev = null;
  }

  step() {
    this.advanced = false;
    if (this.anim !== this.prev) {                             // the animation was changed: start it from the top
      if (!(this.anim in this.anims)) throw new Error('no animation called ' + this.anim);
      this.prev = this.anim;
      this.index = 0;
      this.timer = 0;
      this.finished = false;
    }
    this.timer -= 1;
    if (this.timer >= 0) return;
    const a = this.anims[this.anim];
    if (this.index >= a.steps.length) {                        // the end code of the script
      if (a.then) { this.anim = a.then; return; }              // $FD: nothing is shown this tick
      if (a.loop === 'hold') { this.finished = true; this.timer = 0; return; }
      this.index = a.loopFrom;                                 // $FF / $FE: carry on from there right now
    }
    const [frame, ticks] = a.steps[this.index];
    this.frame = frame;
    this.index += 1;
    this.timer = ticks - 1;
    this.advanced = true;
  }
}

// ---- editing: the page keeps an animation as a list of "steps" and writes the compact JSON form back --------------------------

/** "main_00*17" / "walk_1" / {frame, ticks}  ->  { frame, count, ticks }  (ticks null = the animation's own speed) */
export function parseStep(item) {
  if (item !== null && typeof item === 'object') return { frame: item.frame, count: 1, ticks: item.ticks === undefined ? null : item.ticks };
  const m = /^(.*)\*(\d+)$/.exec(item);
  return { frame: m ? m[1] : item, count: m ? parseInt(m[2], 10) : 1, ticks: null };
}

/** the other way: a step -> the shortest JSON the game understands (a list, because a step with its own ticks and count>1 is several items) */
export function stepToJson(step) {
  if (step.ticks !== null && step.ticks !== undefined) {
    return Array.from({ length: step.count }, () => ({ frame: step.frame, ticks: step.ticks }));
  }
  return [step.count > 1 ? step.frame + '*' + step.count : step.frame];
}
