"""Object 11 - the PoshBee (Obj_PoshBee in s2.asm ~50609).  Arid Valley places 4 of them, all subtype 0.

It is a Tonbo with a tail: it flies to and fro exactly like the Tonbo (40 frames left, 41 right, bobbing up and down
by +-$B0), and from its belly hang TWO swinging chains, each ending in a ball.  The bee is an ordinary enemy (jump or
roll into it and it pops).  The links are only drawn.  The two balls have the "hurts you" value $87, but the asm never
adds them to the collision response list, so in the ROM they are harmless - a bug in the hack.  Here they hurt
(config.POSHBEE_BALL_HURTS = False copies the asm).

How the chains work (PoshBeeRunSwingPtfm):
  * the bee makes 17 `ChainPiece` objects when it appears (TreeListSwingingObjs): piece 0 sticks to the bee, pieces 1-11
    are the first chain (10 links and a ball) and pieces 12-16 are the second chain (a link that restarts from piece 0,
    3 links and a ball);
  * every frame the bee walks along the list and puts each piece 8 pixels from the one before it, at an angle it reads
    from the oscillation table (data/misc/OscliatingSwings.bn); every piece reads the table one step further along,
    which is what makes the chain ripple.  The second chain reads it $C steps earlier and mirrors the angle;
  * when the bee is destroyed every piece flies off as flickering debris (Destroyed_PoshBee), each with its own speed.

The wings are the Tonbo's wings (game/objects/tonbo.py), 10 pixels above the middle instead of 4.
"""
import os
import struct

import config
from engine.m68k import s16, calc_sine
from engine.sprites import ObjAnimator
from game.objbase import GameObject
from game.objects import register
from game.objects import common
from game.objects.tonbo import TonBoWings

SPEED = 0x150
COLLISION = 0x0C                          # enemy, hit box size index $C
WING_OFFSET = (-1, -10)                   # Child1_Give_Wings_PoshBee: dc.w -$A = bytes $FF, $F6

# --- the oscillation table: 256 signed words (data/misc/OscliatingSwings.bn) ---------------------------------------
_HERE = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(_HERE, "..", "..", "data", "misc", "OscliatingSwings.bn"), "rb") as _f:
    OSC = struct.unpack(">256h", _f.read(512))


@register(0x11)
class PoshBee(GameObject):
    name = "PoshBee"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/tonbo")
        self.frame = "tonbo_4@1"                              # (palette line 1)
        self.priority = 0x300
        self.width = 0x10
        self.height = 0x26
        self.collision_flags = COLLISION
        self.anim = ObjAnimator(world.assets.animations("objects/tonbo_anims"), "posh")
        self.wings = None
        self.chain = []                                       # the 17 ChainPiece objects, first one first
        self.turn_delay = self.turn_timer = 0                 # objoff_36 / objoff_34
        self.swinger = 0                                      # SmoothGlobalSwinger (objoff_3A): counts frames
        self.code = self.init

    def init(self):
        """Obj_PoshBee: wings, chains, then the same speed set-up as the Tonbo - and carry on with the first frame."""
        self.wings = TonBoWings(self.world, self, WING_OFFSET)
        self.world.objects.add(self.wings)                    # CreateChild1_Normal (this leaves d2 = 2 ...)
        self._make_chain(first_subtype=2)                     # ... which TreeListSwingingObjs then uses as its start value
        if self.subtype == 0:
            wave = 0xB0
            self.turn_delay = 0x28
        else:
            wave = (self.subtype << 6) - 1
            self.turn_delay = wave
        self.turn_timer = self.turn_delay
        self.swing_limit = wave
        self.y_vel = wave
        self.swing_accel = 0x10
        self.swing_down = False
        self.x_vel = SPEED if self.status & 1 else -SPEED
        self.code = self.fly
        self.fly()

    def _make_chain(self, first_subtype):
        """TreeListSwingingObjs with LinkedListSwings: 17 pieces.  Piece i gets subtype d2 and SmoothId d2 + 2 where
        d2 = first_subtype + 2 * i; the kind says which routine the piece starts with."""
        kinds = ["anchor"] + ["link"] * 10 + ["ball"] + ["secondary"] + ["link2"] * 3 + ["ball2"]
        d2 = first_subtype
        previous = None
        for kind in kinds:
            piece = ChainPiece(self.world, self, kind, d2 & 0xFF, d2 + 2)
            self.world.objects.add(piece)
            self.chain.append(piece)
            if previous is not None:
                previous.next = piece
            previous = piece
            d2 += 2

    def fly(self):
        self.turn_timer -= 1
        if self.turn_timer < 0:                               # time to turn round
            self.turn_timer = self.turn_delay
            self.x_vel = s16(-self.x_vel)
            self.status ^= 1
            self.anim.play("posh", restart=True)
        self.anim.step()
        self.frame = self.anim.frame
        if self.anim.advanced:
            self.render_flags = (self.render_flags & ~3) | (self.status & 3)
        self.swing_up_and_down()
        self.move()
        self.run_chain()                                      # bsr.w PoshBeeRunSwingPtfm

    # ---- PoshBeeRunSwingPtfm ---------------------------------------------------------------------
    def run_chain(self):
        chain = self.chain
        anchor = chain[0]
        x_l, y_l = anchor.x_l, anchor.y_l                     # where the first piece is: the first piece hangs from here
        self.swinger = (self.swinger + 1) & 0xFF
        for piece in chain[1:]:
            if piece.subtype & 0x80:                          # the second chain starts again from the first piece
                x_l, y_l = anchor.x_l, anchor.y_l
            smooth = piece.smooth_id
            if piece.link2:                                   # subi.b #$18,d4
                smooth = (smooth & ~0xFF) | ((smooth - 0x18) & 0xFF)
            index = ((2 * self.swinger + smooth) & 0x1FF) >> 1       # CalcUsefulOsilating
            word = (0xC000 + OSC[index]) & 0xFFFF             # move.w #-$200,d5 / lsl.w #5,d5 / add.w (a4),d5
            piece.angle_word = word
            angle = word >> 8                                 # move.b angle(a3),d0 (the high byte of the word)
            if piece.link2:
                angle = (-angle) & 0xFF                       # neg.b d0
            sin, cos = calc_sine(angle)
            piece.x_l = x_l + ((sin << 16) >> 5)              # MoveSprite_CircularSimple_Flexable: 8 pixels from the last one
            piece.y_l = y_l + ((cos << 16) >> 5)
            x_l, y_l = piece.x_l, piece.y_l
        if abs(s16(self.x - self.world.sonic.x)) >= 0x128:    # CheckPlaneoffScreen: too far away - the chain goes, the bee leaves
            for piece in chain:
                piece.code = piece.delete
            self.code = self.mark_gone

    def mark_gone(self):
        """Mark_ChkGone: remember where the bee was and delete it."""
        self.unload()


class ChainPiece(GameObject):
    """One piece of a PoshBee chain.  `kind` is the routine the asm's LinkedListSwings gives it:
    anchor (PreFixChain) / link (ChainsGraphicLoadPosh) / ball (BallsGraphicLoadPosh) /
    secondary (ChainsLinkSecondary) / link2 (ChainsGraphicLoadPosh2) / ball2 (BallsGraphicLoadPosh2)."""
    name = "PoshBeeChain"

    def __init__(self, world, bee, kind, subtype, smooth_id):
        GameObject.__init__(self, world, bee.x, bee.y, subtype)
        self.bee = bee                                        # parent2
        self.next = None                                      # parent3: the next piece of the chain
        self.kind = kind
        self.smooth_id = smooth_id                            # SmoothId (objoff_40)
        self.link2 = 0                                        # PoshBeeLink2 (objoff_2E)
        self.child_dx = self.child_dy = 0                     # $42 / $43
        self.angle_word = 0
        self.sheet = bee.sheet
        self.visible = False                                  # nothing to draw until the first routine has run
        self.code = self.init

    def init(self):
        k = self.kind
        self.link2 = 1 if k in ("link2", "ball2") else 0
        if k == "anchor":
            self.child_dy = 0x12
            self.code = self.follow_bee
        elif k == "secondary":
            self.child_dx = self.child_dy = 2
            self.subtype = (-self.subtype) & 0xFF             # neg.b subtype(a0): marks the start of the second chain
            self.code = self.follow_first_link
        else:
            self.code = self.watch_bee
        ball = k in ("ball", "ball2")
        self.frame = "tonbo_6" if ball else "tonbo_5@1"       # ObjDat3_Chains_Ball (line 0, frame 6) / ObjDat_Chain_Lock (line 1, frame 5)
        self.priority = 0x180 if ball else 0x200
        self.width = self.height = 0x50
        self.collision_data = 0x87 if ball else 0             # the balls have a hurt box in the data ...
        if ball and config.POSHBEE_BALL_HURTS:                # ... but the asm never adds them to the touch list (a bug: see config.py)
            self.collision_flags = self.collision_data
        self.visible = True

    # ---- the routines ----------------------------------------------------------------------------
    def follow_bee(self):                                     # SingularChainDontMove
        if self.bee.status & 0x80:
            return self.destroyed()
        self._stick_to(self.bee)

    def follow_first_link(self):                              # SingularChainDontMove2
        if self.bee.status & 0x80:
            return self.destroyed()
        self._stick_to(self.bee.chain[1])

    def watch_bee(self):                                      # PoshBeeChainScatter
        if self.bee.status & 0x80:
            self.destroyed()

    def _stick_to(self, parent):                              # Refresh_ChildPosition.CustomParent (whole pixels only)
        dx = self.child_dx - 0x100 if self.child_dx & 0x80 else self.child_dx
        dy = self.child_dy - 0x100 if self.child_dy & 0x80 else self.child_dy
        self.x = parent.x + dx
        self.y = parent.y + dy

    # ---- Destroyed_PoshBee / Obj_FlickerMove (game/objects/common.py) -----------------------------------
    def destroyed(self):
        self.collision_flags = 0                              # (flying debris is not on the touch list)
        common.become_debris(self)

    def flicker_move(self):
        common.flicker_move(self)
