"""Done proof for w_63d6a9e874e8 (zone label scope, two close-up views, last five README pictures).
Modes: check, run, audit, pics, readme, scope. Each prints PASS/FAIL lines and exits 0 only when every part holds.

check:  HEAD's tools/run_level.py scopes zone labels by "zones_in_view" exactly as it scopes area labels by
        "labels_in_view", on the recorded L1 and L2 runs (a pure function test, no Godot): off-frame zones may read "",
        an in-frame zone must show, a wrong label anywhere is flagged, a full view still needs every zone, and the L1
        area-label results are unchanged from merge-base's run_level.py.
run:    the new L2 picture run passed on a commit whose client/ and tools/run_level.py equal HEAD's, with a clean tree,
        its zone-label controls in its own control list all behaving, and the five planned checkpoints present.
audit:  claim_audit.gd --control passes at HEAD (the cutaway is checked in every camera view, the new ones included).
pics:   each refreshed picture is the fixed ffmpeg conversion of its checkpoint; every other picture is unchanged.
readme: README references each of the 21 pictures once, and no "(21/10)" marker or note remains.
scope:  files changed from merge-base, outside .claude/done/work/, are exactly the planned files.
"""
import copy, importlib.util, json, os, re, shutil, subprocess, sys, tempfile

REPO = "D:/Restoration World/rw-zone-scope"
MEDIA_RUNS = "D:/Restoration World/rw-media-20261116"
NEW_RUN = f"{MEDIA_RUNS}/out/zones-l2"
RUN_SPEC = f"{MEDIA_RUNS}/runs/zones-l2.json"
FFMPEG = "C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Links/ffmpeg.exe"
GODOT = "C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Links/godot_console.exe"
GIT = "C:/Program Files/Git/cmd/git.exe"

REFRESHED = {
    "l2-exterior.jpg": "exterior",
    "l2-lounge-eye.jpg": "lounge-eye",
    "l2-meter.jpg": "meter",
    "l2-wet-laundry.jpg": "laundry-close",
    "l2-wet-lounge.jpg": "lounge-close",
}
ZONE_CONTROLS = ["full view missing a zone label", "close-up showing a wrong zone label off its frame",
                 "close-up missing a zone label in its frame"]
PLANNED = {"tools/run_level.py", "client/levels/l2_claim_site/claim_site.gd", "client/debug/run_executor.gd", "README.md"} | {f"docs/media/{n}" for n in REFRESHED}
ZONES = ["laundry-floor", "lounge-carpet", "lounge-wall"]


def git(*a, check=True):
    return subprocess.run([GIT, "-C", REPO, *a], capture_output=True, check=check).stdout


def base():
    return git("merge-base", "HEAD", "origin/main").decode().strip()


def load_run_level(rev):
    """run_level.py as it is at rev, imported from a temporary copy of tools/ at that rev."""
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


def zone_problems(probs):
    return [p for p in probs if "zone" in p]


def mode_check():
    rl = load_run_level("HEAD")
    old = load_run_level(base())
    ok = True
    spec2 = json.load(open(f"{MEDIA_RUNS}/runs/media-l2.json", encoding="utf-8"))
    rec2 = json.load(open(f"{MEDIA_RUNS}/out/media-l2/media-l2.record.json", encoding="utf-8"))
    cp = next(c for c in spec2["checkpoints"] if c["name"] == "zone-close")
    tests = []
    # the recorded run, unscoped, has no zone problems (every zone shown)
    tests.append(("recorded L2 run, full views", not zone_problems(rl.check_display(spec2, rec2))))
    # scoped close-up: zones off its frame read "" and pass
    s = copy.deepcopy(spec2); r = copy.deepcopy(rec2)
    next(c for c in s["checkpoints"] if c["name"] == "zone-close")["zones_in_view"] = ["lounge-wall"]
    r["display"]["zone-close"]["zone_labels"]["laundry-floor"] = ""
    r["display"]["zone-close"]["zone_labels"]["lounge-carpet"] = ""
    tests.append(("close-up: zones off its frame may read empty", not zone_problems(rl.check_display(s, r))))
    # the same display without zones_in_view is a full view and must fail
    s_full = copy.deepcopy(spec2)
    tests.append(("full view: an empty zone label is flagged",
                  any("zone label laundry-floor is not shown" in p for p in rl.check_display(s_full, r))))
    # a wrong label off the close-up's frame is flagged
    r2 = copy.deepcopy(r); r2["display"]["zone-close"]["zone_labels"]["laundry-floor"] = "A Label The Service Never Held"
    tests.append(("close-up: a wrong label off its frame is flagged",
                  any("zone label laundry-floor shows" in p for p in rl.check_display(s, r2))))
    # an empty label inside the close-up's frame is flagged
    r3 = copy.deepcopy(r); r3["display"]["zone-close"]["zone_labels"]["lounge-wall"] = ""
    tests.append(("close-up: an empty label in its frame is flagged",
                  any("zone label lounge-wall is not shown" in p for p in rl.check_display(s, r3))))
    # a zone the service does not hold, named in zones_in_view, is flagged
    s4 = copy.deepcopy(s); next(c for c in s4["checkpoints"] if c["name"] == "zone-close")["zones_in_view"] = ["attic"]
    tests.append(("close-up naming a zone the service does not hold is flagged",
                  any("zone label attic" in p for p in rl.check_display(s4, r))))
    # L1 area labels: HEAD gives the same problems as merge-base on the recorded L1 run, clean and with planted faults
    spec1 = json.load(open(f"{MEDIA_RUNS}/runs/media-l1.json", encoding="utf-8"))
    rec1 = json.load(open(f"{MEDIA_RUNS}/out/media-l1/media-l1.record.json", encoding="utf-8"))
    same = rl.check_display(spec1, rec1) == old.check_display(spec1, rec1) == []
    for name, area, value in [("overhead", "office", ""), ("take-job", "office", "Wrong"), ("take-job", "dispatch", "")]:
        f = copy.deepcopy(rec1); f["display"][name]["area_labels"][area] = value
        same = same and rl.check_display(spec1, f) == old.check_display(spec1, f) != []
    tests.append(("L1 area-label results unchanged from merge-base", same))
    # zone controls exist in HEAD's control set and behave on a scoped spec
    ctl = dict(rl.scoped_label_controls(s, r, "zone"))
    tests.append(("HEAD's zone-label controls all behave", all(ctl.get(k) is True for k in ZONE_CONTROLS)))
    executor = git("show", "HEAD:client/debug/run_executor.gd").decode()
    tests.append(("HEAD's run executor uses the meter for a use_meter checkpoint",
                  '"use_meter"' in executor and "use_meter()" in executor))
    for label, good in tests:
        print("PASS" if good else "FAIL", label)
        ok = ok and good
    return ok


def run_problems(rec, head_client_tree, head_tool_blob):
    problems = []
    if rec.get("verdict") != "PASS":
        problems.append(f"run verdict {rec.get('verdict')}")
    if rec.get("client_tree_clean") is not True:
        problems.append("run tree not clean")
    c = rec.get("client_commit", "")
    try:
        tree = git("rev-parse", f"{c}:client").decode().strip()
        tool = git("rev-parse", f"{c}:tools/run_level.py").decode().strip()
    except subprocess.CalledProcessError:
        return problems + [f"run commit {c} is not in this repository"]
    if tree != head_client_tree:
        problems.append(f"run commit {c} has a different client/ from HEAD")
    if tool != head_tool_blob:
        problems.append(f"run commit {c} has a different tools/run_level.py from HEAD")
    for k in ZONE_CONTROLS:
        if rec.get("controls", {}).get(k) is not True:
            problems.append(f"run control missing or failed: {k}")
    for cp in REFRESHED.values():
        if cp not in rec.get("checkpoints", {}):
            problems.append(f"run has no checkpoint {cp}")
    spec = json.load(open(RUN_SPEC, encoding="utf-8"))
    meter = next((c for c in spec.get("checkpoints", []) if c.get("name") == "meter"), {})
    if meter.get("use_meter") is not True:
        problems.append("the meter checkpoint does not use the meter")
    return problems


def mode_run():
    rec = json.load(open(f"{NEW_RUN}/level-run.json", encoding="utf-8"))
    tree = git("rev-parse", "HEAD:client").decode().strip()
    tool = git("rev-parse", "HEAD:tools/run_level.py").decode().strip()
    problems = run_problems(rec, tree, tool)
    for p in problems:
        print("PROBLEM", p)
    ok = not problems
    controls = []
    f = copy.deepcopy(rec); f["verdict"] = "FAIL"
    controls.append(("failed run", any("verdict" in p for p in run_problems(f, tree, tool))))
    f = copy.deepcopy(rec); f["client_commit"] = base()
    controls.append(("run on merge-base (old checker)", any("tools/run_level.py" in p for p in run_problems(f, tree, tool))))
    f = copy.deepcopy(rec); f["controls"] = {k: v for k, v in f["controls"].items() if k != ZONE_CONTROLS[1]}
    controls.append(("run without a zone control", any(ZONE_CONTROLS[1] in p for p in run_problems(f, tree, tool))))
    for label, good in controls:
        print("PASS" if good else "FAIL", "control:", label)
        ok = ok and good
    print("run commit", rec.get("client_commit"))
    return ok


def mode_audit():
    tmp = tempfile.mkdtemp()
    subprocess.run([GIT, "-C", REPO, "worktree", "add", "-q", "--detach", tmp, "HEAD"], check=True)
    try:
        subprocess.run([GODOT, "--headless", "--path", f"{tmp}/client", "--import"], capture_output=True, timeout=900)
        r = subprocess.run([GODOT, "--headless", "--path", f"{tmp}/client", "--script", "res://harness/claim_audit.gd", "--", "--control"],
                           capture_output=True, text=True, timeout=900)
        out = r.stdout + r.stderr
        print("\n".join(l for l in out.splitlines() if "AUDIT" in l or "FAIL" in l)[-3000:])
        views = re.search(r"cutaway checked in (\d+) camera views", out)
        good = r.returncode == 0 and views is not None and int(views.group(1)) == 9
        print("claim_audit exit", r.returncode, "views", views.group(1) if views else None)
        return good
    finally:
        subprocess.run([GIT, "-C", REPO, "worktree", "remove", "--force", tmp])


def convert(png):
    out = tempfile.mktemp(suffix=".jpg")
    subprocess.run([FFMPEG, "-y", "-loglevel", "error", "-i", png, "-vf", "scale=1280:720:flags=lanczos", "-q:v", "3",
                    "-frames:v", "1", out], check=True)
    data = open(out, "rb").read()
    os.remove(out)
    return data


def pics_problems(media, run_dir, b):
    problems = []
    rec = json.load(open(f"{run_dir}/level-run.json", encoding="utf-8"))
    for jpg, cp in REFRESHED.items():
        png = os.path.join(run_dir, rec["checkpoints"].get(cp, "missing.png"))
        if not os.path.exists(png) or not os.path.exists(os.path.join(media, jpg)):
            problems.append(f"{jpg}: picture or frame missing")
        elif open(os.path.join(media, jpg), "rb").read() != convert(png):
            problems.append(f"{jpg}: bytes differ from the conversion of {cp}")
    for name in git("ls-tree", "--name-only", f"{b}:docs/media").decode().split():
        if name not in REFRESHED and open(os.path.join(media, name), "rb").read() != git("show", f"{b}:docs/media/{name}"):
            problems.append(f"{name}: changed but not planned")
    return problems


def mode_pics():
    b = base()
    media = os.path.join(REPO, "docs/media")
    problems = pics_problems(media, NEW_RUN, b)
    for p in problems:
        print("PROBLEM", p)
    ok = not problems
    tmp = tempfile.mkdtemp()
    shutil.copytree(media, f"{tmp}/media")
    shutil.copy(f"{tmp}/media/l2-meter.jpg", f"{tmp}/media/l2-exterior.jpg")
    c1 = any("l2-exterior.jpg: bytes differ" in p for p in pics_problems(f"{tmp}/media", NEW_RUN, b))
    shutil.copy(f"{media}/l2-exterior.jpg", f"{tmp}/media/l2-exterior.jpg")
    with open(f"{tmp}/media/job-board.jpg", "ab") as f:
        f.write(b"x")
    c2 = any("job-board.jpg: changed" in p for p in pics_problems(f"{tmp}/media", NEW_RUN, b))
    for label, good in [("picture from the wrong frame", c1), ("unplanned picture changed", c2)]:
        print("PASS" if good else "FAIL", "control:", label)
        ok = ok and good
    return ok


def readme_problems(text, names):
    problems = []
    refs = sorted(re.findall(r"\]\(docs/media/([^)]+)\)", text))
    if len(refs) != 21 or len(set(refs)) != 21:
        problems.append(f"README has {len(refs)} picture references, {len(set(refs))} distinct; want 21 and 21")
    problems += [f"missing docs/media/{r}" for r in refs if r not in names]
    for m in re.findall(r"[^\n]*21/10\)[^\n]*|[^\n]*Picture: 21/10[^\n]*|[^\n]*marked \(21/10\)[^\n]*", text):
        problems.append(f"21/10 marker remains: {m.strip()[:80]}")
    return problems


def mode_readme():
    text = open(f"{REPO}/README.md", encoding="utf-8").read()
    names = set(os.listdir(f"{REPO}/docs/media"))
    problems = readme_problems(text, names)
    for p in problems:
        print("PROBLEM", p)
    ok = not problems
    controls = [
        ("a 21/10 marker left", any("marker" in p for p in readme_problems(text.replace("| Lounge at eye height |", "| Lounge at eye height (21/10) |", 1) + "\n| x (21/10) |", names))),
        ("a picture referenced twice", any("picture references" in p for p in readme_problems(text + "\n![a](docs/media/l2-meter.jpg)", names))),
        ("a picture file missing", any("missing" in p for p in readme_problems(text, names - {"l2-meter.jpg"}))),
    ]
    for label, good in controls:
        print("PASS" if good else "FAIL", "control:", label)
        ok = ok and good
    return ok


def scope_problems(files):
    files = {f for f in files if not f.startswith(".claude/done/work/")}
    return [f"outside scope: {f}" for f in sorted(files - PLANNED)] + [f"planned but unchanged: {f}" for f in sorted(PLANNED - files)]


def mode_scope():
    files = set(git("diff", "--name-only", base()).decode().split()) | set(git("ls-files", "--others", "--exclude-standard").decode().split())
    problems = scope_problems(files)
    for p in problems:
        print("PROBLEM", p)
    ok = not problems
    controls = [
        ("an extra file", any("client/ui/hud.gd" in p for p in scope_problems(files | {"client/ui/hud.gd"}))),
        ("a planned picture not changed", any("l2-meter.jpg" in p for p in scope_problems(files - {"docs/media/l2-meter.jpg"}))),
    ]
    for label, good in controls:
        print("PASS" if good else "FAIL", "control:", label)
        ok = ok and good
    return ok


if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else ""
    fn = {"check": mode_check, "run": mode_run, "audit": mode_audit, "pics": mode_pics, "readme": mode_readme, "scope": mode_scope}.get(mode)
    if not fn:
        sys.exit("usage: proof.py check|run|audit|pics|readme|scope")
    ok = fn()
    print(f"{mode.upper()}: {'PASS' if ok else 'FAIL'}")
    sys.exit(0 if ok else 1)
