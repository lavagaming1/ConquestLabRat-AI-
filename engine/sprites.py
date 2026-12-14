"""Sprite sheets and animations - the replacement for UncFileAddresses, DPLC and the Ani_ scripts.

What changed compared with the Mega Drive version
-------------------------------------------------
* A sheet is an ordinary PNG with a JSON file next to it.  Every frame has a NAME
  ("walk_3", "main_0A", "spring_up_1" ...), not a number, so there is no 256-frame limit and no
  mapping table that has to be kept in the same order as the art.
* The art is not tiles any more.  The exporter (tools/export_sonic.py) already pieced the
  tiles together, so a frame is just a rectangle of the PNG plus the position of the object's
  origin inside it ("ox", "oy").
* Animations are plain lists of frame names with a duration (assets/*/anims.json).  You can add
  a new animation by writing a few lines of JSON - nothing in the code has to change.

sonic.json  = {"image": "sonic.png", "frames": {"walk_1": {"x":..,"y":..,"w":..,"h":..,"ox":..,"oy":..}, ...}}
anims.json  = see assets/sonic/anims.json (it explains its own format at the top)

Drawing: `sheet.draw(target, "walk_1", x, y, flip_x)` puts the object origin at (x, y) on `target`.

Turning a sprite (stage 8): `sheet.draw(target, "walk_1", x, y, rotation=30)` turns the picture 30 degrees CLOCKWISE (the way it turns
on screen) around the object origin while it is drawn - there are no extra frames to make.  Objects do not call this themselves:
they set `self.rotation = 30` (see game/objbase.py).  `pivot=(dx, dy)` moves the point it turns around away from the origin and
`smooth=True` smooths the edges.  Turned pictures are made the first time an angle is used and then remembered.
"""
import json
import math
import os
import re

import pygame


# Day, night or cave: the Sonic 4 boss event (game/objects/s4boss.py) loads another palette for the whole screen, and the cave of Arid
# Valley (levels.py: sections=) has a palette of its own.  The sprites have their colours baked into the PNG, so a sheet whose colours
# change has a second picture next to it for each (<name>.night.png, <name>.cave.png: the same layout, made by tools/export_objects.py).
# THEME says which one is used; a sheet that has no picture for it (its colours do not change) draws its day picture.  Only the renderer
# sets it (once per frame, from the world), so the game itself never looks at it.
THEME = "day"

# Silhouette mode (stage 9): while it is on, every picture a sheet draws is its WHITE shape instead - the same pixels, every colour
# turned white, the see-through parts still see-through.  Only the renderer (game/render.py) turns it on: it lets the objects draw
# themselves onto a spare picture and uses what they drew as a stencil, so an object that is behind a layer shows up on it as a white
# figure (the trick of the Shadow Sonic object on the Mega Drive).  Objects never look at it.
MASK_MODE = False

# Turning: angles are rounded to a multiple of this many degrees before a picture is turned (so 30.2 and 29.9 are the same picture
# and the sheet only has to remember 360 of them per frame), and a sheet forgets all its turned pictures when it holds this many.
ROTATION_STEP = 1.0
MAX_TURNED = 4096


def set_theme(theme):
    """"day", "night" or "cave"."""
    global THEME
    THEME = theme


def set_mask_mode(on):
    """True: sheets draw white shapes instead of their pictures (see MASK_MODE).  False: normal drawing."""
    global MASK_MODE
    MASK_MODE = bool(on)


class SpriteSheet:
    """One PNG atlas plus its frame table."""

    def __init__(self, json_path):
        with open(json_path, encoding="utf-8") as fh:
            doc = json.load(fh)
        self.path = json_path
        self.frames = doc["frames"]
        base = os.path.dirname(json_path)
        self.image = pygame.image.load(os.path.join(base, doc["image"])).convert_alpha()
        self.night_path = os.path.join(base, doc["night_image"]) if doc.get("night_image") else None
        self._night_image = None
        self.cave_path = os.path.join(base, doc["cave_image"]) if doc.get("cave_image") else None
        self._cave_image = None
        self._cache = {}                    # (theme, name, flip_x, flip_y) -> (surface, ox, oy)
        self._white = {}                    # the same keys -> the white shape of the picture (silhouette mode)
        self._turned = {}                   # (theme, name, flip_x, flip_y, angle, smooth, white) -> the picture turned by that angle

    def __deepcopy__(self, memo):
        return self                         # read-only: World.clone() shares it

    def _atlas(self, theme):
        """The picture for a theme.  A sheet whose colours do not change at night (or in the cave) has only one."""
        if theme == "night" and self.night_path:
            if self._night_image is None:
                self._night_image = pygame.image.load(self.night_path).convert_alpha()
            return self._night_image
        if theme == "cave" and self.cave_path:
            if self._cave_image is None:
                self._cave_image = pygame.image.load(self.cave_path).convert_alpha()
            return self._cave_image
        return self.image

    def _theme(self):
        """The theme whose picture this sheet draws now: the current one when the sheet has a picture for it, else "day"."""
        if THEME == "night" and self.night_path:
            return "night"
        if THEME == "cave" and self.cave_path:
            return "cave"
        return "day"

    def has(self, name):
        return name in self.frames

    def names(self):
        return sorted(self.frames)

    def get(self, name, flip_x=False, flip_y=False):
        """(surface, ox, oy): the frame picture and where the object's origin is inside it.

        Flipping mirrors the picture AND the origin, exactly like the console mirrors a
        sprite around the object's position."""
        theme = self._theme()                                # (one cache entry per picture that can look different)
        key = (theme, name, bool(flip_x), bool(flip_y))
        hit = self._cache.get(key)
        if hit is None:
            f = self.frames[name]
            surf = pygame.Surface((f["w"], f["h"]), pygame.SRCALPHA)
            surf.blit(self._atlas(theme), (0, 0), pygame.Rect(f["x"], f["y"], f["w"], f["h"]))
            ox, oy = f["ox"], f["oy"]
            if flip_x or flip_y:
                surf = pygame.transform.flip(surf, bool(flip_x), bool(flip_y))
                if flip_x:
                    ox = f["w"] - ox
                if flip_y:
                    oy = f["h"] - oy
            hit = self._cache[key] = (surf, ox, oy)
        return hit

    def get_white(self, name, flip_x=False, flip_y=False):
        """(surface, ox, oy) like get(), but the picture is all white: every pixel that is not see-through becomes (255, 255, 255)."""
        theme = self._theme()
        key = (theme, name, bool(flip_x), bool(flip_y))
        hit = self._white.get(key)
        if hit is None:
            surf, ox, oy = self.get(name, flip_x, flip_y)
            white = surf.copy()
            white.fill((255, 255, 255, 0), special_flags=pygame.BLEND_RGB_ADD)        # adds to the colours only, the alpha stays
            hit = self._white[key] = (white, ox, oy)
        return hit

    def draw(self, target, name, x, y, flip_x=False, flip_y=False, rotation=0.0, pivot=(0, 0), smooth=False):
        """Draw frame `name` with the object origin at (x, y) (screen pixels).

        `rotation`  degrees, clockwise on screen, applied after the flips.  0 (or any multiple of 360) draws the picture as it is.
        `pivot`     (dx, dy): the point of the picture that stays where it is while it turns, measured from the origin in the
                    picture as it is drawn (after the flips).  (0, 0) = the origin, i.e. the object's own position.
        `smooth`    True turns with smoothing (soft edges), False keeps hard pixels like the rest of the art."""
        if name not in self.frames:
            return
        white = MASK_MODE
        surf, ox, oy = (self.get_white if white else self.get)(name, flip_x, flip_y)
        if not rotation:
            target.blit(surf, (int(x) - ox, int(y) - oy))
            return
        if not math.isfinite(rotation):
            rotation = 0.0
        angle = (round(rotation / ROTATION_STEP) * ROTATION_STEP) % 360
        if angle == 0:
            target.blit(surf, (int(x) - ox, int(y) - oy))
            return
        turned = self._turned_picture(name, flip_x, flip_y, angle, smooth, surf, white)
        # pygame turns a picture about its middle and makes the new picture just big enough: so the pivot (a point of the old
        # picture) ends up at the middle of the new one plus (its offset from the old middle, turned).
        px, py = ox + pivot[0], oy + pivot[1]
        dx, dy = px - surf.get_width() / 2.0, py - surf.get_height() / 2.0
        a = math.radians(angle)
        c, s = math.cos(a), math.sin(a)
        tx = turned.get_width() / 2.0 + dx * c - dy * s          # (y points down, so a positive angle is clockwise)
        ty = turned.get_height() / 2.0 + dx * s + dy * c
        target.blit(turned, (math.floor(int(x) + pivot[0] - tx + 0.5), math.floor(int(y) + pivot[1] - ty + 0.5)))

    def _turned_picture(self, name, flip_x, flip_y, angle, smooth, surf, white=False):
        theme = self._theme()
        key = (theme, name, bool(flip_x), bool(flip_y), angle, bool(smooth), bool(white))
        hit = self._turned.get(key)
        if hit is None:
            if len(self._turned) >= MAX_TURNED:
                self._turned.clear()
            # (pygame's angle is counter-clockwise, ours is clockwise)
            hit = self._turned[key] = (pygame.transform.rotozoom(surf, -angle, 1.0) if smooth else pygame.transform.rotate(surf, -angle))
        return hit

    def size_of(self, name):
        f = self.frames[name]
        return f["w"], f["h"]


# ------------------------------------------------------------------------------------------
# animations
# ------------------------------------------------------------------------------------------
class Animation:
    """A list of (frame name, ticks) plus what to do at the end."""

    def __init__(self, name, spec):
        self.name = name
        default = spec.get("ticks", 4)
        self.speed_driven = bool(spec.get("speed_driven", False))
        self.steps = []
        for item in spec["frames"]:
            if isinstance(item, dict):
                self.steps.append((item["frame"], item.get("ticks", default)))
                continue
            m = re.match(r"^(.*)\*(\d+)$", item)          # "main_00*17"  = 17 copies in a row
            frame, count = (m.group(1), int(m.group(2))) if m else (item, 1)
            self.steps.extend([(frame, default)] * count)
        self.loop = spec.get("loop", "repeat")           # "repeat" or "hold"
        self.loop_from = spec.get("loop_from", 0)
        self.then = spec.get("then")                     # switch to this animation at the end

    def __len__(self):
        return len(self.steps)

    def __deepcopy__(self, memo):
        return self                         # read-only: World.clone() shares it


def load_animations(json_path):
    """anims.json -> {name: Animation}.  Keys starting with '_' are comments."""
    with open(json_path, encoding="utf-8") as fh:
        doc = json.load(fh)
    return {k: Animation(k, v) for k, v in doc.items() if not k.startswith("_")}


class Animator:
    """Plays an Animation.  Call step() once per game tick.

    The timing copies the asm: a frame is shown the moment the previous one's time is up, and it
    stays for `ticks` ticks (the asm stored delay and showed it for delay + 1 ticks).

        a = Animator(anims)
        a.play("walk")       # does nothing if "walk" is already playing
        a.step()
        a.frame              # -> the frame name to draw

    Two details that come straight from the original animation scripts:

    * `then`  - when the LAST frame of an animation is put on screen the next animation is selected
                right away (the asm's `$FD` end code), so that last frame is only shown for one tick
                and the new animation starts on the tick after.
    * `advanced` / `shown` - after step(), `advanced` says whether a NEW frame was put on screen this
                tick and `shown` is its index in the animation (some code - the peel-out's speed-up -
                wants to know when the last frame of a cycle appears).
    """

    def __init__(self, animations, start=None):
        self.anims = animations
        self.name = None
        self.index = 0            # the NEXT step to show
        self.timer = 0
        self.frame = None
        self.finished = False     # True once a "hold" animation reached its last frame
        self.advanced = False
        self.shown = 0
        self.chained = False      # True on the tick a `then` switched to another animation
        if start:
            self.play(start)

    def play(self, name, restart=False):
        """Start an animation (restart=True also restarts it when it is already playing)."""
        if name == self.name and not restart:
            return
        if name not in self.anims:
            raise KeyError("no animation called %r" % name)
        self.name = name
        self.index = 0
        self.timer = 0            # so the next step() shows the first frame at once
        self.finished = False

    def restart(self):
        """Show the first frame again on the next tick (the spin dash does this on every button press)."""
        self.index = 0
        self.timer = 0
        self.finished = False

    def switch_row(self, name):
        """Change to another animation of the same length WITHOUT restarting - the walk /
        run cycles use this to turn into the 45-degree or 90-degree version on a slope."""
        if name == self.name:
            return
        self.name = name

    def step(self, ticks=None):
        """Advance one game tick.  `ticks` overrides how long the NEXT frame lasts (the Sonic
        code passes a speed-dependent value for walk / run / roll)."""
        self.advanced = False
        self.chained = False
        self.timer -= 1
        if self.timer >= 0:
            return
        anim = self.anims[self.name]
        if self.index >= len(anim):
            if anim.loop == "hold":
                self.finished = True
                self.timer = 0
                return
            self.index = anim.loop_from
        frame, t = anim.steps[self.index]
        self.frame = frame
        self.shown = self.index
        self.advanced = True
        self.index += 1
        self.timer = (ticks if ticks is not None else t) - 1
        if self.index >= len(anim) and anim.then:         # last frame just appeared: switch right now
            self.play(anim.then)
            self.chained = True


class ObjAnimator:
    """AnimateSprite for ordinary objects (springs, badniks, platforms ...): the same timing as the asm.

        self.anim = ObjAnimator(assets.animations("objects/spring_anims"), "idle")
        ...
        self.anim.play("bounce")        # choose an animation (nothing happens if it is already the one playing)
        self.anim.play("bounce", restart=True)       # the asm's `move.w #$100,anim(a0)`: start it again from frame 0
        self.anim.step()                # once per tick, like `jsr AnimateSprite`
        self.anim.frame                 # the frame name to draw

    Compared with Animator (which Sonic uses) there is one difference, and it comes straight from the asm:
    when an animation has `"then": "other"` (the script's $FD end code) the last frame is shown for its whole time,
    then the object spends ONE more tick doing nothing, then `other` starts from its first frame.
    "loop": "repeat" is the $FF code (start again at once), "loop_from": n is $FE (jump back to frame n), and
    "loop": "hold" keeps the last frame for ever (`finished` becomes True).
    """

    def __init__(self, animations, start=None):
        self.anims = animations
        self.anim = start             # what the object WANTS to play (the asm's anim(a0))
        self.prev = None              # what is being played (next_anim(a0))
        self.index = 0                # anim_frame
        self.timer = 0                # anim_frame_duration
        self.frame = None             # mapping_frame (a frame name)
        self.finished = False
        self.advanced = False         # True on a tick that put a NEW picture on screen (the asm copies status -> render_flags then)

    def __deepcopy__(self, memo):
        new = ObjAnimator(self.anims)
        new.__dict__.update({k: v for k, v in self.__dict__.items()})
        return new

    def play(self, name, restart=False):
        self.anim = name
        if restart:
            self.prev = None

    def step(self):
        self.advanced = False
        if self.anim != self.prev:                       # the animation was changed: start it from the top
            if self.anim not in self.anims:
                raise KeyError("no animation called %r" % self.anim)
            self.prev = self.anim
            self.index = 0
            self.timer = 0
            self.finished = False
        self.timer -= 1
        if self.timer >= 0:
            return
        a = self.anims[self.anim]
        if self.index >= len(a):                         # the end code of the script
            if a.then:
                self.anim = a.then                       # $FD: nothing is shown this tick
                return
            if a.loop == "hold":
                self.finished = True
                self.timer = 0
                return
            self.index = a.loop_from                     # $FF / $FE: carry on from there right now
        self.frame, ticks = a.steps[self.index]
        self.index += 1
        self.timer = ticks - 1
        self.advanced = True
