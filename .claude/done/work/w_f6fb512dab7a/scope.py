"""SCOPE recipe for UNI-3393 slice S3 (contract w_f6fb512dab7a, revision 4). S3 is stacked on S2 (43dfcce) and has
origin/main merged in. The recipe checks this file's sha256 before running it; the locked contract holds that hash.
Exit 0 only when:
1. bytes match: every S2 and S3 product file has the git blob id in PINNED (the bytes Codex reviewed at b5b3f54), and
   every product file that differs from merge-base(HEAD, origin/main) is an S2 or S3 file. Three controls are real
   commits built in a temporary index: main's tools/check_l2_values.py put back to its S2 bytes (Codex round 1), an S2
   file edited, and tools/p3a_check.py made to exit 0 before any check (Codex round 2). All three must be flagged.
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
PINNED = {
    "client/economy/gear_resolver.gd": "ab3256f47a11f5359f43468dc90999053f460b5d",
    "client/economy/gear_resolver.gd.uid": "1bdc86e8bdb73591a52f74be4b722aa203ca8316",
    "client/economy/tax_dates.gd": "dc4a3675e96dca588385d3fe461a311118ac00a3",
    "client/economy/tax_dates.gd.uid": "d0e1ad14d8cef46cad9f19d10478462b1d15e2f4",
    "client/economy/tax_engine.gd": "c0e44f8bffa30700c42281568f7e571acc83349b",
    "client/economy/tax_engine.gd.uid": "32dbb547fa042f231c28f9c65b8f9497214eb098",
    "client/economy/tax_rules.gd": "26449b0030a922f844be27d403219e719ccceaa4",
    "client/economy/tax_rules.gd.uid": "2fd72daabd803be92f8b2050b16ca11e2026f5f3",
    "client/economy/tax_rules.json": "9d267ebb71fb868a12e1420f2a5ef8cf9e7e1c9a",
    "client/economy/text_format.gd": "692e910410e0c8a2f2d33e5b3c75a6114dbf9681",
    "client/economy/text_format.gd.uid": "47e17830a344780d91361f5fe4f30de785fd7e80",
    "client/physics/rw_physics.gd": "6ff588072a73c88e1deef0d7347b41250e347299",
    "client/physics/rw_physics.gd.uid": "0d53b218b820e8cddf018f4e260bf5e3835399a3",
    "client/tests/goldens/p3a/dry_step.json": "1f7521a974b3a3329fb56e131c4188195cbe3a7a",
    "client/tests/goldens/p3a/heat_adjusted.json": "d3ec10afd0c16cc27f121cc7ac61167afcb0fb97",
    "client/tests/p3a_tax_fixture.gd": "c362540cb17159717a9295d8c7739e4951767e5d",
    "client/tests/p3a_tax_fixture.gd.uid": "ee4f78d07683842457c649250299e7ffd4544f69",
    "client/tests/test_p3a_dry_step_goldens.gd": "c314fbc2a86268e5c81f04f291c1cc03f2ff63dd",
    "client/tests/test_p3a_dry_step_goldens.gd.uid": "853df34f2017ef8e09e3c150393b52d9c00c92e7",
    "client/tests/test_p3a_gear_effect.gd": "6729eddadd778bbdafc7e3a14bf84c1013b07d54",
    "client/tests/test_p3a_gear_effect.gd.uid": "cf22f29bd8894e1ad56504529d8d4428b7a8d456",
    "client/tests/test_p3a_gear_ranges.gd": "ed7422c374e5994bc5a0efa0f60ea7e113e18c18",
    "client/tests/test_p3a_gear_ranges.gd.uid": "64fa6f29637d15a24c766d81a230deb4c1ece691",
    "client/tests/test_p3a_gear_sweep.gd": "3686b5ef8655d087d4e897d8e1081937c646e180",
    "client/tests/test_p3a_gear_sweep.gd.uid": "0c98118c7161dbe84786a43e1a10817aadb0485e",
    "client/tests/test_p3a_k3_start_date.gd": "cfa68af02b09e0f5fa72b64ffe88a4d1c5f6d5de",
    "client/tests/test_p3a_k3_start_date.gd.uid": "1f42b55952d86b2dffcf7ce4d78f9fc0b0781528",
    "client/tests/test_p3a_tax_gate.gd": "d8e8073f78c1352dab5225616bdc6f37cdde8a7a",
    "client/tests/test_p3a_tax_gate.gd.uid": "3a9c4dc8305f41dff2333060f9321c1140528ccc",
    "client/tests/test_p3a_tax_guards.gd": "33eb50e71f107cdc4848542a97f2dc4154b1e66a",
    "client/tests/test_p3a_tax_guards.gd.uid": "9bd9adb7991637e6ce5fd1ea0387aff930bb2914",
    "client/tests/test_p3a_tax_rules.gd": "55e82b29077c23aa5d11f925b78fd338e9223ec1",
    "client/tests/test_p3a_tax_rules.gd.uid": "94b0d65e5d3b07c1f7c07ec6880aac26df4bf0db",
    "client/tests/test_p3a_tax_super.gd": "cde9e982b90f2e9617ad599207c75469ffb3d9cb",
    "client/tests/test_p3a_tax_super.gd.uid": "08224b0dc8651af00f2fed45ecb6bf22bcad9791",
    "tools/fixtures/p3a/planted_valid_int.gd": "a720ebb7854127f9bcff873c1771a4e059f325d4",
    "tools/p3a_check.py": "cb26ede1adce3b20162f6fa4be3bdf252d071c06",
    "tools/p3a_gen_goldens.mjs": "f4b848f1bfae7a4e955a4a5c73839c334a638633",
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
    """Two byte-level rules, no inference. (1) Allow-list: every product file that differs at `head` from
    merge-base(HEAD, origin/main) is an S2 file or an S3 file, so a main file the merge edited or reverted is flagged.
    (2) Pin: every S2 and S3 file has exactly the git blob id Codex reviewed (b5b3f54, unchanged since), so any later
    edit to the checker, a suite, a fixture or product code fails until a new contract revision pins new bytes."""
    from_main = changed(main_base, head)
    out = [f"differs from main but is not an S2 or S3 file: {n}" for n in sorted(from_main - S3 - s2_files)]
    if set(PINNED) != (S3 | s2_files):
        out.append(f"pin list differs from the S2 + S3 files: missing {sorted((S3 | s2_files) - set(PINNED))}, extra {sorted(set(PINNED) - (S3 | s2_files))}")
    for path, blob in sorted(PINNED.items()):
        p = subprocess.run([GIT, "-C", WT, "rev-parse", f"{head}:{path}"], capture_output=True, text=True, encoding="utf-8")
        got = p.stdout.strip() if p.returncode == 0 else "(absent)"
        if got != blob:
            out.append(f"bytes differ from the reviewed pin: {path} {got[:12]} != {blob[:12]}")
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

    chk = "tools/p3a_check.py"
    text = "import sys\nsys.exit(0)  # planted: pass without running any suite or mutant\n" + git("show", f"HEAD:{chk}").stdout
    p_obj = subprocess.run([GIT, "-C", WT, "hash-object", "-w", "--stdin"], input=text, capture_output=True, text=True, encoding="utf-8")
    c, _ = tree_problems(planted_commit(chk, p_obj.stdout.strip()), main_base, s2_files)
    print("control, a commit that makes tools/p3a_check.py exit 0 before any check (Codex round 2):", "flagged" if c else "NOT FLAGGED")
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
