"""Phase 4 harness gate: run every harness check (and its control) and write one receipt.

Checks, each must pass:
  1. Service: vitest (scenario + service + schema) and strict type check   [service worktree]
  2. Generated GDScript types are current for the schema
  3. Every client script parses (with a control that a broken script fails)
  4. gdUnit4 client tests pass, AND a deliberately failing control suite is reported as failing
  5. Completion-record checker unit tests
  6. Export check: player clean by scan + exported smoke probe; debug control detected by both
  7. Scripted runs accepted (smoke + negative), live-service control refused, wrong-assertion control rejected

Usage: python tools/phase4_check.py      -> receipts/phase4/phase4-check.json and .txt
"""
import json
import os
import shutil
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLIENT = os.path.join(ROOT, "client")
SERVICE = r"D:\ug-wt-rw-service"
OUT = os.path.join(ROOT, "receipts", "phase4")
GODOT = shutil.which("godot_console") or "godot_console"
PY = sys.executable


def run(cmd, cwd=ROOT, timeout=900):
    r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout, encoding="utf-8", errors="replace")
    return r.returncode, (r.stdout or "") + (r.stderr or "")


def gdunit(path):
    return run([GODOT, "--headless", "--path", CLIENT, "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd",
                "--ignoreHeadlessMode", "-a", path], timeout=300)


def main():
    os.makedirs(OUT, exist_ok=True)
    results = {}
    log = []

    def record(name, ok, detail):
        results[name] = ok
        log.append(f"{'PASS' if ok else 'FAIL'} {name}\n{detail.strip()[-1500:]}\n")
        print(("PASS " if ok else "FAIL ") + name, flush=True)

    code, out = run(["cmd", "/c", os.path.join(SERVICE, r"apps\web\src\lib\restoration-world\service\check.cmd")])
    record("service_tests_and_typecheck", code == 0 and "CHECKS PASSED" in out, out)

    code, out = run([PY, "tools/check_types.py"])
    record("generated_types_current", code == 0, out)

    run([GODOT, "--headless", "--path", CLIENT, "--import"], timeout=300)
    code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1"])
    record("client_scripts_parse", code == 0 and "ALL OK" in out, out)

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

    code, out = run([PY, "tools/run_harness.py", "--out", os.path.join(OUT, "control"), "client/harness/runs/control-wrong-assertion.json"])
    record("control_wrong_assertion_rejected", "REJECTED control-wrong-assertion" in out and "assertions_passed 0 != assertions_run 1" in out, out)

    _, client_head = run(["git", "rev-parse", "HEAD"])
    _, service_head = run(["git", "-C", SERVICE, "rev-parse", "HEAD"])
    summary = {"client_commit": client_head.strip(), "service_commit": service_head.strip(), "checks": results,
               "verdict": "PASS" if all(results.values()) else "FAIL",
               "note": "Performance benchmark is record-only before L22; see bench-selftest.json (tools/bench.py)."}
    with open(os.path.join(OUT, "phase4-check.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=2)
    with open(os.path.join(OUT, "phase4-check.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(log))
        f.write(f"\nPHASE 4 CHECK: {summary['verdict']}\n")
    print("PHASE 4 CHECK:", summary["verdict"])
    return 0 if summary["verdict"] == "PASS" else 1


if __name__ == "__main__":
    sys.exit(main())
