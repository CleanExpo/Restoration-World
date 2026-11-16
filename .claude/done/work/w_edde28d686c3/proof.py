"""Done proof for w_1751bbfa3eee (README pictures refresh). Modes: pics, readme, scope.

pics:   every refreshed picture is the fixed ffmpeg conversion of a checkpoint PNG from a level run that PASSED on the
        merge-base commit with a clean tree; kept pictures are byte-identical to the merge-base. Planted faults must fail.
readme: README references every picture in docs/media exactly as planned, every reference exists, and the change table
        has a dated row for each merged PR #4 to #15. Planted faults must fail.
scope:  files changed from the merge-base, outside .claude/done/work/, are README.md and the refreshed/new pictures only.
"""
import json, os, re, subprocess, sys, tempfile

REPO = "D:/Restoration World/rw-look-now"
RUNS = "D:/Restoration World/rw-media-20261116/out"
FFMPEG = "C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Links/ffmpeg.exe"
GIT = "C:/Program Files/Git/cmd/git.exe"

# picture -> (run folder, checkpoint name)
REFRESHED = {
    "l1-exterior.jpg": ("media-l1", "exterior"),
    "l1-office-eye.jpg": ("media-l1", "office-eye"),
    "l1-bay-eye.jpg": ("media-l1", "bay-eye"),
    "l1-overhead.jpg": ("media-l1", "overhead"),
    "l2-consequence.jpg": ("media-l2", "consequence"),
    "play-start-form.jpg": ("media-l1", "start-form"),
    "play-take-job.jpg": ("media-l1", "take-job"),
    "play-finish.jpg": ("media-l2", "finish"),
    "l2-claim-wide.jpg": ("media-l2", "claim-wide"),
    "job-board.jpg": ("house-t1", "board-list"),
    "house-t1.jpg": ("house-t1", "house-wide"),
    "house-t3.jpg": ("house-t3", "card-on-site"),
    "house-t3-debrief.jpg": ("house-t3", "card-debrief"),
    "house-t4.jpg": ("house-t4", "house-wide"),
    "house-t7.jpg": ("house-t7", "house-wide"),
    "house-t9.jpg": ("house-t9", "house-wide"),
}
KEPT = ["l2-lounge-eye.jpg", "l2-exterior.jpg", "l2-wet-laundry.jpg", "l2-wet-lounge.jpg", "l2-meter.jpg"]
LAST_LISTED = "09a6c46"  # the #3 merge, the newest row the README already had


def merged_prs(base_sha):
    """The PRs merged into main after the last listed one, read from git's first-parent merges (one owner: the history),
    so a PR that reached main inside another PR never gets a row of its own."""
    subjects = git("log", "--first-parent", "--format=%s", f"{LAST_LISTED}..{base_sha}").decode().splitlines()
    return sorted(int(m.group(1)) for s in subjects if (m := re.match(r"Merge pull request #(\d+) ", s)))


def git(*a):
    return subprocess.run([GIT, "-C", REPO, *a], capture_output=True, check=True).stdout


def base():
    return git("merge-base", "HEAD", "origin/main").decode().strip()


def convert(png):
    out = tempfile.mktemp(suffix=".jpg")
    subprocess.run([FFMPEG, "-y", "-loglevel", "error", "-i", png, "-vf", "scale=1280:720:flags=lanczos", "-q:v", "3",
                    "-frames:v", "1", out], check=True)
    data = open(out, "rb").read()
    os.remove(out)
    return data


def check_pics(media, runs, base_sha, base_blob):
    problems = []
    for jpg, (run, cp) in REFRESHED.items():
        rec_path = os.path.join(runs, run, "level-run.json")
        try:
            rec = json.load(open(rec_path, encoding="utf-8"))
        except Exception as e:
            problems.append(f"{jpg}: cannot read {rec_path}: {e}")
            continue
        if rec.get("verdict") != "PASS":
            problems.append(f"{jpg}: run {run} verdict {rec.get('verdict')}")
        if rec.get("client_commit") != base_sha:
            problems.append(f"{jpg}: run {run} client_commit {rec.get('client_commit')} is not merge-base {base_sha}")
        if rec.get("client_tree_clean") is not True:
            problems.append(f"{jpg}: run {run} tree not clean")
        if cp not in rec.get("checkpoints", {}):
            problems.append(f"{jpg}: run {run} has no checkpoint {cp}")
            continue
        png = os.path.join(runs, run, rec["checkpoints"][cp])
        path = os.path.join(media, jpg)
        if not os.path.exists(path):
            problems.append(f"{jpg}: missing")
            continue
        if open(path, "rb").read() != convert(png):
            problems.append(f"{jpg}: bytes differ from the conversion of {run}/{cp}")
    for jpg in KEPT:
        path = os.path.join(media, jpg)
        if not os.path.exists(path) or open(path, "rb").read() != base_blob(jpg):
            problems.append(f"{jpg}: kept picture is not byte-identical to the merge-base")
    return problems


def check_readme(text, media_names, prs):
    problems = []
    refs = re.findall(r"\]\(docs/media/([^)]+)\)", text)
    planned = sorted(set(REFRESHED) | set(KEPT))
    if sorted(refs) != planned:
        problems.append(f"README references {sorted(refs)}, planned each of {planned} exactly once")
    for r in refs:
        if r not in media_names:
            problems.append(f"README references docs/media/{r}, which does not exist")
    for n in prs:
        if not re.search(r"^\| \d\d/11/2026 \|.*\(#%d\)" % n, text, re.M):
            problems.append(f"change table has no dated row for #{n}")
    for n in re.findall(r"^\| \d\d/\d\d/2026 \|.*\(#(\d+)\) \|$", text, re.M):
        if int(n) not in prs and int(n) > 3:
            problems.append(f"change table has a row for #{n}, which was not merged into main")
    return problems


def mode_pics():
    b = base()
    media = os.path.join(REPO, "docs/media")
    blob = lambda name: git("show", f"{b}:docs/media/{name}")
    problems = check_pics(media, RUNS, b, blob)
    for p in problems:
        print("PROBLEM", p)
    ok = not problems
    # controls, each on a temporary copy of the inputs
    tmp = tempfile.mkdtemp()
    import shutil
    shutil.copytree(media, os.path.join(tmp, "media"))
    shutil.copytree(RUNS, os.path.join(tmp, "runs"), ignore=shutil.ignore_patterns("*.avi"))
    tm, tr = os.path.join(tmp, "media"), os.path.join(tmp, "runs")
    controls = []
    # 1 a picture converted from the wrong frame
    shutil.copy(os.path.join(tm, "house-t4.jpg"), os.path.join(tm, "house-t9.jpg"))
    controls.append(("picture from the wrong frame", any("house-t9.jpg: bytes differ" in p for p in check_pics(tm, tr, b, blob))))
    shutil.copy(os.path.join(media, "house-t9.jpg"), os.path.join(tm, "house-t9.jpg"))
    # 2 a run that failed
    rp = os.path.join(tr, "house-t7", "level-run.json")
    orig = open(rp, encoding="utf-8").read()
    r = json.loads(orig); r["verdict"] = "FAIL"; json.dump(r, open(rp, "w", encoding="utf-8"))
    controls.append(("source run failed", any("house-t7.jpg: run house-t7 verdict FAIL" in p for p in check_pics(tm, tr, b, blob))))
    # 3 a run on another commit
    r["verdict"] = "PASS"; r["client_commit"] = "0" * 40; json.dump(r, open(rp, "w", encoding="utf-8"))
    controls.append(("source run on another commit", any("house-t7.jpg: run house-t7 client_commit" in p for p in check_pics(tm, tr, b, blob))))
    open(rp, "w", encoding="utf-8").write(orig)
    # 4 a kept picture changed
    with open(os.path.join(tm, "l2-meter.jpg"), "ab") as f:
        f.write(b"x")
    controls.append(("kept picture changed", any("l2-meter.jpg: kept" in p for p in check_pics(tm, tr, b, blob))))
    shutil.rmtree(tmp, ignore_errors=True)
    for label, behaved in controls:
        print("PASS" if behaved else "FAIL", "control:", label)
        ok = ok and behaved
    print("pictures checked", len(REFRESHED), "kept", len(KEPT))
    return ok


def mode_readme():
    text = open(os.path.join(REPO, "README.md"), encoding="utf-8").read()
    names = set(os.listdir(os.path.join(REPO, "docs/media")))
    prs = merged_prs(base())
    print("merged PRs from git", prs)
    problems = check_readme(text, names, prs)
    for p in problems:
        print("PROBLEM", p)
    ok = not problems and len(prs) > 0
    extra_row = text.replace("| 13/11/2026 |", "| 15/11/2026 | Drying step and gear resolver (#11) |\n| 13/11/2026 |", 1)
    controls = [
        ("README missing a picture", any("README references" in p for p in check_readme(text.replace("docs/media/house-t9.jpg", "docs/media/nothing.jpg"), names, prs))),
        ("README picture file missing", any("does not exist" in p for p in check_readme(text, names - {"house-t3.jpg"}, prs))),
        ("picture referenced twice (Codex r3)", any("README references" in p for p in check_readme(text + "\n![again](docs/media/job-board.jpg)\n", names, prs))),
        ("change table row missing", any("no dated row for #12" in p for p in check_readme(text.replace("(#12)", "(#99)"), names, prs))),
        ("row for a PR not merged into main (Codex r1: #11)", any("#11, which was not merged" in p for p in check_readme(extra_row, names, prs))),
    ]
    for label, behaved in controls:
        print("PASS" if behaved else "FAIL", "control:", label)
        ok = ok and behaved
    return ok


def scope_problems(files):
    allowed = {"README.md"} | {f"docs/media/{n}" for n in REFRESHED}
    files = [f for f in files if not f.startswith(".claude/done/work/")]
    extra = sorted(set(files) - allowed)
    return [f"outside scope: {f}" for f in extra] + ([] if "README.md" in files else ["README.md not changed"])


def mode_scope():
    b = base()
    changed = git("diff", "--name-only", b).decode().split()
    untracked = git("ls-files", "--others", "--exclude-standard").decode().split()
    files = sorted(set(changed) | set(untracked))
    problems = scope_problems(files)
    for p in problems:
        print("PROBLEM", p)
    print("changed files", len([f for f in files if not f.startswith('.claude/done/work/')]))
    ok = not problems
    controls = [
        ("a tool file changed", any("tools/run_level.py" in p for p in scope_problems(files + ["tools/run_level.py"]))),
        ("an unplanned picture added", any("docs/media/extra.jpg" in p for p in scope_problems(files + ["docs/media/extra.jpg"]))),
        ("README not changed", any("README.md not changed" in p for p in scope_problems([f for f in files if f != "README.md"]))),
    ]
    for label, behaved in controls:
        print("PASS" if behaved else "FAIL", "control:", label)
        ok = ok and behaved
    return ok


if __name__ == "__main__":
    mode = sys.argv[1] if len(sys.argv) > 1 else ""
    fn = {"pics": mode_pics, "readme": mode_readme, "scope": mode_scope}.get(mode)
    if not fn:
        sys.exit("usage: proof.py pics|readme|scope")
    ok = fn()
    print(f"{mode.upper()}: {'PASS' if ok else 'FAIL'}")
    sys.exit(0 if ok else 1)
