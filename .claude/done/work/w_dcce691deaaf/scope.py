"""SCOPE recipe for UNI-3393 slice S3 (contract w_dcce691deaaf, revises w_a0201b30061c and w_f1a0cdbec8d8). S3 is
stacked on S2 (43dfcce) and has origin/main merged in. Exit 0 only when:
1. an allow-list holds over the whole range from merge-base(HEAD, origin/main): every product file that differs from
   main at HEAD is an S2 file (listed by git from the S2 branch) or an S3 file below; S2 files not on the S3 list are
   byte-identical to the S2 head (tools/p3a_check.py is on both); every S3 file differs from the S2 head. Files under .claude/done/ are left out. Two controls are real
   commits built in a temporary index: one puts main's tools/check_l2_values.py back to its S2 bytes, one edits an S2
   file. Both must be flagged. (Codex P1 on 2bedff5: the revision-2 rule, an intersection, missed the first.)
2. tools/p3a_check.py offers exactly the S2 criteria plus the S3 ones (ac7, ac8, ac9, k3, k4t), and names no S1 file;
3. no S3 source or test loads the S1 economy save code (economy_state.gd, economy_store.gd), and the S1-dependent
   soak suite (test_p3a_tax_soak.gd) is not in the tree.
Each part has a planted control that must be flagged, so the check is shown able to fail."""
import re
import subprocess
import sys

WT = r"D:\Restoration World\rw-p3a-s3"
GIT = "C:/Program Files/Git/cmd/git.exe"
S2_HEAD = "43dfccef23b2c98e92bc538adaa4bf60e77bd73b"
S3 = {
    "client/economy/tax_dates.gd", "client/economy/tax_dates.gd.uid",
    "client/economy/tax_engine.gd", "client/economy/tax_engine.gd.uid",
    "client/economy/tax_rules.gd", "client/economy/tax_rules.gd.uid",
    "client/economy/tax_rules.json",
    "client/economy/text_format.gd", "client/economy/text_format.gd.uid",
    "client/tests/p3a_tax_fixture.gd", "client/tests/p3a_tax_fixture.gd.uid",
    "client/tests/test_p3a_tax_rules.gd", "client/tests/test_p3a_tax_rules.gd.uid",
    "client/tests/test_p3a_tax_gate.gd", "client/tests/test_p3a_tax_gate.gd.uid",
    "client/tests/test_p3a_tax_super.gd", "client/tests/test_p3a_tax_super.gd.uid",
    "client/tests/test_p3a_k3_start_date.gd", "client/tests/test_p3a_k3_start_date.gd.uid",
    "client/tests/test_p3a_tax_guards.gd", "client/tests/test_p3a_tax_guards.gd.uid",
    "tools/p3a_check.py",
    "tools/fixtures/p3a/planted_valid_int.gd",
}
WANT_CRITERIA = {"ac1", "ac1b", "ac2", "uid", "ac7", "ac8", "ac9", "k3", "k4t"}
S1_CODE = re.compile(r"economy_state|economy_store")


def git(*args, ok_codes=(0,)):
    p = subprocess.run([GIT, "-C", WT, *args], capture_output=True, text=True, encoding="utf-8")
    if p.returncode not in ok_codes:
        print("FAIL: git", " ".join(args), p.stderr.strip()[:200])
        sys.exit(1)
    return p


def criteria_of(text):
    block = text.split("CRITERIA = {", 1)[1].split("\n}\n", 1)[0]
    return set(re.findall(r'^    "(\w+)": \{', block, re.M))


def check_problems(text):
    out = []
    got = criteria_of(text)
    if got != WANT_CRITERIA:
        out.append(f"p3a_check.py criteria {sorted(got)}, want {sorted(WANT_CRITERIA)}")
    out += [f"p3a_check.py names S1 code: {m}" for m in sorted(set(S1_CODE.findall(text)))]
    return out


def source_problems(texts):
    return [f"{n} loads S1 code: {m}" for n, t in sorted(texts.items()) for m in sorted(set(S1_CODE.findall(t)))]


def changed(a, b):
    return {n for n in git("diff", "--name-only", a, b).stdout.splitlines() if n and not n.startswith(".claude/done/")}


def tree_problems(head, main_base, s2_files):
    """Allow-list over the whole range from main. Every product file that differs at `head` from merge-base(HEAD,
    origin/main) must be an S2 file or an S3 file; S2 files not on the S3 list (tools/p3a_check.py is on both) must be
    byte-identical to the S2 head; every S3 file must
    differ from the S2 head. A main file the merge edited or reverted (to any bytes, S2's included) differs from main
    and is on neither list, so it is flagged."""
    from_main = changed(main_base, head)
    from_s2 = changed(S2_HEAD, head)
    out = [f"differs from main but is not an S2 or S3 file: {n}" for n in sorted(from_main - S3 - s2_files)]
    out += [f"S2 file not on the S3 list changed after the S2 head: {n}" for n in sorted(from_s2 & (s2_files - S3))]
    out += [f"S3 file not changed from the S2 head: {n}" for n in sorted(S3 - from_s2)]
    out += [f"S3 file missing at head: {n}" for n in sorted(S3 - from_main)]
    return out, from_main


def planted_commit(path, blob):
    """A commit on top of HEAD with `path` set to `blob`, built in a temporary index: no ref, worktree or real index
    changes. The object stays dangling in the object store until git gc."""
    import os
    import tempfile
    mode = git("ls-tree", "HEAD", "--", path).stdout.split()[0]
    fd, idx = tempfile.mkstemp(prefix="scope-index-")
    os.close(fd)
    os.remove(idx)
    env = dict(os.environ, GIT_INDEX_FILE=idx)
    try:
        def g(*a):
            p = subprocess.run([GIT, "-C", WT, *a], capture_output=True, text=True, encoding="utf-8", env=env)
            if p.returncode != 0:
                print("FAIL: control git", " ".join(a), p.stderr.strip()[:200])
                sys.exit(1)
            return p.stdout.strip()
        g("read-tree", "HEAD")
        g("update-index", "--cacheinfo", f"{mode},{blob},{path}")
        tree = g("write-tree")
        return g("commit-tree", tree, "-p", "HEAD", "-m", "SCOPE planted control, never referenced")
    finally:
        if os.path.exists(idx):
            os.remove(idx)


def part1():
    ok = True
    main_base = git("merge-base", "HEAD", "origin/main").stdout.strip()
    s2_base = git("merge-base", S2_HEAD, main_base).stdout.strip()
    s2_files = changed(s2_base, S2_HEAD)
    print(f"main merge-base {main_base[:8]}; S2 files (from git, {s2_base[:8]}..{S2_HEAD[:8]}): {len(s2_files)}")
    p, from_main = tree_problems("HEAD", main_base, s2_files)
    print(f"files that differ from main at HEAD: {len(from_main)} ({len(from_main & S3)} S3, {len(from_main & s2_files)} S2), {len(p)} problem(s)")
    for line in p:
        print("  " + line)
    ok = ok and not p

    reverted = git("rev-parse", f"{S2_HEAD}:tools/check_l2_values.py").stdout.strip()
    at_main = git("rev-parse", f"{main_base}:tools/check_l2_values.py").stdout.strip()
    if reverted == at_main:
        print("control setup FAIL: tools/check_l2_values.py is the same at the S2 head and main, so the revert control plants nothing")
        return False
    c, _ = tree_problems(planted_commit("tools/check_l2_values.py", reverted), main_base, s2_files)
    print("control, a commit that puts main's tools/check_l2_values.py back to its S2 bytes:", "flagged" if c else "NOT FLAGGED")
    ok = ok and bool(c)

    s2_path = "client/economy/gear_resolver.gd"
    text = git("show", f"HEAD:{s2_path}").stdout + "\n# planted\n"
    p_obj = subprocess.run([GIT, "-C", WT, "hash-object", "-w", "--stdin"], input=text, capture_output=True, text=True, encoding="utf-8")
    c, _ = tree_problems(planted_commit(s2_path, p_obj.stdout.strip()), main_base, s2_files)
    print(f"control, a commit that edits the S2 file {s2_path}:", "flagged" if c else "NOT FLAGGED")
    ok = ok and bool(c)

    c = [n for n in ["client/economy/economy_state.gd"] if n not in S3 and n not in s2_files]
    print("control, an S1 file is on neither list:", "flagged" if c else "NOT FLAGGED")
    ok = ok and bool(c)
    return ok


def main():
    ok = part1()

    text = git("show", "HEAD:tools/p3a_check.py").stdout
    p = check_problems(text)
    print(f"p3a_check.py at HEAD: criteria {sorted(criteria_of(text))}, {len(p)} problem(s)")
    for line in p:
        print("  " + line)
    ok = ok and not p
    planted = text.replace('    "uid": {', '    "k1": {"suites": [], "min_tests": 0, "mutants": []},\n    "uid": {', 1)
    control = check_problems(planted) if planted != text else []
    print("control, an S1 criterion k1 added:", "flagged" if control else "NOT FLAGGED")
    ok = ok and bool(control)

    texts = {n: git("show", f"HEAD:{n}").stdout for n in sorted(S3) if n.endswith(".gd")}
    p = source_problems(texts)
    print(f"S3 .gd files at HEAD: {len(texts)}, {len(p)} load S1 code")
    for line in p:
        print("  " + line)
    ok = ok and not p
    control = source_problems({"planted.gd": 'const _S := preload("res://economy/economy_state.gd")'})
    print("control, a file that preloads economy_state.gd:", "flagged" if control else "NOT FLAGGED")
    ok = ok and bool(control)

    soak = git("cat-file", "-e", "HEAD:client/tests/test_p3a_tax_soak.gd", ok_codes=(0, 128)).returncode == 0
    print("soak suite in HEAD:", "PRESENT (must wait for S1)" if soak else "absent")
    ok = ok and not soak
    present = git("cat-file", "-e", "HEAD:client/tests/test_p3a_tax_gate.gd", ok_codes=(0, 128)).returncode == 0
    print("control, the same lookup finds a file that is there (test_p3a_tax_gate.gd):", "found" if present else "NOT FOUND")
    ok = ok and present

    print("SCOPE:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
