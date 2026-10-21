"""Demo slice item 8: film the 60 s Burst Hose reel and check it.

Runs client/harness/demo_reel.gd under Godot's Movie Maker at a fixed frame rate (so the reel's timing does not depend on
how fast the machine renders), converts the recording to H.264 MP4 with ffmpeg, and checks the MP4 with ffprobe: 1920 x
1080, REEL_S seconds and REEL_S x FPS frames. A control cuts the last two seconds off a copy and must be rejected.

Usage: python tools/make_reel.py --out <dir>
  <dir>/reel.avi   Movie Maker recording
  <dir>/reel.mp4   the reel
exit 0 = the reel was made and passed its checks and the control was rejected, 1 = otherwise
"""
import argparse
import json
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))
import run_harness as rh  # noqa: E402

WIDTH, HEIGHT, FPS = 1920, 1080, 30
REEL_S = 60.0  # the sum of the shot lengths in client/harness/demo_reel.gd SHOTS
FILM_TIMEOUT_S = 900


def problems(mp4):
    """Every way the MP4 differs from the reel: size, length and frame count. [] when it is the reel."""
    probe = subprocess.run(["ffprobe", "-v", "error", "-select_streams", "v:0", "-count_frames", "-show_entries",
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


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True)
    out = os.path.abspath(ap.parse_args().out)
    os.makedirs(out, exist_ok=True)
    avi, mp4 = os.path.join(out, "reel.avi"), os.path.join(out, "reel.mp4")
    for f in (avi, mp4):
        if os.path.exists(f):
            os.remove(f)
    film = subprocess.run([rh.GODOT, "--path", rh.CLIENT, "--write-movie", avi, "--fixed-fps", str(FPS),
                           "--resolution", f"{WIDTH}x{HEIGHT}", "--script", "res://harness/demo_reel.gd"],
                          capture_output=True, text=True, timeout=FILM_TIMEOUT_S)
    if film.returncode != 0 or not os.path.exists(avi):
        print(film.stdout[-2000:], film.stderr[-2000:])
        print(f"REEL: FAIL (Godot exit {film.returncode}, recording {'made' if os.path.exists(avi) else 'missing'})")
        return 1
    conv = subprocess.run(["ffmpeg", "-y", "-v", "error", "-i", avi, "-c:v", "libx264", "-preset", "slow", "-crf", "18",
                           "-pix_fmt", "yuv420p", "-movflags", "+faststart", mp4], capture_output=True, text=True)
    if conv.returncode != 0:
        print(conv.stderr[-2000:])
        print(f"REEL: FAIL (ffmpeg exit {conv.returncode})")
        return 1
    found = problems(mp4)
    for p in found:
        print("FAIL:", p)
    short = os.path.join(out, "control-short.mp4")
    subprocess.run(["ffmpeg", "-y", "-v", "error", "-i", mp4, "-t", str(REEL_S - 2), "-c", "copy", short], check=True)
    caught = any("length" in p for p in problems(short))
    os.remove(short)
    print(f"control reel two seconds short: {'caught' if caught else 'NOT CAUGHT'}")
    if found or not caught:
        print("REEL: FAIL")
        return 1
    print(f"REEL: PASS ({mp4}, {REEL_S:.0f} s, {WIDTH} x {HEIGHT}, {round(REEL_S * FPS)} frames)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
