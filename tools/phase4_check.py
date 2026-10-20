"""Phase 4 harness gate: run every harness check AND its control, and write one receipt.

A control is a deliberately broken input that the check MUST reject. It proves the check can fail.

  1. Service: vitest (scenario + service incl. permissions + schema) and strict type check   [service worktree];
     L2 zone values the claim audit draws equal the service reducer's;  control: one changed value is rejected
  2. Generated GDScript types match a fresh generation byte for byte;  control: a edited copy is rejected
  3. Every client script parses;  control: a throwaway project with a broken script fails
  4. gdUnit4 client tests pass;  control: a deliberately failing suite is reported as failing
  5. Completion-record checker unit tests (including inconsistent and incomplete records)
  6. Export check: player clean by scan + exported smoke probe; debug control reaches each listed route
  7. Scripted runs accepted against the service's own attempt log (every attempt, accepted or rejected, with
     its state: smoke + negative incl. permission denials); controls: live service refused; a run with a wrong
     assertion rejected; forged records (changed action, fabricated state, missing rejected attempt, hidden extra
     attempts or controls after the launch baseline) rejected
  8. Benchmark runs on the exported player build and records (record-only before L22);
     control: a missing benchmark scene is refused

Usage: python tools/phase4_check.py [--out DIR]   -> DIR (default receipts/phase4)/phase4-check.json and .txt
The done gate passes --out to a temporary folder: a recipe that rewrites tracked receipts moves the tree it verifies.
"""
import json
import os
import shutil
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLIENT = os.path.join(ROOT, "client")
SERVICE = r"D:\Restoration World\rw-service"
OUT = os.path.join(ROOT, "receipts", "phase4")
MARKER = ".phase4-out"
# The done gate runs this with a System32-only PATH: Godot and Node are found the way run_harness.py finds them.
sys.path.insert(0, os.path.join(ROOT, "tools"))
from run_harness import GIT, GODOT, tool_env  # noqa: E402
PY = sys.executable
POWERSHELL = shutil.which("powershell") or os.path.join(os.environ.get("SYSTEMROOT", r"C:\Windows"), "System32",
                                                         "WindowsPowerShell", "v1.0", "powershell.exe")


def gate_env():
    """tool_env() plus Godot's folder on PATH (parse_check.ps1 calls godot_console by name) and, when the done gate has
    removed them, APPDATA and LOCALAPPDATA under USERPROFILE: without APPDATA Godot looks for its export templates in
    ./Godot and the export fails."""
    env = tool_env()
    env["PATH"] = env.get("PATH", "") + os.pathsep + os.path.dirname(GODOT)
    home = env.get("USERPROFILE", "")
    if home:
        env.setdefault("APPDATA", os.path.join(home, "AppData", "Roaming"))
        env.setdefault("LOCALAPPDATA", os.path.join(home, "AppData", "Local"))
    return env


def run(cmd, cwd=ROOT, timeout=900):
    r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout, encoding="utf-8", errors="replace",
                       env=gate_env())
    return r.returncode, (r.stdout or "") + (r.stderr or "")


def gdunit(path):
    return run([GODOT, "--headless", "--path", CLIENT, "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd",
                "--ignoreHeadlessMode", "-a", path], timeout=300)


def main():
    global OUT
    if "--out" in sys.argv:
        OUT = os.path.abspath(sys.argv[sys.argv.index("--out") + 1])
    # Delete only a folder this check wrote before (it holds the marker) or an empty one: --out pointed at any other
    # folder must not wipe it (L2 review round 3, note 5; round 4: a phase4-check.json alone is not proof of ownership).
    if os.path.exists(OUT) and not os.path.isdir(OUT):
        print(f"refusing --out {OUT}: it is a file, not a folder (round 4, Kimi note 6a)")
        return 2
    if os.path.isdir(OUT):
        if os.listdir(OUT) and not os.path.isfile(os.path.join(OUT, MARKER)):
            print(f"refusing to delete {OUT}: it is not empty and has no {MARKER}, so phase4_check did not write it")
            return 2
        shutil.rmtree(OUT)
    os.makedirs(OUT)
    open(os.path.join(OUT, MARKER), "w").close()
    results = {}
    log = []

    def record(name, ok, detail):
        results[name] = ok
        log.append(f"{'PASS' if ok else 'FAIL'} {name}\n{detail.strip()[-1800:]}\n")
        print(("PASS " if ok else "FAIL ") + name, flush=True)

    code, out = run(["cmd", "/c", os.path.join(SERVICE, r"apps\web\src\lib\restoration-world\service\check.cmd")])
    record("service_tests_and_typecheck", code == 0 and "CHECKS PASSED" in out, out)
    code, out = run([PY, "tools/check_l2_values.py", "--control"])
    record("l2_zone_values_match_service_and_control_rejected", code == 0 and "L2 VALUES: PASS" in out and "caught" in out, out)

    code, out = run([PY, "tools/check_types.py"])
    record("generated_types_match_fresh_generation", code == 0, out)
    tmp = tempfile.mkdtemp(prefix="rw-ctl-")
    try:
        edited = os.path.join(tmp, "rw_types.gd")
        text = open(os.path.join(CLIENT, "core", "rw_types.gd"), encoding="utf-8").read()
        open(edited, "w", encoding="utf-8").write(text.replace('STAGE_CONSEQUENCE := "consequence"', 'STAGE_CONSEQUENCE := "complete"'))
        code, out = run([PY, "tools/check_types.py", "--types", edited])
        record("control_edited_types_rejected", code != 0 and "STALE TYPES" in out, out)

        run([GODOT, "--headless", "--path", CLIENT, "--import"], timeout=300)
        code, out = run([POWERSHELL, "-NoProfile", "-File", "tools/parse_check.ps1"])
        record("client_scripts_parse", code == 0 and "ALL OK" in out, out)
        bad = os.path.join(tmp, "badproj")
        os.makedirs(bad)
        open(os.path.join(bad, "project.godot"), "w").write("config_version=5\n")
        open(os.path.join(bad, "broken.gd"), "w").write("extends Node\nfunc broken(:\n")
        code, out = run([POWERSHELL, "-NoProfile", "-File", "tools/parse_check.ps1", "-Client", bad])
        record("control_broken_script_fails_parse", code != 0 and "FAIL res://broken.gd" in out, out)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)

    code, out = gdunit("res://tests")
    record("gdunit_client_tests_pass", code == 0 and " 0 failures" in out and " 0 errors" in out, out)
    code, out = gdunit("res://tests_control")
    record("control_gdunit_reports_failure", code != 0 and "1 failures" in out, out)

    code, out = run([PY, "tools/test_check_completion.py"])
    record("completion_checker_unit_tests", code == 0, out)

    code, out = run([PY, "tools/export_check.py", "--out", OUT])
    record("export_scan_and_exported_smoke_test", code == 0 and "EXPORT CHECK: PASS" in out, out)

    code, out = run([PY, "tools/run_harness.py", "--out", OUT, "client/harness/runs/p4-smoke.json", "client/harness/runs/p4-negative.json"])
    record("scripted_runs_accepted_and_live_control_refused", code == 0 and "RUN HARNESS: PASS" in out, out)
    code, out = run([PY, "tools/forgery_controls.py", OUT])
    record("control_forged_records_rejected_against_service_attempt_log", code == 0 and "FORGERY CONTROLS: PASS" in out, out)
    code, out = run([PY, "tools/run_harness.py", "--out", os.path.join(OUT, "control"), "client/harness/runs/control-wrong-assertion.json"])
    record("control_wrong_assertion_rejected", "REJECTED control-wrong-assertion" in out and "fails on recomputation" in out, out)

    code, out = run([PY, "tools/bench.py", "--warmup", "10", "--duration", "30", "--label", "bench-selftest", "--out", OUT])
    record("benchmark_runs_and_records", code == 0 and "BENCH RECORDED" in out, out)
    code, out = run([PY, "tools/bench.py", "--warmup", "1", "--duration", "2", "--scene", "res://harness/does_not_exist.tscn",
                     "--label", "control-missing-scene", "--out", os.path.join(OUT, "control")])
    record("control_missing_bench_scene_refused", code != 0 and "not found" in out, out)

    _, client_head = run([GIT, "rev-parse", "HEAD"])
    _, service_head = run([GIT, "-C", SERVICE, "rev-parse", "HEAD"])
    summary = {"client_commit": client_head.strip(), "service_commit": service_head.strip(), "checks": results,
               "verdict": "PASS" if all(results.values()) else "FAIL",
               "note": "Benchmark numbers are record-only before L22 and vary with desktop load; level benchmarks need a quiet machine."}
    with open(os.path.join(OUT, "phase4-check.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=2)
    with open(os.path.join(OUT, "phase4-check.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(log))
        f.write(f"\nPHASE 4 CHECK: {summary['verdict']}\n")
    print("PHASE 4 CHECK:", summary["verdict"])
    return 0 if summary["verdict"] == "PASS" else 1


if __name__ == "__main__":
    sys.exit(main())
