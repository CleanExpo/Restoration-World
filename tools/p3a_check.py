"""P3-A slice S2 criteria runner (drying step and gear): python tools/p3a_check.py ac1|ac1b|ac2|uid

For one criterion it (1) runs the clean gdUnit suites, which must exit 0 with the expected test count, then for each
planted mutant (2) edits one source file, runs the same suites and requires the run to FAIL ON AN ASSERTION (failures >= 1,
errors 0, no script error / parse error text, no hang), (3) restores the file byte for byte (sha256 compared) and (4) runs
the suites clean again. Exit 0 only if every step held. Every step prints its exit code.

ac2 also runs `tools/p3a_gen_goldens.mjs --check` first: the checked-in golden file must equal what the TypeScript at the
pinned commit gives now (reads git objects of rw-physics, never its working tree).

uid runs no suite: it reads git's index and requires a tracked .gd.uid beside every tracked .gd in the Godot project
folders, with a planted-list control.

The economy save (S1) and tax engine (S3) criteria come with those slices (UNI-3393).
"""
import hashlib
import os
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLIENT = os.path.join(ROOT, "client")
GODOT = shutil.which("godot_console") or os.path.join(os.environ.get("USERPROFILE", ""), "AppData", "Local", "Microsoft",
                                                      "WinGet", "Links", "godot_console.exe")
NODE_DIR = next((d for d in ("C:/Program Files/nodejs", "C:/nvm/nodejs") if os.path.isfile(os.path.join(d, "node.exe"))),
                "C:/Program Files/nodejs")
GIT = shutil.which("git") or "C:/Program Files/Git/cmd/git.exe"
RW_PHYSICS = os.environ.get("RW_PHYSICS_REPO", "D:/Restoration World/rw-physics")
RUN_TIMEOUT = 300

RESOLVER = "client/economy/gear_resolver.gd"
PHYSICS = "client/physics/rw_physics.gd"
UID_DIRS = ["client/economy", "client/physics", "client/tests"]

# name, file, exact text to replace (must occur once), replacement
CRITERIA = {
    "ac1": {
        "suites": ["test_p3a_gear_sweep.gd"],
        "min_tests": 7,
        "mutants": [
            ("delete_G3", RESOLVER,
             "var guarded := _guard(air_tc, air_rh, h0, h_max, materials)",
             'var guarded := {"ok": true, "heat": h0, "steps": 0}'),
            ("invert_G3_comparison", RESOLVER, "if rh_s > r[1]:", "if rh_s < r[1]:"),
            # the 08ea9c5 shape (Codex review 1, P1): an input refusal made outside _result() drops two G8 keys
            ("input_refusal_skips_the_result_builder", RESOLVER,
             '\treturn _result("guard_refused", null, null, 0, {"refused": {"input": input, "reason": reason, "value": value}})',
             '\treturn {"ok": false, "outcome": "guard_refused", "refused": {"input": input, "reason": reason, "value": value},'
             ' "guard_steps": 0}'),
        ],
    },
    "ac1b": {
        "suites": ["test_p3a_gear_effect.gd"],
        "min_tests": 7,
        "mutants": [
            ("constant_resolver", RESOLVER,
             '"conditions": {"airTC": air_tc, "airRh": air_rh, "surfaceTC": air_tc + h0, "airflow": airflow}}',
             '"conditions": {"airTC": air_tc, "airRh": 0.5, "surfaceTC": air_tc + h0, "airflow": 1.0}}'),
            ("mover_adds_summed_as_max", RESOLVER,
             "sum += float(int(movers[kind])) * add",
             "sum = maxf(sum, float(int(movers[kind])) * add)"),
            ("G2_first_placed_not_lowest", RESOLVER,
             "lowest = minf(lowest, DEHUMIDIFIER_AIR_RH[tier])",
             "lowest = DEHUMIDIFIER_AIR_RH[tier] if lowest == INF else lowest"),
            ("G2_weather_cap_removed", RESOLVER,
             "air_rh = minf(weather, lowest)",
             "air_rh = lowest if tiers.size() > 0 else weather"),
        ],
    },
    "ac2": {
        "suites": ["test_p3a_gear_ranges.gd", "test_p3a_dry_step_goldens.gd"],
        "min_tests": 7,
        "mutants": [
            ("gear_value_out_of_range", RESOLVER, '"desiccant": 0.25', '"desiccant": 1.25'),
            ("drifted_rhS_bound", PHYSICS, "const RHS_TIMBER_MAX := TIMBER_MAX_RH", "const RHS_TIMBER_MAX := 0.985"),
            ("changed_drying_constant", PHYSICS, "const TIMBER_KC := 9e-5", "const TIMBER_KC := 9.9e-5"),
        ],
    },
    "uid": {"suites": [], "min_tests": 0, "mutants": []},
}

ANSI = re.compile(r"\x1b\[[0-9;?]*[A-Za-z]")
SCRIPT_ERROR = re.compile(r"SCRIPT ERROR|Parse Error|Invalid call|Invalid access|Invalid get|Invalid set|Cannot call|"
                          r"Stack overflow|Identifier .* not declared|Cannot infer|Parser Error|ERROR: ")
SUMMARY = re.compile(r"Overall Summary:\s*(\d+) test cases \| (\d+) errors \| (\d+) failures")


def kill_tree(proc):
    subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)


def run_gdunit(suites):
    """Run the suites; returns dict(code, text, timed_out, tests, errors, failures)."""
    cmd = [GODOT, "--headless", "--path", CLIENT, "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd", "--ignoreHeadlessMode"]
    for s in suites:
        cmd += ["-a", "res://tests/" + s]
    env = dict(os.environ)
    env.pop("P3A_WRITE_ADJUSTED", None)  # a clean run compares the committed list, it never rewrites it
    proc = subprocess.Popen(cmd, cwd=ROOT, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
                            encoding="utf-8", errors="replace")
    timed_out = False
    try:
        out, _ = proc.communicate(timeout=RUN_TIMEOUT)
    except subprocess.TimeoutExpired:
        timed_out = True
        kill_tree(proc)
        out, _ = proc.communicate()
    text = ANSI.sub("", out or "")
    m = SUMMARY.search(text)
    tests, errors, failures = (int(m.group(1)), int(m.group(2)), int(m.group(3))) if m else (0, -1, -1)
    return {"code": proc.returncode, "text": text, "timed_out": timed_out, "tests": tests, "errors": errors, "failures": failures}


def excerpt(text, limit=7):
    lines = [ln.strip() for ln in text.splitlines()]
    out = []
    for i, ln in enumerate(lines):
        if ln.endswith("FAILED") or " FAILED " in ln + " ":
            if "Statistics" in ln or "Overall" in ln:
                continue
            out.append(ln[:200])
            for nxt in lines[i + 1:i + 6]:
                if nxt and nxt != "Report:":
                    out.append("  " + nxt[:200])
            break
    return out[:limit]


def sha(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def step(label, ok, detail):
    print(f"[{'ok' if ok else 'FAIL'}] {label}: {detail}", flush=True)
    return ok


def clean_run(label, spec):
    r = run_gdunit(spec["suites"])
    ok = (r["code"] == 0 and not r["timed_out"] and r["errors"] == 0 and r["failures"] == 0 and r["tests"] >= spec["min_tests"]
          and not SCRIPT_ERROR.search(r["text"]))
    step(label, ok, f"exit {r['code']}, {r['tests']} tests, {r['errors']} errors, {r['failures']} failures"
         + (", TIMED OUT" if r["timed_out"] else ""))
    if not ok:
        for ln in excerpt(r["text"]) or r["text"].splitlines()[-12:]:
            print("    " + ln)
    return ok


def mutant_run(name, rel, old, new, spec):
    path = os.path.join(ROOT, rel)
    with open(path, "rb") as f:
        original = f.read()
    before = hashlib.sha256(original).hexdigest()
    src = original.decode("utf-8")
    if src.count(old) != 1:
        return step(f"mutant {name}", False, f"target text occurs {src.count(old)} times in {rel}, need exactly 1")
    ok = False
    try:
        with open(path, "wb") as f:
            f.write(src.replace(old, new).encode("utf-8"))
        r = run_gdunit(spec["suites"])
        script_err = SCRIPT_ERROR.search(r["text"])
        on_assertion = (r["code"] != 0 and not r["timed_out"] and r["failures"] >= 1 and r["errors"] == 0 and not script_err)
        why = "FAILED ON AN ASSERTION" if on_assertion else (
            "TIMED OUT (hang)" if r["timed_out"] else
            "script/parse error text in output" if script_err else
            "did not fail" if r["code"] == 0 else "failed, but not on an assertion (errors=%s)" % r["errors"])
        ok = step(f"mutant {name} ({rel})", on_assertion,
                  f"exit {r['code']}, {r['tests']} tests, {r['errors']} errors, {r['failures']} failures: {why}")
        for ln in excerpt(r["text"]):
            print("    " + ln)
    finally:
        with open(path, "wb") as f:
            f.write(original)
    restored = sha(path) == before
    ok = step(f"restore {rel}", restored, f"sha256 {'identical' if restored else 'DIFFERS'} ({before[:12]})") and ok
    return clean_run(f"clean re-run after {name}", spec) and ok


def uid_problems(tracked):
    """Tracked .gd files with no tracked .gd.uid beside them."""
    have = set(tracked)
    return [p for p in tracked if p.endswith(".gd") and p + ".uid" not in have]


def uid_checks():
    p = subprocess.run([GIT, "-C", ROOT, "ls-files", "--"] + UID_DIRS, capture_output=True, text=True, encoding="utf-8")
    if p.returncode != 0:
        return step("tracked files read from git's index", False, f"git exit {p.returncode}: {p.stderr.strip()[:120]}")
    tracked = [ln for ln in p.stdout.split("\n") if ln]
    scripts = [t for t in tracked if t.endswith(".gd")]
    missing = uid_problems(tracked)
    ok = step("every tracked .gd in the Godot project folders has a tracked .gd.uid", bool(scripts) and not missing,
              f"{len(scripts)} scripts in {', '.join(UID_DIRS)}, {len(missing)} without a uid")
    for ln in missing:
        print("    " + ln)
    uids = [t for t in tracked if t.endswith(".gd.uid")]
    if not uids:
        return step("planted control: a list with one uid taken out is flagged", False, "no uid file is tracked, nothing to take out")
    planted = [t for t in tracked if t != uids[0]]
    control = uid_problems(planted)
    return step("planted control: a list with one uid taken out is flagged", control == [uids[0][:-4]],
                f"took out {uids[0]}, flagged {control}") and ok


def generator_check():
    tsx = os.path.join(RW_PHYSICS, "apps", "web", "node_modules", "tsx", "dist", "cli.mjs")
    node = shutil.which("node") or os.path.join(NODE_DIR, "node.exe")
    env = dict(os.environ)
    env["PATH"] = env.get("PATH", "") + os.pathsep + NODE_DIR + os.pathsep + os.path.dirname(GIT)
    env["RW_PHYSICS_REPO"] = RW_PHYSICS
    tmp = tempfile.mkdtemp(prefix="p3a-")
    env["TEMP"] = env["TMP"] = tmp
    try:
        p = subprocess.run([node, tsx, os.path.join(ROOT, "tools", "p3a_gen_goldens.mjs"), "--check"], cwd=ROOT, env=env,
                           capture_output=True, text=True, timeout=RUN_TIMEOUT)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    tail = (p.stdout + p.stderr).strip().splitlines()[-1:] or [""]
    return step("golden file equals the TypeScript at the pinned commit", p.returncode == 0, f"exit {p.returncode}: {tail[0]}")


def main():
    if len(sys.argv) != 2 or sys.argv[1] not in CRITERIA:
        print(__doc__)
        return 2
    crit = sys.argv[1]
    spec = CRITERIA[crit]
    print(f"p3a_check {crit}: suites {spec['suites']}, godot {GODOT}", flush=True)
    if crit == "uid":
        ok = uid_checks()
        print(f"p3a_check {crit}: {'PASS' if ok else 'FAIL'}")
        return 0 if ok else 1
    ok = clean_run("clean suite", spec)
    if not ok:
        return 1
    if crit == "ac2":
        ok = generator_check() and ok
    for name, rel, old, new in spec["mutants"]:
        ok = mutant_run(name, rel, old, new, spec) and ok
    print(f"p3a_check {crit}: {'PASS' if ok else 'FAIL'}")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
