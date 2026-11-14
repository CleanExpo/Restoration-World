"""Done-contract recipes for UNI-3392, version 2 (contract w_a5fa41e48ee5, after Codex review round 1 of 8663495;
committed beside it, so an edit shows in git). Each subcommand exits 0 only when its criterion holds. The real files
are never changed: every planted fault is made in a copy of tools/ and the three compared JSON files, under this
session's scratch folder."""
import json
import os
import shutil
import subprocess
import sys
import tempfile

WT = r"D:\Restoration World\rw-send-gate"
HERE = r"C:\Users\DISAST~1\AppData\Local\Temp\claude\d58f264d0ba49bc9\11a0a13f-77e2-440e-81ec-2339339ca7b5\scratchpad"
JSONS = ["l2_zone_values.json", "l2_decided_claim.json", "a1_library_job.json"]
VALUE_LINE = "control one changed drying value:"
TITLE_LINE = "control decided claim with the old title:"
COPIES_LINE = "control A1 library job, %d changed copies of the file, each run as the normal check:"
SINGLE_LINE = "control A1 library job, %d single changes planted one at a time:"


def fail(msg):
    print("FAIL:", msg)
    sys.exit(1)


def checker(root, *args):
    p = subprocess.run([sys.executable, os.path.join(root, "tools", "check_l2_values.py"), *args], cwd=root,
                       capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=900)
    return p.returncode, p.stdout + p.stderr


def copy():
    root = tempfile.mkdtemp(prefix="uni3392-", dir=HERE)
    os.makedirs(os.path.join(root, "tools"))
    os.makedirs(os.path.join(root, "client", "harness"))
    for name in os.listdir(os.path.join(WT, "tools")):
        if name.endswith((".py", ".ts")):
            shutil.copyfile(os.path.join(WT, "tools", name), os.path.join(root, "tools", name))
    for name in JSONS:
        shutil.copyfile(os.path.join(WT, "client", "harness", name), os.path.join(root, "client", "harness", name))
    return root


def a1_path(root):
    return os.path.join(root, "client", "harness", "a1_library_job.json")


def last(out):
    lines = [l for l in out.splitlines() if l.strip()]
    return lines[-1] if lines else ""


def short(out):
    return "\n".join(l[:300] for l in out.splitlines())[-1500:]


# C1 -------------------------------------------------------------------------------------------------------------
def normal():
    code, out = checker(WT)
    if code != 0 or last(out) != "L2 VALUES: PASS" or "control" in out:
        fail("the normal run on the real files: exit %d\n%s" % (code, short(out)))
    print("normal run on the real files: exit 0, L2 VALUES: PASS")

    def edited(label, change, want_start):
        root = copy()
        try:
            with open(a1_path(root), encoding="utf-8") as f:
                data = json.load(f)
            change(data)
            with open(a1_path(root), "w", encoding="utf-8", newline="\n") as f:
                f.write(json.dumps(data, indent=1, ensure_ascii=False) + "\n")
            code, out = checker(root)
            if code != 1 or last(out) != "L2 VALUES: FAIL" or not any(l.startswith(want_start) for l in out.splitlines()):
                fail("%s: expected exit 1 and a line starting %r; exit %d\n%s" % (label, want_start, code, short(out)))
            print("normal run, %s: exit 1, %s" % (label, want_start))
        finally:
            shutil.rmtree(root, ignore_errors=True)

    def label_changed(d):
        d["library"]["families"][0]["label"] += " (changed)"

    def null_added(d):
        d["extra"] = None

    def retyped(d):
        # The first true or false in the 'onSite' job card becomes the number 1 or 0: equal in Python, not in JSON.
        def walk(node):
            items = node.items() if isinstance(node, dict) else enumerate(node) if isinstance(node, list) else []
            for key, value in list(items):
                if isinstance(value, bool):
                    node[key] = int(value)
                    return True
                if walk(value):
                    return True
            return False
        if not walk(d["onSite"]):
            fail("no true or false value in the 'onSite' job card to retype")

    edited("one changed A1 value in the file", label_changed, "DRIFT A1 library job library:")
    edited("a null member added to the A1 file", null_added, "DRIFT A1 library job extra:")
    edited("a true or false in the A1 file written as 1 or 0", retyped, "DRIFT A1 library job onSite:")
    print("C1 PASS")


# C2 -------------------------------------------------------------------------------------------------------------
def expected_plants(node):
    """Counted here on its own, not taken from the checker: every single change to the A1 file."""
    if isinstance(node, dict):
        return 1 + sum(1 + expected_plants(v) for v in node.values())
    if isinstance(node, list):
        return 1 + sum(1 + expected_plants(v) for v in node)
    if isinstance(node, bool):
        return 2
    if isinstance(node, int):
        return 3 if node in (0, 1) else 2
    return 1


def control():
    code, out = checker(WT, "--control")
    lines = out.splitlines()
    if code != 0 or last(out) != "L2 VALUES: PASS" or "NOT CAUGHT" in out:
        fail("--control on the real files: exit %d\n%s" % (code, short(out)))
    with open(a1_path(WT), encoding="utf-8") as f:
        a1 = json.load(f)
    count = expected_plants(a1)
    wanted = [VALUE_LINE + " caught", TITLE_LINE + " caught", (COPIES_LINE % (len(a1) + 1)) + " all caught",
              (SINGLE_LINE % count) + " all caught"]
    for want in wanted:
        if want not in lines:
            fail("--control did not print %r\n%s" % (want, short(out)))
    if count < 9000 or len(a1) < 6:
        fail("only %d single changes and %d top-level keys in the A1 file; expected about 9,127 and 6" % (count, len(a1)))
    print("--control on the real files: exit 0;\n  " + "\n  ".join(wanted))
    print("C2 PASS")


# C3 -------------------------------------------------------------------------------------------------------------
CALL = "        lines = problems(have, want)"
UNEQUAL = "            if file_text != service_text:"
PARTS = 'PARTS = [("values", ""), ("decided", "decided claim "), ("a1", "A1 library job ")]'
# (what is planted, the text replaced, its replacement, the control lines that must then say NOT CAUGHT)
MUTANTS = [
    ("the comparison call compares the A1 file with itself (Codex round 1, P1)",
     CALL, '        lines = problems(have, {**want, "a1": have["a1"]})', ["copies", "single"]),
    ("the comparison call is right for planted changes and compares the A1 file with itself for the files as they are",
     CALL, '        lines = problems(have, want if found is not None else {**want, "a1": have["a1"]})', ["copies"]),
    ("the A1 comparison is made only under --control",
     UNEQUAL, '            if file_text != service_text and (part != "a1" or "--control" in sys.argv):', ["copies"]),
    ("the A1 comparison removed",
     PARTS, 'PARTS = [("values", ""), ("decided", "decided claim ")]', ["copies", "single"]),
    ("the A1 file never read (the service's answer compared with itself)",
     '"a1": load(A1)}', '"a1": want["a1"]}', ["copies", "single"]),
    ("the A1 comparison checks only which keys exist",
     UNEQUAL, '            if file_text != service_text and (part != "a1" or "no such key" in (file_text, service_text)):',
     ["copies", "single"]),
    ("the A1 comparison checks only the 'library' key",
     UNEQUAL, '            if file_text != service_text and (part != "a1" or key == "library"):', ["copies", "single"]),
    ("a key only one side has passes when its value is null (the rule before UNI-3392)",
     "exact(have[part].get(key, ABSENT)), exact(want[part].get(key, ABSENT))",
     "exact(have[part].get(key)), exact(want[part].get(key))", ["copies", "single"]),
    ("Python equality instead of exact JSON text (the rule before UNI-3392: true equals 1)",
     UNEQUAL, "            if have[part].get(key, ABSENT) != want[part].get(key, ABSENT):", ["copies", "single"]),
    ("the single-change A1 control plants nothing",
     'single_changes(have["a1"]) if control else ())', "())", ["single"]),
    ("the copied-file A1 control plants nothing",
     'copies = a1_file_plants(have["a1"])', "copies = []", ["copies"]),
    ("the zone values comparison removed",
     PARTS, 'PARTS = [("decided", "decided claim "), ("a1", "A1 library job ")]', ["value"]),
    ("the decided claim comparison removed",
     PARTS, 'PARTS = [("values", ""), ("a1", "A1 library job ")]', ["title"]),
]
STARTS = {"value": VALUE_LINE, "title": TITLE_LINE, "copies": COPIES_LINE.split("%d")[0], "single": SINGLE_LINE.split("%d")[0]}
ENDS = {"value": "", "title": "", "copies": COPIES_LINE.split("%d")[1], "single": SINGLE_LINE.split("%d")[1]}


def control_line(out, which):
    found = [l for l in out.splitlines() if l.startswith(STARTS[which]) and ENDS[which] in l]
    return found[0] if len(found) == 1 else ""


def mutants():
    root = copy()
    try:
        target = os.path.join(root, "tools", "check_l2_values.py")
        with open(target, encoding="utf-8") as f:
            clean = f.read()
        code, out = checker(root, "--control")
        if code != 0 or last(out) != "L2 VALUES: PASS":
            fail("the unchanged copy does not pass --control: exit %d\n%s" % (code, short(out)))
        print("unchanged copy: --control exit 0")
        for label, old, new, must_miss in MUTANTS:
            if clean.count(old) != 1:
                fail("mutant %r: its text is in the checker %d times, not once" % (label, clean.count(old)))
            with open(target, "w", encoding="utf-8", newline="\n") as f:
                f.write(clean.replace(old, new))
            code, out = checker(root)
            if code != 0 or last(out) != "L2 VALUES: PASS":
                fail("mutant %r: the normal run should still pass (so only the control can catch it); exit %d\n%s"
                     % (label, code, short(out)))
            code, out = checker(root, "--control")
            if code != 1 or last(out) != "L2 VALUES: FAIL":
                fail("mutant %r was not caught by --control: exit %d\n%s" % (label, code, short(out)))
            for which in must_miss:
                if "NOT CAUGHT" not in control_line(out, which):
                    fail("mutant %r: the %s control line does not say NOT CAUGHT\n%s" % (label, which, short(out)))
            print("mutant caught: %s -> normal run exit 0, --control exit 1, NOT CAUGHT on: %s" % (label, ", ".join(must_miss)))
        with open(target, "w", encoding="utf-8", newline="\n") as f:
            f.write(clean)
    finally:
        shutil.rmtree(root, ignore_errors=True)
    print("C3 PASS (%d of %d mutants caught)" % (len(MUTANTS), len(MUTANTS)))


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    sys.stderr.reconfigure(encoding="utf-8", errors="replace")
    {"normal": normal, "control": control, "mutants": mutants}[sys.argv[1]]()
