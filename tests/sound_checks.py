"""Headless checks of the game's side of the sound: what the game tells the sound driver, and when.

    python tests/sound_checks.py                 (runs every check)
    python tests/sound_checks.py monitor         (only the checks whose name contains "monitor")

The game never makes a sound itself.  It writes commands (game/sound.py: "play $A0", "make sound $A5 play the Flying
Worm's missile") and main.py hands them to the audio player once per frame.  These checks run the real game (the same
way tests/object_checks.py does), take the commands out of `world.sound` and compare them with what the 68000 code does -
the asm lines are quoted in game/sound.py, audio/ids.py and the game code that makes the calls.  A few of them then
feed the commands to the real sound driver (audio/smps.py), to prove that what the game says is something the driver
understands.

Nothing here needs a sound card, a window or pygame.  (The sound itself is checked by tests/audio_checks.py.)
"""
import os
import re
import sys
import types

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, "..")
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)
import object_checks as oc  # noqa: E402   (installs the fake pygame, builds the Game)
import fake_pygame as fp  # noqa: E402
import config  # noqa: E402
import levels  # noqa: E402
from audio import ids  # noqa: E402
from audio.data import SoundLibrary  # noqa: E402
from audio.smps import PLAYING  # noqa: E402
from game import input as pad  # noqa: E402
from game import powerups  # noqa: E402
from game.sound import LEVEL_RESTART_MUSIC_DELAY, NullAudio, Sound  # noqa: E402
from game.world import World  # noqa: E402

_LIB = [None]


def library():
    if _LIB[0] is None:
        _LIB[0] = SoundLibrary.load(os.path.join(ROOT, "assets", "audio"))
    return _LIB[0]


class RecordingAudio:
    """Stands in for the audio player (game/sound.py's NullAudio has the same four methods) and keeps what it was sent."""
    alive = True
    error = ""
    stats = {"song": "test", "underruns": 0, "backlog": 0, "ms_per_frame": 1.0}

    def __init__(self):
        self.sent = []              # one list of commands per send() = per displayed frame
        self.polled = 0
        self.closed = False

    def send(self, ops):
        self.sent.append(list(ops))

    def poll(self):
        self.polled += 1

    def set_volume(self, volume):
        pass

    def close(self):
        self.closed = True


# ---------------------------------------------------------------------------------------------------------
# helpers
# ---------------------------------------------------------------------------------------------------------
def game():
    """The Game of tests/object_checks.py (it is made the first time a scene is built)."""
    if oc.GAME is None:
        oc.scene(0x100, 0x100)
    return oc.GAME


def quiet(w):
    """Forgets the commands the scene's own level start made - and the song that is waiting to start after it."""
    w.sound.take()
    w.sound.delayed.clear()
    return w


def start_scene(frames=20):
    """Sonic standing at the start of the level, nothing said to the sound driver yet."""
    w = oc.scene(*game().world.level.start)
    oc.run(w, frames)
    assert not w.sonic.status & 2, "Sonic should be standing on the floor"
    return quiet(w)


def step(w, held=0):
    """One frame of the game; returns the commands it made."""
    w.pad.set(held)
    w.step()
    return w.sound.take()


def run_frames(w, frames, held=0):
    """Returns [commands of frame 1, commands of frame 2, ...]."""
    return [step(w, held) for _ in range(frames)]


def flat(frames):
    return [op for ops in frames for op in ops]


def heard(ops):
    """The commands that start or change sounds.  (An Angry Miner points slot $A2 at its sound every time it is made, and
    it can be made again every other frame while Sonic is far above or below it - those commands change nothing.)"""
    return [op for op in ops if op[0] != "sslot"]


def calm(w):
    """Removes the enemies, so that a check of something else is not disturbed by them (see object_checks.remove_objects)."""
    oc.remove_objects(w, "Miner", "Skorp", "Tonbo", "PoshBee", "FlyingWorm", "Caterpede", "Caterpillar")
    return w


def standing(w):
    """Run a couple of frames so that Sonic is in his normal state (not 'just placed')."""
    run_frames(w, 3)
    quiet(w)
    assert w.sonic.code == w.sonic.control
    return w


def below_the_screen(w):
    """Puts the dead Sonic far under the bottom of the screen (CheckGameOver looks at that)."""
    s = w.sonic
    s.y = w.camera.max_y + 0x101
    s.y_l = s.y << 16


def icon(kind, x):
    """What a monitor's icon looks like to game/powerups.py."""
    return types.SimpleNamespace(kind=kind, x=x)


# ---------------------------------------------------------------------------------------------------------
# game/sound.py and audio/ids.py by themselves
# ---------------------------------------------------------------------------------------------------------
# The table, written out again from the asm (PlaySfx / PlaySound = queue 0 = "play", PlaySfxSpecial / PlaySound_Special = queue 1 =
# "special"; s2.macros.asm 241-246) - and from each place in the code that plays the sound.
EXPECTED_SOUNDS = {
    "jump": ("special", 0xA0), "skid": ("special", 0xA4), "roll": ("special", 0xBE), "spindash": ("special", 0xD1),
    "hurt": ("special", 0xA3), "death": ("special", 0xA3), "spikes": ("special", 0xA6),
    "ring_loss": ("play", 0xC6), "game_over": ("play", 0x8F),
    "ring": ("special", 0xB5), "extra_life": ("special", 0xC5), "break_item": ("special", 0xC1),
    "wall_smash": ("play", 0xCB), "spring": ("play", 0xCC), "bumper": ("play", 0xB4), "giant_ring": ("play", 0xC3),
    "ss_goal": ("special", 0xA8),
    "hit_boss": ("play", 0xAC), "collapse": ("play", 0xB9), "boss_music": ("play", 0x8C),      # the worm boss of Arid Valley act 2 (game/objects/wormboss.py)
    "fire_dash": None, "lightning_jump": None, "bubble_slam": None, "bubble_bounce": None,
    "monitor_ring": None, "monitor_1up": None,
    # the special stage (stage 15): SpecialStage (s2.asm 13375, 13442) and Obj09 / the slot machine (63081 ... 63914); ids from _inc/s3.constants.asm
    "enter_ss": ("special", 0xCA), "ss_music": ("play", 0x89), "ss_jump": ("play", 0xA0), "ss_goal_hit": ("play", 0xA8), "ss_item": ("play", 0xA9),
    "ss_glass": ("play", 0xBA), "ss_continue": ("play", 0xBF), "ss_1up": ("play", 0xC5), "ss_emerald": ("play", 0x93), "ss_electric": ("play", 0xB1),
    "ss_spike_hit": ("play", 0xA6),
}


def check_every_name_plays_the_right_command():
    s = Sound()
    assert set(ids.SOUNDS) == set(EXPECTED_SOUNDS), set(ids.SOUNDS) ^ set(EXPECTED_SOUNDS)
    for name, want in EXPECTED_SOUNDS.items():
        s.play_name(name)
        assert s.take() == ([] if want is None else [want]), name
    silent = [n for n, e in EXPECTED_SOUNDS.items() if e is None]
    print("  %d sounds, %d of them silent in the ROM too: %s" % (len(EXPECTED_SOUNDS), len(silent), ", ".join(silent)))
    try:
        s.play_name("no_such_sound")
    except KeyError:
        pass
    else:
        raise AssertionError("a name that does not exist must not be ignored quietly")


def check_slots_and_helpers():
    s = Sound()
    s.set_slot(0x85, "Music8C")
    s.set_slot(0xA5, "missile_throw")
    s.set_slot(0xA2, "mecha_transform")
    s.set_slot(0xA8, "bridge_collapse")
    s.set_slot(0xA9, "sfx_Direct")
    assert s.take() == [("mslot", 0x85, "Music8C"), ("sslot", 0xA5, "sfx_ThrownMisstle"), ("sslot", 0xA2, "sfx_MechaTransform"),
                        ("sslot", 0xA8, "sfx_BrdigeCollapse"), ("sslot", 0xA9, "sfx_Direct")]
    assert s.take() == [], "take() forgets what it gave"
    s.clear_pitch()
    s.pause()
    s.unpause()
    assert s.take() == [("pitch",), ("pause",), ("unpause",)]
    s.game_music("MusicAVZ")
    assert s.take() == [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)]
    s.game_music("MusicAVZ", indoor=True)
    assert s.take() == [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)], "the cave song is for the level start only (Level_PlayBgm)"
    s.game_music("MusicAVZ", indoor=True, level_start=True)
    assert s.take() == [("mslot", 0x81, "MusicAVZ"), ("mslot", 0x81, ids.MUSIC_INDOOR), ("play", 0x81)]
    s.invincibility_music()
    assert s.take() == [("mslot", 0x87, "Music87"), ("play", 0x87)]
    s.speed_shoes_music()
    assert s.take() == [("mslot", 0x82, "MusicAVZSpeed"), ("play", 0x82)]
    # waiting commands count down once per tick()
    s.level_start("MusicAVZ", restart=True)
    assert s.take() == [("pitch",), ("play", 0xE0)]
    for n in range(LEVEL_RESTART_MUSIC_DELAY - 1):
        s.tick()
        assert s.ops == [], n
    s.tick()
    assert s.take() == [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)]
    s.tick()
    assert s.take() == [] and s.delayed == []
    # a second restart while the first one is still waiting replaces it
    s.level_start("MusicAVZ", restart=True)
    s.tick()
    s.level_start("MusicAVZ", restart=True)
    assert len(s.delayed) == 1 and s.delayed[0][0] == LEVEL_RESTART_MUSIC_DELAY
    print("  ok")


def check_every_sound_name_the_game_uses_exists():
    print("== (a mistyped name would crash the game at that moment, so every name in the code is looked up here)")
    lib = library()
    root = os.path.join(ROOT, "game")
    sources = [os.path.join(dp, f) for dp, _, fs in os.walk(root) for f in fs if f.endswith(".py")]
    sources.append(os.path.join(ROOT, "main.py"))
    used, slots, slot_plays, variables = set(), [], [], set()
    for path in sources:
        text = open(path, encoding="utf-8").read()
        rel = os.path.relpath(path, ROOT)
        text = "\n".join(line for line in text.splitlines() if not line.lstrip().startswith(("def ", "#")))
        for m in re.finditer(r"play_sfx\(([^)]*)\)", text):
            quoted = re.findall(r'"([A-Za-z_0-9]+)"', m.group(1))
            used.update(quoted)
            assert quoted or re.fullmatch(r"\s*[a-z_]+\s*", m.group(1)), "%s: play_sfx(%s)" % (rel, m.group(1))
        for m in re.finditer(r'play_name\("([A-Za-z_0-9]+)"\)', text):
            used.add(m.group(1))                                        # (the special stage says its sounds with self.sound.play_name("ss_jump"))
        for m in re.finditer(r'^\s*sfx\s*=\s*"([a-z_0-9]+)"', text, re.M):
            variables.add(m.group(1))                                   # (game/rings.py picks "ring" or "extra_life" first)
        for m in re.finditer(r'set_sfx_slot\((0x[0-9A-Fa-f]+),\s*"([A-Za-z_0-9]+)"\)', text):
            slots.append((rel, int(m.group(1), 16), m.group(2)))
        for m in re.finditer(r"play_sfx_slot\((0x[0-9A-Fa-f]+)\)", text):
            slot_plays.append((rel, int(m.group(1), 16)))
    print("  names the code plays:", ", ".join(sorted(used | variables)))
    for name in used | variables:
        assert name in ids.SOUNDS, "game code plays '%s', which audio/ids.py does not know" % name
    unused = set(ids.SOUNDS) - used - variables
    assert not unused, "audio/ids.py lists names that no code plays: %s" % sorted(unused)

    def slot_exists(sound_id):
        if sound_id < 0xA0:
            return 0x81 <= sound_id < 0x81 + len(lib.music_slots)
        return sound_id - 0xA0 < len(lib.sound_slots)

    for name, entry in ids.SOUNDS.items():
        if entry is not None:
            assert slot_exists(entry[1]), "%s: sound id %02X is not in the sound tables" % (name, entry[1])
    for rel, slot, name in slots:
        real = ids.SOUND_SLOT_NAMES.get(name, name)
        assert slot_exists(slot) and (real in lib.sfx or real in lib.music), "%s: slot %02X -> '%s' does not exist" % (rel, slot, name)
        assert (slot < 0xA0) == (real in lib.music), "%s: '%s' is a %s but slot %02X is a %s slot" % (
            rel, name, "song" if real in lib.music else "sound effect", slot, "music" if slot < 0xA0 else "sound")
    for rel, slot in slot_plays:
        assert slot_exists(slot), "%s plays slot %02X" % (rel, slot)
    print("  slots re-pointed:", ", ".join("%02X=%s" % (s, n) for _, s, n in slots))
    sound_py = open(os.path.join(ROOT, "game", "sound.py"), encoding="utf-8").read()
    through_sound_py = {getattr(ids, n) for n in re.findall(r"set_slot\(ids\.([A-Z_0-9]+)", sound_py)}
    assert {s for _, s, _ in slots} | through_sound_py == set(ids.GAME_SLOTS), \
        "audio/ids.py GAME_SLOTS (the * marks of the sound test) does not match what the code re-points"
    for name in list(ids.MUSIC_LEVEL.values()) + [ids.MUSIC_INDOOR, ids.MUSIC_INVINCIBLE, ids.MUSIC_SPEED_SHOES, ids.MUSIC_BOSS]:
        assert name in lib.music, name
    for key, spec in levels.LEVELS.items():
        assert spec.get("music", "MusicAVZ") in lib.music, key
    for name in ids.SOUND_SLOT_NAMES.values():
        assert name in lib.sfx, name
    print("  all names exist in the sound library (%d songs, %d sound effects)" % (len(lib.music), len(lib.sfx)))


# ---------------------------------------------------------------------------------------------------------
# the level
# ---------------------------------------------------------------------------------------------------------
def check_level_start():
    print("== the level starts: pitch cleared, slot $81 = the level's song, PlaySound $81")
    g = game()
    w = World(g.level, g.assets)
    g.world = w
    assert w.level_song == "MusicAVZ" == ids.MUSIC_LEVEL["avz1"]
    assert w.sound.take() == [("pitch",), ("mslot", 0x81, "MusicAVZ"), ("play", 0x81)]
    assert w.sound.delayed == []
    w.indoor_section = 1                                    # (the cave is not in this port yet: what Level_PlayBgm would do)
    w.sound.level_start(w.level_song, False, bool(w.indoor_section))
    assert w.sound.take() == [("pitch",), ("mslot", 0x81, "MusicAVZ"), ("mslot", 0x81, "MusicAVZ11"), ("play", 0x81)]
    w.indoor_section = 0
    # Act 2 plays its own song
    assert ids.MUSIC_LEVEL["avz2"] == "MusicAVZ2"


def check_restart_fades_the_song_and_starts_it_again():
    print("== Sonic dies: the level reloads, the song fades out ($E0), and %d frames later it starts again" % LEVEL_RESTART_MUSIC_DELAY)
    w = start_scene()
    w.level_inactive = True
    assert step(w) == [("pitch",), ("play", 0xE0)]
    assert w.sound.delayed == [[LEVEL_RESTART_MUSIC_DELAY, ("level_music", "MusicAVZ", False)]]
    frames = run_frames(w, LEVEL_RESTART_MUSIC_DELAY + 10)
    when = [n for n, ops in enumerate(frames, 1) if ("play", 0x81) in ops]
    assert when == [LEVEL_RESTART_MUSIC_DELAY], when
    assert frames[LEVEL_RESTART_MUSIC_DELAY - 1] == [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)]
    assert flat(frames[:LEVEL_RESTART_MUSIC_DELAY - 1]) == [] and flat(frames[LEVEL_RESTART_MUSIC_DELAY:]) == []
    # and when the level is reloaded again before the song came back, only the last song starts
    w.level_inactive = True
    step(w)
    run_frames(w, 20)
    w.level_inactive = True
    step(w)
    assert len(w.sound.delayed) == 1
    frames = run_frames(w, LEVEL_RESTART_MUSIC_DELAY + 5)
    assert [n for n, ops in enumerate(frames, 1) if ("play", 0x81) in ops] == [LEVEL_RESTART_MUSIC_DELAY]


# ---------------------------------------------------------------------------------------------------------
# Sonic
# ---------------------------------------------------------------------------------------------------------
def check_jump():
    print("== jumping: PlaySfxSpecial sfx_Jump, then clr.l DefaultSoundPitch")
    w = start_scene()
    assert step(w, pad.A) == [("special", 0xA0), ("pitch",)]
    ops = flat(run_frames(w, 60, pad.A))
    assert ("special", 0xA0) not in ops, "holding the button does not jump again"
    run_frames(w, 80)                                       # land
    assert w.sonic.status & 2 == 0
    assert step(w, pad.C) == [("special", 0xA0), ("pitch",)], "any of the three buttons"


def check_skid_and_roll():
    print("== braking hard = skid sound, curling up while running = roll sound")
    w = oc.scene(*game().world.level.start, xv=0x600, inertia=0x600)
    quiet(w)
    assert step(w, pad.LEFT) == [("special", 0xA4)]
    w = oc.scene(*game().world.level.start, xv=0x300, inertia=0x300)
    quiet(w)
    assert step(w, pad.DOWN) == [("special", 0xBE)]
    assert w.sonic.status & 4, "he is rolling"
    assert flat(run_frames(w, 20, pad.DOWN)) == [], "once only"


def check_spin_dash():
    print("== spin dash: every press of the button revs (PlaySfxSpecial sfx_SpinDash)")
    w = start_scene()
    run_frames(w, 20, pad.DOWN)
    assert w.sonic.anim == "duck"
    assert flat(run_frames(w, 5, pad.DOWN)) == []
    assert step(w, pad.DOWN | pad.A) == [("special", 0xD1)]
    assert flat(run_frames(w, 3, pad.DOWN)) == []
    assert step(w, pad.DOWN | pad.A) == [("special", 0xD1)]
    assert flat(run_frames(w, 3, pad.DOWN)) == []
    assert step(w, pad.DOWN | pad.B) == [("special", 0xD1)]
    assert w.sonic.peel_dash_id > 0
    release = flat(run_frames(w, 3, 0))
    print("  release: sonic rolling =", bool(w.sonic.status & 4), "- commands:", release)
    assert w.sonic.status & 4 and all(op != ("special", 0xD1) for op in release), "letting go does not rev"
    # the driver ends the "revving" pitch when Sonic jumps out of the roll
    assert step(w, pad.A) == [("special", 0xA0), ("pitch",)]


def check_rings_and_extra_lives():
    print("== a ring is PlaySound_Special sfx_Ring; the 100th (and 200th) ring plays the extra life sound instead")
    w = start_scene()
    lives = w.lives
    w.rings.count = 5
    w.rings.collect()
    assert w.sound.take() == [("special", 0xB5)]
    w.rings.count = 98
    w.rings.collect()
    assert w.sound.take() == [("special", 0xB5)] and w.lives == lives
    w.rings.collect()
    assert w.rings.count == 100 and w.sound.take() == [("special", 0xC5)] and w.lives == lives + 1
    w.rings.collect()
    assert w.sound.take() == [("special", 0xB5)] and w.lives == lives + 1, "only the first one at 100"
    w.rings.count = 199
    w.rings.collect()
    assert w.rings.count == 200 and w.sound.take() == [("special", 0xC5)] and w.lives == lives + 2
    # really touching a ring in the level does the same
    w = start_scene()
    index = min(range(len(w.rings.x)), key=lambda i: abs(w.rings.x[i] - w.sonic.x) + abs(w.rings.y[i] - w.sonic.y))
    w = oc.scene(w.rings.x[index], w.rings.y[index])
    quiet(w)
    count = w.rings.count
    ops = step(w)
    print("  Sonic put on ring %d: rings %d -> %d, commands %s" % (index, count, w.rings.count, ops))
    assert w.rings.state[index] and w.rings.count == count + 1 and ("special", 0xB5) in ops


def check_hurt_with_rings():
    print("== hit with rings: PlaySfx sfx_RingLoss (queue 0), then the hurt sound (queue 1)")
    w = standing(start_scene())
    w.rings.count = 5
    assert w.sonic.hurt(None)
    assert w.sound.take() == [("play", 0xC6), ("special", 0xA3)], "this hack has no separate hurt sound: HurtCharacter plays sfx_Death"
    assert w.rings.count == 0


def check_hurt_by_spikes():
    print("== an object in the spike range (Obj36 ... Touch_ChkHurt2) hurts with sfx_HitSpikes instead")
    w = standing(start_scene())
    w.rings.count = 5
    assert w.sonic.hurt(None, spikes=True)
    assert w.sound.take() == [("play", 0xC6), ("special", 0xA6)]
    # through the touch code, the way an object asks for it
    from game import touch
    w = standing(start_scene())
    w.rings.count = 5
    spike = types.SimpleNamespace(x=w.sonic.x + 8, is_spikes=True)
    touch._chk_hurt(w, w.sonic, spike)
    assert w.sound.take() == [("play", 0xC6), ("special", 0xA6)]
    w = standing(start_scene())
    w.rings.count = 5
    touch._chk_hurt(w, w.sonic, types.SimpleNamespace(x=w.sonic.x + 8))
    assert w.sound.take() == [("play", 0xC6), ("special", 0xA3)], "an ordinary enemy"
    # a shield takes the hit: no rings are lost, so no ring sound - but the hurt sound plays
    w = standing(start_scene())
    w.sonic.shield = "fire"
    w.rings.count = 5
    assert w.sonic.hurt(None)
    assert w.sound.take() == [("special", 0xA3)] and w.rings.count == 5
    # and nothing at all while he blinks
    w = standing(start_scene())
    w.sonic.invulnerable_time = 50
    touch._chk_hurt(w, w.sonic, types.SimpleNamespace(x=w.sonic.x + 8))
    assert w.sound.take() == []


def check_death():
    print("== no rings: KillCharacter always ends with sfx_Death, whatever hit him")
    for spikes in (False, True):
        w = standing(start_scene())
        w.rings.count = 0
        assert w.sonic.hurt(None, spikes=spikes)
        assert w.sound.take() == [("special", 0xA3)], spikes
    w = standing(start_scene())
    w.sonic.kill()
    assert w.sound.take() == [("special", 0xA3)]
    # the debug god mode and fly mode do nothing: and so do their sounds
    w = standing(start_scene())
    w.debug.god_mode = True
    w.rings.count = 3
    assert not w.sonic.hurt(None)
    assert w.sound.take() == []
    w.debug.god_mode = False


def check_game_over():
    print("== the last life: bgm_GameOver is played with PlaySfx once he is well below the screen")
    w = standing(start_scene())
    w.lives = 2
    w.sonic.kill()
    quiet(w)
    below_the_screen(w)
    w.sonic.check_game_over()
    assert w.lives == 1 and not w.game_over and w.sound.take() == []
    w = standing(start_scene())
    w.lives = 1
    w.sonic.kill()
    quiet(w)
    below_the_screen(w)
    w.sonic.check_game_over()
    assert w.lives == 0 and w.game_over and w.sound.take() == [("play", 0x8F)]


def check_the_whole_death_sequence():
    print("== died with no rings: death sound, then the fade, the reload and the song again")
    w = standing(start_scene())
    w.lives = 3
    w.rings.count = 0
    w.sonic.kill()
    assert w.sound.take() == [("special", 0xA3)]
    music = lambda ops: [op for op in heard(ops) if op[0] in ("pitch", "mslot") or op[1] in (0xE0, 0x81, 0x8F)]
    got = [(n, music(ops)) for n, ops in enumerate(run_frames(w, 700), 1) if music(ops)]
    print("  ", got)
    assert w.lives == 2 and not w.game_over
    assert [ops for _, ops in got] == [[("pitch",), ("play", 0xE0)], [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)]]
    assert got[1][0] - got[0][0] == LEVEL_RESTART_MUSIC_DELAY


# ---------------------------------------------------------------------------------------------------------
# monitors and power-ups
# ---------------------------------------------------------------------------------------------------------
def check_monitor_break_and_super_ring():
    print("== a monitor breaks (sfx_Break) and the Super Ring is silent: PlayMusic is only `rts` in this hack")
    w = calm(oc.jump_scene(0x510, 0x1D0 - 0x30, yv=0x300))
    quiet(w)
    oc.monitor_at(w, 0x510, 0x1D0)
    frames = [heard(ops) for ops in run_frames(w, 90)]
    got = [(n, ops) for n, ops in enumerate(frames) if ops]
    print("  ", got, "rings", w.rings.count)
    assert [ops for _, ops in got] == [[("special", 0xC1)]], "break sound only - no ring or jingle for +10 rings"
    assert w.rings.count == 10


def check_monitor_one_up_is_silent_too():
    print("== the Super Ring that takes you past 100 rings gives a life and no jingle (sonic_1up -> PlayMusic -> rts)")
    w = calm(oc.jump_scene(0x510, 0x1D0 - 0x30, yv=0x300))
    w.rings.count = 95
    quiet(w)
    lives = w.lives
    frames = [heard(ops) for ops in run_frames(w, 90)]
    assert w.lives == lives + 1 and w.rings.count == 105
    assert [ops for ops in frames if ops] == [[("special", 0xC1)]]


def check_monitor_invincibility_music():
    print("== invincibility monitor: slot $87 = Music87, PlaySound $87")
    w = calm(oc.jump_scene(0x14AC, 0x8D0 - 0x30))
    quiet(w)
    frames = [heard(ops) for ops in run_frames(w, 60)]
    got = [(n, ops) for n, ops in enumerate(frames) if ops]
    print("  ", got)
    assert w.sonic.invincible
    assert [ops for _, ops in got] == [[("special", 0xC1)], [("mslot", 0x87, "Music87"), ("play", 0x87)]]
    # a second monitor only refills the time: the song keeps playing
    s = w.sonic
    s.invincibility_time = 5
    powerups.give(w, s, icon(3, s.x))
    assert w.sound.take() == [] and s.invincibility_time == 0x96


def check_monitor_speed_shoes_music():
    print("== speed shoes monitor: slot $82 = MusicAVZSpeed, PlaySound $82 (Change_Music_Tempo is `rts`)")
    w = calm(oc.jump_scene(0x312, 0x4F0 - 0x30))
    quiet(w)
    frames = [heard(ops) for ops in run_frames(w, 60)]
    got = [(n, ops) for n, ops in enumerate(frames) if ops]
    print("  ", got)
    assert w.sonic.speed_shoes
    assert [ops for _, ops in got] == [[("special", 0xC1)], [("mslot", 0x82, "MusicAVZSpeed"), ("play", 0x82)]]


def check_monitor_robotnik_overwrites_its_own_sound():
    print("== Robotnik monitor: sfx_HitSpikes and then the hurt sound go to the SAME queue byte - only the second is heard")
    w = standing(calm(start_scene()))
    w.rings.count = 5
    powerups.give(w, w.sonic, icon(0, w.sonic.x + 8))
    ops = w.sound.take()
    assert ops == [("special", 0xA6), ("play", 0xC6), ("special", 0xA3)], ops
    # the driver sees the writes in the order they happened: the second write to queue 1 wins.  (CycleSoundQueue takes ONE
    # sound per frame - the ring loss sound, it was on queue 0 - and puts the other one back for the next frame.)
    from audio.player import AudioEngine
    eng = AudioEngine(library())
    eng.step(ops)
    eng.step()
    playing = [t for t in eng.driver.sfx if t.control & PLAYING]
    assert any(t.data is eng.driver.sound_list[0xA3 - 0xA0].data for t in playing), "the hurt / death sound plays"
    assert any(t.data is eng.driver.sound_list[0xC6 - 0xA0].data for t in playing), "next to the ring loss sound"
    assert not any(t.data is eng.driver.sound_list[0xA6 - 0xA0].data for t in playing), "the spikes sound never starts"
    w = standing(calm(start_scene()))
    w.rings.count = 0
    powerups.give(w, w.sonic, icon(0, w.sonic.x + 8))
    assert w.sound.take() == [("special", 0xA6), ("special", 0xA3)]
    # it does nothing at all while he is invincible or blinking
    for what in ("invincible", "invulnerable_time"):
        w = standing(calm(start_scene()))
        setattr(w.sonic, what, 5)
        powerups.give(w, w.sonic, icon(0, w.sonic.x + 8))
        assert w.sound.take() == [], what


def check_shield_monitors_are_silent():
    print("== the shield monitors and the shield moves make no sound in this hack (the calls are commented out)")
    w = standing(calm(start_scene()))
    for kind in (4, 5, 6):
        powerups.give(w, w.sonic, icon(kind, w.sonic.x))
    assert w.sound.take() == [], "(the shield monitors play nothing)"
    for name in ("fire_dash", "lightning_jump", "bubble_slam", "bubble_bounce", "monitor_ring", "monitor_1up"):
        w.play_sfx(name)
    assert w.sound.take() == []
    assert [n for _, n in w.sfx_log][-6:] == ["fire_dash", "lightning_jump", "bubble_slam", "bubble_bounce", "monitor_ring", "monitor_1up"], \
        "(the debug screen still shows that the game asked for them)"


def tick8_next(w):
    """Sets the frame counter so that the NEXT step is one where the power-up timers count (every 8th frame)."""
    w.frame = (w.frame & ~7) + 7


def check_invincibility_ends():
    print("== invincibility runs out: the level song comes back - unless a boss fight is on or he is drowning")
    for boss, air, expect in ((0, 0x1E, True), (1, 0x1E, False), (0, 0xB, False), (0, 0xC, True)):
        w = standing(calm(start_scene()))
        w.boss_id = boss
        s = w.sonic
        s.air_left = air
        s.invincible, s.invincibility_time = True, 1
        tick8_next(w)
        ops = step(w)
        assert not s.invincible
        want = [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)] if expect else []
        assert ops == want, (boss, air, ops)
    # the timer only moves on every 8th frame
    w = standing(calm(start_scene()))
    w.sonic.invincible, w.sonic.invincibility_time = True, 2
    seen = [step(w) for _ in range(40)]
    when = [n for n, ops in enumerate(seen) if ops]
    assert len(when) == 1 and seen[when[0]] == [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)] and not w.sonic.invincible
    assert when[0] >= 8, "two ticks of 8 frames: the first one cannot end it"
    # the quirk of the ROM, copied: after the power-up the cave plays the outdoor song again
    w = standing(calm(start_scene()))
    w.indoor_section = 1
    w.sonic.invincible, w.sonic.invincibility_time = True, 1
    tick8_next(w)
    assert step(w) == [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)]
    w.indoor_section = 0


def check_speed_shoes_end():
    print("== the speed shoes run out: normal speed, and the level song - unless invincibility is still playing its own")
    w = standing(calm(start_scene()))
    s = w.sonic
    powerups.shoes(w, s, icon(7, s.x))
    assert w.sound.take() == [("mslot", 0x82, "MusicAVZSpeed"), ("play", 0x82)]
    assert s.top_speed == 0xC00
    s.speedshoes_time = 1
    tick8_next(w)
    assert step(w) == [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)]
    assert not s.speed_shoes and s.top_speed == 0x700
    w = standing(calm(start_scene()))
    s = w.sonic
    s.speed_shoes, s.speedshoes_time = True, 1
    s.invincible, s.invincibility_time = True, 50
    tick8_next(w)
    assert step(w) == [], "invincible: that song goes on"
    assert not s.speed_shoes


# ---------------------------------------------------------------------------------------------------------
# objects
# ---------------------------------------------------------------------------------------------------------
def check_object_slots():
    print("== objects that point a sound id at another sound (move.l #sfx_X,SndDriverSndXX.w)")
    w, vine = oc.hv_scene()
    quiet(w)
    assert ("sslot", 0xA8, "sfx_BrdigeCollapse") in flat(run_frames(w, 2)), "horizontal vine"
    w, head, pin = oc.worm_scene()
    quiet(w)
    pin()
    assert ("sslot", 0xA5, "sfx_ThrownMisstle") in flat(run_frames(w, 2)), "flying worm"
    w, m, pin = oc.miner_scene()
    quiet(w)
    pin()
    assert ("sslot", 0xA2, "sfx_MechaTransform") in flat(run_frames(w, 2)), "angry miner"


def check_miner_throw_sounds():
    print("== the Angry Miner throws: sfx_GiantRing on queue 0 and whatever slot $A2 holds on queue 1")
    w, m, pin = oc.miner_scene()
    quiet(w)
    throws = []
    for i in range(400):
        pin()
        w.step()
        ops = heard(w.sound.take())
        if ("play", 0xC3) in ops:
            throws.append((i, ops))
    print("  ", throws)
    assert len(throws) >= 3
    for _, ops in throws:
        assert ops.index(("special", 0xA2)) == ops.index(("play", 0xC3)) + 1, ops


def check_boss_music_slot():
    print("== the Sonic 4 boss event: slot $85 now holds Music8C, PlaySound $85")
    w = oc.scene(oc.S4_EVENT_X - (oc.LOAD_DISTANCE - 1), 0x4CC)        # (just inside the distance at which the object manager makes the event object)
    quiet(w)
    ops = flat(run_frames(w, 3))
    assert [op for op in heard(ops) if op[0] in ("mslot", "play")] == [("mslot", 0x85, "Music8C"), ("play", 0x85)], ops
    from audio.player import AudioEngine
    eng = AudioEngine(library())
    eng.step([("mslot", 0x81, "MusicAVZ"), ("play", 0x81)])
    eng.step([op for op in ops if op[0] in ("mslot", "play")])
    assert eng.song == "Music8C", "the driver plays the boss song"


# ---------------------------------------------------------------------------------------------------------
# main.py
# ---------------------------------------------------------------------------------------------------------
def check_main_loop_sends_the_commands_once_per_frame():
    print("== Game.tick() hands the frame's commands to the audio player, and polls it")
    g = game()
    oc.scene(*g.world.level.start)
    rec = RecordingAudio()
    g.audio = rec
    try:
        quiet(g.world)
        g.tick()
        g.tick()
        fp.PRESSED.update({fp.K_SPACE})
        g.tick()
        fp.PRESSED.clear()
        assert rec.sent[0] == [] and rec.sent[1] == []
        assert rec.sent[2] == [("special", 0xA0), ("pitch",)], rec.sent
        assert rec.polled == 3 and len(rec.sent) == 3
        assert g.world.sound.ops == [], "everything was handed over"
    finally:
        g.audio = NullAudio()
        fp.PRESSED.clear()


def check_main_passes_the_sound_options():
    print("== main.py: --no-sound, --record-sound and the config switch decide whether and how the audio player starts")
    import audio.player
    g = game()
    made = []

    class FakePlayer(RecordingAudio):
        def __init__(self, settings):
            RecordingAudio.__init__(self)
            self.settings = settings
            made.append(self)

    real_player, real_argv, real_enabled = audio.player.AudioPlayer, sys.argv, config.AUDIO_ENABLED
    audio.player.AudioPlayer = FakePlayer
    try:
        for argv, enabled, device, wav in ((["main.py"], True, "pygame", None),
                                           (["main.py", "--record-sound", "x.wav"], True, "wav", "x.wav"),
                                           (["main.py", "--record-sound"], True, "wav", "conquest_sound.wav"),
                                           (["main.py", "--record-sound", "--no-sound"], True, None, None),
                                           (["main.py", "--no-sound"], True, None, None),
                                           (["main.py"], False, None, None)):
            sys.argv, config.AUDIO_ENABLED = argv, enabled
            g.audio = NullAudio()
            del made[:]
            g.start_audio()
            if device is None:
                assert not made and isinstance(g.audio, NullAudio), argv
            else:
                assert len(made) == 1 and g.audio is made[0], argv
                got = made[0].settings
                assert got["device"] == device and got["wav_path"] == wav, (argv, got)
                assert got["volume"] == config.AUDIO_VOLUME and got["fm_gain"] == config.AUDIO_FM_GAIN and got["psg_gain"] == config.AUDIO_PSG_GAIN
                assert got["directory"].endswith(os.path.join("assets", "audio")) and os.path.isdir(got["directory"])
    finally:
        audio.player.AudioPlayer, sys.argv, config.AUDIO_ENABLED = real_player, real_argv, real_enabled
        g.audio = NullAudio()


def check_start_button_pauses_the_music():
    print("== Enter pauses the game and the music (f_pausemusic); Enter again carries on")
    g = game()
    oc.scene(*g.world.level.start)
    rec = RecordingAudio()
    g.audio = rec
    try:
        quiet(g.world)
        frame = g.world.frame
        fp.EVENTS.append(types.SimpleNamespace(type=fp.KEYDOWN, key=fp.K_RETURN))
        g.tick()
        assert g.paused and rec.sent[-1] == [("pause",)] and g.world.frame == frame, "paused: the game stands still"
        g.tick()
        assert rec.sent[-1] == [] and g.world.frame == frame
        fp.EVENTS.append(types.SimpleNamespace(type=fp.KEYDOWN, key=fp.K_KP_ENTER))
        g.tick()
        assert not g.paused and rec.sent[-1] == [("unpause",)] and g.world.frame == frame + 1
        # not when there are no lives left (the original does not pause then either), and not when the option is off
        g.world.game_over = True
        g.toggle_pause()
        assert not g.paused and rec.sent[-1] == [("unpause",)] and g.world.sound.ops == []
        g.world.game_over = False
        config.PAUSE_WITH_START = False
        try:
            g.toggle_pause()
            assert not g.paused and g.world.sound.ops == []
        finally:
            config.PAUSE_WITH_START = True
    finally:
        g.audio = NullAudio()
        g.paused = False
        g.debug.toast("", 0)
        fp.EVENTS.clear()


def check_rewind_keeps_the_sound_consistent():
    print("== the debug rewind copies the world: the waiting song after a restart is copied with it")
    w = start_scene()
    w.level_inactive = True
    step(w)
    run_frames(w, 10)
    copy = w.clone()
    assert copy.sound.delayed == w.sound.delayed and copy.sound.delayed is not w.sound.delayed
    frames = run_frames(copy, LEVEL_RESTART_MUSIC_DELAY)
    assert [n for n, ops in enumerate(frames) if ("play", 0x81) in ops] == [LEVEL_RESTART_MUSIC_DELAY - 10 - 1], "10 of the 60 frames had passed"
    assert w.sound.delayed and w.sound.delayed[0][0] == LEVEL_RESTART_MUSIC_DELAY - 10, "the original is untouched"


# ---------------------------------------------------------------------------------------------------------
# game -> driver -> chips
# ---------------------------------------------------------------------------------------------------------
def rms(pcm):
    import numpy as np
    return float(np.sqrt(np.mean(np.asarray(pcm, dtype=np.float64) ** 2)))


def check_every_sound_test_entry_plays():
    print("== every entry of the F8 sound test is something the driver can play")
    from audio.player import AudioEngine
    from game.debug import Debug
    d = Debug(game())
    d.open_sound_test()
    by_name, by_id, effects = d.sound_names
    d.show_sound = False
    eng = AudioEngine(library())
    for name, text in by_name:
        eng.step([("play", 0xE4)])
        eng.step([("mslot", 0x81, name), ("play", 0x81)])
        for _ in range(30):
            eng.step()
        assert eng.song == name, (name, eng.song)
        assert any(t.control & PLAYING for t in eng.driver.music), name + " is not playing"
    for sound_id, text in by_id:
        eng.step([("play", 0xE4)])
        eng.step([("play", sound_id)])
        for _ in range(5):
            eng.step()
    for sound_id, text in effects:
        eng.step([("play", 0xE4)])
        eng.step([("special", sound_id)])
        for _ in range(5):
            eng.step()
    print("  %d songs by name, %d ids and %d effects played" % (len(by_name), len(by_id), len(effects)))


def check_playing_the_game_into_the_real_driver():
    print("== the game plays into the real sound driver and chips: jumps, rings, a hit, music changes")
    import numpy as np
    from audio.player import AudioEngine
    g = game()
    w = World(g.level, g.assets)
    g.world = w
    eng = AudioEngine(library())
    pcm = [eng.step(w.sound.take())]
    assert eng.song == "MusicAVZ"
    seen = {}
    jumps = 0
    for f in range(1, 700):
        held = pad.RIGHT | (pad.A if (f % 45) < 12 else 0)
        w.pad.set(held)
        w.step()
        if f == 300:
            w.rings.count = 3
            w.rings.collect()
        if f == 400:
            w.sonic.hurt(None)
        if f == 520:
            powerups.give(w, w.sonic, icon(3, w.sonic.x))
        ops = w.sound.take()
        for op in ops:
            seen[op] = seen.get(op, 0) + 1
        pcm.append(eng.step(ops))
        if ("special", 0xA0) in ops and not jumps:
            jumps += 1
            assert any(t.control & PLAYING and t.data is eng.driver.sound_list[0].data for t in eng.driver.sfx), "the jump sound plays"
        if ("special", 0xB5) in ops:                    # (the ring sound is a pair that takes turns: left speaker $CE, right speaker $B5)
            pair = (eng.driver.sound_list[0xCE - 0xA0].data, eng.driver.sound_list[0xB5 - 0xA0].data)
            assert any(t.control & PLAYING and t.data in pair for t in eng.driver.sfx), "the ring sound plays"
    out = np.concatenate(pcm)
    print("  %d frames, %d samples, peak %d, rms %.0f, song now: %s, commands seen: %s" % (
        len(pcm), len(out), np.abs(out).max(), rms(out), eng.song, sorted(set(op[0] for op in seen))))
    assert len(out) == 700 * 735 and np.abs(out).max() > 2000 and np.abs(out).max() <= 32767
    assert seen.get(("special", 0xA0), 0) >= 3 and seen.get(("special", 0xB5), 0) >= 1
    assert seen.get(("play", 0x87)) == 1 and eng.song == "Music87", "invincibility music at the end"


def check_a_restart_is_as_loud_as_the_first_start():
    print("== after a death the song starts again at full volume (the fade-out of the old one must not leak into the new one)")
    from audio.player import AudioEngine
    g = game()
    w = World(g.level, g.assets)
    g.world = w
    eng = AudioEngine(library())
    first = [eng.step(w.sound.take())]
    for f in range(119):
        w.pad.set(0)
        w.step()
        first.append(eng.step(w.sound.take()))
    w.rings.count = 0
    w.sonic.kill()
    starts, pcm, start_frame = [], [], None
    for f in range(900):
        w.pad.set(0)
        w.step()
        ops = w.sound.take()
        if ("play", 0x81) in ops:
            starts.append(f)
            start_frame = len(pcm)
        pcm.append(eng.step(ops))
        if start_frame is not None and len(pcm) - start_frame >= 120:
            break
    assert len(starts) == 1, starts
    second = pcm[start_frame:start_frame + 120]
    a, b = rms(first), rms(second)
    print("  song restarted %d frames after the death; rms of the first 2 s: %.0f, of the first 2 s after the restart: %.0f" % (starts[0], a, b))
    assert a > 500 and 0.8 < b / a < 1.25, (a, b)


CHECKS = [v for k, v in sorted(globals().items(), key=lambda kv: kv[1].__code__.co_firstlineno if callable(kv[1]) and hasattr(kv[1], "__code__") else 0)
          if k.startswith("check_")]


def main(argv):
    wanted = argv[1] if len(argv) > 1 else ""
    ran = failed = 0
    for check in CHECKS:
        if wanted not in check.__name__:
            continue
        print("==", check.__name__[6:].replace("_", " "))
        ran += 1
        try:
            check()
        except Exception:
            import traceback
            traceback.print_exc()
            failed += 1
    print("%d checks run, %d failed" % (ran, failed))
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
