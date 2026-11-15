"""SCOPE recipe for UNI-3416 (ACTIVE.json local) (contract w_a209ae726eea). Exit 0 only when
the set of product files that differ between merge-base(HEAD, origin/main) and HEAD EQUALS the list below (files under
.claude/done/work/ are the contracts). A change to any other file fails; a listed file that is not changed fails too.
Controls are real commits built in a temporary git index (no ref, worktree or index change) and judged by the same
function as HEAD: each must be flagged, so the check is shown able to fail.
The recipe that runs this file checks its sha256 first, because donectl lock digests the contract text, not this file."""
import os
import subprocess
import sys
import tempfile

WT = r"D:\Restoration World\rw-p3a-s1"
GIT = "C:/Program Files/Git/cmd/git.exe"
ALLOWED = {".gitignore", ".claude/done/ACTIVE.json", "tools/check_report.py", "tools/done_rebind.py"}


def git(*args, env=None, inp=None):
    p = subprocess.run([GIT, "-C", WT, *args], capture_output=True, text=True, encoding="utf-8", env=env, input=inp)
    if p.returncode != 0:
        print("FAIL: git", " ".join(args), p.stderr.strip()[:200])
        sys.exit(1)
    return p.stdout


def tree_problems(commit):
    base = git("merge-base", "origin/main", commit).strip()
    names = {n for n in git("diff", "--name-only", base, commit).split("\n") if n and not n.startswith(".claude/done/work/")}
    return [f"outside the list: {n}" for n in sorted(names - ALLOWED)] + \
        [f"listed file not changed from main: {n}" for n in sorted(ALLOWED - names)]


def planted_commit(path, blob):
    idx = os.path.join(tempfile.mkdtemp(prefix="copyscope-"), "index")
    env = dict(os.environ, GIT_INDEX_FILE=idx)
    git("read-tree", "HEAD", env=env)
    if blob is None:
        git("update-index", "--force-remove", path, env=env)
    else:
        git("update-index", "--add", "--cacheinfo", f"100644,{blob},{path}", env=env)
    tree = git("write-tree", env=env).strip()
    return git("commit-tree", tree, "-p", "HEAD", inp="planted\n").strip()


def blob_of(text):
    return git("hash-object", "-w", "--stdin", inp=text).strip()


def main():
    p = tree_problems("HEAD")
    print(f"HEAD: {len(p)} problem(s) against the list of {len(ALLOWED)} files")
    for line in p:
        print("  " + line)
    ok = not p
    controls = [
        ("a client file edited (client/economy/economy_state.gd)", "client/economy/economy_state.gd",
         blob_of(git("show", "HEAD:client/economy/economy_state.gd") + "\n"),
         "outside the list: client/economy/economy_state.gd"),
        ("another Done file edited (.claude/done/protocol/planted.md)", ".claude/done/protocol/planted.md",
         blob_of("planted\n"), "outside the list: .claude/done/protocol/planted.md"),
        ("the rebind tool taken out", "tools/done_rebind.py", None,
         "listed file not changed from main: tools/done_rebind.py"),
    ]
    for label, path, blob, want in controls:
        got = tree_problems(planted_commit(path, blob))
        hit = want in got
        print(f"control, {label}:", "flagged" if hit else f"NOT FLAGGED ({got})")
        ok = ok and hit
    print("SCOPE:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
