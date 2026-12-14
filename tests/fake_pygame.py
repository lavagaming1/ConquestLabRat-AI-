"""A tiny stand-in for the parts of pygame the viewer uses, drawn with Pillow.

It exists only so the game can be run and screenshotted on a machine without pygame (the
author's workspace had none).  Real play uses real pygame; you never need this file.
"""
import numpy as np
from PIL import Image, ImageChops, ImageDraw, ImageFont

QUIT, KEYDOWN, MOUSEMOTION, MOUSEBUTTONDOWN, MOUSEBUTTONUP, MOUSEWHEEL = 256, 768, 1024, 1025, 1026, 1027
SRCALPHA = 0x10000
FULLSCREEN, SCALED = 0x80000000, 0x200
KMOD_SHIFT, KMOD_CTRL = 1, 2
# pygame's blend flags, with pygame's own numbers.  The RGB ones leave the alpha channel alone, the RGBA ones work on all four channels.
BLEND_RGB_ADD = BLEND_ADD = 1
BLEND_RGB_SUB = BLEND_SUB = 2
BLEND_RGB_MULT = BLEND_MULT = 3
BLEND_RGB_MIN = BLEND_MIN = 4
BLEND_RGB_MAX = BLEND_MAX = 5
BLEND_RGBA_ADD, BLEND_RGBA_SUB, BLEND_RGBA_MULT, BLEND_RGBA_MIN, BLEND_RGBA_MAX = 6, 7, 8, 9, 10
_names = ("LEFT RIGHT UP DOWN a d w s ESCAPE F1 F2 F3 F4 F5 F6 1 2 LEFTBRACKET RIGHTBRACKET "
          "SPACE z r PERIOD MINUS EQUALS F7 F8 F9 F10 F11 F12 3 4 5 TAB DELETE HOME COMMA RETURN "
          "p g f h k c x y q e PAGEUP PAGEDOWN KP_ENTER u 6 7 8 b l END").split()
for _i, _n in enumerate(_names, 1):
    globals()["K_" + _n] = _i
PRESSED = set()
EVENTS = []                         # what pygame.event.get() hands out next (the tests put events here)
MODS = [0]
MOUSE = [0, 0]
display_surface = None
CAPTION = [""]                    # the last window title that was set


class Rect:
    def __init__(self, x, y, w, h):
        self.x, self.y, self.w, self.h = x, y, w, h


def _composite(dst, src, x, y, area=None):
    """alpha-composite `src` (a PIL image) onto `dst` at (x, y), clipping at the edges."""
    if area is not None:
        ax, ay, aw, ah = (area.x, area.y, area.w, area.h) if isinstance(area, Rect) else area
        src = src.crop((ax, ay, ax + aw, ay + ah))
    x, y = int(x), int(y)
    sx0, sy0 = max(0, -x), max(0, -y)
    dx0, dy0 = max(0, x), max(0, y)
    w = min(src.width - sx0, dst.width - dx0)
    h = min(src.height - sy0, dst.height - dy0)
    if w <= 0 or h <= 0:
        return
    piece = src.crop((sx0, sy0, sx0 + w, sy0 + h))
    dst.alpha_composite(piece, (dx0, dy0))


def _blend(dst, src, flags):
    """pygame's arithmetic for the special_flags of fill() and blit(): `dst` and `src` are uint8 arrays (h, w, 4), the result is the new `dst`.

        ADD  min(d + s, 255)      SUB  max(d - s, 0)      MULT  (d and s) ? (d * s + 255) >> 8 : 0      MIN  min(d, s)      MAX  max(d, s)
    The RGB flags leave the alpha channel as it is."""
    kind = (flags - 1) % 5 if flags <= 5 else (flags - 6) % 5
    d, s = dst.astype(np.int32), src.astype(np.int32)
    if kind == 0:
        r = np.minimum(d + s, 255)
    elif kind == 1:
        r = np.maximum(d - s, 0)
    elif kind == 2:
        r = np.where((d != 0) & (s != 0), (d * s + 255) >> 8, 0)
    elif kind == 3:
        r = np.minimum(d, s)
    else:
        r = np.maximum(d, s)
    if flags <= 5:
        r[..., 3] = d[..., 3]
    return r.astype(np.uint8)


class Surface:
    def __init__(self, size, flags=0, image=None):
        if image is not None:
            self.im = image
        else:
            fill = (0, 0, 0, 0) if flags & SRCALPHA else (0, 0, 0, 255)
            self.im = Image.new("RGBA", (int(size[0]), int(size[1])), fill)

    def convert_alpha(self):
        return self

    def convert(self):
        return self

    def copy(self):
        return Surface(self.im.size, image=self.im.copy())

    def subsurface(self, rect):
        x, y, w, h = (rect.x, rect.y, rect.w, rect.h) if isinstance(rect, Rect) else rect
        return Surface((w, h), image=self.im.crop((x, y, x + w, y + h)))

    def get_width(self):
        return self.im.width

    def get_height(self):
        return self.im.height

    def get_size(self):
        return self.im.size

    def fill(self, color, rect=None, special_flags=0):
        if special_flags:
            x, y, w, h = (0, 0, *self.im.size) if rect is None else [int(v) for v in rect]
            box = (max(x, 0), max(y, 0), min(x + w, self.im.width), min(y + h, self.im.height))
            if box[2] <= box[0] or box[3] <= box[1]:
                return
            colour = tuple(color[:3]) + ((color[3] if len(color) > 3 else 255),)
            region = np.array(self.im.crop(box))
            solid = np.empty_like(region)
            solid[...] = colour
            self.im.paste(Image.fromarray(_blend(region, solid, special_flags), "RGBA"), box[:2])
        elif rect is not None:
            x, y, w, h = [int(v) for v in rect]
            self.im.paste(tuple(color[:3]) + (color[3] if len(color) > 3 else 255,), (x, y, x + w, y + h))
        else:                                   # (a 4th number is the alpha: fill((0, 0, 0, 0)) clears a see-through surface)
            self.im.paste(tuple(color[:3]) + (color[3] if len(color) > 3 else 255,), (0, 0, *self.im.size))

    def set_alpha(self, value):
        """The whole surface is drawn with this opacity (0-255; None = opaque), like pygame 2 does for per-pixel alpha surfaces."""
        self.alpha = None if value is None else int(value)

    def get_alpha(self):
        return getattr(self, "alpha", None)

    def set_clip(self, rect=None):
        """Drawing (blit) only touches the pixels inside this rectangle; None = the whole surface again."""
        if rect is None:
            self.clip = None
        else:
            x, y, w, h = (rect.x, rect.y, rect.w, rect.h) if isinstance(rect, Rect) else rect
            self.clip = (int(x), int(y), int(x + w), int(y + h))

    def blit(self, src, dest, area=None, special_flags=0):
        image = src.im
        alpha = getattr(src, "alpha", None)
        if alpha is not None and alpha < 255 and not special_flags:
            image = image.copy()
            image.putalpha(image.getchannel("A").point(lambda v: v * alpha // 255))
        clip = getattr(self, "clip", None)
        before = self.im.copy() if clip else None
        if special_flags:
            self._blend_blit(image, int(dest[0]), int(dest[1]), area, special_flags)
        else:
            _composite(self.im, image, dest[0], dest[1], area)
        if clip:                                 # whatever was drawn outside the clip rectangle is taken back
            keep = self.im.copy()
            self.im = before
            self.im.paste(keep.crop(clip), clip[:2])

    def _blend_blit(self, image, x, y, area, flags):
        if area is not None:
            ax, ay, aw, ah = (area.x, area.y, area.w, area.h) if isinstance(area, Rect) else area
            image = image.crop((ax, ay, ax + aw, ay + ah))
        sx0, sy0 = max(0, -x), max(0, -y)
        dx0, dy0 = max(0, x), max(0, y)
        w, h = min(image.width - sx0, self.im.width - dx0), min(image.height - sy0, self.im.height - dy0)
        if w <= 0 or h <= 0:
            return
        src = np.array(image.crop((sx0, sy0, sx0 + w, sy0 + h)))
        dst = np.array(self.im.crop((dx0, dy0, dx0 + w, dy0 + h)))
        self.im.paste(Image.fromarray(_blend(dst, src, flags), "RGBA"), (dx0, dy0))

    def blits(self, seq, doreturn=True):
        for item in seq:
            self.blit(*item)


class _Draw:
    @staticmethod
    def rect(surf, color, rect, width=0):
        x, y, w, h = [int(v) for v in rect]
        if w <= 0 or h <= 0:
            return
        d = ImageDraw.Draw(surf.im)
        if width:
            d.rectangle([x, y, x + w - 1, y + h - 1], outline=tuple(color))
        else:
            d.rectangle([x, y, x + w - 1, y + h - 1], fill=tuple(color))

    @staticmethod
    def line(surf, color, p1, p2, width=1):
        ImageDraw.Draw(surf.im).line([tuple(p1), tuple(p2)], fill=tuple(color), width=width)

    @staticmethod
    def circle(surf, color, center, radius, width=0):
        x, y = center
        box = [x - radius, y - radius, x + radius, y + radius]
        d = ImageDraw.Draw(surf.im)
        if width:
            d.ellipse(box, outline=tuple(color))
        else:
            d.ellipse(box, fill=tuple(color))


draw = _Draw()


class _Transform:
    @staticmethod
    def flip(surf, fx, fy):
        im = surf.im
        if fx:
            im = im.transpose(Image.FLIP_LEFT_RIGHT)
        if fy:
            im = im.transpose(Image.FLIP_TOP_BOTTOM)
        return Surface(im.size, image=im)

    @staticmethod
    def scale(surf, size):
        return Surface(size, image=surf.im.resize((int(size[0]), int(size[1])), Image.NEAREST))

    @staticmethod
    def rotate(surf, angle):
        """Like pygame: counter-clockwise for a positive angle, no smoothing, the new picture holds the whole turned one."""
        return Surface((1, 1), image=surf.im.rotate(angle, resample=Image.NEAREST, expand=True))

    @staticmethod
    def rotozoom(surf, angle, scale):
        """Like pygame: counter-clockwise, smoothed."""
        im = surf.im
        if scale != 1:
            im = im.resize((max(1, round(im.width * scale)), max(1, round(im.height * scale))), Image.BILINEAR)
        return Surface((1, 1), image=im.rotate(angle, resample=Image.BILINEAR, expand=True))


transform = _Transform()


class _Image:
    @staticmethod
    def frombuffer(buf, size, fmt):
        return Surface(size, image=Image.frombytes(fmt, size, bytes(buf)))

    @staticmethod
    def load(path):
        return Surface((1, 1), image=Image.open(path).convert("RGBA"))


image = _Image()


class _Font:
    class Font:
        def __init__(self, name, size):
            self.f = ImageFont.load_default(size=size)

        def render(self, text, aa, color):
            box = self.f.getbbox(text)
            im = Image.new("RGBA", (box[2] + 2, box[3] + 4), (0, 0, 0, 0))
            ImageDraw.Draw(im).text((0, 0), text, fill=tuple(color) + (255,), font=self.f)
            return Surface(im.size, image=im)


font = _Font()


class _Display:
    @staticmethod
    def set_mode(size, flags=0):
        global display_surface
        display_surface = Surface(size)
        return display_surface

    @staticmethod
    def set_caption(t):
        CAPTION[0] = t

    @staticmethod
    def flip():
        pass


display = _Display()


class _Keys:
    def __getitem__(self, k):
        return k in PRESSED


class _Key:
    @staticmethod
    def get_pressed():
        return _Keys()

    @staticmethod
    def get_mods():
        return MODS[0]


key = _Key()


class _Mouse:
    @staticmethod
    def get_pos():
        return tuple(MOUSE)

    @staticmethod
    def get_pressed():
        return (False, False, False)


mouse = _Mouse()


class _Event:
    @staticmethod
    def get():
        events = list(EVENTS)
        del EVENTS[:]
        return events


event = _Event()


class _Time:
    class Clock:
        def tick(self, fps=0):
            return 16

        def get_fps(self):
            return 60.0


time = _Time()


class _Mixer:
    """The game itself never makes sound (audio/player.py does, in another process); main.py only switches pygame's own mixer off."""
    @staticmethod
    def quit():
        pass

    @staticmethod
    def get_init():
        return None


mixer = _Mixer()


def init():
    pass


def quit():
    pass
