"""Object 94 - the Skorp, a scorpion that walks back and forth and stings (Obj_Skorp in s2.asm ~69160).

Arid Valley places 6 of them; the subtype is how long they walk before they turn round ($28, $3C, $32 ...).

It is made of seven objects:

    Skorp          the body.  Walks 0.5 pixels a frame, follows the ground, turns at ledges and walls.  An ordinary enemy:
                   roll or jump into it and it pops.  When Sonic is in front of it, 32-127 pixels away and about level with
                   it, it starts to attack.
    SkorpSegment   six of them (subtype 0, 2 ... 10): the tail.  Each hangs from the one before it, at a distance of 8
                   pixels and an angle of its own; the first one hangs from the body.  The last one (subtype 10) is the
                   stinger: it hurts Sonic whatever he does.

The attack is a choreography between the body and the tail pieces, all of them talking through a few flags on the body:

    attacking   the body sets it when it has seen Sonic, the last tail piece clears it when the tail is hanging again
    wound_up    the last tail piece sets it when the tail has been curled up over the body (every piece waits for it)
    relaxed     the last tail piece sets it when the tail has swung back down

    walking -> (every piece) curl up -> wait for the others -> lash out at where Sonic WAS (each piece goes part of the way
    there: the stinger all of it) -> pause -> come back -> pause -> curl up again -> relax down -> walking

If the body is destroyed (or leaves, because Sonic is far away) the tail disappears with it.
"""
from engine.m68k import calc_sine, s8, s16
from game.objbase import GameObject
from game.objects import register, common

COLLISION_BODY = 6                      # enemy, hit box index 6
COLLISION_STINGER = 0x87                # harmful, hit box index 7
WALK_SCRIPT = (9, 1, 0, 1, 2, 0xFC)     # byte_8EA60: delay, frames ..., "restart"
TAIL_PIECES = 6

# angles of the tail pieces (index = subtype / 2)
HANGING = (0, 0x90, 0xA0, 0xB0, 0xB8, 0xC0)        # byte_8E992 / byte_8E952: where each piece hangs
CURLED = (0, 0x68, 0x58, 0x48, 0x38, 0x38)         # byte_8E862: where each piece goes when it winds up
# how much of the way to Sonic's old position each piece lashes out (16.16 fractions; the stinger goes all the way)
REACH = {0: 0x3333, 2: 0x3333, 4: 0x6666, 6: 0x9999, 8: 0xCCCC}


@register(0x94)
class Skorp(GameObject):
    name = "Skorp"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/skorp")
        self.map_frame = 0
        self.frame = "skorp_0"
        self.priority = 0x180
        self.width, self.height = 0x10, 0x14
        self.collision_flags = COLLISION_BODY
        self.y_radius = 0xB
        self.raw_index = 0                  # $23 / $24: Animate_RawNoSST's place in the script and its countdown
        self.raw_timer = 0
        self.wait = 0                       # $2E: frames until it turns round
        self.wait_back = 0                  # $3A: ... and the time it walks the other way (about twice as long)
        self.attacking = False              # $38 bit 1
        self.wound_up = False               # $38 bit 3
        self.relaxed = False                # $38 bit 2
        self.target_x = self.target_y = 0   # $3E / $40: where Sonic was when the attack began
        self.tail = []
        self.stage = self.st_init
        self.code = self.run

    # ------------------------------------------------------------------------------------------
    def run(self):
        """Obj_Skorp: the routine, then Sprite_CheckDeleteTouchNoUpdate."""
        self.stage()
        if abs(s16(self.x - self.world.sonic.x)) >= 0x128:
            if self.layout is not None:
                self.layout.loaded = False          # MacroMarkObjNoUpdate: it comes back at its original place
            self.status |= 0x80                     # the tail sees this and goes too
            self.collision_flags = 0                # (it did not add itself to the touch list this frame)
            self.code = self.delete

    def st_init(self):
        """loc_8E670"""
        self.stage = self.st_seek
        self.x_vel = 0x80 if self.render_flags & 1 else -0x80
        n = (self.subtype - 1) & 0xFFFF
        self.wait = s16(n)
        self.wait_back = s16(n * 2 + 1)
        prev = self
        for i in range(TAIL_PIECES):                # CreateChild4_LinkListRepeated
            piece = SkorpSegment(self.world, self, i * 2, prev)
            self.world.objects.add(piece, after=self)
            self.tail.append(piece)
            prev = piece

    def sees_sonic(self):
        """Is Sonic in front of it (it faces left unless mirrored), 32-127 pixels away and less than $28 above or below?"""
        sonic = self.world.sonic
        sonic_right = s16(self.x - sonic.x) < 0
        dx, dy = abs(s16(self.x - sonic.x)), abs(s16(self.y - sonic.y))
        facing_away = bool(self.render_flags & 1) != sonic_right        # (sne d4 / not.b d4 / tst.b d4)
        return not facing_away and 0x20 <= dx < 0x80 and dy < 0x28

    def st_seek(self):
        """loc_8E6B8: look for Sonic; if he is in front, attack; otherwise walk."""
        if self.sees_sonic():
            sonic = self.world.sonic
            self.stage = self.st_stung                                  # loc_8E718: routine 4
            self.attacking = True
            self.target_x, self.target_y = sonic.x, sonic.y
            return
        self.map_frame = common.animate_raw(self, WALK_SCRIPT, self.map_frame)      # Animate_RawNoSST
        self.frame = "skorp_%d" % self.map_frame
        self.move()                                                     # MoveSprite2
        if self.floor_step():                                           # ObjHitFloor2_DoRoutine
            return
        self.wait -= 1                                                  # Obj_Wait
        if self.wait < 0:
            self.turn_round()

    def floor_step(self):
        """ObjHitFloor2_DoRoutine: look where the next step would land.  Within a step of level (-1 .. $B) it follows the
        ground; any other answer (a ledge or a wall) makes it turn round, and then this returns True."""
        ahead = ((self.x_l + (s16(self.x_vel) << 8)) & 0xFFFFFFFF) >> 16
        d1, _ = self.world.collision.obj_floor(ahead, self.y, self.y_radius)
        if -1 <= d1 < 0xC:
            self.y += d1
            return False
        self.turn_round()
        return True

    def turn_round(self):
        """loc_8E706"""
        self.x_vel = s16(-self.x_vel)
        self.render_flags ^= 1                                          # bchg #0,render_flags
        self.wait = self.wait_back

    def st_stung(self):
        """loc_8E732: the tail is doing the attack; wait till it says it is over."""
        if self.attacking:
            return
        self.stage = self.st_seek

    def debug_text(self):
        return "Skorp %02X (%04X,%04X) %s" % (self.subtype, self.x & 0xFFFF, self.y & 0xFFFF,
                                              "attacking" if self.attacking else "walking")


# ----------------------------------------------------------------------------------------------------
class SkorpSegment(GameObject):
    """One piece of the tail (loc_8E744).  `prev` is the piece it hangs from (the body for the first one)."""
    name = "SkorpSegment"

    def __init__(self, world, body, subtype, prev):
        GameObject.__init__(self, world, body.x, body.y, subtype, 0)
        self.body = body
        self.prev = prev                              # parent3 ($46)
        self.sheet = body.sheet
        self.map_frame = 3
        self.frame = "skorp_3"
        self.priority = 0x180
        self.width, self.height = 0x10, 0x14
        self.collision_flags = 0
        self.ang = 0                                  # $3C: the direction from the piece before it
        self.callback = None                          # $34
        self.timer = 0                                # $2E
        self.wiggle_timer = 0                         # $3B
        self.wiggle_dir = 0                           # $38 bit 0
        self.stage = self.st_init
        self.code = self.run

    # ------------------------------------------------------------------------------------------
    def run(self):
        self.stage()
        if self.body.status & 0x80:                   # loc_8E772: Go_Delete_Sprite
            self.status |= 0x80
            self.collision_flags = 0
            self.code = self.delete

    def st_init(self):
        """loc_8E78C: (and straight on into the next routine, in the same frame)"""
        if self.subtype == 0:
            self.child_dx, self.child_dy = 8, -0x10   # the first piece sits on the body's back
        if self.subtype == 0xA:                       # the stinger
            self.map_frame = 4
            self.frame = "skorp_4"
            self.collision_flags = COLLISION_STINGER
        self.ang = HANGING[self.subtype >> 1]
        self.stage = self.st_hang
        self.st_hang()

    def circle(self):
        """MoveSprite_CircularSimpleCheckFlip with d2 = 5: sit 8 pixels from the piece before, in the direction `ang`
        (mirrored when that piece is)."""
        sin_, cos_ = calc_sine(self.ang)
        dx = (sin_ << 16) >> 5
        dy = (cos_ << 16) >> 5
        if self.prev.render_flags & 1:
            dx = -dx
        self.x_l = self.prev.x_l + dx
        self.y_l = self.prev.y_l + dy

    def copy_flip(self):
        """Change_FlipXUseParent"""
        self.render_flags = (self.render_flags & ~1) | (self.prev.render_flags & 1)

    # ---- routine 2: hanging from the one before (loc_8E7D4) -------------------------------------
    def st_hang(self):
        self.copy_flip()
        if self.subtype == 0:                         # loc_8E7F8: the first one is fixed to the body
            common.refresh_child_position(self, self.prev, self.child_dx, self.child_dy)
            self.y -= self.prev.map_frame             # and bobs with the body's walk
            return
        body = self.body
        if body.attacking:                            # loc_8E80E: start to curl up
            self.stage = self.st_curl
            self.callback = self.go_lash
            body.relaxed = False                      # andi.b #-$D,$38(a1)
            body.wound_up = False
            return
        self.wiggle()                                 # sub_8EA1C
        self.circle()

    def wiggle(self):
        """sub_8EA1C: the tail sways a little - one step every second frame, the other way every 16 frames."""
        self.wiggle_timer = (self.wiggle_timer - 1) & 0xFF
        if s8(self.wiggle_timer) < 0:
            self.wiggle_timer = 0x10
            self.wiggle_dir ^= 1
        if self.wiggle_timer & 1:
            return
        self.ang = (self.ang + (1 if self.wiggle_dir else -1)) & 0xFF

    # ---- routine 4: curl up over the body (loc_8E828) ----------------------------------------------
    def st_curl(self):
        index = self.subtype >> 1
        goal = CURLED[index]
        ang = (self.ang - 8) & 0xFF
        if not ang > goal:                            # arrived
            self.stage = self.st_wait_all
            ang = goal
            if index == 5:
                self.body.wound_up = True
        self.ang = ang
        self.circle()

    # ---- routine 6: wait until the last piece has arrived (loc_8E868) ------------------------------
    def st_wait_all(self):
        if self.body.wound_up:
            self.callback()

    def go_lash(self):                                # loc_8E87C
        self.stage = self.st_lash

    # ---- routine 8: swing forward (loc_8E88C) -------------------------------------------------------
    def st_lash(self):
        ang = (self.ang + 0x10) & 0xFF
        if s8(ang) < 0:                               # past the top: now it flies at Sonic's old position
            self.stage = self.st_fly_out
            self.timer = 0xF
            self.callback = self.pause_out
            self.aim()
            ang = 0x80
        self.ang = ang
        self.circle()

    def aim(self):
        """sub_8E9A4: a speed that takes this piece part of the way to where Sonic was in about 16 frames."""
        body = self.body
        dx = s16(body.target_x - self.x)
        dy = s16(body.target_y - self.y)
        left, up = dx < 0, dy < 0
        dx, dy = abs(dx), abs(dy)
        reach = REACH.get(self.subtype)
        if reach is not None:
            dx = (dx * reach) >> 16
            dy = (dy * reach) >> 16
        vx = s16((dx & 0xFFFF) << 4)
        vy = s16((dy & 0xFFFF) << 4)
        self.x_vel = s16(-vx) if left else vx
        self.y_vel = s16(-vy) if up else vy

    # ---- routines $C / $A / $E: out, pause, back (loc_8E8BE, loc_8E8C4) ------------------------------
    def st_fly_out(self):
        self.move()
        self.st_wait()

    def st_fly_back(self):
        self.move()
        self.st_wait()

    def st_pause(self):
        self.st_wait()

    def st_wait(self):                                # Obj_Wait
        self.timer -= 1
        if self.timer < 0:
            self.callback()

    def pause_out(self):                              # loc_8E8CA
        self.stage = self.st_pause
        self.timer = 0xF
        self.callback = self.turn_back

    def turn_back(self):                              # loc_8E8E0
        self.stage = self.st_fly_back
        self.x_vel = s16(-self.x_vel)
        self.y_vel = s16(-self.y_vel)
        self.timer = 0xF
        self.callback = self.curl_again

    def curl_again(self):                             # loc_8E8FE: curl up once more, then relax
        self.stage = self.st_curl
        self.callback = self.go_relax
        self.body.wound_up = False

    def go_relax(self):                               # loc_8E884
        self.stage = self.st_relax

    # ---- routine $10: swing down to hang again (loc_8E918) --------------------------------------------
    def st_relax(self):
        index = self.subtype >> 1
        goal = HANGING[index]
        ang = (self.ang + 8) & 0xFF
        if not ang < goal:
            self.stage = self.st_finish
            ang = goal
            if index == 5:
                self.body.relaxed = True
        self.ang = ang
        self.circle()

    # ---- routine $12: wait for the last piece (loc_8E958) -----------------------------------------------
    def st_finish(self):
        body = self.body
        if not body.relaxed:
            return
        self.stage = self.st_hang
        body.attacking = False
        self.wiggle_timer = 0
        self.wiggle_dir = 0
