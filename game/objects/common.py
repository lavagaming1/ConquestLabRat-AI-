"""Pieces several objects share: the "fly apart as flickering debris" behaviour (PoshBee, Flying Worm, the caterpillars),
and the little S3K helper routines the badniks are built from (Obj_GetOrientationToPlayer, Animate_RawNoSST,
Refresh_ChildPositionAdjusted, CheckSpriteOffScreenNoControl, DisplayAndFall).

Destroyed_PoshBee (s2.asm 50666) is what any child that loses its parent jumps to.  It makes the object debris:

    bset  #7,status(a0)             marks it destroyed
    move.l #Obj_FlickerMove,(a0)    from now on it runs Obj_FlickerMove: fall with gravity, flicker, leave the screen
    moveq #2,d0 / Set_IndexedVelocity   speed from a table, picked by the object's subtype
"""
from engine.m68k import s16

# --- Obj_VelocityIndex (s2.asm ~68609): a (x_vel, y_vel) pair per debris piece, as a flat list of words (76 of them,
#     as unsigned words; indexed_velocity() turns them into signed ones) ----------------------------------------------------
# Set_IndexedVelocity is called with d0 = 2, so it starts one WORD into the table: x_vel = word[1 + subtype],
# y_vel = word[2 + subtype].  (The subtype is counted in bytes, not pairs, so every second entry is half of a pair.)
OBJ_VELOCITY_INDEX = (
    0xFF00, 0xFF00, 0x0100, 0xFF00, 0xFE00, 0xFE00, 0x0200, 0xFE00,
    0xFD00, 0xFE00, 0x0300, 0xFE00, 0xFE00, 0xFE00, 0x0000, 0xFE00,
    0xFC00, 0xFD00, 0x0400, 0xFD00, 0x0300, 0xFD00, 0xFC00, 0xFD00,
    0x0400, 0xFD00, 0xFE00, 0xFE00, 0x0200, 0xFE00, 0x0000, 0xFF00,
    0xFFC0, 0xF900, 0xFF80, 0xF900, 0xFE80, 0xF900, 0xFF00, 0xF900,
    0xFE00, 0xF900, 0xFD80, 0xF900, 0xFD00, 0xF900, 0x0000, 0xFF00,
    0xFF00, 0xFF00, 0x0100, 0xFF00, 0xFE00, 0xFF00, 0x0200, 0xFF00,
    0xFE00, 0xFE00, 0x0200, 0xFE00, 0xFD00, 0xFE00, 0x0300, 0xFE00,
    0xFD00, 0xFD00, 0x0300, 0xFD00, 0xFC00, 0xFD00, 0x0400, 0xFD00,
    0xFE00, 0xFD00, 0x0200, 0xFD00,
)
# ... and the words that FOLLOW the table in the ROM (they are machine code: the next routine).  A debris piece whose
# subtype points past the table reads these: the PoshBee's chain piece 12 (subtype $E6) gets $3028 / $0040 and shoots off to
# the right, and the Sonic 4 boss's chain pieces (subtypes $80 - $90) get $4E75 / $6100 ... and are gone in a frame.
AFTER_THE_TABLE = (
    0x3028, 0x0010, 0x9078, 0xA410, 0x6A02, 0x4440, 0x0C40, 0x0128,
    0x6400, 0xFF24, 0x3028, 0x0014, 0x9078, 0xF3E8, 0x0640, 0x0080,
    0x0C40, 0x0200, 0x6200, 0xFF10, 0x4EB9, 0x001A, 0x4AA0, 0x4EF9,
    0x0002, 0xBC6C, 0x20BC, 0x0002, 0xC23A, 0x08E8, 0x0007, 0x002A,
    0x1028, 0x003B, 0x3268, 0x003C, 0x0191, 0x4E75, 0x43F8, 0xA400,
    0x6100, 0x01DE, 0x08A8, 0x0000, 0x0004, 0x4A40, 0x6708, 0x4444,
    0x08E8, 0x0000, 0x0004, 0x3144, 0x0018, 0x4E75, 0x6100, 0x00C8,
    0x4A43, 0x6712, 0x1428, 0x0039, 0x5302, 0x1142, 0x0039, 0x6B04,
    0x7000, 0x4E75, 0x7001, 0x4E75, 0x2268, 0x0030, 0x5328, 0x0024,
    0x6A2E, 0x7000, 0x1028, 0x0023, 0x5440, 0x1140, 0x0023, 0x7200,
    0x1231, 0x0000, 0x6B4E, 0x0881, 0x0006, 0x6706, 0x0868, 0x0000,
    0x0004, 0x1141, 0x0022, 0x1171, 0x0001, 0x0024, 0x7401, 0x4E75,
    0x7400, 0x4E75, 0x2268, 0x0030, 0x5328, 0x0024, 0x6A22, 0x7000,
    0x1028, 0x0023, 0x5440, 0x1140, 0x0023, 0x7200, 0x1231, 0x0000,
    0x6B12, 0x1141, 0x0022, 0x1171, 0x0001, 0x0024, 0x7401, 0x4E75,
    0x7400, 0x4E75, 0x4401, 0x4EBB, 0x1004, 0x4228, 0x0023, 0x4E75,
    0x6000, 0x0018, 0x6000, 0x0006, 0x6000, 0x001E, 0x1231, 0x0001,
    0x4881, 0x43F1, 0x1000, 0x2149, 0x0030, 0x1151, 0x0022, 0x1169,
    0x0001, 0x0024, 0x7401, 0x4E75, 0x4228, 0x0024, 0x2268, 0x0034,
    0x4E91, 0x74FF, 0x4E75, 0x3028, 0x0040, 0x3228, 0x001A, 0x3428,
    0x003E, 0x7600, 0x0828, 0x0000, 0x0038, 0x6616, 0x4440, 0xD240,
    0x4442, 0xB242, 0x6E1E, 0x08E8, 0x0000, 0x0038, 0x4440, 0x4442,
    0x7601, 0xD240, 0xB242, 0x6D0C, 0x08A8, 0x0000, 0x0038, 0x4440,
)


def indexed_velocity(subtype, d0=2):
    """Set_IndexedVelocity: the (x_vel, y_vel) of a debris piece, before the mirror flag is applied."""
    i = ((subtype & 0xFF) * 2 + d0) // 2

    def word(n):
        if n < len(OBJ_VELOCITY_INDEX):
            return OBJ_VELOCITY_INDEX[n]
        n -= len(OBJ_VELOCITY_INDEX)
        return AFTER_THE_TABLE[n] if n < len(AFTER_THE_TABLE) else 0
    return s16(word(i)), s16(word(i + 1))


def become_debris(obj):
    """Destroyed_PoshBee: `obj` falls apart.  It needs a `flicker_move` method (the routine it runs from now on)."""
    obj.status |= 0x80
    obj.x_vel, obj.y_vel = indexed_velocity(obj.subtype)
    if obj.render_flags & 1:                         # Set_IndexedVelocity mirrors the speed with the object
        obj.x_vel = s16(-obj.x_vel)
    obj.code = obj.flicker_move


def flicker_move(obj):
    """Obj_FlickerMove: fall with gravity, then Obj_FlickerChekPos."""
    obj.move_and_fall()
    flicker_check_pos(obj)


def flicker_check_pos(obj):
    """Obj_FlickerChekPos (s2.asm 68569): delete when too far from Sonic sideways or off the screen vertically;
    otherwise only draw every other frame (ObjDisplayFlickered).  The worm boss's spit uses this half on its own (it moves itself)."""
    world = obj.world
    if abs(s16(obj.x - world.sonic.x)) >= 0x128 or ((obj.y - world.camera.y + 0x80) & 0xFFFF) > 0x200:
        obj.code = obj.delete                        # Go_Delete_Sprite_3: it is deleted when it next runs
        return
    obj.visible = not obj.visible


# --------------------------------------------------------------------------------------------------------------
# helpers from the S3K object library
# --------------------------------------------------------------------------------------------------------------
def orientation_to_player(obj):
    """Obj_GetOrientationToPlayer (s2.asm 64967) for the one player this game has.

    Returns (side, below, dx, dy):
        side   2 when Sonic is to the right of the object, else 0          (the asm's d0)
        below  2 when Sonic is below the object, else 0                    (d1)
        dx     object x - Sonic x, a signed word                           (d2)
        dy     object y - Sonic y, a signed word                           (d3)
    (The asm also looks at the sidekick and uses whoever is closer; there is no sidekick here.)"""
    sonic = obj.world.sonic
    dx = s16(obj.x - sonic.x)
    side = 2 if dx < 0 else 0
    below = 2 if (obj.y & 0xFFFF) < (sonic.y & 0xFFFF) else 0            # (an unsigned compare: `bhs`)
    dy = s16(obj.y - sonic.y)
    return side, below, dx, dy


def align_to_player(obj):
    """ObjectAlignToPlayer: face Sonic (mirrored when he is to the right).  Returns the `side` of the orientation."""
    side = orientation_to_player(obj)[0]
    if side:
        obj.render_flags |= 1
        obj.status |= 1
    else:
        obj.render_flags &= ~1
        obj.status &= ~1
    return side


def animate_raw(obj, script, frame):
    """Animate_RawNoSST: a tiny animation script, `(delay, frame, frame, ..., 0xFC)`.  The object keeps its place in the
    script in `raw_index` and its countdown in `raw_timer` (the asm's $23 / $24).  Returns the new mapping frame.
    ($FC = start again from the first frame; the asm has two more codes that no object of Arid Valley uses.)"""
    obj.raw_timer = (obj.raw_timer - 1) & 0xFF
    if not obj.raw_timer & 0x80:                      # `bpl`: not time yet
        return frame
    obj.raw_index = (obj.raw_index + 1) & 0xFF
    value = script[1 + obj.raw_index]
    if value < 0x80:
        obj.raw_timer = script[0]
        return value
    assert value == 0xFC, "animation code %02X is not ported" % value
    obj.raw_index = 0
    obj.raw_timer = script[0]
    return script[1]


def animate_raw_multi_delay(obj, script, frame, custom=None):
    """Animate_RawNoSSTMultiDelay (s2.asm 68739): a script of PAIRS `(frame, delay), (frame, delay), ... , code, 0`, every
    frame with a delay of its own.  The object keeps its place in `raw_index` (the asm's $23, counted in bytes: it moves two
    at a time) and its countdown in `raw_timer` ($24).  Returns the new mapping frame.

    The first pair (bytes 0 and 1) is NOT shown by the first step - the index is moved on before it is read.  It is what
    code $FC starts again with.  Codes: $FC = start again from the first pair; $F4 = "custom code": calls `custom` (the asm's
    $34(a0) routine - the sand splash puts Go_Delete_Sprite there) and then the index is cleared.  ($F8, which jumps to a
    second script, is not used by anything in Arid Valley and is not ported.)"""
    obj.raw_timer = (obj.raw_timer - 1) & 0xFF
    if not obj.raw_timer & 0x80:                      # `bpl`: not time yet
        return frame
    obj.raw_index = (obj.raw_index + 2) & 0xFF
    value = script[obj.raw_index]
    if value < 0x80:
        obj.raw_timer = script[obj.raw_index + 1]
        return value
    if value == 0xFC:                                 # loc_845F2: the first pair again, and the index back to 0
        obj.raw_index = 0
        obj.raw_timer = script[1]
        return script[0]
    assert value == 0xF4, "animation code %02X is not ported" % value
    obj.raw_timer = 0                                 # loc_84600: clr.b $24 ; jsr $34(a0)
    custom()
    obj.raw_index = 0                                 # loc_845D2: clr.b $23
    return frame


def refresh_child_position(child, parent, dx, dy):
    """Refresh_ChildPositionAdjusted: put `child` at the offset (dx, dy) from `parent`; the offsets are mirrored when the
    parent is, and the child copies the parent's mirror flags."""
    flags = child.render_flags & ~3
    if parent.render_flags & 1:
        dx = -dx
        flags |= 1
    child.x = parent.x + dx
    if parent.render_flags & 2:
        dy = -dy
        flags |= 2
    child.y = parent.y + dy
    child.render_flags = flags


def check_offscreen_no_control(obj):
    """CheckSpriteOffScreenNoControl (s2.asm 70336): the last line of the Caterpede's routines.

    Within $128 pixels of Sonic it simply stays (the asm adds it to the touch list).  Further away it is allowed to live on
    while the spot it was MADE at is still within $128 - it just is not touchable or drawn, because it is far off the
    screen - and only when both are far away does it leave: the layout entry is allowed to load again (with the position
    it has in Objects.bin: `MacroMarkObjNoUpdate`) and the object deletes itself the next time it runs."""
    sonic_x = obj.world.sonic.x
    if abs(s16(obj.x - sonic_x)) < 0x128:
        return
    entry = obj.layout
    if entry is not None and abs(s16(entry.x - sonic_x)) < 0x128:
        return                                        # `rts`: slotted, but neither touched nor drawn
    if entry is not None:
        entry.loaded = False
    obj.status |= 0x80                                # loc_85094: Go_Delete_Sprite
    obj.code = obj.delete


def display_and_fall(obj):
    """DisplayAndFall (s2.asm 70970): debris that flickers and falls.  The byte `row_limit` (the asm's `anim`) is a row of the
    level - 256 pixels per row - and the piece is deleted, at once, when it has fallen below it: `row_limit - (y >> 8)` is
    tested as a signed byte.  (The Caterpede sets it to the row below Sonic's; the Caterpillar never sets it at all.)"""
    if (obj.row_limit - (obj.y >> 8)) & 0x80:
        return obj.delete()
    obj.visible = not obj.visible                     # ObjDisplayFlickered
    obj.move_and_fall()                               # ObjectMoveAndFall


# --------------------------------------------------------------------------------------------------------------
# multi-sprite objects (render_flags bit 6): one object that draws several pictures at positions of its own
# --------------------------------------------------------------------------------------------------------------
def draw_multisprite(obj, surface, cam_x, cam_y, main_frame, subs):
    """The multi-sprite renderer (Render_Sprites, loc_1AEA2 in s2.asm 72529).

    Some objects are one SST that draws a main picture AND a list of "sub-sprites", each with a position and a frame of its
    own (the Caterpede's string of balls, the swinging platform's chain).  The sub-sprite positions are in the level, not
    relative to the object.

        main_frame   the frame drawn at the object's own position, or None (the asm skips it when mapping_frame is 0)
        subs         [(x, y, frame_name), ...]  in the order of the asm's list

    Things worth knowing, all taken from the asm:
      * the whole object - main picture and every sub-sprite - is skipped when the OBJECT'S OWN position is outside the
        screen enlarged by its width_pixels / height_pixels.  The sub-sprites are never tested one by one, so an object that
        keeps a small width but has sub-sprites far away from itself disappears while they are still on the screen;
      * on the Mega Drive the sprite that comes first in the list is drawn in FRONT: the main picture is on top, sub-sprite 1
        is behind it, sub-sprite 2 behind that one ... so the pictures are painted here in the opposite order;
      * all pictures use the object's mirror flags (bits 0 and 1 of render_flags)."""
    if not obj.visible or obj.sheet is None:
        return
    cam = obj.world.camera
    dx = s16(obj.x - cam.x)
    if dx + obj.width < 0 or dx - obj.width >= cam.screen_w:            # left of the screen / right of the screen
        return
    h = obj.height
    if ((obj.y - cam.y + h) & 0x7FF) >= 2 * h + cam.screen_h:           # above / below the screen (wraps at $800)
        return
    flip_x, flip_y = bool(obj.render_flags & 1), bool(obj.render_flags & 2)
    sheet = obj.sheet
    for x, y, frame in reversed(subs):
        sheet.draw(surface, frame, x - cam_x, y - cam_y, flip_x, flip_y)
    if main_frame is not None:
        sheet.draw(surface, main_frame, obj.x - cam_x, obj.y - cam_y, flip_x, flip_y)
