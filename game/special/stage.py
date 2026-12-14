"""The rules of the special stage: the rotating maze, Sonic (Obj09 in s2.asm) and everything he touches.  No graphics and no pygame in here.

The stage of this hack is the Sonic 1 special stage ported into Sonic 2's engine: a maze of 24 x 24 pixel cells that turns around Sonic, who is
always in the middle of the picture.  The maze is a 128 x 128 byte map (the asm's RAM+$3000); the 64 x 64 maze of the stage is put in the middle
of it, so the walls around it are empty space.  A cell is one byte:

    0 nothing    1-$24 walls (their colours change)    $25 bumper      $27 GOAL      $28 1UP      $29 UP block   $2A DOWN block   $2B R block
    $2C solid    $2D-$30 glass     $3A ring     $3B-$40 emeralds     $41 ghost block     $4A ghost switch     $42-$49 sparks of things you took
    $4B and more: not drawn, but solid

How a frame goes (SS_loop in s2.asm; `SpecialStage.step` does the same in the same order):

    objects: Sonic (Obj09), the slot machine's cage
    the level-inactive flag ends the stage
    ScreenEvents: the clouds and the picture of the machine scroll
    Animate_Palette: the fade in, 22 frames
    ChangeRingFrame, SS_AniWallsRings, SS_AniItems: the animations of rings, walls, goal and the things you touched
    Slots_CycleOptions: the slot machine

and then S1SS_ShowLayout draws (game/special/view.py).  Everything that is a number in the asm is a number here, with the asm's label in the comment.
"""
from audio import ids
from engine import m68k
from game import input as pad
from game.sound import Sound

MAP_W = 0x80                       # the map is 128 cells wide ...
MAP_CELLS = 0x4000                 # ... and 128 high
MAZE_AT = 0x1020                   # the 64 x 64 maze starts 32 rows and 32 cells into the map (Chunk_Table+$1020+$3000)
MAZE_W = 0x40
CELL = 0x18                        # a cell is 24 pixels
STAGE_INDEX = 1                    # S1SS_Load: `moveq #1,d0` - the ROM always loads the second maze (S1SS_LayoutIndex index 1)
STAGE_COUNT = 6                    # the ROM has six mazes (S1SS_1 ... S1SS_6: data/ss/stage1.bin ... stage6.bin); the hack only ever loads one
ITEM_ENTRIES = 0x4E                # the item table has $4E entries (moveq #$4D,d1) for cell values 1 ... $4E
SLOT_COUNT = 0x20                  # SS_AniItems: 32 things that can be animating at once
EXIT_SPIN_END = 0x1800             # loc_4BC1E: the stage speeds up its turning until SStage_scalar_index_1 gets here
EXIT_WAIT = 0x3C                   # ... and then keeps going for 60 more frames

# the kinds of animation slot (the asm stores the number times 4, and SS_AniIndex is a table of longs)
ANI_NONE, ANI_RING, ANI_BUMPER, ANI_1UP, ANI_REVERSE, ANI_EMERALD, ANI_GLASS = range(7)

SS_ANI_RING = (0x42, 0x43, 0x44, 0x45, 0, 0)                          # SS_AniRingData
SS_ANI_BUMP = (0x32, 0x33, 0x32, 0x33, 0, 0)                          # SS_AniBumpData
SS_ANI_1UP = (0x46, 0x47, 0x48, 0x49, 0, 0)                           # SS_Ani1UpData
SS_ANI_REV = (0x2B, 0x31, 0x2B, 0x31, 0, 0)                           # SS_AniRevData
SS_ANI_EMER = (0x46, 0x47, 0x48, 0x49, 0, 0)                          # SS_AniEmerData
SS_ANI_GLASS = (0x4B, 0x4C, 0x4D, 0x4E, 0x4B, 0x4C, 0x4D, 0x4E, 0, 0)    # SS_AniGlassData

# the cells that are not solid: nothing, a 1UP, and $3A - $4A (rings, emeralds, the ghost block and its switch, the sparks) - sub_4BDA2
def passable(v):
    return v == 0 or v == 0x28 or 0x3A <= v < 0x4B


def s16(v):
    v &= 0xFFFF
    return v - 0x10000 if v & 0x8000 else v


def u16(v):
    return v & 0xFFFF


def u32(v):
    return v & 0xFFFFFFFF


def s32(v):
    v &= 0xFFFFFFFF
    return v - 0x100000000 if v & 0x80000000 else v


class Slot:
    """One of the 32 slots of SS_AniItems (8 bytes in the asm: the kind, the timer, the frame, and the address of the cell it animates)."""
    __slots__ = ("kind", "timer", "frame", "cell", "value")

    def __init__(self):
        self.clear()

    def clear(self):
        self.kind = ANI_NONE
        self.timer = 0
        self.frame = 0
        self.cell = 0
        self.value = 0                 # glass: what the cell becomes when the animation is over (byte 4 of the slot)


class SpecialStage:
    def __init__(self, data, stage=STAGE_INDEX, sound=None, rings=0, extra_life_flags=0, lives=3, continues=0, centre=(160, 112), emeralds=(),
                 vint_base=0, rng_seed=0):
        self.data = data
        self.sound = sound if sound is not None else Sound()
        self.vint_base = vint_base                 # V_int_run_count when the stage starts (the slot machine uses the frame counter for its dice)
        self.rng_seed = rng_seed                   # RNG_seed: Random_Number (the slot machine's dice, too)
        self.scalar_index_2 = 0                    # SStage_scalar_index_2: counts the frames of a payout (the spikes' sound)
        self.centre = centre                       # where Sonic is on the screen: the camera keeps him there ($A0, $70 in the asm)
        self.stage = stage
        self.frame = 0

        # ---- S1SS_Load: the maze, the item table, the start place ----------------------------------------------------------------------
        self.cells = bytearray(MAP_CELLS)
        maze = data.stages[stage]
        for row in range(MAZE_W):
            self.cells[MAZE_AT + row * MAP_W: MAZE_AT + row * MAP_W + MAZE_W] = maze[row * MAZE_W:(row + 1) * MAZE_W]
        self.item_frame = [0] * (ITEM_ENTRIES + 1)       # the frame word of an item (index = cell value; the asm's entries at Chunk_Table+$7000+8v)
        self.item_art = [0] * (ITEM_ENTRIES + 1)         # its art word: tile, palette line, priority
        self.item_map = [None] * (ITEM_ENTRIES + 1)
        for v, item in enumerate(data.items[:ITEM_ENTRIES], 1):
            self.item_map[v] = item["map"]
            self.item_frame[v] = item["frame"]
            self.item_art[v] = item["art"]
        self.emeralds = list(emeralds)                 # Emerald_count / the numbers of the emeralds he has (from the stages before this one)
        for number in self.emeralds:                   # S1SS_Load would load the maze again, for ever, when the emerald with the stage's own
            self.remove_item(0x3B + number)            # number is already his (the hack's `moveq #1,d0` never moves on): here it is just not in the maze
        self.slots = [Slot() for _ in range(SLOT_COUNT)]
        sx, sy = data.start_locations[stage]

        # ---- Sonic (Obj09) ---------------------------------------------------------------------------------------------------------------
        self.x_l = u32(sx << 16)                   # x_pos / y_pos: pixels in the high word, the fraction below
        self.y_l = u32(sy << 16)
        self.x_vel = 0
        self.y_vel = 0
        self.inertia = 0
        self.status = 0                            # bit 0: facing left, bit 1: in the air (status = $2A in this hack's objects)
        self.hit_item = 0                          # $30(a0): the last solid thing the collision test found this frame ...
        self.hit_cell = 0                          # ... and $32(a0): its place in the map (the asm keeps the address one past it)
        self.timer_updown = 0                      # $36: UP / DOWN blocks work once every 30 frames
        self.timer_reverse = 0                     # $37: the same for the R block
        self.ground_grace = 0                      # $3A: 4 frames in which he still counts as on the ground after he left it
        self.walls_interact = 0                    # WallsInteract ($46): 1 = he has been in a ghost block, 2 = and touched the switch
        self.object_control = 0                    # $2E: the slot machine's cage has him
        self.routine = 0                           # 0 not started, 2 playing, 4 the stage spins faster, 6 the last second
        self.exit_timer = 0                        # $38
        self.roll_timer = 0                        # his rolling animation (Sonic_Animate: Roll)
        self.roll_count = 0

        # ---- the stage's own variables -------------------------------------------------------------------------------------------------------
        self.angle = 0                             # Stat_table: the angle of the maze (the high byte is the angle, 256 = a full turn)
        self.scalar = 0x40                         # SStage_scalar_index_1: how fast the maze turns (R blocks make it negative)
        self.cam_x = 0                             # Camera_X_pos / Camera_Y_pos
        self.cam_y = 0
        self.level_inactive = False                # Restart_level_flag / Level_Inactive_flag: the stage is over
        self.finished = False
        self.ring_count = rings                    # Ring_count
        self.extra_life_flags = extra_life_flags   # Extra_life_flags
        self.rings_collected = 0
        self.lives = lives                         # Life_count
        self.continues = continues                 # Continue_count
        # the counters of the animations (RAM variables of the asm)
        self.rings_counter = 0                     # Rings_anim_counter / Rings_anim_frame
        self.rings_frame = 0
        self.pepper_timer = 0                      # Slot_machine_peppermint_frame_timer / _frame: GOAL, UP, DOWN
        self.pepper_frame = 0
        self.diamonds_timer = 0                    # Diamonds_AnimTimer / DiamondsFrame: the glass
        self.diamonds_frame = 0
        self.walls_timer = 0                       # SS_Walls_Timer / SS_Walls_Frame: the colours of the walls
        self.walls_frame = 0

        # ---- the picture behind the maze (ScreenEvents) --------------------------------------------------------------------------------
        self.cloud1 = 0                            # BGCloudVelType1 / 2: the position of the clouds, 16.16 numbers
        self.cloud2 = 0
        self.bg_y = 0                              # Camera_Y_pos_BG_copy / Camera_X_pos_BG_copy
        self.bg_x = 0
        self.fg_x = 0x580                          # _unkEE98 / _unkEE9C: where the machine's picture is scrolled to (starts at $580, the middle of its layout)
        self.fg_y = 0x580
        self.events_bg = [0, 0]                    # Events_bg+0 / +2: where the cage is on the screen's map (the cage writes it every frame)

        # ---- the palette (Pal_FillBlack, Animate_Palette) ------------------------------------------------------------------------------
        self.target_palette = list(data.palette[:64])
        self.palette = list(data.palette[:64])
        for i in range(16, 64):                    # Palette_fade_info $202F: colours 16-63 start black ...
            self.palette[i] = 0
        self.fade_timer = 0x16                     # ... and fade in during Palette_fade_timer = $16 frames
        self.palette_version = 0

        self.init_sonic()
        from game.special import slots             # (slots.py needs the numbers of this file)
        words = [w for pair in data.slot_machine_locations for w in pair]
        # LoadSlotMechine: `moveq #1,d0 / add.w d0,d0 / lea SS_SlotMechine_Locs(pc,d0.w),a2` - the table has two words a place, and the ROM starts
        # reading it TWO BYTES in, so the cage of the ROM's maze (1) is at ($430, $580), not at the ($580, $600) the table has for it.  Kept.
        if stage == STAGE_INDEX:
            cage_x, cage_y = words[1], words[2]
        else:
            cage_x, cage_y = data.slot_machine_locations[stage]
        self.cage = slots.Cage(self, cage_x, cage_y)

    # ------------------------------------------------------------------------------------------------------------------------------------
    # the map
    # ------------------------------------------------------------------------------------------------------------------------------------
    def cell(self, index):
        """The byte of the map at `index` (row * 128 + column).  Outside the 16 KB of the map the asm would read other memory; here it is empty."""
        return self.cells[index] if 0 <= index < MAP_CELLS else 0

    def remove_item(self, value):
        """Takes every cell with this value out of the maze."""
        for row in range(MAZE_W):
            base = MAZE_AT + row * MAP_W
            for col in range(MAZE_W):
                if self.cells[base + col] == value:
                    self.cells[base + col] = 0

    @property
    def vint(self):
        """V_int_run_count: one per frame."""
        return (self.vint_base + self.frame) & 0xFFFFFFFF

    @property
    def x(self):
        return u16(self.x_l >> 16)

    @property
    def y(self):
        return u16(self.y_l >> 16)

    # ------------------------------------------------------------------------------------------------------------------------------------
    # one frame
    # ------------------------------------------------------------------------------------------------------------------------------------
    def step(self, held, pressed):
        """One pass of SS_loop with this frame's pad (`held` and `pressed` are the bytes of game/input.py)."""
        self.frame += 1
        self.held, self.pressed = held, pressed
        self.sonic_object()
        if self.cage is not None:
            self.cage.update(self)
        if self.level_inactive:                    # tst.w (Level_Inactive_flag).w / bne.w ExitSS
            self.finished = True
            return
        self.screen_events()
        self.animate_palette()
        self.change_ring_frame()
        self.ani_walls_rings()
        self.ani_items()
        if self.cage is not None:
            self.cage.cycle_options(self)

    # ------------------------------------------------------------------------------------------------------------------------------------
    # Sonic: Obj09
    # ------------------------------------------------------------------------------------------------------------------------------------
    def init_sonic(self):
        """loc_4B9CE / loc_4BA32: his first frame.  He rolls (radii 14 and 7); the maze starts turning at $40; rings and extra life flags come in."""
        self.routine = 2
        self.angle = 0
        self.scalar = 0x40

    def sonic_object(self):
        """Obj09 (the object's routine; the camera follows him at the end, loc_4B97C)."""
        if self.routine == 2:
            self.sonic_main()
        elif self.routine == 4:
            self.sonic_exit_spin()
        elif self.routine == 6:
            self.sonic_exit_wait()
        self.follow_camera()

    def sonic_main(self):
        """loc_4BA4E"""
        self.hit_item = 0                                              # move.b #0,flips_remaining(a0)  (flips_remaining = $30)
        if self.object_control:                                        # the cage has him: only the maze turns, 16 times as fast
            self.angle = u16(self.angle + u16(self.scalar << 4))
            return
        if not self.status & 2:                                        # on the ground
            self.jump()
        self.move()
        self.fall()
        self.display()

    def display(self):
        """Obj09_Display"""
        self.animate_roll()
        self.check_items()
        self.check_items_2()
        self.x_l = u32(self.x_l + (s16(self.x_vel) << 8))              # MoveSprite2
        self.y_l = u32(self.y_l + (s16(self.y_vel) << 8))
        self.angle = u16(self.angle + self.scalar)

    def animate_roll(self):
        """Sonic_Animate with the Roll animation (the same as game/sonic_anim.py: a frame lasts (0x400 - speed) >> 8 ticks, the speed at most $400)."""
        self.roll_timer -= 1
        if self.roll_timer >= 0:
            return
        speed = min(abs(s16(self.inertia)), 0x400)
        self.roll_timer = (0x400 - speed) >> 8
        self.roll_count += 1

    # ---- the pad ---------------------------------------------------------------------------------------------------------------------------
    def move(self):
        """Obj09_Move (sub_4BABC): left / right change `inertia`, and he moves along the maze's own axis nearest to the screen's."""
        held = self.held
        if held & pad.LEFT:
            self.move_left()
        if held & pad.RIGHT:
            self.move_right()
        if not held & (pad.LEFT | pad.RIGHT):                          # nothing held: the speed dies down by $C a frame
            inertia = s16(self.inertia)
            if inertia > 0:
                inertia = inertia - 0xC if inertia >= 0xC else 0
            elif inertia < 0:
                inertia = inertia + 0xC if inertia < -0xC else 0
            self.inertia = u16(inertia)
        d0 = ((self.angle >> 8) + 0x20) & 0xC0                         # the angle rounded to a quarter turn, the other way round
        d0 = (-d0) & 0xFF
        sin, cos = m68k.calc_sine(d0)
        inertia = s16(self.inertia)
        d1 = cos * inertia                                             # muls.w inertia(a0),d1
        d0 = sin * inertia
        self.x_l = u32(self.x_l + d1)
        self.y_l = u32(self.y_l + d0)
        if self.collide(self.y_l, self.x_l):                           # into a wall: back, and stop
            self.x_l = u32(self.x_l - d1)
            self.y_l = u32(self.y_l - d0)
            self.inertia = 0

    def move_left(self):
        """Obj09_MoveLeft (sub_4BB54)"""
        self.status |= 1
        inertia = s16(self.inertia)
        if inertia <= 0:                                               # beq / not bpl: accelerate, at most -$800
            inertia -= 0xC
            if inertia <= -0x800:
                inertia = -0x800
        else:                                                          # going right: brake by $40
            inertia -= 0x40
        self.inertia = u16(inertia)

    def move_right(self):
        """Obj09_MoveRight (sub_4BB84)"""
        self.status &= ~1
        inertia = s16(self.inertia)
        if inertia < 0:
            inertia += 0x40
        else:
            inertia += 0xC
            if inertia >= 0x800:
                inertia = 0x800
        self.inertia = u16(inertia)

    def jump(self):
        """Obj09_Jump (sub_4BBB2): A, B or C throws him 'up' along the screen's up (the maze's angle turned back)."""
        if not self.pressed & pad.JUMP:
            return
        d0 = (-(self.angle >> 8) - 0x40) & 0xFF
        sin, cos = m68k.calc_sine(d0)
        self.x_vel = u16((cos * 0x680) >> 8)
        self.y_vel = u16((sin * 0x680) >> 8)
        self.status |= 2
        self.sound.play_name("ss_jump")

    def fall(self):
        """Obj09_Fall (sub_4BCB0): gravity ($2A) pulls him towards the bottom of the SCREEN; the speeds are changed, and whether the next step
        would hit something decides if he counts as on the ground.  (The position changes in `display`, MoveSprite2.)"""
        d2 = self.y_l
        d3 = self.x_l
        sin, cos = m68k.calc_sine((self.angle >> 8) & 0xFC)
        d0 = sin * 0x2A + (s16(self.x_vel) << 8)
        d1 = cos * 0x2A + (s16(self.y_vel) << 8)
        d3 = u32(d3 + d0)
        if self.collide(d2, d3):                                       # blocked sideways
            d3 = u32(d3 - d0)                                          # (back where he was)
            self.x_vel = 0
            d0 = 0
            self.status &= ~2
            self.ground_grace = 4
            d2 = u32(d2 + d1)
            if self.collide(d2, d3):
                self.y_vel = 0
                return
        else:
            d2 = u32(d2 + d1)
            if self.collide(d2, d3):                                   # blocked up or down
                d1 = 0
                self.y_vel = 0
                self.status &= ~2
                self.ground_grace = 4
            else:                                                      # loc_4BD3A: free
                self.x_vel = u16(d0 >> 8)
                self.y_vel = u16(d1 >> 8)
                if self.ground_grace:
                    self.ground_grace -= 1
                else:
                    self.status |= 2
                return
        self.x_vel = u16(d0 >> 8)                                      # loc_4BD2C
        self.y_vel = u16(d1 >> 8)

    # ---- the collision with the maze -------------------------------------------------------------------------------------------------------
    def collide(self, y_l, x_l):
        """sub_4BD5A: is anything solid in the 2 x 2 cells at this place?  (Remembers the last solid cell it saw: hit_item, hit_cell.)"""
        row = u16((y_l >> 16) + 0x44) // CELL
        col = u16((x_l >> 16) + 0x14) // CELL
        index = (u16(row << 7)) + col
        hit = False
        for at in (index, index + 1, index + MAP_W, index + MAP_W + 1):
            v = self.cell(at)
            if not passable(v):                                        # sub_4BDA2
                self.hit_item = v
                self.hit_cell = at
                hit = True
        return hit

    def check_items(self):
        """Obj09_ChkItems (sub_4BDCA): what is in the cell he is in - rings, a 1UP, emeralds, the ghost block and its switch."""
        row = (self.y + 0x50) // CELL
        col = (self.x + 0x20) // CELL
        at = (row << 7) + col
        v = self.cell(at)
        if v == 0:
            if self.walls_interact:
                self.make_ghost_solid()
            return
        if v == 0x3A:                                                  # a ring
            slot = self.free_slot()
            if slot is not None:
                slot.kind, slot.cell = ANI_RING, at
            self.give_ring()
            if self.ring_count >= 0x32 and not self.extra_life_flags & 1:
                self.extra_life_flags |= 1
                self.continues += 1
                self.sound.play_name("ss_continue")
        elif v == 0x28:                                                # a 1UP
            slot = self.free_slot()
            if slot is not None:
                slot.kind, slot.cell = ANI_1UP, at
            self.lives += 1
            self.sound.play_name("ss_1up")
        elif 0x3B <= v <= 0x40:                                        # an emerald
            slot = self.free_slot()
            if slot is not None:
                slot.kind, slot.cell = ANI_EMERALD, at
            if len(self.emeralds) < 6:
                self.emeralds.append(v - 0x3B)
            self.sound.play_name("ss_emerald")
        elif v == 0x41:                                                # a ghost block: he is in it
            self.walls_interact = 1
        elif v == 0x4A and self.walls_interact == 1:                   # the switch, after the ghost block: the ghost blocks turn solid
            self.walls_interact = 2

    def make_ghost_solid(self):
        """Obj09_MakeGhostSolid: out of the ghost blocks after the switch - every ghost block of the maze becomes a solid block ($2C)."""
        if self.walls_interact == 2:
            for row in range(MAZE_W):
                base = MAZE_AT + row * MAP_W
                for col in range(MAZE_W):
                    if self.cells[base + col] == 0x41:
                        self.cells[base + col] = 0x2C
        self.walls_interact = 0

    def give_ring(self):
        """GiveRing (CollectRing, revision 2): the 100th and the 200th ring give a life."""
        self.rings_collected = min(self.rings_collected + 1, 999)
        if self.ring_count >= 999:
            self.sound.play_name("ring")
            return
        self.ring_count += 1
        sound = "ring"
        if self.ring_count >= 100:
            first = not self.extra_life_flags & 2
            self.extra_life_flags |= 2
            if first:
                self.lives += 1
                sound = "extra_life"
            elif self.ring_count >= 200:
                second = not self.extra_life_flags & 4
                self.extra_life_flags |= 4
                if second:
                    self.lives += 1
                    sound = "extra_life"
        self.sound.play_name(sound)

    def free_slot(self):
        """SS_RemoveCollectedItem: the first of the 32 slots that is free, or None."""
        for slot in self.slots:
            if slot.kind == ANI_NONE:
                return slot
        return None

    def check_items_2(self):
        """Obj09_ChkItems2 (sub_4BE3A): what the collision test hit this frame - bumpers, GOAL, UP / DOWN / R blocks, glass."""
        v = self.hit_item
        if v == 0:
            self.timer_updown = self.timer_updown - 1 if self.timer_updown > 0 else 0
            self.timer_reverse = self.timer_reverse - 1 if self.timer_reverse > 0 else 0
            return
        cell = self.hit_cell
        if v == 0x25:                                                  # a bumper: thrown away from its middle at $700
            col = cell & 0x7F
            row = (cell >> 7) & 0x7F
            dx = col * CELL - 0x14 - self.x
            dy = row * CELL - 0x44 - self.y
            sin, cos = m68k.calc_sine(m68k.calc_angle(dx, dy))
            self.x_vel = u16((cos * -0x700) >> 8)
            self.y_vel = u16((sin * -0x700) >> 8)
            self.status |= 2
            slot = self.free_slot()
            if slot is not None:
                slot.kind, slot.cell = ANI_BUMPER, cell
            self.sound.play_name("bumper")
        elif v == 0x27:                                                # GOAL: the stage speeds up its turning and ends
            self.routine += 2
            self.sound.play_name("ss_goal_hit")
        elif v == 0x29:                                                # an UP block turns into a DOWN block (and the other way round) ...
            if self.timer_updown:
                return
            self.timer_updown = 0x1E
            self.cells[cell] = 0x2A
            self.sound.play_name("ss_item")
        elif v == 0x2A:
            if self.timer_updown:
                return
            self.timer_updown = 0x1E
            self.cells[cell] = 0x29
            self.sound.play_name("ss_item")
        elif v == 0x2B:                                                # an R block turns the maze the other way
            if self.timer_reverse:
                return
            self.timer_reverse = 0x1E
            slot = self.free_slot()
            if slot is not None:
                slot.kind, slot.cell = ANI_REVERSE, cell
            self.scalar = s16(-self.scalar)
            self.sound.play_name("ss_item")
        elif 0x2D <= v <= 0x30:                                        # glass: it breaks in steps
            slot = self.free_slot()
            if slot is not None:
                slot.kind, slot.cell = ANI_GLASS, cell
                new = self.cells[cell] + 1
                slot.value = new if new <= 0x30 else 0
            self.sound.play_name("ss_glass")

    # ---- after the goal --------------------------------------------------------------------------------------------------------------------
    def sonic_exit_spin(self):
        """loc_4BC1E: the maze turns faster and faster."""
        self.scalar = s16(self.scalar + 0x40)
        if self.scalar == EXIT_SPIN_END:
            self.routine = 6
            self.exit_timer = EXIT_WAIT
        self.angle = u16(self.angle + self.scalar)

    def sonic_exit_wait(self):
        """loc_4BC54: 60 more frames of it, then the stage is over (Restart_level_flag = 1)."""
        self.scalar = s16(self.scalar + 0x40)
        self.angle = u16(self.angle + self.scalar)
        self.exit_timer -= 1
        if self.exit_timer == 0:
            self.level_inactive = True

    def follow_camera(self):
        """sub_4BBF4: the camera is at his place minus the middle of the screen (it does not move when he is nearer to the corner than that)."""
        cx, cy = self.centre
        if self.x >= cx:
            self.cam_x = self.x - cx
        if self.y >= cy:
            self.cam_y = self.y - cy

    # ------------------------------------------------------------------------------------------------------------------------------------
    # the picture behind: ScreenEvents
    # ------------------------------------------------------------------------------------------------------------------------------------
    def screen_events(self):
        """ScreenEventNull (the machine's picture follows the cage, at most $20 pixels a frame) and BacgRoundEventNull (the clouds drift)."""
        # the machine: its layout's middle ($580, $580) is put at the cage
        self.fg_x = self.approach(self.fg_x, u16(0x580 - self.events_bg[0] + self.cam_x), 0x20)
        self.fg_y = self.approach(self.fg_y, u16(0x580 - self.events_bg[1] + self.cam_y), 0x20)
        # the clouds: they move by their own speed plus what the maze's angle adds
        sin, cos = m68k.calc_sine(self.angle >> 8)
        d0, d1 = sin >> 7, cos >> 7                                    # asr.w #7
        self.cloud1 = u32(self.cloud1 + 0x00006984)
        self.cloud1 = (u16((self.cloud1 >> 16) + d0) << 16) | (self.cloud1 & 0xFFFF)      # add.w d0,BGCloudVelType1.w: the high word of the long
        self.bg_y = self.cloud1 >> 16
        self.cloud2 = u32(self.cloud2 + 0x00012984)
        self.cloud2 = (u16((self.cloud2 >> 16) + d1) << 16) | (self.cloud2 & 0xFFFF)
        self.bg_x = self.cloud2 >> 16
        if (self.cloud1 >> 24) >= 2:                                   # move.b BGCloudVelType1.w,d0 / cmpi.b #2 / clear that byte
            self.cloud1 &= 0x00FFFFFF
        if (self.cloud2 >> 24) >= 2:
            self.cloud2 &= 0x00FFFFFF

    @staticmethod
    def approach(current, target, step):
        """sub_59832: `current` moves towards `target` by at most `step` (16 bit numbers)."""
        diff = s16(target - current)
        if diff < 0:
            move = -min(-diff, step)
        else:
            move = min(diff, step)
        return u16(current + move)

    # ------------------------------------------------------------------------------------------------------------------------------------
    # the palette: Animate_Palette / Pal_FromBlack
    # ------------------------------------------------------------------------------------------------------------------------------------
    def animate_palette(self):
        """The first 22 frames fade colours 16-63 in from black: one step of one colour component a frame (Pal_AddColor)."""
        if self.fade_timer <= 0:
            return
        self.fade_timer -= 1
        changed = False
        for i in range(16, 64):
            new = self.add_colour(self.palette[i], self.target_palette[i])
            if new != self.palette[i]:
                self.palette[i] = new
                changed = True
        if changed:
            self.palette_version += 1

    @staticmethod
    def add_colour(current, target):
        """Pal_AddColor: blue goes up first (by $200), then green ($20), then red (2) - never past the target."""
        if current == target:
            return current
        d1 = u16(current + 0x200)
        if d1 <= target:
            return d1
        d1 = u16(current + 0x20)
        if d1 <= target:
            return d1
        return u16(current + 2)

    # ------------------------------------------------------------------------------------------------------------------------------------
    # the animations
    # ------------------------------------------------------------------------------------------------------------------------------------
    def change_ring_frame(self):
        """ChangeRingFrame: the rings turn (a new frame every 8 frames)."""
        self.rings_counter -= 1
        if self.rings_counter < 0:
            self.rings_counter = 7
            self.rings_frame = (self.rings_frame + 1) & 3

    def ani_walls_rings(self):
        """SS_AniWallsRings (sub_4B4C4): the frame of every wall follows the maze's angle; rings, GOAL, the blocks, the diamonds and the walls'
        colours have their own timers."""
        d0 = ((self.angle >> 8) >> 2) & 0xF
        for v in range(1, 0x25):                                       # values 1 ... $24: the walls turn with the maze
            self.item_frame[v] = d0
        self.item_frame[0x3A] = self.rings_frame                       # the ring
        self.pepper_timer -= 1
        if self.pepper_timer < 0:
            self.pepper_timer = 3
            self.pepper_frame = (self.pepper_frame + 1) & 3
        p = self.pepper_frame
        self.item_frame[0x27] = p                                      # GOAL
        self.item_frame[0x2C] = p                                      # the solid block that was a ghost block
        self.item_frame[0x29] = p                                      # UP
        self.item_frame[0x2A] = p                                      # DOWN
        self.item_frame[0x3B] = p                                      # the first emerald
        self.item_frame[0x3C] = 3                                      # the second ($1E0(a1): moveq #3,d0)
        self.diamonds_timer -= 1
        if self.diamonds_timer < 0:
            self.diamonds_timer = 4
            self.diamonds_frame = (self.diamonds_frame + 1) & 3
        for v in range(0x2D, 0x31):                                    # the glass
            self.item_frame[v] = self.diamonds_frame
        self.walls_timer -= 1
        if self.walls_timer < 0:
            self.walls_timer = 7
            self.walls_frame = (self.walls_frame - 1) & 7
        table = self.data.wall_palette_rows
        for group in range(4):                                         # 8 walls of each group get the colour line of 8 numbers of the table
            for k in range(8):
                self.item_art[2 + 9 * group + k] = table[16 * group + self.walls_frame + k]

    def ani_items(self):
        """SS_AniItems: what he touched animates (rings sparkle, bumpers bump, the glass breaks ...) and then the cell gets its final value."""
        for slot in self.slots:
            kind = slot.kind
            if kind == ANI_NONE:
                continue
            slot.timer -= 1
            if slot.timer >= 0:
                continue
            at = slot.cell
            if kind == ANI_RING:
                slot.timer = 5
                v = SS_ANI_RING[slot.frame]
                slot.frame += 1
                self.cells[at] = v
                if v == 0:
                    slot.clear()
            elif kind == ANI_BUMPER:
                slot.timer = 7
                v = SS_ANI_BUMP[slot.frame]
                slot.frame += 1
                if v:
                    self.cells[at] = v
                else:
                    slot.clear()
                    self.cells[at] = 0x25
            elif kind == ANI_1UP:
                slot.timer = 5
                v = SS_ANI_1UP[slot.frame]
                slot.frame += 1
                self.cells[at] = v
                if v == 0:
                    slot.clear()
            elif kind == ANI_REVERSE:
                slot.timer = 7
                v = SS_ANI_REV[slot.frame]
                slot.frame += 1
                if v:
                    self.cells[at] = v
                else:
                    slot.clear()
                    self.cells[at] = 0x2B
            elif kind == ANI_EMERALD:
                slot.timer = 5
                v = SS_ANI_EMER[slot.frame]
                slot.frame += 1
                self.cells[at] = v
                if v == 0:
                    slot.clear()
                    if self.routine != 6:                              # move.b #4,(Object_RAM+routine).w: the stage ends (from routine 6 on the object's code
                        self.routine = 4                               # pointer is loc_4BC54 and `routine` is not looked at any more)
            elif kind == ANI_GLASS:
                slot.timer = 1
                v = SS_ANI_GLASS[slot.frame]
                slot.frame += 1
                self.cells[at] = v
                if v == 0:
                    self.cells[at] = slot.value
                    slot.clear()
