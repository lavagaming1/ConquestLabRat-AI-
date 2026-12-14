"""Object 08 - Sonic's dust (Obj08 in s2.asm ~43907): the cloud under a spin dash (or a peel-out) and the little puffs that
skidding and running leave behind.  (In Sonic 2 the same object is also the water splash.  Arid Valley has no water, so that
part is not ported.)

Sonic owns ONE of these, in a slot of its own: the asm's `Sonic_Dust`, made when the level starts
(`move.l #Obj08,(Sonic_Dust).w`).  Sonic's code does not create or delete it, it only flips a few of its variables - which is
why this file keeps the asm's names for them:

    routine     0 = set-up (runs once), 2 = normal, 4 = delete, 6 = "skid check": Sonic is skidding or running fast
    anim        what it is asked to show: "null" = nothing, "dash" = the spin dash cloud, "skid" = one puff.
                (the asm's anim 0 / 2 / 3; ObjAnimator remembers which one is really playing in `anim.prev`, the asm's next_anim)
    dust_flag   objoff_48: not 0 while Sonic runs (-$A: he faces right, $A: he faces left).  It is how far the puffs are placed
                from him.  Sonic's animation code sets it every frame he runs and clears it when he does anything else.
    angle1      angle+1(a0): Sonic's ground angle, copied by his animation code, used to put the puffs on the slope
    skid_timer  objoff_36: counts 3, 2, 1, 0 - a puff is made every fourth frame

What it does, mode by mode (this is `Obj08_Main`, which picks the mode by `anim`):

    "dash"   Obj08_MdSpindashDust:  follows Sonic's position and facing while he charges (spindash_flag), and shows the
             animation.  It gives up when he is hurt / dead, when he is drowning, or when the charge is over.
    "skid"   Obj08_MdSkidDust:      this is one puff.  It stays where it was made, plays its 4 pictures (4 ticks each) and
             deletes itself (the animation's $FC end code makes `routine` 4).
    routine 6   Obj08_CheckSkid:    the Sonic_Dust object itself, while Sonic runs or skids.  It draws nothing (Sonic sets its
             picture to the empty frame $15) - it only makes a new puff every 4 frames at Sonic's feet, until Sonic stops doing
             either; then it goes back to routine 2.

Things copied from the asm that look odd:
  * a running Sonic gets his puffs 10 pixels IN FRONT of him (x - (-$A) when facing right): he runs over them and leaves them behind;
  * the spin dash cloud takes Sonic's "in front of the foreground" bit only in the first frame of the charge;
  * the puffs ask for their picture from the dust's tile slot (frame $15's art), which the spin dash cloud overwrites; the art
    here is baked into the pictures, so a puff that is still on screen when a spin dash starts does not turn into a bit of
    cloud like it would on the console.
"""
from engine.m68k import calc_sine
from engine.sprites import ObjAnimator
from game.objbase import GameObject

PRIORITY_CLOUD = 0x80                 # MacroSetDisplayOb 0,$80: in front of Sonic (his is $100)
PRIORITY_PUFF = 0x200                 # MacroSetDisplayObChild 0,$200: behind him
SKID_INTERVAL = 3                     # objoff_36 is reloaded with this: a puff every 4 frames
MIN_AIR = 0xC                         # below this Sonic is drowning: no dust


class Dust(GameObject):
    name = "Dust"
    obj_id = 0x08

    def __init__(self, world, sonic, puff=False):
        GameObject.__init__(self, world, sonic.x, sonic.y)
        self.sonic = sonic                                    # parent(a0) = MainCharacter
        self.sheet = world.assets.sheet("objects/dust")
        self.anim = ObjAnimator(world.assets.animations("objects/dust_anims"), "null")
        self.routine = 0                                      # 0 Obj08_Init, 2 Obj08_Main, 4 delete, 6 Obj08_CheckSkid
        self.skid_timer = 0                                   # objoff_36
        self.dust_flag = 0                                    # objoff_48
        self.angle1 = 0                                       # angle+1
        self.priority = PRIORITY_CLOUD
        self.width = 0x10
        self.frame = "blank"
        if puff:
            self._become_puff()
        else:
            self.draw_slot = 0.5                              # made at level start: first of its layer, in front of a shield
        self.code = self.run

    def _become_puff(self):
        """What Obj08_SkidDust gives the object it makes: it starts in routine 2 (no set-up), shows the skid animation,
        and is not mirrored."""
        self.routine = 2
        self.anim.play("skid")
        self.status = 0
        self.priority = PRIORITY_PUFF
        self.width = 4

    # ------------------------------------------------------------------------------------------
    # what Sonic's code does to this object (each one is a line or two of ObjSonic.asm)
    # ------------------------------------------------------------------------------------------
    def spin_dash(self):
        """Sonic_CheckSpindash (spin dash and peel-out): `move.b #2,(Sonic_Dust+anim).w`."""
        if self.sonic.air_left >= MIN_AIR:                    # (a drowning Sonic makes no dust)
            self.anim.play("dash")

    def spin_dash_over(self):
        """SpinDashOrPeelAct: `move.b #0,(Sonic_Dust+anim).w`."""
        self.anim.play("null")

    def skid(self):
        """Sonic_MoveLeft / Sonic_MoveRight, the moment the skid starts: routine 6, `mapping_frame` $15 (the empty picture, so the
        object itself is not drawn - and its art is the puffs'), and no running offset."""
        if self.sonic.air_left >= MIN_AIR:
            self._start_skid_check(0)

    def running(self, angle, facing_left):
        """Sonic_Animate, while the walk / run script runs at running speed: the same, and the puffs are placed 10 pixels from
        Sonic - the sign says which way he faces - on his slope."""
        self.angle1 = angle & 0xFF
        self._start_skid_check(0xA if facing_left else -0xA)

    def not_running(self):
        """`move.w #0,(Sonic_Dust+objoff_48).w`: Sonic jumps / changes his animation / walks slowly / enters a door."""
        self.dust_flag = 0

    def _start_skid_check(self, flag):
        self.routine = 6
        self.frame = "blank"
        self.dust_flag = flag

    # ------------------------------------------------------------------------------------------
    # the routines
    # ------------------------------------------------------------------------------------------
    def run(self):
        """Obj08: jump to the routine."""
        r = self.routine
        if r == 0:
            self.init()
        elif r == 2:
            self.main()
        elif r == 4:
            self.delete()                                     # BranchTo16_DeleteObject
        elif r == 6:
            self.check_skid()

    def init(self):
        """Obj08_Init: set up, then carry on with Obj08_Main in the same frame."""
        self.routine = 2
        self.main()

    def main(self):
        """Obj08_Main: what to do depends on `anim`.  (Display mode 1, the water splash, is not ported.)"""
        want = self.anim.anim
        if want == "dash":
            self.mode_spin_dash()
        elif want == "skid":
            self.mode_skid()
        else:
            self.display()

    def mode_spin_dash(self):
        """Obj08_MdSpindashDust"""
        s = self.sonic
        if s.air_left < MIN_AIR or s.hurt_or_dead or not s.spindash_flag:
            return self.reset_mode()
        self.x, self.y = s.x, s.y                             # (a sidekick's dust sits 4 pixels higher: there is none here)
        self.status = s.status & 1
        if self.anim.prev in (None, "null"):                  # tst.b next_anim: the first frame of this animation
            self.high_priority = s.high_priority              # the cloud is in front of the loops when Sonic is
        self.display()

    def mode_skid(self):
        """Obj08_MdSkidDust"""
        if self.sonic.air_left < MIN_AIR:
            return self.reset_mode()
        self.display()

    def display(self):
        """Obj08_Display: AnimateSprite (the art is baked into the pictures: Obj08_LoadDustOrSplashArt has nothing to do)."""
        a = self.anim
        a.step()
        if a.advanced:                                        # a new picture: AnimateSprite sets `mapping_frame` and copies the
            self.frame = a.frame                              # facing from `status` - and does nothing else, so a picture that
            self.render_flags = (self.render_flags & ~3) | (self.status & 3)      # Sonic's code set meanwhile (the empty one) stays
        if a.finished:                                        # the script's $FC end code: addq.b #2,routine
            self.routine += 2

    def reset_mode(self):
        """Obj08_ResetDisplayMode: back to showing nothing.  (Nothing else happens in this frame: the picture stays as it was.)"""
        self.anim.play("null")

    def check_skid(self):
        """Obj08_CheckSkid"""
        s = self.sonic
        if self.dust_flag == 0 and s.anim != "stop":          # not running, not skidding (cmpi.b #AniIDSonAni_Stop,anim(a2))
            self.routine = 2
            self.skid_timer = 0
            return
        # Obj08_SkidDust
        self.skid_timer = (self.skid_timer - 1) & 0xFF        # subq.b #1,objoff_36 / bpl
        if self.skid_timer & 0x80:
            self.skid_timer = SKID_INTERVAL
            self.make_puff()

    def make_puff(self):
        """Make a puff (SingleObjLoad: the lowest free slot, which is after this object, so it runs in this very frame).

        Position: the asm calls CalcSine with Sonic's slope angle, d0 = sine, d1 = cosine, and
            y = Sonic's y + cos / 16        (down to his feet, along the slope's normal)
            x = Sonic's x - (offset + sin / 64)
        where `offset` is `dust_flag`: 0 when he skids, -$A / $A when he runs."""
        s = self.sonic
        sin, cos = calc_sine(self.angle1)
        puff = Dust(self.world, s, puff=True)
        puff.x = s.x - (self.dust_flag + (sin >> 6))
        puff.y = s.y + (cos >> 4)
        puff.render_flags = self.render_flags                 # (its first picture replaces the facing bits with `status` = 0)
        puff.high_priority = s.high_priority                  # `tst.w art_tile(a2)` / `ori.w #high_priority`
        self.world.objects.add(puff)

    def debug_text(self):
        return "Dust r%d %s flag %d (%04X,%04X)" % (self.routine, self.anim.anim, self.dust_flag, self.x & 0xFFFF, self.y & 0xFFFF)
