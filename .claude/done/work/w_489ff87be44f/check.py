"""Done-contract recipes for UNI-3390 (contract w_489ff87be44f; committed beside it, so an edit shows in git). Each
subcommand exits 0 only when its criterion holds. The real files are never changed: the run without the change and
every planted fault are made in a copy of client/ in a temp folder.
An optional second argument names another checkout to check in place of this worktree (used once, before the lock,
to try the recipes on a scratch copy)."""
import os
import re
import shutil
import subprocess
import sys
import tempfile

WT = r"D:\Restoration World\rw-one-gate"
BASE = "4a8cbce902a6f5475a90392f909eff4598455e0a"
GODOT = os.path.join(os.environ.get("USERPROFILE", ""), "AppData", "Local", "Microsoft", "WinGet", "Links", "godot_console.exe")
GIT = "C:/Program Files/Git/cmd/git.exe"
SUITE = "res://tests/test_send_gate.gd"
# The files the change touches outside tests and the audit: the run "without the change" puts these back as at BASE.
CHANGED = ["client/core/rw_send_gate.gd", "client/ui/play_controls.gd", "client/ui/job_board.gd", "client/ui/claim_panel.gd",
           "client/levels/world/world.gd", "client/levels/l2_claim_site/claim_site.gd"]
NEW_TESTS = ["test_the_gate_owns_what_became_of_the_last_command", "test_two_widgets_at_one_revision_send_one_command",
             "test_the_world_gives_every_widget_its_one_gate_and_sends_one_command"]
NEW_CONTROLS = ["play message kept across a new revision", "play bar on its own send gate", "job board on its own send gate",
                "a button that sends past the gate"]


def fail(msg):
    print("FAIL:", msg)
    sys.exit(1)


def env():
    e = dict(os.environ)
    home = e.get("USERPROFILE", "")
    if home:
        e.setdefault("APPDATA", os.path.join(home, "AppData", "Roaming"))
        e.setdefault("LOCALAPPDATA", os.path.join(home, "AppData", "Local"))
    return e


def godot(client, *args, timeout=600):
    """A run that does not finish (a script error stops in the engine's debugger, which waits for a key) is a failure."""
    try:
        p = subprocess.run([GODOT, "--headless", "--path", client, *args], stdin=subprocess.DEVNULL, capture_output=True,
                           text=True, encoding="utf-8", errors="replace", timeout=timeout, env=env())
    except subprocess.TimeoutExpired:
        fail("godot did not finish in %d s: %s" % (timeout, " ".join(args)))
    return p.returncode, re.sub(r"\x1b\[[0-9;]*m", "", (p.stdout or "") + (p.stderr or ""))


def gdunit(client, what, every_test=False, debugger=True):
    """As CI runs it (-s -d). The runner stops a suite at its first failing test; every_test adds -c so each test is
    reported. debugger=False leaves out -d: with -d a file that does not compile stops in the engine's debugger, which
    waits for a key and never exits; without it the runner prints the parse errors and exits non-zero."""
    flags = ["-s", "-d"] if debugger else ["-s"]
    more = ["-c"] if every_test else []
    return godot(client, *flags, "res://addons/gdUnit4/bin/GdUnitCmdTool.gd", "--ignoreHeadlessMode", "-a", what, *more)


def audit(client, *args):
    return godot(client, "--script", "res://harness/ui_audit.gd", *args)


def short(out):
    keep = [l[:260] for l in out.splitlines() if re.search(r"FAIL|ERROR|Statistics|Overall|UI AUDIT|not caught", l)]
    return "\n".join(keep[-25:])


def result(out, test):
    """PASSED or FAILED for one test of the suite, or '' when the output names neither."""
    found = [l for l in out.splitlines() if ("> " + test + " ") in l and (" PASSED" in l or " FAILED" in l)]
    return ("PASSED" if " PASSED" in found[-1] else "FAILED") if found else ""


def copy_client(root):
    tmp = tempfile.mkdtemp(prefix="uni3390-")
    shutil.copytree(os.path.join(root, "client"), os.path.join(tmp, "client"))
    return tmp


# C1 -------------------------------------------------------------------------------------------------------------
def tests(root):
    code, out = gdunit(os.path.join(root, "client"), "res://tests")
    summary = [l for l in out.splitlines() if "Overall Summary" in l]
    if code != 0 or not summary or "| 0 errors | 0 failures |" not in summary[-1]:
        fail("the client tests: exit %d\n%s" % (code, short(out)))
    for name in NEW_TESTS:
        if result(out, name) != "PASSED":
            fail("the new test %s did not run and pass\n%s" % (name, short(out)))
    print("client tests: exit 0;", summary[-1].strip())
    print("new tests passed:", ", ".join(NEW_TESTS))
    print("C1 PASS")


# C2 -------------------------------------------------------------------------------------------------------------
def audit_controls(root):
    code, out = audit(os.path.join(root, "client"), "--", "--control")
    lines = out.splitlines()
    if code != 0 or "UI AUDIT: PASS" not in lines or any("control not caught" in l for l in lines):
        fail("the UI audit with its controls: exit %d\n%s" % (code, short(out)))
    caught = [l for l in lines if l.startswith("control ") and l.endswith(": caught")]
    for name in NEW_CONTROLS:
        if "control %s: caught" % name not in lines:
            fail("the UI audit did not print 'control %s: caught'\n%s" % (name, short(out)))
    if len(caught) < 27 or "control aftermath after all controls: clean" not in lines:
        fail("%d controls caught (27 expected) or the aftermath run is not clean\n%s" % (len(caught), short(out)))
    print("UI audit --control: exit 0, UI AUDIT: PASS, %d planted defects caught, aftermath clean" % len(caught))
    print("new planted defects caught:", "; ".join(NEW_CONTROLS))
    print("C2 PASS")


# C3 -------------------------------------------------------------------------------------------------------------
def without(root):
    tmp = copy_client(root)
    try:
        for path in CHANGED:
            p = subprocess.run([GIT, "-C", root, "show", "%s:%s" % (BASE, path)], capture_output=True, timeout=60)
            if p.returncode != 0:
                fail("git show %s:%s exited %d" % (BASE, path, p.returncode))
            with open(os.path.join(tmp, *path.split("/")), "wb") as f:
                f.write(p.stdout)
        # The new tests name what the old code does not have (RWSendGate.SCREEN, use_gate), so the file does not compile
        # there. Run without -d so that this ends as a failed run and not as a debugger waiting for a key.
        code, out = gdunit(os.path.join(tmp, "client"), SUITE, debugger=False)
        if code == 0:
            fail("the send gate tests pass on the code as it was before the change\n%s" % short(out))
        if result(out, NEW_TESTS[1]) == "PASSED":
            fail("the two-widgets test passed on the code as it was before the change")
        errors = [l.strip()[:200] for l in out.splitlines() if "Parse Error" in l]
        print("with the six changed files as at %s and the new tests: gdUnit exit %d; %s: %s" % (
            BASE[:7], code, NEW_TESTS[1], result(out, NEW_TESTS[1]) or "did not run"))
        if errors:
            print("the test file does not compile on that code: %d parse errors, the first: %s" % (len(errors), errors[0]))
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    print("C3 PASS")


# C4 -------------------------------------------------------------------------------------------------------------
USE = "\t_gate = gate\n"
OWN = "\t_gate = RWSendGate.new()\n"
NOT_SENT = "\tif token == 0:\n\t\treturn RWSendGate.NOT_SENT\n"
TWO = NEW_TESTS[1]
WORLD = NEW_TESTS[2]
GATE = NEW_TESTS[0]
# (what is planted, file, the text replaced, its replacement, how many times it is in the file, tests that must fail,
#  whether the plain UI audit must fail too)
MUTANTS = [
    ("the play bar keeps a send gate of its own", "client/ui/play_controls.gd", USE, OWN, 1, [TWO, WORLD], True),
    ("the job board keeps a send gate of its own", "client/ui/job_board.gd", USE, OWN, 1, [TWO, WORLD], True),
    ("the claim card keeps a send gate of its own", "client/ui/claim_panel.gd", USE, OWN, 1, [TWO, WORLD], False),
    ("the world does not give the play bar its gate", "client/levels/world/world.gd", "\t_play.use_gate(_gate)\n", "", 1,
     [WORLD], True),
    ("the world does not give the job board its gate", "client/levels/world/world.gd", "\t_board.use_gate(_gate)\n", "", 1,
     [WORLD], True),
    ("the world does not give the claim site its gate", "client/levels/world/world.gd", "\t_site.use_gate(_gate)\n", "", 1,
     [WORLD], False),
    ("the world's sender sends while a command is out", "client/levels/world/world.gd", NOT_SENT, "", 1, [WORLD], False),
    ("the claim site's senders send while a command is out", "client/levels/l2_claim_site/claim_site.gd", NOT_SENT, "", 2,
     [WORLD], False),
    ("the gate lets one request be sent twice", "client/core/rw_send_gate.gd", "\telif _taken:\n\t\treturn 0\n", "", 1,
     [GATE, WORLD], False),
    ("an answer to an older request ends the newer one", "client/core/rw_send_gate.gd",
     "\tif not is_current(token):\n\t\treturn\n", "\tif token == 0:\n\t\treturn\n", 1,
     ["test_an_older_failed_reply_does_not_unlock_a_newer_board_request", GATE], False),
    ("a repeat of the same revision ends the request", "client/core/rw_send_gate.gd",
     "\tif revision == _revision:\n\t\treturn\n", "", 1, [GATE, TWO], False),
    ("the play bar's buttons stay available while a command is out", "client/ui/play_controls.gd",
     "\t\tb.disabled = _gate.is_out()\n", "\t\tb.disabled = false\n", 1, [TWO], True),
    ("a play bar press goes out while a command is out", "client/ui/play_controls.gd",
     "\tif _gate.is_out():\n\t\treturn false\n", "", 1, [TWO], False),
    ("the play message is not read from the gate", "client/ui/play_controls.gd",
     "\tvar said := _gate.outcome(RWSendGate.SCREEN)\n", "\tvar said := {}\n", 1, [TWO, WORLD], True),
    ("the claim card's notice is not read from the gate", "client/ui/claim_panel.gd",
     "\tvar said := _gate.outcome(RWSendGate.CARD)\n", "\tvar said := {}\n", 1,
     [TWO, "test_a_refusal_notice_does_not_survive_a_newer_claim_state"], False),
]


def mutants(root):
    tmp = copy_client(root)
    client = os.path.join(tmp, "client")
    try:
        code, out = gdunit(client, SUITE)
        if code != 0:
            fail("the unchanged copy does not pass the send gate tests: exit %d\n%s" % (code, short(out)))
        code, out = audit(client)
        if code != 0 or "UI AUDIT: PASS" not in out.splitlines():
            fail("the unchanged copy does not pass the plain UI audit: exit %d\n%s" % (code, short(out)))
        print("unchanged copy: send gate tests exit 0, plain UI audit exit 0")
        for label, path, old, new, times, must_fail, audit_too in MUTANTS:
            target = os.path.join(tmp, *path.split("/"))
            with open(target, encoding="utf-8", newline="") as f:
                clean = f.read()
            if clean.count(old) != times:
                fail("mutant %r: its text is in %s %d times, not %d" % (label, path, clean.count(old), times))
            try:
                with open(target, "w", encoding="utf-8", newline="") as f:
                    f.write(clean.replace(old, new))
                code, out = gdunit(client, SUITE, every_test=True)
                if code == 0:
                    fail("mutant %r: the send gate tests still pass\n%s" % (label, short(out)))
                for name in must_fail:
                    if result(out, name) != "FAILED":
                        fail("mutant %r: %s is %s, expected FAILED\n%s" % (label, name, result(out, name) or "not reported", short(out)))
                said = "tests exit %d, FAILED: %s" % (code, ", ".join(must_fail))
                if audit_too:
                    code, out = audit(client)
                    if code != 1 or "UI AUDIT: PASS" in out.splitlines():
                        fail("mutant %r: the plain UI audit exits %d, expected 1\n%s" % (label, code, short(out)))
                    said += "; UI audit exit 1"
            finally:
                with open(target, "w", encoding="utf-8", newline="") as f:
                    f.write(clean)
            print("mutant caught: %s -> %s" % (label, said))
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    print("C4 PASS (%d of %d mutants caught)" % (len(MUTANTS), len(MUTANTS)))


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    sys.stderr.reconfigure(encoding="utf-8", errors="replace")
    {"tests": tests, "audit": audit_controls, "without": without, "mutants": mutants}[sys.argv[1]](
        sys.argv[2] if len(sys.argv) > 2 else WT)
