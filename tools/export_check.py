"""Phase 4 export check: build both presets, then scan and smoke-test each.

PASS requires ALL of:
  - Player export: export scan finds no debug content, AND the exported-client smoke probe reports that
    no debug control could be reached (exit 0, any_succeeded false).
  - Debug harness export (control run): the SAME scan and probe DO detect the console. This proves the
    scan and probe can see a console when one exists, so a clean player result is meaningful.

Usage: python tools/export_check.py [--out receipts/phase4] [--service-dir "D:\\Restoration World\\rw-service"]
"""
import argparse
import hashlib
import json
import os
import shutil
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLIENT = os.path.join(ROOT, "client")
# The done gate runs with a System32-only PATH: Godot is found the way run_harness.py finds it.
sys.path.insert(0, os.path.join(ROOT, "tools"))
from run_harness import GIT, GODOT  # noqa: E402

PRESETS = {
    "player": ("Windows Player", "--export-release", os.path.join(ROOT, "build", "player", "RestorationWorld.exe")),
    "debug": ("Windows Debug Harness", "--export-debug", os.path.join(ROOT, "build", "debug", "RestorationWorld-debug.exe")),
}
# Content that must never appear in a player build.
FORBIDDEN_PATH_PARTS = ["res://debug/", "debug_console", "run_executor"]
FORBIDDEN_STRINGS = ["RW_DEBUG_CONSOLE_PRESENT", "/test/goto", "/test/fixture", "/test/reset"]


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def export(kind):
    preset, flag, exe = PRESETS[kind]
    out_dir = os.path.dirname(exe)
    if os.path.isdir(out_dir):
        shutil.rmtree(out_dir)
    os.makedirs(out_dir)
    r = subprocess.run([GODOT, "--headless", "--path", CLIENT, flag, preset, exe], capture_output=True, text=True, timeout=600)
    pck = os.path.splitext(exe)[0] + ".pck"
    if r.returncode != 0 or not os.path.isfile(exe) or not os.path.isfile(pck):
        raise SystemExit(f"export {kind} failed (exit {r.returncode}):\n{r.stdout[-2000:]}\n{r.stderr[-2000:]}")
    return exe, pck


def list_pack(pck):
    tmp = tempfile.mkdtemp(prefix="rw-pcklist-")
    try:
        with open(os.path.join(tmp, "project.godot"), "w", encoding="utf-8") as f:
            f.write("config_version=5\n")
        out = os.path.join(tmp, "files.txt")
        r = subprocess.run([GODOT, "--headless", "--path", tmp, "--script", os.path.join(ROOT, "tools", "pck_list.gd"), "--", pck, out],
                           capture_output=True, text=True, timeout=300)
        if r.returncode != 0 or not os.path.isfile(out):
            raise SystemExit(f"pack listing failed (exit {r.returncode}): {r.stderr[-1500:]}")
        with open(out, encoding="utf-8") as f:
            return [line.strip() for line in f if line.strip()]
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


def scan(pck):
    files = list_pack(pck)
    path_hits = sorted({p for p in files for part in FORBIDDEN_PATH_PARTS if part in p})
    data = open(pck, "rb").read()
    string_hits = []
    for s in FORBIDDEN_STRINGS:
        for enc in ("utf-8", "utf-32-le", "utf-16-le"):
            if s.encode(enc) in data:
                string_hits.append(f"{s} ({enc})")
    return {"files_in_pack": len(files), "forbidden_paths": path_hits, "forbidden_strings": string_hits,
            "clean": not path_hits and not string_hits}


def probe(exe, out_dir):
    console_exe = os.path.splitext(exe)[0] + ".console.exe"
    runner = console_exe if os.path.isfile(console_exe) else exe
    report_path = os.path.join(out_dir, "probe.json")
    r = subprocess.run([runner, "--headless", "--", f"--rw-probe={report_path}"], capture_output=True, text=True, timeout=120)
    if not os.path.isfile(report_path):
        return {"ran": False, "exit": r.returncode, "stderr": r.stderr[-1500:]}
    report = json.load(open(report_path, encoding="utf-8"))
    report.update({"ran": True, "exit": r.returncode})
    return report


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
    # Same default as check_types.py, so phase4_check.py (which passes only --out) is unchanged.
    ap.add_argument("--service-dir", default=r"D:\Restoration World\rw-service")
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)
    result = {"godot": subprocess.run([GODOT, "--version"], capture_output=True, text=True).stdout.strip()}
    tc = subprocess.run([sys.executable, os.path.join(ROOT, "tools", "check_types.py"), "--service-dir", a.service_dir],
                        capture_output=True, text=True)
    sc = subprocess.run([GIT, "-C", a.service_dir, "rev-parse", "HEAD"], capture_output=True, text=True)
    # A launch failure in check_types.py goes to stderr only; keep it so it reads differently from stale types.
    result["types_check"] = {"ok": tc.returncode == 0, "output": tc.stdout.strip(), "service_dir": a.service_dir,
                             "service_commit": sc.stdout.strip() if sc.returncode == 0 else None,
                             "exit": tc.returncode, "stderr": tc.stderr[-1000:]}
    for kind in ("player", "debug"):
        exe, pck = export(kind)
        result[kind] = {"exe_sha256": sha256(exe), "pck_sha256": sha256(pck), "scan": scan(pck), "probe": probe(exe, os.path.dirname(exe))}

    p, d = result["player"], result["debug"]
    da = d["probe"].get("attempts") or {}
    pa = p["probe"].get("attempts") or {}
    # The control must show the specific routes working, not merely the debug flag (review P1 note 5).
    control_routes = ["console_script_exists", "console_script_loads", "run_executor_script_exists",
                      "console_node_present", "boot_holds_console", "toggle_key_opened_console"]
    checks = {
        "types_current_before_export": result["types_check"]["ok"],
        "player_scan_clean": p["scan"]["clean"],
        "player_probe_ran": p["probe"].get("ran") is True,
        "player_probe_every_route_failed": bool(pa) and not any(pa.values()) and p["probe"].get("any_succeeded") is False
                                           and p["probe"].get("exit") == 0,
        "control_debug_scan_detects_console": any("debug_console" in x for x in d["scan"]["forbidden_paths"]),
        "control_debug_probe_reaches_each_route": all(da.get(k) is True for k in control_routes),
    }
    result["checks"] = checks
    result["verdict"] = "PASS" if all(checks.values()) else "FAIL"
    with open(os.path.join(a.out, "export-check.json"), "w", encoding="utf-8") as f:
        json.dump(result, f, indent=2)
    for k, v in checks.items():
        print(("PASS " if v else "FAIL ") + k)
    print("player probe attempts:", json.dumps(p["probe"].get("attempts")))
    print("debug  probe attempts:", json.dumps(d["probe"].get("attempts")))
    print("debug scan hits:", d["scan"]["forbidden_paths"][:5], d["scan"]["forbidden_strings"][:5])
    print("EXPORT CHECK:", result["verdict"])
    return 0 if result["verdict"] == "PASS" else 1


if __name__ == "__main__":
    sys.exit(main())
