"""Done-contract recipes for UNI-3392, version 3 (contract w_255936d5849d, after Codex review round 2 of 0dd1285;
committed beside it, so an edit shows in git). Each subcommand exits 0 only when its criterion holds. The real files
are never changed: every planted change is made in a copy of tools/ and the three compared JSON files, under the
system temp folder. Copies keep the files' bytes exactly; only the planted change differs."""
import json
import os
import shutil
import subprocess
import sys
import tempfile

WT = r"D:\Restoration World\rw-send-gate"
JSONS = ["l2_zone_values.json", "l2_decided_claim.json", "a1_library_job.json"]
OLD_TITLE = "Burst washing machine hose: laundry and lounge"
# The control lines --control must print on the real files, each ending ": caught" (": passes" for the first).
CONTROLS = ["unchanged copy", "one changed drying value", "decided claim with the old title",
            "A1 library job, one value changed", "A1 library job, two list members swapped",
            "A1 library job, one space added", "A1 library job, Windows line endings",
            "A1 library job, last newline removed", "A1 library job, one letter's case changed"]


def fail(msg):
    print("FAIL:", msg)
    sys.exit(1)


def checker(root, *args):
    p = subprocess.run([sys.executable, os.path.join(root, "tools", "check_l2_values.py"), *args], cwd=root,
                       capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=900)
    return p.returncode, p.stdout + p.stderr


def copy():
    root = tempfile.mkdtemp(prefix="uni3392-v3-")
    os.makedirs(os.path.join(root, "tools"))
    os.makedirs(os.path.join(root, "client", "harness"))
    for name in os.listdir(os.path.join(WT, "tools")):
        if name.endswith((".py", ".ts")):
            shutil.copyfile(os.path.join(WT, "tools", name), os.path.join(root, "tools", name))
    for name in JSONS:
        shutil.copyfile(os.path.join(WT, "client", "harness", name), os.path.join(root, "client", "harness", name))
    return root


def harness(root, name):
    return os.path.join(root, "client", "harness", name)


def read(path):
    with open(path, encoding="utf-8", newline="") as f:
        return f.read()


def write(path, text):
    with open(path, "w", encoding="utf-8", newline="") as f:
        f.write(text)


def writer(value):
    # Written here on its own, not imported from the checker: the text --write-decided writes.
    return json.dumps(value, indent=1, ensure_ascii=False) + "\n"


def last(out):
    lines = [l for l in out.splitlines() if l.strip()]
    return lines[-1] if lines else ""


def short(out):
    return "\n".join(l[:300] for l in out.splitlines())[-1500:]


# C1 -------------------------------------------------------------------------------------------------------------
def swap_first_list(node):
    """Swaps the first two different members of the first list that has them. True when it swapped."""
    if isinstance(node, list):
        for i in range(len(node) - 1):
            if json.dumps(node[i], sort_keys=True) != json.dumps(node[i + 1], sort_keys=True):
                node[i], node[i + 1] = node[i + 1], node[i]
                return True
    items = node.values() if isinstance(node, dict) else node if isinstance(node, list) else []
    return any(swap_first_list(v) for v in items)


def retype_first_bool(node):
    items = list(node.items()) if isinstance(node, dict) else list(enumerate(node)) if isinstance(node, list) else []
    for key, value in items:
        if isinstance(value, bool):
            node[key] = int(value)
            return True
        if retype_first_bool(value):
            return True
    return False


def normal():
    code, out = checker(WT)
    if code != 0 or last(out) != "L2 VALUES: PASS" or "control" in out or "DRIFT" in out:
        fail("the normal run on the real files: exit %d\n%s" % (code, short(out)))
    print("normal run on the real files: exit 0, L2 VALUES: PASS")

    def run(label, name, change, want_code, want_start):
        root = copy()
        try:
            path = harness(root, name)
            before = read(path)
            after = change(before)
            if want_code != 0 and after == before:
                fail("%s: the recipe's planted change changed nothing" % label)
            write(path, after)
            code, out = checker(root)
            lines = out.splitlines()
            if want_code == 0:
                if code != 0 or last(out) != "L2 VALUES: PASS" or "DRIFT" in out:
                    fail("%s: expected exit 0 and PASS; exit %d\n%s" % (label, code, short(out)))
                print("normal run, %s: exit 0, PASS" % label)
            else:
                if code != 1 or last(out) != "L2 VALUES: FAIL" or not any(l.startswith(want_start) for l in lines):
                    fail("%s: expected exit 1 and a line starting %r; exit %d\n%s" % (label, want_start, code, short(out)))
                print("normal run, %s: exit 1, %s" % (label, want_start))
        finally:
            shutil.rmtree(root, ignore_errors=True)

    def by_value(change):
        def plant(text):
            data = json.loads(text)
            change(data)
            return writer(data)
        return plant

    def label_changed(d):
        d["library"]["families"][0]["label"] += " (changed)"

    def swapped(d):
        if not swap_first_list(d):
            fail("no list with two different members in the A1 file")

    def retyped(d):
        if not retype_first_bool(d["onSite"]):
            fail("no true or false value in the 'onSite' job card")

    def nudge(d):
        d["after"]["replace-flooring"][2] += 1

    def old_title(d):
        d["title"] = OLD_TITLE

    run("a copy with no change", "a1_library_job.json", lambda t: t, 0, "")
    run("one changed A1 value", "a1_library_job.json", by_value(label_changed), 1, "DRIFT A1 library job:")
    run("two A1 list members swapped (Codex round 2, P1)", "a1_library_job.json", by_value(swapped), 1,
        "DRIFT A1 library job:")
    run("a true or false in the A1 file written as 1 or 0", "a1_library_job.json", by_value(retyped), 1,
        "DRIFT A1 library job:")
    run("the A1 file with Windows line endings", "a1_library_job.json", lambda t: t.replace("\n", "\r\n"), 1,
        "DRIFT A1 library job:")
    run("the decided claim with the old title", "l2_decided_claim.json", by_value(old_title), 1, "DRIFT decided claim:")
    run("one changed drying value", "l2_zone_values.json", by_value(nudge), 1, "DRIFT after:")
    print("C1 PASS")


# C2 -------------------------------------------------------------------------------------------------------------
def control():
    code, out = checker(WT, "--control")
    lines = out.splitlines()
    if code != 0 or last(out) != "L2 VALUES: PASS" or "NOT CAUGHT" in out or "DOES NOT PASS" in out:
        fail("--control on the real files: exit %d\n%s" % (code, short(out)))
    wanted = ["control %s: %s" % (name, "passes" if i == 0 else "caught") for i, name in enumerate(CONTROLS)]
    for want in wanted:
        if lines.count(want) != 1:
            fail("--control did not print %r exactly once\n%s" % (want, short(out)))
    if len([l for l in lines if l.startswith("control ")]) != len(CONTROLS):
        fail("--control printed a control line not in the contract\n%s" % short(out))
    print("--control on the real files: exit 0;\n  " + "\n  ".join(wanted))
    print("C2 PASS")


# C3 -------------------------------------------------------------------------------------------------------------
COMPARE = "    if have == want:"
PLANT = "f.write(plant(text))"
DRIFT_SUM = "    drift = value_drift(load(values), want) + "
# (what is planted, the text replaced, its replacement, the controls that must then not hold)
MUTANTS = [
    ("the text comparison ignores line order (the kind of Codex round 2, P1)",
     COMPARE, "    if sorted(have.splitlines()) == sorted(want.splitlines()):", ["A1 library job, two list members swapped"]),
    ("the text comparison ignores spacing and line endings",
     COMPARE, "    if have.split() == want.split():",
     ["A1 library job, one space added", "A1 library job, Windows line endings", "A1 library job, last newline removed"]),
    ("the text comparison ignores letter case",
     COMPARE, "    if have.lower() == want.lower():", ["A1 library job, one letter's case changed"]),
    ("the A1 file is never compared",
     COMPARE, '    if have == want or name == "A1 library job":', [c for c in CONTROLS if c.startswith("A1 ")]),
    ("the decided claim is never compared",
     COMPARE, '    if have == want or name == "decided claim":', ["decided claim with the old title"]),
    ("the zone values comparison removed",
     DRIFT_SUM, "    drift = [] + ", ["one changed drying value"]),
    ("the planted copies plant nothing",
     PLANT, "f.write(text)", CONTROLS[1:]),
    ("the copy step changes every copy (so any plant would look caught)",
     PLANT, 'f.write(plant(text).replace("\\n", "\\r\\n"))', ["unchanged copy"]),
]


def control_holds(out, name):
    ok = "control %s: %s" % (name, "passes" if name == "unchanged copy" else "caught")
    return out.splitlines().count(ok) == 1


def mutants():
    root = copy()
    try:
        target = os.path.join(root, "tools", "check_l2_values.py")
        clean = read(target)
        code, out = checker(root, "--control")
        if code != 0 or last(out) != "L2 VALUES: PASS" or not all(control_holds(out, c) for c in CONTROLS):
            fail("the unchanged copy does not pass --control: exit %d\n%s" % (code, short(out)))
        print("unchanged copy: --control exit 0, every control holds")
        for label, old, new, must_fail in MUTANTS:
            if clean.count(old) != 1:
                fail("mutant %r: its text is in the checker %d times, not once" % (label, clean.count(old)))
            write(target, clean.replace(old, new))
            code, out = checker(root)
            if code != 0 or last(out) != "L2 VALUES: PASS":
                fail("mutant %r: the normal run should still pass (so only the control can catch it); exit %d\n%s"
                     % (label, code, short(out)))
            code, out = checker(root, "--control")
            if code != 1 or last(out) != "L2 VALUES: FAIL":
                fail("mutant %r was not caught by --control: exit %d\n%s" % (label, code, short(out)))
            held = [c for c in must_fail if control_holds(out, c)]
            if held:
                fail("mutant %r: these controls still hold: %s\n%s" % (label, "; ".join(held), short(out)))
            print("mutant caught: %s -> normal run exit 0, --control exit 1, failed: %s" % (label, "; ".join(must_fail)))
        write(target, clean)
    finally:
        shutil.rmtree(root, ignore_errors=True)
    print("C3 PASS (%d of %d mutants caught)" % (len(MUTANTS), len(MUTANTS)))


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    sys.stderr.reconfigure(encoding="utf-8", errors="replace")
    {"normal": normal, "control": control, "mutants": mutants}[sys.argv[1]]()
