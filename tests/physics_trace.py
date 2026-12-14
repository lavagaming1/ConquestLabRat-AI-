"""Records what the real game does for a scripted run, so two versions of the game can be compared frame by frame.

    python tests/physics_trace.py [ROOT] out.json [quick]

ROOT is the folder of the game to run (default: the one this file is in).  The run plays Arid Valley with the Pillow stand-in for pygame
(no window): Sonic starts at the level start and at several other places along the level, and an input script (a fixed pseudo-random
mix of running, jumping, rolling and spindashing - always the same) drives him.  For every frame it writes down what the physics
decided (position, speed, angle, status, animation, camera, rings), and every 30th frame a fingerprint of the finished picture.

Why it exists: when the level data code was widened (more tiles, blocks, chunks, palette lines ...) the old levels had to play
EXACTLY as before.  Run this on the old game and on the new game and compare the two files:

    python tests/physics_trace.py /path/to/old_game old.json
    python tests/physics_trace.py new.json
    python tests/physics_trace.py --compare old.json new.json         (says the first frame where they differ, or that they are identical)
    python tests/physics_trace.py --compare --physics-only old.json new.json
                          for two versions that are MEANT to differ in which objects exist (stage 8 took Shadow Sonic out): only Sonic, the
                          camera, the rings and the score have to be identical in every frame; it says how many frames differ in the number
                          of objects and how many picture fingerprints differ (it does not say WHY - look at the objects of those frames)

A row of a trace: x, y, x (16.16), y (16.16), x speed, y speed, ground speed, status, angle, animation, camera x, camera y, rings, score,
and last the number of live objects (the only column --physics-only does not compare).
"""
import hashlib
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))


def _lcg(seed):
    """A tiny random number generator that gives the same numbers on every machine and Python version."""
    state = seed & 0xFFFFFFFF
    while True:
        state = (state * 1664525 + 1013904223) & 0xFFFFFFFF
        yield state >> 8


def record(root, quick=False):
    sys.path.insert(0, root)
    sys.path.insert(0, os.path.join(root, "tests") if os.path.isdir(os.path.join(root, "tests", "reference")) else HERE)
    import fake_pygame as fp
    sys.modules["pygame"] = fp
    import main
    from game import input as pad

    g = main.Game()
    w = g.world
    frames_per_segment = 240 if quick else 1500
    trace = {"segments": []}

    def find_ground(x):
        """The y of the first ground (path 1, solid from the top, with a shape) below the top of the level at column x, or None."""
        col = w.collision
        for y in range(0, w.level.height, 16):
            word = col.block_word(x, y)
            block = (word & 0x3FF) | ((word >> 16) << 10)
            if block and (word >> 0xC) & 1 and col.shape_of(block, 0):
                return y
        return None

    starts = [("start", w.level.start[0], w.level.start[1])]
    for x in range(900, w.level.width - 400, 2200 if not quick else 6000):
        y = find_ground(x)
        if y is not None:
            starts.append(("x%d" % x, x, y - 24))
    for si, (name, sx, sy) in enumerate(starts):
        g.world.level_inactive = True
        g.world.step()                                   # reload the level (a clean world every segment)
        w = g.world
        w.debug.fly = w.debug.god_mode = False
        s = w.sonic
        s.x, s.y = sx, sy
        s.x_l, s.y_l = sx << 16, sy << 16
        s.x_vel = s.y_vel = s.inertia = 0
        s.status = 0
        s.reset_position_history()
        w.camera.x = max(0, sx - 200)
        w.camera.y = max(0, sy - 112)
        w.objects.load_nearby()
        rng = _lcg(1234 + si)
        held, hold_for = 0, 0
        rows, shots = [], []
        for frame in range(frames_per_segment):
            if hold_for <= 0:
                pick = next(rng) % 10
                held = [pad.RIGHT, pad.RIGHT, pad.RIGHT | pad.A, pad.RIGHT, pad.LEFT, pad.RIGHT | pad.DOWN,
                        pad.DOWN | pad.A, pad.RIGHT | pad.A, pad.UP | pad.RIGHT, pad.RIGHT][pick]
                hold_for = 8 + next(rng) % 40
            hold_for -= 1
            w.pad.set(held)
            w.step()
            s = w.sonic
            rows.append([s.x, s.y, s.x_l, s.y_l, s.x_vel, s.y_vel, s.inertia, s.status, getattr(s, "angle", 0), str(s.anim),
                         w.camera.x, w.camera.y, w.rings.count, w.score, len(list(w.objects.all()))])
            if frame % 30 == 0:
                g.draw()
                shots.append(hashlib.sha1(g.screen.im.tobytes()).hexdigest())
        trace["segments"].append({"name": name, "rows": rows, "shots": shots})
    return trace


def compare(a, b):
    sa, sb = a["segments"], b["segments"]
    if [s["name"] for s in sa] != [s["name"] for s in sb]:
        return "the two runs did not start in the same places: %s / %s" % ([s["name"] for s in sa], [s["name"] for s in sb])
    frames = 0
    for x, y in zip(sa, sb):
        for i, (ra, rb) in enumerate(zip(x["rows"], y["rows"])):
            if ra != rb:
                return "segment %s differs at frame %d:\n  old %s\n  new %s" % (x["name"], i, ra, rb)
        if len(x["rows"]) != len(y["rows"]):
            return "segment %s has a different length" % x["name"]
        for i, (pa, pb) in enumerate(zip(x["shots"], y["shots"])):
            if pa != pb:
                return "segment %s: the picture at frame %d differs" % (x["name"], i * 30)
        frames += len(x["rows"])
    return None if frames else "nothing was compared"


PHYSICS_COLUMNS = 14           # every column of a row except the last one (the number of live objects)


def compare_physics(a, b):
    """(problem or None, how many frames differ in the number of objects, how many picture fingerprints differ, how many fingerprints there are)"""
    sa, sb = a["segments"], b["segments"]
    if [s["name"] for s in sa] != [s["name"] for s in sb]:
        return "the two runs did not start in the same places: %s / %s" % ([s["name"] for s in sa], [s["name"] for s in sb]), 0, 0, 0
    objects = pictures = shots = frames = 0
    for x, y in zip(sa, sb):
        if len(x["rows"]) != len(y["rows"]):
            return "segment %s has a different length" % x["name"], 0, 0, 0
        for i, (ra, rb) in enumerate(zip(x["rows"], y["rows"])):
            if ra[:PHYSICS_COLUMNS] != rb[:PHYSICS_COLUMNS]:
                return "segment %s differs at frame %d:\n  old %s\n  new %s" % (x["name"], i, ra, rb), 0, 0, 0
            objects += ra[PHYSICS_COLUMNS:] != rb[PHYSICS_COLUMNS:]
        pictures += sum(pa != pb for pa, pb in zip(x["shots"], y["shots"]))
        shots += len(x["shots"])
        frames += len(x["rows"])
    return (None if frames else "nothing was compared"), objects, pictures, shots


def main():
    args = sys.argv[1:]
    if args and args[0] == "--compare" and "--physics-only" in args:
        files = [x for x in args[1:] if x != "--physics-only"]
        with open(files[0]) as fa, open(files[1]) as fb:
            a, b = json.load(fa), json.load(fb)
        problem, objects, pictures, shots = compare_physics(a, b)
        if problem:
            print("PHYSICS DIFFERENT: " + problem)
            sys.exit(1)
        n = sum(len(s["rows"]) for s in a["segments"])
        print("PHYSICS IDENTICAL: %d frames in %d places (Sonic's position, speeds, status, angle and animation, the camera, rings and score, every frame); "
              "the number of live objects differs in %d frames and %d of %d picture fingerprints differ" % (n, len(a["segments"]), objects, pictures, shots))
        return
    if args and args[0] == "--compare":
        with open(args[1]) as fa, open(args[2]) as fb:
            a, b = json.load(fa), json.load(fb)
        problem = compare(a, b)
        if problem:
            print("DIFFERENT: " + problem)
            sys.exit(1)
        n = sum(len(s["rows"]) for s in a["segments"])
        print("IDENTICAL: %d frames in %d places (physics numbers every frame, a picture fingerprint every 30th frame)" % (n, len(a["segments"])))
        return
    quick = "quick" in args
    args = [x for x in args if x != "quick"]
    root = os.path.abspath(args[0]) if len(args) == 2 else os.path.abspath(os.path.join(HERE, ".."))
    out = args[-1]
    trace = record(root, quick)
    with open(out, "w") as fh:
        json.dump(trace, fh)
    print("recorded %d frames in %d places -> %s" % (sum(len(s["rows"]) for s in trace["segments"]), len(trace["segments"]), out))


if __name__ == "__main__":
    main()
