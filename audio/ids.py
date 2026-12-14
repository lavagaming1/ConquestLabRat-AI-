"""The sound ids of the Mega Drive sound driver - and which of them the game plays for what.

The 68000 talks to the sound driver with single bytes.  It writes a sound id into one of the driver's queue bytes:

    PlaySfx / PlaySound          move.b #id,v_soundqueue0        ("queue 0")
    PlaySfxSpecial / PlaySound_Special    move.b #id,v_soundqueue1        ("queue 1")

Two writes to the same queue byte in the same frame: the second one wins (that is what makes a Robotnik monitor sound
like a normal hit - see game/powerups.py).  The driver (audio/smps.py) looks at the queue once per frame.

    $81 - $98    music     (the songs; a few of the slots are re-pointed by the game, see MUSIC_SLOTS)
    $A0 - $D1    sound effects (the same: SOUND_SLOTS)
    $E0          fade out the music        $E4   stop all sound

The game code does not use numbers, it uses NAMES ("spring", "ring_loss" ...) so a sound is easy to find in the code
that plays it.  SOUNDS translates a name into (queue, id); None means "the 68000 code calls a routine that does
nothing here", i.e. the hack is silent at this point.  Every entry says which asm line it comes from.
"""

# --- the ids the asm knows by name (_inc/s3.constants.asm) -------------------------------------------------------------
BGM_LEVEL = 0x81            # bgm_UGZ: the slot PlayGameMusic writes the level's song to
BGM_SPEED_SHOES = 0x82      # bgm_MMZ
BGM_BOSS = 0x85             # bgm_GhzRemix
BGM_WORM_BOSS = 0x8C        # bgm_Boss: the worm boss of Arid Valley act 2 plays the song of slot $8C (Music8C, the Sonic 1 boss song) as it is
BGM_INVINCIBLE = 0x87       # bgm_Invincible
BGM_SPECIAL_STAGE = 0x89    # bgm_SS: the special stage's song
BGM_EXTRA_LIFE = 0x88       # bgm_ExtraLife
BGM_EMERALD = 0x93          # bgm_Emerald: the jingle of a Chaos Emerald (the special stage plays it with PlaySfx)
BGM_GAME_OVER = 0x8F        # bgm_GameOver
BGM_FADE = 0xE0             # bgm_Fade
BGM_STOP = 0xE4             # bgm_Stop

SFX_JUMP = 0xA0
SFX_A2 = 0xA2               # a slot: the Miner points it at "MechaTransform"
SFX_DEATH = 0xA3
SFX_SKID = 0xA4
SFX_A5 = 0xA5               # a slot: the Flying Worm points it at "ThrownMisstle"
SFX_HIT_SPIKES = 0xA6
SFX_ELECTRIC = 0xB1
SFX_SS_ITEM = 0xA9          # sfx_SSItem: an UP / DOWN / R block of the special stage
SFX_SS_GOAL = 0xA8          # (also a slot: the Horizontal Vine points it at "BrdigeCollapse")
SFX_HIT_BOSS = 0xAC         # sfx_HitBoss (Boss_HandleHits)
SFX_BUMPER = 0xB4
SFX_SS_GLASS = 0xBA         # sfx_SSGlass: a glass block of the special stage
SFX_CONTINUE = 0xBF         # sfx_Continue: the 50th ring of the special stage
SFX_COLLAPSE = 0xB9         # sfx_Collapse (the worm boss's body falls apart)
SFX_RING = 0xB5
SFX_ROLL = 0xBE
SFX_BREAK_ITEM = 0xC1
SFX_GIANT_RING = 0xC3
SFX_CASH = 0xC5
SFX_RING_LOSS = 0xC6
SFX_WALL_SMASH = 0xCB
SFX_SPRING = 0xCC
SFX_SPIN_DASH = 0xD1
SFX_ENTER_SS = 0xCA         # sfx_EnterSS

QUEUE_NORMAL, QUEUE_SPECIAL = 0, 1

# name -> (queue, id)
SOUNDS = {
    # --- Sonic (ObjSonic.asm) ---
    "jump": (QUEUE_SPECIAL, SFX_JUMP),                  # Sonic_Jump: PlaySfxSpecial sfx_Jump
    "skid": (QUEUE_SPECIAL, SFX_SKID),                  # braking: PlaySfxSpecial sfx_Skid
    "roll": (QUEUE_SPECIAL, SFX_ROLL),                  # PlaySfxSpecial sfx_Roll
    "spindash": (QUEUE_SPECIAL, SFX_SPIN_DASH),         # PlaySfxSpecial sfx_SpinDash   (a pitch-effect sound: it revs up)
    "hurt": (QUEUE_SPECIAL, SFX_DEATH),                 # HurtCharacter: PlaySound_Special with sfx_Death in d0 (this hack has no separate hurt sound)
    "death": (QUEUE_SPECIAL, SFX_DEATH),                # KillCharacter: sfx_Death
    "spikes": (QUEUE_SPECIAL, SFX_HIT_SPIKES),          # sfx_HitSpikes (the spike object, Touch_ChkHurt2)
    "ring_loss": (QUEUE_NORMAL, SFX_RING_LOSS),         # HurtCharacter: PlaySfx sfx_RingLoss
    "game_over": (QUEUE_NORMAL, BGM_GAME_OVER),         # CheckGameOver: PlaySfx bgm_GameOver
    # --- rings and things that break ---
    "ring": (QUEUE_SPECIAL, SFX_RING),                  # collecting a ring: PlaySound_Special sfx_Ring
    "extra_life": (QUEUE_SPECIAL, SFX_CASH),            # the 100th / 200th ring: PlaySound_Special sfx_Cash
    "break_item": (QUEUE_SPECIAL, SFX_BREAK_ITEM),      # monitor / explosion
    "wall_smash": (QUEUE_NORMAL, SFX_WALL_SMASH),
    "spring": (QUEUE_NORMAL, SFX_SPRING),
    "bumper": (QUEUE_NORMAL, SFX_BUMPER),
    "hit_boss": (QUEUE_NORMAL, SFX_HIT_BOSS),            # Boss_HandleHits: PlaySfx sfx_HitBoss
    "collapse": (QUEUE_NORMAL, SFX_COLLAPSE),            # SandWormBallExpload: PlaySfx sfx_Collapse
    "boss_music": (QUEUE_NORMAL, BGM_WORM_BOSS),         # LevelEventsWormBoss: PlaySound bgm_Boss
    "giant_ring": (QUEUE_NORMAL, SFX_GIANT_RING),       # (this hack's slot $C3 holds "BridgeProjectile" - the Miner's throw)
    "ss_goal": (QUEUE_SPECIAL, SFX_SS_GOAL),            # PlaySfxSpecial sfx_SSGoal
    # --- the special stage (Obj09 and SpecialStage in s2.asm).  Its sounds are written with PlaySfx = queue 0, the ring's with
    #     PlaySound_Special (GiveRing) = queue 1 ---
    "enter_ss": (QUEUE_SPECIAL, SFX_ENTER_SS),          # SpecialStage: PlaySfxSpecial sfx_EnterSS
    "ss_music": (QUEUE_NORMAL, BGM_SPECIAL_STAGE),      # SpecialStage: PlaySfx bgm_SS
    "ss_jump": (QUEUE_NORMAL, SFX_JUMP),                # Obj09_Jump: PlaySfx sfx_Jump
    "ss_goal_hit": (QUEUE_NORMAL, SFX_SS_GOAL),         # Obj09_GOAL: PlaySfx sfx_SSGoal
    "ss_item": (QUEUE_NORMAL, SFX_SS_ITEM),             # UP / DOWN / R block: PlaySfx sfx_SSItem
    "ss_glass": (QUEUE_NORMAL, SFX_SS_GLASS),           # Obj09_Glass: PlaySfx sfx_SSGlass
    "ss_continue": (QUEUE_NORMAL, SFX_CONTINUE),        # Obj09_GetCont: PlaySfx sfx_Continue
    "ss_1up": (QUEUE_NORMAL, SFX_CASH),                 # Obj09_Get1Up: PlaySfx sfx_Cash
    "ss_emerald": (QUEUE_NORMAL, BGM_EMERALD),          # Obj09_NoEmer: PlaySfx bgm_Emerald
    "ss_electric": (QUEUE_NORMAL, SFX_ELECTRIC),        # the slot machine's cage while the reels spin: PlaySfx sfx_Electric
    "ss_spike_hit": (QUEUE_NORMAL, SFX_HIT_SPIKES),     # a spike of the slot machine reaches Sonic: PlaySfx sfx_HitSpikes
    # --- silent in this hack: the sound call is commented out, or is a call to a routine that is just `rts` ---
    "fire_dash": None,          # ObjSonic.asm: ;PlaySfx sfx_FireShield ... (commented out)
    "lightning_jump": None,
    "bubble_slam": None,
    "bubble_bounce": None,
    "monitor_ring": None,       # super_ring: `move.w #$B5,d0 / jmp (PlayMusic)` - and PlayMusic (s2.asm 4737) is only `rts`
    "monitor_1up": None,        # sonic_1up: `move.w #$88,d0 / jmp (PlayMusic)` - the same
}

# --- songs the game points the slots at ----------------------------------------------------------------------------
# `move.l #Song,SndDriverMusXX.w`  /  the tables of PlayGameMusic.  (name = the song's name in assets/audio)
MUSIC_LEVEL = {"avz1": "MusicAVZ", "avz2": "MusicAVZ2"}
MUSIC_INDOOR = "MusicAVZ11"         # Level_PlayBgm: the cave section (CurrentIndoorSection) replaces slot $81's song
MUSIC_INVINCIBLE = "Music87"
MUSIC_SPEED_SHOES = "MusicAVZSpeed"
MUSIC_BOSS = "Music8C"

# the python names objects use for `move.l #sfx_X,SndDriverSndXX.w` -> the names in assets/audio
SOUND_SLOT_NAMES = {
    "missile_throw": "sfx_ThrownMisstle",       # Flying Worm   (slot $A5)
    "bridge_collapse": "sfx_BrdigeCollapse",    # Horizontal Vine (slot $A8)
    "mecha_transform": "sfx_MechaTransform",    # Miner         (slot $A2)
}

# the sound ids whose song / sound the game re-points while it runs (the sound test marks them with a *): the level's song, the
# speed shoes' song, the boss song, the invincibility song, and the three sounds objects replace (the Miner, the Flying Worm, the
# Horizontal Vine).  tests/sound_checks.py compares this list with the code.
GAME_SLOTS = frozenset((BGM_LEVEL, BGM_SPEED_SHOES, BGM_BOSS, BGM_INVINCIBLE, SFX_A2, SFX_A5, SFX_SS_GOAL))

# what the driver RAM starts with: SoundDriverMusicList / SoundDriverSoundList are in assets/audio/index.json
# (audio/data.py reads them); nothing is needed here.


def describe(sound_id):
    """A readable name for a sound id (for the sound test and the debug screen)."""
    for name, entry in SOUNDS.items():
        if entry is not None and entry[1] == sound_id:
            return name
    return "$%02X" % sound_id
