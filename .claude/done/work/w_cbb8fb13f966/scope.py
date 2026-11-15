"""SCOPE recipe for UNI-3393 slice S1 (contract w_cbb8fb13f966). Exit 0 only when:
1. the set of product files that differ between merge-base(HEAD, origin/main) and HEAD EQUALS the S1 list below (files
   under .claude/done/ are the contract itself). No exemption: a change to any main file, S2 or S3 file included, or
   to the shared tools/p3a_check.py, is outside the list and fails; an S1 file that is missing fails too;
2. tools/p3a_s1_check.py at HEAD offers exactly the S1 criteria.
Controls are real commits built in a temporary git index (no ref, worktree or index change) and judged by the same
function as HEAD: each must be flagged, so the check is shown able to fail.
The recipe that runs this file checks its sha256 first, because donectl lock digests the contract text, not this file."""
import os
import re
import subprocess
import sys
import tempfile

WT = r"D:\Restoration World\rw-p3a-s1"
GIT = "C:/Program Files/Git/cmd/git.exe"
S1 = {
    "client/economy/economy_state.gd", "client/economy/economy_state.gd.uid",
    "client/economy/economy_store.gd", "client/economy/economy_store.gd.uid",
    "client/tests/test_p3a_economy_contract.gd", "client/tests/test_p3a_economy_contract.gd.uid",
    "client/tests/test_p3a_economy_deletion.gd", "client/tests/test_p3a_economy_deletion.gd.uid",
    "client/tests/test_p3a_economy_inventory.gd", "client/tests/test_p3a_economy_inventory.gd.uid",
    "client/tests/test_p3a_economy_purchase.gd", "client/tests/test_p3a_economy_purchase.gd.uid",
    "client/tests/test_p3a_economy_settlement.gd", "client/tests/test_p3a_economy_settlement.gd.uid",
    "client/tests/test_p3a_k1_save_validation.gd", "client/tests/test_p3a_k1_save_validation.gd.uid",
    "client/tests/test_p3a_k2_damage.gd", "client/tests/test_p3a_k2_damage.gd.uid",
    "client/tests/test_p3a_k4_store_folder.gd", "client/tests/test_p3a_k4_store_folder.gd.uid",
    "client/tests/test_p3a_tax_soak.gd", "client/tests/test_p3a_tax_soak.gd.uid",
    "tools/p3a_s1_check.py",
    "tools/fixtures/p3a/planted_purchase_credit.gd", "tools/fixtures/p3a/planted_assert_guard.gd",
}
WANT_CRITERIA = {"ac3", "ac5", "ac6", "ac12", "ac13", "ac16", "k1", "k2", "k4"}


def git(*args, env=None, inp=None):
    p = subprocess.run([GIT, "-C", WT, *args], capture_output=True, text=True, encoding="utf-8", env=env, input=inp)
    if p.returncode != 0:
        print("FAIL: git", " ".join(args), p.stderr.strip()[:200])
        sys.exit(1)
    return p.stdout


def tree_problems(commit):
    """Problems with one commit: product files changed from main that are not S1, and S1 files that are not there."""
    base = git("merge-base", "origin/main", commit).strip()
    names = {n for n in git("diff", "--name-only", base, commit).split("\n") if n and not n.startswith(".claude/done/")}
    return [f"outside S1: {n}" for n in sorted(names - S1)] + [f"S1 file not changed from main: {n}" for n in sorted(S1 - names)]


def planted_commit(path, blob):
    """A dangling commit on HEAD with one path set to blob (None removes it), built in a temporary index."""
    idx = os.path.join(tempfile.mkdtemp(prefix="s1scope-"), "index")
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


def criteria_of(text):
    if "CRITERIA = {" not in text:
        return set()
    block = text.split("CRITERIA = {", 1)[1].split("\n}\n", 1)[0]
    return set(re.findall(r'^    "(\w+)": \{', block, re.M))


def main():
    ok = True
    p = tree_problems("HEAD")
    print(f"HEAD: {len(p)} problem(s) against the S1 list of {len(S1)} files")
    for line in p:
        print("  " + line)
    ok = ok and not p

    shared = git("show", "HEAD:tools/p3a_check.py")
    controls = [
        ("the shared tools/p3a_check.py with one line added", "tools/p3a_check.py", blob_of(shared + "# planted\n"),
         "outside S1: tools/p3a_check.py"),
        ("an S3 file edited (client/economy/tax_engine.gd)", "client/economy/tax_engine.gd",
         blob_of(git("show", "HEAD:client/economy/tax_engine.gd") + "\n"), "outside S1: client/economy/tax_engine.gd"),
        ("an extra economy file added", "client/economy/planted_extra.gd", blob_of("extends RefCounted\n"),
         "outside S1: client/economy/planted_extra.gd"),
        ("an S1 suite taken out", "client/tests/test_p3a_k1_save_validation.gd", None,
         "S1 file not changed from main: client/tests/test_p3a_k1_save_validation.gd"),
    ]
    for label, path, blob, want in controls:
        got = tree_problems(planted_commit(path, blob))
        hit = want in got
        print(f"control, {label}:", "flagged" if hit else f"NOT FLAGGED ({got})")
        ok = ok and hit

    names = set(git("ls-tree", "--name-only", "HEAD", "tools/").split("\n"))
    text = git("show", "HEAD:tools/p3a_s1_check.py") if "tools/p3a_s1_check.py" in names else ""
    got = criteria_of(text)
    print(f"p3a_s1_check.py criteria at HEAD: {sorted(got)}")
    ok = ok and got == WANT_CRITERIA
    planted = text.replace('    "k4": {', '    "ac1": {"suites": [], "min_tests": 0, "mutants": []},\n    "k4": {', 1)
    hit = planted != text and criteria_of(planted) != WANT_CRITERIA
    print("control, an S2 criterion added to the S1 runner:", "flagged" if hit else "NOT FLAGGED")
    ok = ok and hit

    print("SCOPE:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
