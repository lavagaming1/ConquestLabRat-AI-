"""Sonic's animation driver - the Python version of `Sonic_Animate` (ObjSonic.asm ~2993).

The old system looked frames up by NUMBER ($00..$FF) in tables that had to stay in the same order as the art.
Now an animation is a named list in assets/sonic/anims.json, a frame is a NAME ("walk45_3", "main_0B") that
points into assets/sonic/sonic.png, and nothing has a limit: add as many frames and animations as you like.

What is still done by code, because it depends on the game state rather than on a fixed script:

    walk / run   which of the 4 rows (flat, 45, 90, ceiling) and whether Sonic is upside down comes from his
                 ground angle; walk vs run vs "super run" comes from his speed; the speed also sets how long
                 each frame lasts.  The position inside the cycle is kept when the row or the speed class changes,
                 so the legs never "jump" on a slope.
    roll         frame time depends on speed
    push         frame time depends on speed
    peel_out     speeds up every time the cycle repeats (SonicLastAnimationDurration)

Everything else (wait, balance, look up, duck, stop, spindash, spring, hurt ...) is a plain script played
by `engine.sprites.Animator`.
"""
from engine.collision import ST_PUSH

# Animations that hurt enemies when Sonic touches them (PlayerSetHurtStatusTable in the asm: anim bit 7)
ATTACK_ANIMS = frozenset(("roll", "roll2", "spindash", "curl", "peel_out"))

# The asm routes anim 3 (Roll2) to the same script as anim 2 (Roll)
SCRIPT_ALIAS = {"roll2": "roll"}
WALK_RUN = frozenset(("walk", "run"))
ROW_SUFFIX = ("", "_45", "_90", "_ceiling")        # flat, 45 degrees, 90 degrees, upside down-ish


class AnimMixin:

    def set_anim(self, name, attack=None):
        """Select an animation.  (`attack` is accepted for readability only: whether an animation hurts
        enemies is decided by its name, see ATTACK_ANIMS - exactly like the asm's status table.)"""
        self.anim = name

    @property
    def attacking(self):
        """Is the current animation one that destroys enemies on contact? (the asm's `tst.b anim(a0) / bmi`)"""
        return self.anim in ATTACK_ANIMS

    # ------------------------------------------------------------------------------------------
    def animate(self):
        name = self.anim
        if name != self.next_anim:                     # the animation changed since the last time
            self.next_anim = name                      # (next_anim is really "the animation shown last")
            self.anim_timer = 0
            self.script_index = 0
            self.push_started = False
            self.status &= ~ST_PUSH
            self.dust.not_running()                    # "animation was changed so that means don't display dust particles"
            if name not in WALK_RUN and name not in ("push", "roll", "roll2"):
                self.animator.play(SCRIPT_ALIAS.get(name, name), restart=True)
        if name in WALK_RUN:
            self._animate_walk_run()
        elif name in ("roll", "roll2"):
            self._animate_roll()
        elif name == "push":
            self._animate_push()
        else:
            self._animate_script(name)

    # ------------------------------------------------------------------------------------------
    def _animate_script(self, name):
        """A plain script.  Facing comes straight from the status bit every tick."""
        self.render_flags = (self.render_flags & ~3) | (self.status & 1)
        ticks = None
        if name == "peel_out":
            # header $7519 in the asm: each frame lasts SonicLastAnimationDurration + 1 ticks
            ticks = max(self.peel_last_duration, 0) + 1
        a = self.animator
        a.step(ticks)
        if a.frame is not None:
            self.frame = a.frame
        if name == "peel_out" and a.advanced and a.shown == len(self.anims["peel_out"].steps) - 1:
            # the last frame of the cycle just appeared: the next cycle is 2 ticks quicker (SonicAnimateQuickDash)
            self.peel_last_duration = ((self.peel_last_duration - 2 + 0x80) & 0xFF) - 0x80
        if a.chained:                                   # `$FD, anim`: the script chose the next animation
            self.anim = a.name
            self.next_anim = a.name
            self.status &= ~ST_PUSH

    # ------------------------------------------------------------------------------------------
    def _animate_walk_run(self):
        """SonicAnimateRollingAlone: walk / run, picked by speed, rotated by the ground angle."""
        d0 = self.angle
        if 0 < d0 < 0x80:                              # `bmi/beq` skip, else subq #1
            d0 -= 1
        if not self.status & 1:                        # facing right: reverse the angle
            d0 = ~d0 & 0xFF
        d0 = (d0 + 0x10) & 0xFF
        flip = 3 if d0 & 0x80 else 0                   # past the ceiling: mirror both ways
        self.render_flags = (self.render_flags & ~3) | ((self.status & 1) ^ flip)
        row = ((d0 >> 4) & 6) >> 1                     # 0 flat, 1 = 45 deg, 2 = 90 deg, 3 = ceiling

        speed = abs(self.inertia)
        if speed >= 0xA00 and row == 0:
            base = "super_run"
        elif speed >= 0x600:
            base = "run" + ROW_SUFFIX[row]
        else:
            base = "walk" + ROW_SUFFIX[row]
        if speed >= 0x600:                             # running (or faster): the dust leaves a puff every 4 frames
            self.dust.running(self.angle, self.render_flags & 1)
        else:
            self.dust.not_running()
        anim = self.anims[base]
        if self.cycle >= len(anim.steps):              # end of the cycle: start again
            self.cycle = 0
        self.frame = anim.steps[self.cycle][0]
        self.anim_timer -= 1
        if self.anim_timer < 0:
            self.anim_timer = max(0, 0x800 - speed) >> 8      # faster = shorter frames
            self.cycle += 1

    def _animate_roll(self):
        self.anim_timer -= 1
        if self.anim_timer >= 0:
            return
        speed = min(abs(self.inertia), 0x400)
        self.anim_timer = (0x400 - speed) >> 8
        self.render_flags = (self.render_flags & ~3) | (self.status & 1)
        anim = self.anims["roll"]
        if self.script_index >= len(anim.steps):
            self.script_index = 0
        self.frame = anim.steps[self.script_index][0]
        self.script_index += 1

    def _animate_push(self):
        self.anim_timer -= 1
        if self.anim_timer >= 0:
            return
        anim = self.anims["push"]
        if not self.push_started:                      # first time: just show the first frame for a tick
            self.frame = anim.steps[0][0]
            self.script_index = 0
            self.push_started = True
            return
        self.anim_timer = max(0, 0x800 - abs(self.inertia)) >> 6
        self.render_flags = (self.render_flags & ~3) | (self.status & 1)
        self.frame = anim.steps[self.script_index][0]
        self.script_index += 1
        if self.script_index >= len(anim.steps):       # the script's end marker is next
            self.push_started = False
            self.script_index = 0
