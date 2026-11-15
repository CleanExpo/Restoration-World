"""SCOPE recipe for UNI-3393 slice S3 (contract w_a0201b30061c, revises w_f1a0cdbec8d8). S3 is stacked on S2 (43dfcce)
and has origin/main merged in. Exit 0 only when:
1. the S3 change touches exactly the S3 files below, plus files under .claude/done/. The S3 change is every file that
   differs at HEAD from BOTH the S2 head and merge-base(HEAD, origin/main). The base comes from git, not a pinned
   commit, so merging main does not count main's own files. A file that main brought in must be byte-identical to
   main at HEAD, or it shows up here as outside S3;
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


def file_problems(names):
    names = {n for n in names if n and not n.startswith(".claude/done/")}
    return [f"outside S3: {n}" for n in sorted(names - S3)] + [f"S3 file missing: {n}" for n in sorted(S3 - names)]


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


def main():
    ok = True
    main_base = git("merge-base", "HEAD", "origin/main").stdout.strip()
    from_s2 = set(git("diff", "--name-only", S2_HEAD, "HEAD").stdout.splitlines())
    from_main = set(git("diff", "--name-only", main_base, "HEAD").stdout.splitlines())
    names = sorted(from_s2 & from_main)
    main_only = sorted(n for n in from_s2 - from_main if not n.startswith(".claude/done/"))
    print(f"main merge-base {main_base[:8]}; files from main, identical to main at HEAD: {len(main_only)} {main_only[:5]}")
    p = file_problems(names)
    print(f"S3 change (differs from S2 head {S2_HEAD[:8]} and from main): {len([n for n in names if not n.startswith('.claude/done/')])} product files, {len(p)} problem(s)")
    for line in p:
        print("  " + line)
    ok = ok and not p
    control = file_problems(names + ["client/economy/economy_state.gd"])
    print("control, an S1 file added to the list:", "flagged" if control else "NOT FLAGGED")
    ok = ok and bool(control)
    control = file_problems(names + ["tools/check_l2_values.py"])
    print("control, a main file (tools/check_l2_values.py) changed by the merge:", "flagged" if control else "NOT FLAGGED")
    ok = ok and bool(control)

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
