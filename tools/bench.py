"""Live performance benchmark wrapper (separate from filming; Movie Maker is never used for performance).

Runs the EXPORTED PLAYER build in a real window (rendering is required), with the settings in
tools/bench_config.json stated in advance, and records the result. Before L22 the result is record-only.

Usage: python tools/bench.py [--warmup 60] [--duration 300] [--scene res://harness/bench_scene.tscn] [--label name]
"""
import argparse
import json
import os
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EXE = os.path.join(ROOT, "build", "player", "RestorationWorld.exe")


def evaluate(report, cfg):
    t = cfg["thresholds"]
    checks = {
        "avg_fps": report["avg_fps"] >= t["avg_fps_min"],
        "one_percent_low_fps": report["one_percent_low_fps"] >= t["one_percent_low_fps_min"],
    }
    if t.get("allowed_stalls") is not None:
        checks["stalls"] = report["stalls"] <= t["allowed_stalls"]
    return checks


def main():
    cfg = json.load(open(os.path.join(ROOT, "tools", "bench_config.json"), encoding="utf-8"))
    s = cfg["settings"]
    ap = argparse.ArgumentParser()
    ap.add_argument("--warmup", type=float, default=s["warmup_s"])
    ap.add_argument("--duration", type=float, default=s["duration_s"])
    ap.add_argument("--scene", default="res://harness/bench_scene.tscn")
    ap.add_argument("--label", default="bench")
    ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)
    report_path = os.path.join(a.out, f"{a.label}.json")
    if os.path.exists(report_path):
        os.remove(report_path)
    args = [EXE, "--", f"--rw-bench={report_path}", f"--rw-bench-scene={a.scene}", f"--rw-bench-warmup={a.warmup}",
            f"--rw-bench-duration={a.duration}", f"--rw-bench-stall-ms={cfg['thresholds']['stall_threshold_ms']}",
            f"--rw-bench-width={s['width']}", f"--rw-bench-height={s['height']}"]
    r = subprocess.run(args, capture_output=True, text=True, timeout=a.warmup + a.duration + 120)
    if r.returncode != 0 or not os.path.exists(report_path):
        detail = open(report_path, encoding="utf-8").read() if os.path.exists(report_path) else r.stderr[-1500:]
        print("BENCH FAILED TO RUN", r.returncode, detail)
        return 1
    report = json.load(open(report_path, encoding="utf-8"))
    if "error" in report or report.get("scene") != a.scene or report.get("scene_verified_running") is not True:
        print("BENCH REFUSED: did not measure the requested scene:", report.get("error", report.get("scene")))
        return 1
    report["thresholds_stated_in_advance"] = cfg["thresholds"]
    report["evaluation"] = {"mode": "record-only (before L22)", "would_pass": evaluate(report, cfg)}
    with open(report_path, "w", encoding="utf-8") as f:
        json.dump(report, f, indent=2)
    print(f"frames={report['frames']} avg_fps={report['avg_fps']:.1f} 1%low={report['one_percent_low_fps']:.1f} "
          f"p99={report['p99_frame_ms']:.2f}ms max={report['max_frame_ms']:.2f}ms stalls={report['stalls']} "
          f"adapter={report['settings']['adapter']} res={report['settings']['resolution']}")
    print("BENCH RECORDED (record-only):", report_path)
    return 0


if __name__ == "__main__":
    sys.exit(main())
