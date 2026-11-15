"""SCOPE recipe for UNI-3393 slice S2 (contract w_308743b952ab). Exit 0 only when:
1. the committed change from origin/main (merge-base) to HEAD touches exactly the S2 product files below, plus files under
   .claude/done/ (the contract itself);
2. tools/p3a_check.py offers exactly the S2 criteria ac1, ac1b, ac2 and uid, and names no economy save or tax file;
3. no S2 source or test file loads the economy save or tax code.
Each part has a planted control that must be flagged, so the check is shown able to fail."""
import os
import re
import subprocess
import sys

WT = r"D:\Restoration World\rw-p3a-s2"
GIT = "C:/Program Files/Git/cmd/git.exe"
S2 = {
    "client/economy/gear_resolver.gd", "client/economy/gear_resolver.gd.uid",
    "client/physics/rw_physics.gd", "client/physics/rw_physics.gd.uid",
    "client/tests/goldens/p3a/dry_step.json", "client/tests/goldens/p3a/heat_adjusted.json",
    "client/tests/test_p3a_dry_step_goldens.gd", "client/tests/test_p3a_dry_step_goldens.gd.uid",
    "client/tests/test_p3a_gear_effect.gd", "client/tests/test_p3a_gear_effect.gd.uid",
    "client/tests/test_p3a_gear_ranges.gd", "client/tests/test_p3a_gear_ranges.gd.uid",
    "client/tests/test_p3a_gear_sweep.gd", "client/tests/test_p3a_gear_sweep.gd.uid",
    "tools/p3a_check.py", "tools/p3a_gen_goldens.mjs",
}
WANT_CRITERIA = {"ac1", "ac1b", "ac2", "uid"}
OTHER_SLICE = re.compile(r"economy_state|economy_store|tax_engine|tax_rules|tax_dates|p3a_tax_fixture|planted_purchase|planted_assert")


def git(*args):
    p = subprocess.run([GIT, "-C", WT, *args], capture_output=True, text=True, encoding="utf-8")
    if p.returncode != 0:
        print("FAIL: git", " ".join(args), p.stderr.strip()[:200])
        sys.exit(1)
    return p.stdout


def file_problems(names):
    names = {n for n in names if n and not n.startswith(".claude/done/")}
    return [f"outside S2: {n}" for n in sorted(names - S2)] + [f"S2 file missing: {n}" for n in sorted(S2 - names)]


def criteria_of(text):
    block = text.split("CRITERIA = {", 1)[1].split("\n}\n", 1)[0]
    return set(re.findall(r'^    "(\w+)": \{', block, re.M))


def check_problems(text):
    out = []
    got = criteria_of(text)
    if got != WANT_CRITERIA:
        out.append(f"p3a_check.py criteria {sorted(got)}, want {sorted(WANT_CRITERIA)}")
    out += [f"p3a_check.py names another slice: {m}" for m in sorted(set(OTHER_SLICE.findall(text)))]
    return out


def source_problems(texts):
    return [f"{n} loads another slice: {m}" for n, t in sorted(texts.items()) for m in sorted(set(OTHER_SLICE.findall(t)))]


def main():
    ok = True
    base = git("merge-base", "origin/main", "HEAD").strip()
    names = git("diff", "--name-only", base, "HEAD").splitlines()
    p = file_problems(names)
    print(f"files changed from {base[:8]}: {len([n for n in names if not n.startswith('.claude/done/')])} product files, {len(p)} problem(s)")
    for line in p:
        print("  " + line)
    ok = ok and not p
    control = file_problems(names + ["client/economy/economy_state.gd"])
    print("control, an economy save file added to the list:", "flagged" if control else "NOT FLAGGED")
    ok = ok and bool(control)

    text = git("show", "HEAD:tools/p3a_check.py")
    p = check_problems(text)
    print(f"p3a_check.py at HEAD: criteria {sorted(criteria_of(text))}, {len(p)} problem(s)")
    for line in p:
        print("  " + line)
    ok = ok and not p
    planted = text.replace('    "uid": {', '    "k1": {"suites": [], "min_tests": 0, "mutants": []},\n    "uid": {', 1)
    control = check_problems(planted) if planted != text else []
    print("control, a k1 criterion added:", "flagged" if control else "NOT FLAGGED")
    ok = ok and bool(control)

    texts = {n: git("show", f"HEAD:{n}") for n in sorted(S2) if n.endswith((".gd", ".mjs"))}
    p = source_problems(texts)
    print(f"S2 sources at HEAD: {len(texts)} files, {len(p)} load another slice")
    for line in p:
        print("  " + line)
    ok = ok and not p
    control = source_problems({"planted.gd": 'const _S := preload("res://economy/economy_state.gd")'})
    print("control, a file that preloads economy_state.gd:", "flagged" if control else "NOT FLAGGED")
    ok = ok and bool(control)

    print("SCOPE:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
