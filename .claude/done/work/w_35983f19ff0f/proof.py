"""Done proof for w_35983f19ff0f (supersedes w_75b2acc99688) (revises w_754b224d3df0: check_completion learns Business tab presses) (L3 client: Business tab, schema-7 types, filmed L3 run, L1 and L2 still passing).
Modes: types, check, run, ci, scope. Each prints PASS/FAIL lines and exits 0 only when every part holds.

types: HEAD's client/core/rw_types.gd equals the generator output of rw-service at SERVICE (clean tree), and the type
       check fails on a copy with one value changed.
check: HEAD's tools/run_level.py, a pure function test with no Godot:
       - on the recorded L3 run its display check finds nothing, and each planted display fault is reported: Hire shown to
         the senior technician, a person or a role the service does not hold, an action the service does not permit, the
         refusal notice missing, the Business tab missing where the run opened it;
       - HEAD's tools/test_check_completion.py passes, and HEAD's check_completion.press_command derives the post and hire
         commands from the key and the prior state;
       - on the recorded L1 and L2 media runs it gives the same result as merge-base's run_level.py (clean and with planted
         faults), so the Business tab change leaves L1 and L2 checking as before.
run:   the L3, L1 and L2 filmed runs each passed on a commit whose client/, tools/run_level.py and tools/check_completion.py
       equal HEAD's, with clean client and service trees, against service SERVICE; the L3 run holds every required control
       (each behaved) and every required checkpoint.
ci:    in a fresh worktree at HEAD, every client step of .github/workflows/ci.yml with ci.yml's own expected exit: asset
       import, the scene, claim, material and look audits with --control, the render profile live checks on Forward+ and
       on the Mobile renderer with --control (exit 0) and on the Compatibility renderer as mobile (exit 1), the UI audit,
       the gdUnit client tests, and the kit, staff-framework and render-write checks. (Leaving the profile checks to GitHub
       let a stale render state dump reach the release gate on fa8f3fa.) The worktree has a fixed path and any leftover
       of a killed run is removed first; Godot gets APPDATA and LOCALAPPDATA from the home folder; each step has its own
       time limit, so a hang fails as that step.
scope: files changed from merge-base, outside .claude/done/work/, are exactly the planned files.
"""
import copy, importlib.util, json, os, shutil, subprocess, sys, tempfile

REPO = "D:/Restoration World/rw-zone-scope"
SERVICE_DIR = "D:/Restoration World/rw-service"
SERVICE = "da6607b67"
RUNS = "D:/Restoration World/rw-l3-runs"
GODOT = "C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Links/godot_console.exe"
GIT = "C:/Program Files/Git/cmd/git.exe"
PY = "C:/Program Files/Python311/python.exe"
MEDIA = "D:/Restoration World/rw-media-20261116"

L3_CONTROLS = [
    "Hire shown to the senior technician",
    "a person the service does not hold shown",
    "a role the service does not hold shown",
    "an action the service does not permit shown",
    "the refusal notice missing after NEG-3a",
]
L3_CHECKPOINTS = ["people-three", "as-senior-tech", "as-administrator", "two-roles", "vacancy", "denied", "after-hire"]
RUN_DIRS = {"l3": "client/harness/runs/l3-workforce.json", "l1": "client/harness/runs/l1-home-base.json",
            "l2": "client/harness/runs/l2-claim.json"}
PLANNED = {
    "client/core/rw_types.gd",
    "client/ui/business_panel.gd",
    "client/ui/business_panel.gd.uid",
    "client/ui/hud.gd",
    "client/levels/l1_home_base/home_base.gd",
    "client/levels/world/world.gd",
    "client/debug/run_executor.gd",
    "client/harness/runs/l3-workforce.json",
    "client/tests/test_l3_business_panel.gd",
    "client/tests/test_l3_business_panel.gd.uid",
    "tools/run_level.py",
    "tools/check_completion.py",
    "tools/test_check_completion.py",
    "docs/checks/L3-exact-checks.md",
    "client/harness/expected/render_state_desktop.txt",
    "client/harness/expected/render_state_mobile.txt",
}


def git(*a, repo=REPO, check=True):
    return subprocess.run([GIT, "-C", repo, *a], capture_output=True, check=check).stdout


def base():
    return git("merge-base", "HEAD", "origin/main").decode().strip()


def report(tests):
    ok = True
    for label, good in tests:
        print("PASS" if good else "FAIL", label)
        ok = ok and bool(good)
    return ok


def service_ready():
    head = git("rev-parse", "HEAD", repo=SERVICE_DIR).decode().strip()
    want = git("rev-parse", SERVICE, repo=SERVICE_DIR).decode().strip()
    clean = git("status", "--porcelain", repo=SERVICE_DIR).decode().strip() == ""
    print("service HEAD", head, "clean", clean)
    return head == want and clean


def mode_types():
    tests = [("rw-service is at %s with a clean tree" % SERVICE, service_ready())]
    tmp = tempfile.mkdtemp()
    types = os.path.join(tmp, "rw_types.gd")
    open(types, "wb").write(git("show", "HEAD:client/core/rw_types.gd"))
    tool = os.path.join(tmp, "check_types.py")
    for f in git("ls-tree", "--name-only", "HEAD:tools").decode().split():
        if f.endswith(".py"):
            open(os.path.join(tmp, f), "wb").write(git("show", f"HEAD:tools/{f}"))
    r = subprocess.run([PY, "-I", tool, "--service-dir", SERVICE_DIR, "--types", types], capture_output=True, text=True, timeout=300)
    print(r.stdout[-600:], r.stderr[-600:])
    tests.append(("HEAD's rw_types.gd equals the generator output", r.returncode == 0))
    text = open(types, encoding="utf-8").read()
    edited = text.replace('"senior-technician"', '"senior-technicain"', 1)
    open(types, "w", encoding="utf-8").write(edited)
    r2 = subprocess.run([PY, "-I", tool, "--service-dir", SERVICE_DIR, "--types", types], capture_output=True, text=True, timeout=300)
    print(r2.stdout[-300:])
    tests.append(("control: a changed role value in the types is caught",
                  edited != text and r2.returncode != 0 and "STALE TYPES" in r2.stdout))
    tests.append(("HEAD's types are schema version 7", "const SCHEMA_VERSION := 7" in text))
    return report(tests)


def load_run_level(rev):
    tmp = tempfile.mkdtemp()
    for f in git("ls-tree", "--name-only", f"{rev}:tools").decode().split():
        if f.endswith(".py"):
            open(os.path.join(tmp, f), "wb").write(git("show", f"{rev}:tools/{f}"))
    sys.path.insert(0, tmp)
    try:
        spec = importlib.util.spec_from_file_location(f"run_level_{rev[:7]}", os.path.join(tmp, "run_level.py"))
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
    finally:
        sys.path.remove(tmp)
        for m in [k for k in sys.modules if k in ("run_harness", "check_completion")]:
            del sys.modules[m]
    return mod


def flagged(rl, spec, rec, needle=""):
    return any(needle in p for p in rl.check_display(spec, rec))


def mode_check():
    rl = load_run_level("HEAD")
    old = load_run_level(base())
    tests = []
    spec3 = json.load(open(f"{REPO}/{RUN_DIRS['l3']}", encoding="utf-8"))
    rec3 = json.load(open(f"{RUNS}/l3/l3-workforce.record.json", encoding="utf-8"))
    rec3["service_permissions"] = json.load(open(f"{RUNS}/l3/l3-workforce.service-permissions.json", encoding="utf-8"))
    tests.append(("recorded L3 run: display check finds nothing", rl.check_display(spec3, rec3) == []))

    def forged(cp, edit):
        f = copy.deepcopy(rec3)
        edit(f["display"][cp]["business"])
        return f

    def hire_on(b):
        for c in b["candidates"]:
            c["hire"] = True
    tests.append(("planted: Hire shown to the senior technician", flagged(rl, spec3, forged("denied", hire_on), "business")))
    tests.append(("planted: a person the service does not hold",
                  flagged(rl, spec3, forged("people-three", lambda b: b["people"].append({"name": "Pat Nobody", "roles": "Owner"})), "business")))
    tests.append(("planted: a role the service does not hold",
                  flagged(rl, spec3, forged("people-three", lambda b: b["people"][1].update(roles="Owner")), "business")))
    tests.append(("planted: an action the service does not permit",
                  flagged(rl, spec3, forged("as-senior-tech", lambda b: b["actions"].append("Hire")), "business")))
    tests.append(("planted: the refusal notice missing", flagged(rl, spec3, forged("denied", lambda b: b.update(notice="")), "business")))
    f = copy.deepcopy(rec3)
    del f["display"]["vacancy"]["business"]
    tests.append(("planted: the Business tab missing where the run opened it", flagged(rl, spec3, f, "business")))
    ctl = dict(rl.l3_controls(spec3, rec3))
    tests.append(("HEAD's L3 control list holds every required control, each behaving", all(ctl.get(k) is True for k in L3_CONTROLS)))

    tmp = tempfile.mkdtemp()
    for f in ("check_completion.py", "test_check_completion.py"):
        open(os.path.join(tmp, f), "wb").write(git("show", f"HEAD:tools/{f}"))
    r = subprocess.run([PY, "-I", os.path.join(tmp, "test_check_completion.py")], capture_output=True, text=True, timeout=300)
    print((r.stdout + r.stderr)[-300:])
    tests.append(("HEAD's test_check_completion.py passes", r.returncode == 0 and "PressCommandTests" in open(os.path.join(tmp, "test_check_completion.py")).read()))
    for run in ("media-l1", "media-l2"):
        spec = json.load(open(f"{MEDIA}/runs/{run}.json", encoding="utf-8"))
        rec = json.load(open(f"{MEDIA}/out/{run}/{run}.record.json", encoding="utf-8"))
        same = rl.check_display(spec, rec) == old.check_display(spec, rec) == []
        first = str(spec["checkpoints"][0]["name"])
        for key, value in [("business_name", "Wrong"), ("revision", "99"), ("level", "job-site")]:
            g = copy.deepcopy(rec)
            g["display"][first][key] = value
            same = same and rl.check_display(spec, g) == old.check_display(spec, g) != []
        g = copy.deepcopy(rec)
        g["display"][first]["business"] = {"people": []}
        same = same and flagged(rl, spec, g, "business")
        tests.append((f"{run}: same display results as merge-base, and a Business tab it never opened is flagged", same))
    return report(tests)


def run_problems(name, rec, head):
    problems = []
    if rec.get("verdict") != "PASS":
        problems.append(f"{name}: verdict {rec.get('verdict')}")
    if rec.get("client_tree_clean") is not True or rec.get("service_tree_clean") is not True:
        problems.append(f"{name}: a tree was not clean")
    svc = git("rev-parse", SERVICE, repo=SERVICE_DIR).decode().strip()
    if rec.get("service_commit") != svc:
        problems.append(f"{name}: service commit {rec.get('service_commit')} is not {svc}")
    c = rec.get("client_commit", "")
    for path in ("client", "tools/run_level.py", "tools/check_completion.py"):
        try:
            got = git("rev-parse", f"{c}:{path}").decode().strip()
        except subprocess.CalledProcessError:
            problems.append(f"{name}: run commit {c} is not in this repository")
            break
        if got != head[path]:
            problems.append(f"{name}: run commit {c} has a different {path} from HEAD")
    if name == "l3":
        for k in L3_CONTROLS:
            if rec.get("controls", {}).get(k) is not True:
                problems.append(f"l3: control missing or failed: {k}")
        for cp in L3_CHECKPOINTS:
            if cp not in rec.get("checkpoints", {}):
                problems.append(f"l3: no checkpoint {cp}")
    return problems


def mode_run():
    head = {p: git("rev-parse", f"HEAD:{p}").decode().strip() for p in ("client", "tools/run_level.py", "tools/check_completion.py")}
    recs = {n: json.load(open(f"{RUNS}/{n}/level-run.json", encoding="utf-8")) for n in RUN_DIRS}
    problems = []
    for n, rec in recs.items():
        problems += run_problems(n, rec, head)
        print(n, "run commit", rec.get("client_commit"), "verdict", rec.get("verdict"))
    for p in problems:
        print("PROBLEM", p)
    tests = [("all three runs pass on HEAD's client and tools", not problems)]
    f = copy.deepcopy(recs["l3"]); f["verdict"] = "FAIL"
    tests.append(("control: a failed run", any("verdict" in p for p in run_problems("l3", f, head))))
    f = copy.deepcopy(recs["l1"]); f["client_commit"] = base()
    tests.append(("control: an L1 run on merge-base", any("different" in p for p in run_problems("l1", f, head))))
    f = copy.deepcopy(recs["l3"]); f["controls"].pop(L3_CONTROLS[0], None)
    tests.append(("control: an L3 run without the Hire control", any(L3_CONTROLS[0] in p for p in run_problems("l3", f, head))))
    f = copy.deepcopy(recs["l3"]); f["checkpoints"].pop("denied", None)
    tests.append(("control: an L3 run without the denial checkpoint", any("denied" in p for p in run_problems("l3", f, head))))
    return report(tests)


CI_STEPS = [
    ("scene audit", ["--script", "res://harness/scene_audit.gd", "--", "--control"]),
    ("claim audit", ["--script", "res://harness/claim_audit.gd", "--", "--control"]),
    ("material audit", ["--script", "res://harness/material_audit.gd", "--", "--control"]),
    ("look audit", ["--script", "res://harness/look_audit.gd", "--", "--control"]),
    ("render profile live check, Forward+", ["--script", "res://harness/profile_live_check.gd", "--", "--expect=desktop",
                                             "--control", "--rw-service=offline:"]),
    ("render profile live check, Mobile renderer", ["--rendering-method", "mobile", "--script",
                                                    "res://harness/profile_live_check.gd", "--", "--expect=mobile",
                                                    "--control", "--rw-service=offline:"]),
    ("render profile live check refuses Compatibility as mobile", ["--rendering-method", "gl_compatibility", "--script",
                                                                  "res://harness/profile_live_check.gd", "--",
                                                                  "--expect=mobile", "--rw-service=offline:"]),
    ("ui audit", ["--script", "res://harness/ui_audit.gd", "--", "--control"]),
    ("gdUnit client tests", ["-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd", "--ignoreHeadlessMode", "-a", "res://tests"]),
]


## ci.yml's expected exit for a step that must fail (`test $? -eq 1`); every other step must exit 0.
CI_STEP_EXIT = {"render profile live check refuses Compatibility as mobile": 1}


## The ci worktree has one fixed path, so a run that was killed (a donectl timeout, a stop) is cleaned up by the next run:
## its worktree is removed and its Godot processes are ended before anything starts. A `finally` alone never runs after
## a kill, and on Windows the kill does not reach Godot's child processes (16/11/2026: two such leftovers).
CI_TREE = os.path.join(tempfile.gettempdir(), "rw-l3-done-ci")
## Seconds one ci step may run. Ten steps fit inside the criterion's own timeout in contract.json; a step that hangs
## (Godot's -d debugger waits at a prompt after a script error) fails as itself instead of timing out the criterion.
CI_STEP_TIMEOUT = 300


def ci_env():
    """The recipe's environment plus the folders Godot keeps user:// in on Windows. donectl passes only HOME, PATH, temp
    and locale; without APPDATA a test that saves to user:// fails, and Godot's -d debugger then waits at its prompt
    forever (16/11/2026). Both folders come from the home donectl took from the operating system, not from the caller."""
    home = os.path.expanduser("~")
    return dict(os.environ, APPDATA=os.path.join(home, "AppData", "Roaming"), LOCALAPPDATA=os.path.join(home, "AppData", "Local"))


def end_ci_processes():
    """Ends every process whose command line names CI_TREE (a killed run's Godot)."""
    ps = os.path.join(os.environ.get("SYSTEMROOT", r"C:\Windows"), "System32", "WindowsPowerShell", "v1.0", "powershell.exe")
    path = CI_TREE.replace("'", "''")
    subprocess.run([ps, "-NoProfile", "-NonInteractive", "-Command",
                    f"Get-CimInstance Win32_Process | Where-Object {{ $_.CommandLine -and $_.CommandLine.Contains('{path}') }} | "
                    "ForEach-Object { Stop-Process -Id $_.ProcessId -Force }"], capture_output=True, timeout=120)


def clear_ci_tree():
    end_ci_processes()
    subprocess.run([GIT, "-C", REPO, "worktree", "remove", "--force", CI_TREE], capture_output=True)
    shutil.rmtree(CI_TREE, ignore_errors=True)
    subprocess.run([GIT, "-C", REPO, "worktree", "prune"], capture_output=True)


def ci_step(cmd, cwd):
    """(exit code, output) of one step; a step past CI_STEP_TIMEOUT has its whole process tree ended and gives -1."""
    p = subprocess.Popen(cmd, cwd=cwd, env=ci_env(), stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
                         stderr=subprocess.STDOUT, text=True, encoding="utf-8", errors="replace")
    try:
        out, _ = p.communicate(timeout=CI_STEP_TIMEOUT)
        return p.returncode, out
    except subprocess.TimeoutExpired:
        subprocess.run(["taskkill", "/F", "/T", "/PID", str(p.pid)], capture_output=True)
        out, _ = p.communicate()
        return -1, (out or "") + f"\nSTEP TIMEOUT after {CI_STEP_TIMEOUT}s"


def mode_ci():
    clear_ci_tree()
    tests = [("no leftover ci worktree", not os.path.exists(CI_TREE))]
    subprocess.run([GIT, "-C", REPO, "worktree", "add", "-q", "--detach", CI_TREE, "HEAD"], check=True)
    try:
        rc, out = ci_step([GODOT, "--headless", "--path", f"{CI_TREE}/client", "--import"], CI_TREE)
        print(f"--- asset import (exit {rc})\n" + "\n".join(out.splitlines()[-6:]))
        tests.append(("asset import", rc == 0))
        for label, args in CI_STEPS:
            want = CI_STEP_EXIT.get(label, 0)
            rc, out = ci_step([GODOT, "--headless", "--path", f"{CI_TREE}/client", *args], CI_TREE)
            print(f"--- {label} (exit {rc})\n" + "\n".join(out.splitlines()[-12:]))
            tests.append((f"{label} exit {want}", rc == want))
        for tool in ("check_kit.py", "check_staff_framework.py", "check_render_writes.py"):
            rc, out = ci_step([PY, f"tools/{tool}", "--control"], CI_TREE)
            print(f"--- {tool} (exit {rc})\n" + "\n".join(out.splitlines()[-6:]))
            tests.append((f"{tool} --control exit 0", rc == 0))
    finally:
        clear_ci_tree()
    return report(tests)


def scope_problems(files):
    files = {f for f in files if not f.startswith(".claude/done/work/")}
    return [f"outside scope: {f}" for f in sorted(files - PLANNED)] + [f"planned but unchanged: {f}" for f in sorted(PLANNED - files)]


def mode_scope():
    files = set(git("diff", "--name-only", base()).decode().split()) | set(git("ls-files", "--others", "--exclude-standard").decode().split())
    problems = scope_problems(files)
    for p in problems:
        print("PROBLEM", p)
    tests = [("changed files are exactly the planned files", not problems),
             ("control: an extra file", any("client/ui/claim_panel.gd" in p for p in scope_problems(files | {"client/ui/claim_panel.gd"}))),
             ("control: a planned file unchanged", any("run_level.py" in p for p in scope_problems(files - {"tools/run_level.py"})))]
    return report(tests)


if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else ""
    fn = {"types": mode_types, "check": mode_check, "run": mode_run, "ci": mode_ci, "scope": mode_scope}.get(mode)
    if not fn:
        sys.exit("usage: proof.py types|check|run|ci|scope")
    ok = fn()
    print(f"{mode.upper()}: {'PASS' if ok else 'FAIL'}")
    sys.exit(0 if ok else 1)
