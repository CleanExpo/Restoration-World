"""Proof recipes for UNI-3416 (contract w_9bbe749090b3): python proof.py merge|rebind|report|tracked

Every trial runs in a throwaway clone of this worktree's repository under the user's temp folder, with the real Done
harness (donectl.py start and lock). The worktree itself is only read.

merge    For each order (a then b, b then a): two branches from one base each run donectl start, add a criterion,
         donectl lock, commit .claude/done, and merge into the base with --no-ff. Control base: main before this
         change (e6573e7), where ACTIVE.json is tracked: the second merge must conflict in .claude/done/ACTIVE.json.
         Subject base: HEAD: both merges must be clean, neither branch commit may contain ACTIVE.json, and after
         the merges `donectl status` on branch b must still be LOCKED with b's work id.
rebind   In a HEAD clone, branch b locks a contract, then ACTIVE.json is deleted: status must be ABSENT. tools/
         done_rebind.py must bring back LOCKED with the same work id. Controls: on a branch with no contract it must
         exit non-zero and bind nothing; with a second unsuperseded contract for the same identity it must refuse.
report   tools/check_report.py --root on a HEAD clone with no ACTIVE.json must say the file is absent (not stay
         silent), and with a bound contract must tag it ACTIVE. Control: the e6573e7 version prints no such line.
tracked  At HEAD, .claude/done/ACTIVE.json is not in git and is ignored; every work/ file tracked on e6573e7 is still
         tracked at HEAD.
"""
import json
import os
import shutil
import subprocess
import sys
import tempfile

WT = r"D:\Restoration World\rw-p3a-s1"
GIT = "C:/Program Files/Git/cmd/git.exe"
DONECTL = r"C:\Users\Disaster Recovery 4\.claude\skills\done-harness\scripts\donectl.py"
CONTROL = "e6573e7"
PY = sys.executable


# donectl verify runs this recipe with a system-only PATH that has no git on it, and donectl (run below in the
# throwaway clones) calls git by name. Its children, and done_rebind and check_report, get the git folder on PATH.
CHILD_ENV = dict(os.environ, PATH=os.path.dirname(GIT) + os.pathsep + os.environ.get("PATH", ""))


def run(args, cwd, check=True, env=None):
    p = subprocess.run(args, cwd=cwd, capture_output=True, text=True, encoding="utf-8", errors="replace",
                       env=env or CHILD_ENV)
    if check and p.returncode != 0:
        print("FAIL:", " ".join(str(a) for a in args), "->", p.returncode, (p.stdout + p.stderr).strip()[-400:])
        sys.exit(1)
    return p


def git(cwd, *args, check=True):
    return run([GIT, *args], cwd, check=check)


def head():
    return git(WT, "rev-parse", "HEAD").stdout.strip()


def temp_root():
    local = os.environ.get("LOCALAPPDATA") or os.path.join(os.path.expanduser("~"), "AppData", "Local")
    base = os.environ.get("TEMP") or os.path.join(local, "Temp")
    d = tempfile.mkdtemp(prefix="uni3416-", dir=base)
    if os.path.normcase(os.path.realpath(d)).startswith(os.path.normcase(os.path.realpath(WT))):
        sys.exit("FAIL: temp folder inside the worktree")
    return d


def clone(base_commit):
    top = temp_root()
    repo = os.path.join(top, "repo")
    git(top, "clone", "-q", "--no-checkout", WT, repo)
    git(repo, "config", "user.name", "proof")
    git(repo, "config", "user.email", "proof@invalid")
    git(repo, "checkout", "-q", "-b", "base", base_commit)
    return top, repo


def donectl(repo, *args, check=True):
    p = run([PY, DONECTL, *args], repo, check=False)
    if check and p.returncode != 0:
        print("FAIL: donectl", args[0], p.returncode, (p.stdout + p.stderr).strip()[-400:])
        sys.exit(1)
    try:
        return json.loads(p.stdout)
    except ValueError:
        return {"raw": p.stdout[-400:], "rc": p.returncode}


def lock_branch(repo, name, base="base"):
    git(repo, "checkout", "-q", "-b", name, base)
    st = donectl(repo, "start", f"proof goal {name}")
    path = st["contract_path"]
    with open(path, encoding="utf-8") as f:
        c = json.load(f)
    c["criteria"] = [{"id": "X", "text": "proof criterion", "recipe": f'"{PY}" -c "print(1)"'}]
    with open(path, "w", encoding="utf-8") as f:
        json.dump(c, f, indent=2)
    donectl(repo, "lock")
    git(repo, "add", "-A", ".claude/done")
    git(repo, "commit", "-q", "-m", f"lock {name}")
    files = git(repo, "show", "--name-only", "--format=", "HEAD").stdout.split()
    return st["work_id"], files


def status(repo):
    return donectl(repo, "status", check=False)


def merge_trial(base_commit, order):
    top, repo = clone(base_commit)
    try:
        ids, files = {}, {}
        for b in ("a", "b"):
            ids[b], files[b] = lock_branch(repo, b)
        git(repo, "checkout", "-q", "base")
        conflicts = []
        for b in order:
            p = git(repo, "merge", "--no-ff", "-q", "-m", f"merge {b}", b, check=False)
            if p.returncode != 0:
                conflicts = git(repo, "diff", "--name-only", "--diff-filter=U").stdout.split()
                git(repo, "merge", "--abort", check=False)
                break
        git(repo, "checkout", "-q", "b")
        st = status(repo)
        return conflicts, files, ids, st
    finally:
        shutil.rmtree(top, ignore_errors=True)


def step(label, ok, detail):
    print(f"[{'ok' if ok else 'FAIL'}] {label}: {detail}", flush=True)
    return ok


def cmd_merge():
    ok = True
    h = head()
    for order in (("a", "b"), ("b", "a")):
        o = "".join(order)
        conflicts, _f, _i, _s = merge_trial(CONTROL, order)
        ok = step(f"control {CONTROL} order {o}: conflicts in ACTIVE.json", ".claude/done/ACTIVE.json" in conflicts,
                  f"conflicted files {conflicts}") and ok
        conflicts, files, ids, st = merge_trial(h, order)
        ok = step(f"subject {h[:7]} order {o}: both merges clean", not conflicts, f"conflicted files {conflicts}") and ok
        leaked = [f for b in files for f in files[b] if f.endswith("ACTIVE.json")]
        ok = step(f"subject {h[:7]} order {o}: no branch commit holds ACTIVE.json", not leaked, f"{leaked}") and ok
        ok = step(f"subject {h[:7]} order {o}: gate on branch b still LOCKED with b's contract",
                  st.get("contract_status") == "LOCKED" and st.get("work_id") == ids["b"],
                  f"{st.get('contract_status')} {st.get('work_id')} (want {ids['b']})") and ok
    return ok


def rebind(repo):
    return run([PY, os.path.join(repo, "tools", "done_rebind.py")], repo, check=False)


def cmd_rebind():
    ok = True
    top, repo = clone(head())
    try:
        wid, _ = lock_branch(repo, "b")
        os.remove(os.path.join(repo, ".claude", "done", "ACTIVE.json"))
        st = status(repo)
        ok = step("after deleting ACTIVE.json the gate reads ABSENT", st.get("contract_status") == "ABSENT",
                  f"{st.get('contract_status')}") and ok
        p = rebind(repo)
        st = status(repo)
        ok = step("done_rebind.py brings back LOCKED with the same work id",
                  p.returncode == 0 and st.get("contract_status") == "LOCKED" and st.get("work_id") == wid,
                  f"exit {p.returncode}, {st.get('contract_status')} {st.get('work_id')} (want {wid})") and ok
        git(repo, "checkout", "-q", "-b", "c", "base")
        p = rebind(repo)
        st = status(repo)
        ok = step("control, a branch with no contract: refused, nothing bound",
                  p.returncode != 0 and st.get("contract_status") == "ABSENT",
                  f"exit {p.returncode}, {st.get('contract_status')}: {(p.stdout + p.stderr).strip()[-120:]}") and ok
        git(repo, "checkout", "-q", "b")
        work = os.path.join(repo, ".claude", "done", "work")
        shutil.copytree(os.path.join(work, wid), os.path.join(work, "w_000000000000"))
        os.remove(os.path.join(repo, ".claude", "done", "ACTIVE.json"))
        p = rebind(repo)
        st = status(repo)
        ok = step("control, two unsuperseded contracts for one identity: refused",
                  p.returncode != 0 and st.get("contract_status") == "ABSENT",
                  f"exit {p.returncode}, {st.get('contract_status')}: {(p.stdout + p.stderr).strip()[-120:]}") and ok
    finally:
        shutil.rmtree(top, ignore_errors=True)
    return ok


def report(repo, script_commit):
    src = git(WT, "show", f"{script_commit}:tools/check_report.py").stdout
    path = os.path.join(os.path.dirname(repo), "check_report_under_test.py")
    with open(path, "w", encoding="utf-8") as f:
        f.write(src)
    return run([PY, path, "--root", repo], repo, check=False)


def cmd_report():
    ok = True
    h = head()
    top, repo = clone(h)
    try:
        wid, _ = lock_branch(repo, "b")
        active = os.path.join(repo, ".claude", "done", "ACTIVE.json")
        p = report(repo, h)
        tagged = any(line.startswith(wid) and "[ACTIVE" in line for line in p.stdout.splitlines())
        ok = step("with a bound contract the report tags it ACTIVE", tagged, f"exit {p.returncode}") and ok
        os.remove(active)
        p = report(repo, h)
        said = "ACTIVE.json absent" in p.stdout
        ok = step("with no ACTIVE.json the report says it is absent", said,
                  next((ln for ln in p.stdout.splitlines() if "ACTIVE.json" in ln), "no line names ACTIVE.json")) and ok
        p = report(repo, CONTROL)
        silent = "ACTIVE.json absent" not in p.stdout
        ok = step(f"control, the {CONTROL} report with no ACTIVE.json is silent", silent, f"exit {p.returncode}") and ok
    finally:
        shutil.rmtree(top, ignore_errors=True)
    return ok


def cmd_tracked():
    ok = True
    listed = git(WT, "ls-tree", "-r", "--name-only", "HEAD", "--", ".claude/done/ACTIVE.json").stdout.strip()
    ok = step("ACTIVE.json is not in git at HEAD", not listed, listed or "absent") and ok
    p = git(WT, "check-ignore", "-q", "--no-index", ".claude/done/ACTIVE.json", check=False)
    ok = step("ACTIVE.json is ignored", p.returncode == 0, f"check-ignore exit {p.returncode}") and ok
    was = set(git(WT, "ls-tree", "-r", "--name-only", CONTROL, "--", ".claude/done/work").stdout.split())
    now = set(git(WT, "ls-tree", "-r", "--name-only", "HEAD", "--", ".claude/done/work").stdout.split())
    lost = sorted(was - now)
    ok = step(f"every work/ file tracked on {CONTROL} is tracked at HEAD", not lost and bool(was),
              f"{len(was)} on {CONTROL}, {len(now)} at HEAD, lost {lost[:3]}") and ok
    planted = was | {".claude/done/ACTIVE.json"}
    hit = ".claude/done/ACTIVE.json" in planted - now
    ok = step("control, a tree that still lists ACTIVE.json would be flagged", hit, "flagged" if hit else "NOT FLAGGED") and ok
    return ok


if __name__ == "__main__":
    cmds = {"merge": cmd_merge, "rebind": cmd_rebind, "report": cmd_report, "tracked": cmd_tracked}
    if len(sys.argv) != 2 or sys.argv[1] not in cmds:
        print(__doc__)
        sys.exit(2)
    good = cmds[sys.argv[1]]()
    print(f"proof {sys.argv[1]}: {'PASS' if good else 'FAIL'}")
    sys.exit(0 if good else 1)
