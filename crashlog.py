"""crashlog.py - when something goes wrong you SEE it: crash_log.txt, the console and a message box all say what and where.

main.py does `import crashlog` before anything else, so the errors of every file it imports afterwards are caught too: a typo in the object file you
just wrote, a bad line in levels.py or config.py.  (Python stops reading such a file and the game never starts - the old handler in main() had not
started yet either, so only the console knew, and a console that closes by itself knew nothing.)  What it reports:

    the game stops with an error                    -> crash_log.txt + the console + a message box with the file and the line to look at first
    an error in a thread (the game goes on)         -> crash_log.txt + the console
    no new frame for HANG_SECONDS (an endless loop) -> crash_log.txt says where every thread is standing; the top line of MainThread is the stuck one
    Python itself dies (a crash inside SDL ...)     -> Python's own last words (faulthandler) go to crash_log.txt too

crash_log.txt only grows: the newest report is at the bottom, and it starts again when it is bigger than MAX_LOG bytes.  Delete it whenever you like.
It lives next to main.py (in the temp folder when that folder does not let us write).  A syntax error in main.py ITSELF cannot be caught by anything
that main.py does - keep your own code in other files.

Try it:  python main.py --crash-test   (an error)        python main.py --hang-test   (an endless loop: the report comes after HANG_SECONDS)
"""
import atexit
import datetime
import faulthandler
import os
import platform
import sys
import tempfile
import threading
import time
import traceback

HERE = os.path.dirname(os.path.abspath(__file__))
MESSAGE_BOX = True              # a window with the error (a console can close the moment the game stops; a window cannot be missed).  False = no box
HANG_SECONDS = 10               # the game loop gave no sign of life for this long = "stuck".  0 = never say it
MAX_LOG = 300000                # crash_log.txt starts again when it is bigger than this many bytes

_state = {"watching": False,    # watch() has been called
          "beat": 0.0,          # time.monotonic() of the last frame the game loop finished
          "notes": None}        # the file Python writes its last words to when it dies for real (faulthandler)


# ---------------------------------------------------------------------------------------------------------------------------------------
# the log file, the console, the box
# ---------------------------------------------------------------------------------------------------------------------------------------
def _open_log():
    """crash_log.txt open for adding (next to main.py; the temp folder if that one does not let us write).  None: no folder would."""
    for folder in (HERE, tempfile.gettempdir()):
        path = os.path.join(folder, "crash_log.txt")
        try:
            too_long = os.path.exists(path) and os.path.getsize(path) > MAX_LOG
            return open(path, "w" if too_long else "a", encoding="utf-8", errors="replace")
        except OSError:
            pass
    return None


def _save(text):
    """Adds text to the log.  Returns the path of the log, or None when nothing could be written."""
    try:
        fh = _open_log()
        if fh is None:
            return None
        with fh:
            fh.write(text)
        return fh.name
    except (OSError, ValueError):
        return None


def _say(text):
    """Writes to the console (under pythonw.exe there is none: sys.stderr is None)."""
    try:
        sys.stderr.write(text)
        sys.stderr.flush()
    except Exception:
        pass


def _box(text, title="Conquest crashed"):
    """A window with the text.  Never raises: a box that cannot be shown is just not shown."""
    if not MESSAGE_BOX:
        return
    try:
        if sys.platform == "win32":
            import ctypes
            ctypes.windll.user32.MessageBoxW(None, text, title, 0x10 | 0x40000)         # an error icon, on top of every window (the full screen game too)
        elif sys.platform != "darwin" and os.environ.get("DISPLAY"):
            import tkinter
            from tkinter import messagebox
            root = tkinter.Tk()
            root.withdraw()
            messagebox.showerror(title, text)
            root.destroy()
    except Exception:
        pass


def _header(what):
    """The top of every report: when, what, and the versions (they are the first thing I ask about)."""
    pygame = sys.modules.get("pygame")
    return "%s\n%s  -  %s\nPython %s, pygame %s, %s\ncommand: %s\n\n" % (
        "=" * 110, datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S"), what, platform.python_version(),
        getattr(getattr(pygame, "version", None), "ver", "(not loaded)"), platform.platform(), " ".join(sys.argv))


def _inside(path):
    """Is this one of the project's own files (inside the folder of main.py - and not a Python or a library that is installed in there)?"""
    try:
        full = os.path.normcase(os.path.abspath(path))
        if not full.startswith(os.path.normcase(HERE) + os.sep) or "-packages" in full:
            return False
        return not any(full.startswith(os.path.normcase(p) + os.sep) for p in (sys.prefix, sys.base_prefix, sys.exec_prefix))
    except (ValueError, TypeError):
        return False


def _short(path):
    """A file name as short as it can be: relative to the folder of main.py when it is one of the project's own."""
    return os.path.relpath(os.path.abspath(path), HERE).replace(os.sep, "/") if _inside(path) else path


def _place(frames):
    """'game/objects/masher.py, line 57:  self.x_vel = speedx' - the innermost step of the list that is a file of yours (else simply the last one)."""
    frames = [f for f in frames if not str(f.filename).startswith("<")]
    if not frames:
        return ""
    f = ([f for f in frames if _inside(f.filename)] or frames)[-1]
    return "%s, line %s:  %s" % (_short(f.filename), f.lineno, (f.line or "").strip())


def _look_here(kind, exc, tb):
    """Where to look first.  A syntax error says its own file and line (the traceback only ends at the import line that reached it)."""
    try:
        if issubclass(kind, SyntaxError) and not str(getattr(exc, "filename", None) or "<").startswith("<"):
            return "%s, line %s:  %s" % (_short(exc.filename), exc.lineno, (exc.text or "").strip())
        return _place(traceback.extract_tb(tb))
    except Exception:
        return ""


# ---------------------------------------------------------------------------------------------------------------------------------------
# an error that stops the game
# ---------------------------------------------------------------------------------------------------------------------------------------
def crashed(kind, exc, tb, cleanup=None):
    """The game stops because of this error: saves the report, prints it, calls cleanup() (main.py gives pygame.quit, so the game window is gone
    before the box appears), shows the box.  This function must never be the thing that fails."""
    try:
        text = "".join(traceback.format_exception(kind, exc, tb))
        look = _look_here(kind, exc, tb)
        path = _save(_header("the game crashed") + ("LOOK HERE FIRST:  %s\n\n" % look if look else "") + text + "\n")
        saved = ("The details were saved in %s - send me that file." % path) if path else "The details could not be saved (no folder to write in)."
        _say(text + "\nThe game crashed.  " + saved + "\n")
        try:
            what = str(exc)[:300]
        except Exception:
            what = "(the text of this error cannot be made)"
        words = "%s: %s\n\n%s%s" % (kind.__name__, what, ("Look here first:  %s\n\n" % look) if look else "", saved)
    except Exception:
        sys.__excepthook__(kind, exc, tb)
        return
    if cleanup:
        try:
            cleanup()
        except Exception:
            pass
    _box(words)


def _excepthook(kind, exc, tb):
    """Python calls this for an error nobody caught - also one that happens while main.py is still importing the other files."""
    if issubclass(kind, KeyboardInterrupt):                 # Ctrl+C is you stopping the game, not a crash
        sys.__excepthook__(kind, exc, tb)
    else:
        crashed(kind, exc, tb)


def _thread_hook(args):
    """An error in a thread ends the thread and nothing else: the game goes on, so the report is written without a box."""
    if issubclass(args.exc_type, SystemExit):
        return
    try:
        name = args.thread.name if args.thread else "?"
        text = "".join(traceback.format_exception(args.exc_type, args.exc_value, args.exc_traceback))
        path = _save(_header("an error in the thread %r (the game goes on)" % name) + text + "\n")
        _say("Error in the thread %r:\n%s(saved in %s)\n" % (name, text, path))
    except Exception:
        pass


sys.excepthook = _excepthook
threading.excepthook = _thread_hook


# ---------------------------------------------------------------------------------------------------------------------------------------
# a game that stops answering, a Python that dies
# ---------------------------------------------------------------------------------------------------------------------------------------
def beat():
    """main.py calls this once per frame: 'the game loop is alive'."""
    _state["beat"] = time.monotonic()


def watch():
    """Called when the game loop starts: Python's last words for a real crash, and the hang detector."""
    if _state["watching"]:
        return
    _state["watching"] = True
    beat()
    notes = _open_log()                                     # (stays empty unless Python dies: an empty file is removed again when the game ends)
    try:
        faulthandler.enable(file=notes)
        _state["notes"] = notes
        atexit.register(_close_notes)
    except Exception:
        if notes:
            notes.close()
    threading.Thread(target=_watchdog, name="crashlog-watchdog", daemon=True).start()


def _close_notes():
    notes = _state["notes"]
    try:
        faulthandler.disable()
        notes.close()
        if os.path.getsize(notes.name) == 0:                # nothing happened: no empty crash_log.txt left behind
            os.remove(notes.name)
    except (OSError, AttributeError, ValueError):
        pass


def _watchdog():
    """A thread that looks once a second whether the game loop beats.  Says it once per freeze (again after the game has answered once more)."""
    said = False
    while True:
        time.sleep(max(0.05, min(1.0, HANG_SECONDS / 4.0)) if HANG_SECONDS else 1.0)
        late = time.monotonic() - _state["beat"]
        if not HANG_SECONDS or late < HANG_SECONDS:
            said = False
        elif not said:
            said = True
            try:
                _hang(late)
            except Exception:                               # (a bug in the report must not end the watching)
                pass


def _hang(late):
    """The game loop has been silent for `late` seconds: the report says where every thread is standing."""
    path = _save(_header("the game did not answer for %d seconds (an endless loop?)" % late)
                 + "Where every thread is standing, the newest call first.  The top line of MainThread is the place the game is stuck in:\n\n")
    try:
        if path:
            with open(path, "a", encoding="utf-8") as fh:
                faulthandler.dump_traceback(fh, all_threads=True)               # (it writes below what _save wrote: the file is closed there)
                fh.write("\n")
    except (OSError, ValueError):
        pass
    try:
        look = _place(traceback.extract_stack(sys._current_frames()[threading.main_thread().ident]))
    except Exception:
        look = ""
    saved = ("The details were saved in %s - send me that file." % path) if path else "The details could not be saved."
    _say("\nThe game does not answer (for %d seconds now).  Probably an endless loop%s\n%s\n" % (
        late, (" - the game is stuck at:\n  " + look) if look else ".", saved))
    _box("The game has not answered for %d seconds - probably an endless loop in your code.\n\n%s%s\n\nIt may still wake up; if not, close its window."
         % (late, ("It is stuck here:  %s\n\n" % look) if look else "", saved), "Conquest does not answer")
