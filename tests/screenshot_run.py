"""Runs the real game loop with the Pillow stand-in for pygame and saves screenshots (no window needed).

    python tests/screenshot_run.py out_folder

It plays a short scripted session (the keys it "presses" are listed in SCRIPT) and saves a picture now and then, so
you can see Sonic, the objects and the debug mode without opening a window.  Real play uses real pygame.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, HERE)
import fake_pygame as fp  # noqa: E402

sys.modules["pygame"] = fp
import main  # noqa: E402
import config  # noqa: E402


def shot(game, path):
    game.draw()
    game.screen.im.convert("RGB").save(path)
    print("saved", path)


def hold(*keys):
    fp.PRESSED.clear()
    fp.PRESSED.update(keys)


def run(game, frames, keys=()):
    hold(*keys)
    for _ in range(frames):
        game.tick()


def main_run(out):
    os.makedirs(out, exist_ok=True)
    g = main.Game()
    w = lambda: g.world
    shot(g, os.path.join(out, "01_start.png"))

    # walk left off the ledge and fall
    run(g, 60, (fp.K_LEFT,))
    run(g, 60, ())
    shot(g, os.path.join(out, "02_after_walk_left.png"))
    s = w().sonic
    print("sonic", hex(s.x), hex(s.y), s.anim, "status", s.status)

    # debug mode on: overlays
    g.debug.handle_event(type("E", (), {"type": fp.KEYDOWN, "key": fp.K_F1})())
    for k in (fp.K_F2 + 0, fp.K_F3, fp.K_F4, fp.K_F5, fp.K_F6, fp.K_F7):
        g.debug.key_down(k, 0)
    run(g, 3, ())
    shot(g, os.path.join(out, "03_debug_overlays.png"))


if __name__ == "__main__":
    main_run(sys.argv[1] if len(sys.argv) > 1 else "shots")
