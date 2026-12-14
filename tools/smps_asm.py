"""The SMPS assembler lives in audio/smps_asm.py now (the game uses it too).  This file only keeps the old name working."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from audio.smps_asm import *  # noqa: E402,F401,F403
from audio.smps_asm import AsmError, Assembled, assemble  # noqa: E402,F401
