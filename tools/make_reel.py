"""Demo slice item 8: film the 60 s Burst Hose reel and check it.

Runs client/harness/demo_reel.gd under Godot's Movie Maker at a fixed frame rate (so the reel's timing does not depend on
how fast the machine renders), converts the recording to H.264 MP4 with ffmpeg, and checks both the film and what Godot
printed while filming it:
  - the MP4 is 1920 x 1080, REEL_S seconds and REEL_S x FPS frames (ffprobe);
  - Godot printed no error line (a line starting SCRIPT ERROR or ERROR:, or containing Parse Error);
  - demo_reel.gd printed SHOT 1 to SHOT 11, in order;
  - the caption on screen in the middle of the time-lapse (LAPSE_READ) is LAPSE_TEXT as claim_site.gd's source spells it;
  - Godot itself says it recorded REEL_S x FPS frames. Godot draws nothing while its window cannot draw (minimised or
    covered), and the AVI is then padded to full length with the last image: on 21/10/2026 a film whose last 11 s were
    one frozen image passed every other check, and Godot's log said "1470 frames".
Five controls must each be rejected: the reel cut two seconds short, the log without its LAPSE_READ line, the log with a
SCRIPT ERROR line added, the log of a film Godot recorded short, and a film that runs past its timeout (killed with
every process it started).

Usage: python tools/make_reel.py --out <dir>
  <dir>/reel.avi         Movie Maker recording
  <dir>/reel-godot.log   everything Godot printed while filming
  <dir>/reel.mp4         the reel, written only when every check passes and every control is rejected
  <dir>/reel.FAILED.mp4  the converted film when anything fails; it is not the reel
exit 0 = reel.mp4 was written, 1 = otherwise
"""
import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))
import run_harness as rh  # noqa: E402
from phase4_check import gate_env  # noqa: E402  (APPDATA for Godot's user:// folder under the done gate)

WIDTH, HEIGHT, FPS = 1920, 1080, 30
REEL_S = 60.0  # the sum of the shot lengths in client/harness/demo_reel.gd SHOTS
SHOT_COUNT = 11  # the number of shots in client/harness/demo_reel.gd SHOTS
FILM_TIMEOUT_S = 270  # about 3 x the first clean film (87 s, 21/10/2026)
# The done gate's System32-only PATH finds neither; fall back to WinGet's links, as run_harness.py does for Godot.
WINGET_LINKS = os.path.join(os.environ.get("USERPROFILE", ""), "AppData", "Local", "Microsoft", "WinGet", "Links")
FFMPEG = shutil.which("ffmpeg") or os.path.join(WINGET_LINKS, "ffmpeg.exe")
FFPROBE = shutil.which("ffprobe") or os.path.join(WINGET_LINKS, "ffprobe.exe")
CLAIM_SITE = os.path.join(rh.CLIENT, "levels", "l2_claim_site", "claim_site.gd")
ERROR_LINE = re.compile(r"^(SCRIPT ERROR|ERROR:)|Parse Error")
RECORDED = re.compile(r"^(\d+) frames at (\d+) FPS")
# Exact Godot lines that start with ERROR: but are known to be harmless, each with the reason. Never widen ERROR_LINE.
HARMLESS = []


def problems(mp4):
    """Every way the MP4 differs from the reel: size, length and frame count. [] when it is the reel."""
    probe = subprocess.run([FFPROBE, "-v", "error", "-select_streams", "v:0", "-count_frames", "-show_entries",
                            "stream=width,height,nb_read_frames:format=duration", "-of", "json", mp4],
                           capture_output=True, text=True)
    if probe.returncode != 0:
        return [f"ffprobe could not read {mp4}: {probe.stderr.strip()}"]
    info = json.loads(probe.stdout)
    stream = (info.get("streams") or [{}])[0]
    found = []
    if (stream.get("width"), stream.get("height")) != (WIDTH, HEIGHT):
        found.append(f"size {stream.get('width')} x {stream.get('height')}, the reel is {WIDTH} x {HEIGHT}")
    duration = float(info.get("format", {}).get("duration", 0))
    if abs(duration - REEL_S) > 0.1:
        found.append(f"length {duration:.2f} s, the reel is {REEL_S:.0f} s")
    frames = int(stream.get("nb_read_frames", 0))
    if frames != round(REEL_S * FPS):
        found.append(f"{frames} frames, the reel is {round(REEL_S * FPS)}")
    return found


def lapse_literal():
    """LAPSE_TEXT as the string literal in claim_site.gd spells it (its newline written \\n), or None if it is not there.
    The reel prints the caption with c_escape(), which spells it the same way."""
    with open(CLAIM_SITE, encoding="utf-8") as f:
        m = re.search(r'^const LAPSE_TEXT := "((?:[^"\\]|\\.)*)"$', f.read(), re.M)
    return m.group(1) if m else None


def log_problems(log, lapse):
    """Every way Godot's output while filming differs from a clean reel. [] when it is clean."""
    lines = log.splitlines()
    found = [f"Godot error line: {line}" for line in lines if ERROR_LINE.search(line) and line not in HARMLESS]
    shots = [line for line in lines if line.startswith("SHOT ")]
    if len(shots) != SHOT_COUNT or any(not s.startswith(f"SHOT {i} ") for i, s in enumerate(shots, 1)):
        found.append(f"shot markers {shots}, the reel prints SHOT 1 to SHOT {SHOT_COUNT} in order")
    reads = [line[len("LAPSE_READ "):] for line in lines if line.startswith("LAPSE_READ ")]
    if lapse is None:
        found.append(f"time-lapse caption: no LAPSE_TEXT literal in {CLAIM_SITE}")
    elif reads != [lapse]:
        found.append(f"time-lapse caption {reads}, claim_site.gd LAPSE_TEXT is {lapse!r}")
    recorded = [m.groups() for m in map(RECORDED.match, lines) if m]
    if recorded != [(str(round(REEL_S * FPS)), str(FPS))]:
        found.append(f"Godot recorded {recorded} (frames, FPS), the reel is {round(REEL_S * FPS)} frames at {FPS} FPS")
    return found


def film(cmd, log_path, timeout, env=None):
    """Runs cmd with all its output in log_path. Returns its exit code, or None when it ran past timeout seconds; then it
    and every process it started are killed."""
    with open(log_path, "w", encoding="utf-8") as log:
        proc = subprocess.Popen(cmd, stdout=log, stderr=subprocess.STDOUT, env=env)
        try:
            return proc.wait(timeout=timeout)
        except subprocess.TimeoutExpired:
            subprocess.run(["taskkill", "/T", "/F", "/PID", str(proc.pid)], capture_output=True)
            proc.wait()
            return None


def controls(mp4, log, lapse, out):
    """Each control by name: True when the check rejects it."""
    caught = {}
    if os.path.exists(mp4):
        short = os.path.join(out, "control-short.mp4")
        subprocess.run([FFMPEG, "-y", "-v", "error", "-i", mp4, "-t", str(REEL_S - 2), "-c", "copy", short], check=True)
        caught["reel two seconds short"] = any(p.startswith("length") for p in problems(short))
        os.remove(short)
    else:
        caught["reel two seconds short"] = False
    no_read = "\n".join(line for line in log.splitlines() if not line.startswith("LAPSE_READ "))
    caught["log without LAPSE_READ"] = any(p.startswith("time-lapse caption") for p in log_problems(no_read, lapse))
    with_error = log + "\nSCRIPT ERROR: control line added by make_reel.py\n"
    caught["log with a SCRIPT ERROR"] = any(p.startswith("Godot error line") for p in log_problems(with_error, lapse))
    short_film = re.sub(r"(?m)^\d+ frames at", "1470 frames at", log)
    caught["log of a film Godot recorded short"] = any(p.startswith("Godot recorded") for p in log_problems(short_film, lapse))
    hang = film([sys.executable, "-c", "import time; time.sleep(120)"], os.path.join(out, "control-hang.log"), 2)
    os.remove(os.path.join(out, "control-hang.log"))
    caught["film past its timeout"] = hang is None
    return caught


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True)
    out = os.path.abspath(ap.parse_args().out)
    os.makedirs(out, exist_ok=True)
    avi, log_path = os.path.join(out, "reel.avi"), os.path.join(out, "reel-godot.log")
    part, mp4, failed = (os.path.join(out, n) for n in ("reel.partial.mp4", "reel.mp4", "reel.FAILED.mp4"))
    for f in (avi, log_path, part, mp4, failed):
        if os.path.exists(f):
            os.remove(f)
    started = time.monotonic()
    code = film([rh.GODOT, "--path", rh.CLIENT, "--write-movie", avi, "--fixed-fps", str(FPS),
                 "--resolution", f"{WIDTH}x{HEIGHT}", "--script", "res://harness/demo_reel.gd"], log_path, FILM_TIMEOUT_S, gate_env())
    took = time.monotonic() - started
    with open(log_path, encoding="utf-8", errors="replace") as f:
        log = f.read()
    found = []
    if code is None:
        found.append(f"Godot ran past {FILM_TIMEOUT_S} s and was killed")
    elif code != 0:
        found.append(f"Godot exit {code}")
    lapse = lapse_literal()
    found += log_problems(log, lapse)
    if not os.path.exists(avi):
        found.append("no recording")
    else:
        conv = subprocess.run([FFMPEG, "-y", "-v", "error", "-i", avi, "-c:v", "libx264", "-preset", "slow", "-crf",
                               "18", "-pix_fmt", "yuv420p", "-movflags", "+faststart", part], capture_output=True, text=True)
        if conv.returncode != 0:
            found.append(f"ffmpeg exit {conv.returncode}: {conv.stderr.strip()[-500:]}")
        else:
            found += problems(part)
    for p in found:
        print("FAIL:", p)
    caught = controls(part, log, lapse, out)
    for name, ok in caught.items():
        print(f"control {name}: {'caught' if ok else 'NOT CAUGHT'}")
    passed = not found and all(caught.values())
    if os.path.exists(part):
        os.replace(part, mp4 if passed else failed)
    print(f"film took {took:.0f} s (timeout {FILM_TIMEOUT_S} s); Godot's output is in {log_path}")
    if not passed:
        print(f"REEL: FAIL{f' (the film is {failed}, not the reel)' if os.path.exists(failed) else ''}")
        return 1
    print(f"REEL: PASS ({mp4}, {REEL_S:.0f} s, {WIDTH} x {HEIGHT}, {round(REEL_S * FPS)} frames)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
