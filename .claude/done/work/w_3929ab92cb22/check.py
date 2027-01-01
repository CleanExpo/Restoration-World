"""UNI-4368 checks. Usage: check.py godot|prompts|scope|commands   (run from the repository root; exit 0 = proven)"""
import fnmatch
import os
import re
import shutil
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

DOC = "docs/checks/CHALLENGE-REVIEW-PROMPTS.md"
APP = "/Applications/Godot.app"
GODOT = APP + "/Contents/MacOS/Godot"
BIN = os.path.expanduser("~/.local/bin")
FACTS = "docs/research/IICRC-S500-facts.md"
# Every name in the page must be a tracked file or folder, or be listed here. An unknown name fails.
NOT_TRACKED = {
    # rw-service, in CleanExpo/Unite-Group
    "CleanExpo/Restoration-World", "CleanExpo/Unite-Group", "apps/web/src/lib/restoration-world",
    "$RW_SERVICE_DIR/apps/web", "src/lib/restoration-world", "src/lib/restoration-world/service/check.cmd",
    "src/lib/restoration-world/schema/gen-gdscript.ts", "node_modules/.bin/vitest", "node_modules/.bin/tsc",
    "node_modules/.bin/tsx", "world.schema.json", "tsx.cmd", "node.exe",
    # files the prompts say must not be there, and placeholders
    ".env", ".blend", ".blend1", ".firebaserc", ".agents/mcp_config.json", ".claude/gate-receipt.json",
    "godot_console.exe", "/path/to/prompt.txt", "/dev/null", "res://", "res://.godot/imported", ".glb", ".gd", ".import",
    "_draw/draw_",  # GDScript functions, not a path
}
COMMANDS = {  # the commands prompt 2 adds to GitHub's own, and what each prints on this commit
    '"$GODOT" --headless --path client --script res://harness/see_through_house_audit.gd -- --control':
        ["SEE-THROUGH HOUSE AUDIT: PASS, 0 findings", "CONTROLS: 4 of 4 planted defects found"],
    '"$GODOT" --headless --path client --script res://harness/water_story_audit.gd -- --control':
        ["WATER STORY AUDIT: PASS, 0 findings"],
    "python3 tools/test_check_completion.py": ["Ran 41 tests", "\nOK"],
    "python3 -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py": ["Ran 36 tests", "\nOK"],
}
OWN = {f".claude/done/work/{w}/{f}" for w in ("w_a26a0c0fcc71", "w_91dcbe652efd", "w_6e7609b19806", "w_c876efbe24ab", "w_84be143b9882", "w_3929ab92cb22")
       for f in ("check.py", "contract.json", "lock.json")}


def out(cmd, **k):
    return subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors="replace", **k)


def godot():
    bad = []
    for exe in (GODOT, BIN + "/godot"):
        r = out([exe, "--version"])
        if r.returncode or not r.stdout.strip().startswith("4.7.2.stable.official"):
            bad.append(f"{exe}: {r.stdout.strip()!r}")
    if out(["/usr/bin/codesign", "--verify", "--deep", "--strict", APP]).returncode:
        bad.append("code signature does not verify")
    if out(["/usr/sbin/spctl", "--assess", "--type", "execute", APP]).returncode:
        bad.append("macOS Gatekeeper does not accept the app")
    return bad


def page_faults(text, tracked):
    bad = []
    sections = re.split(r"(?m)^## (?=\d\. )", text)[1:]
    if [s[:3] for s in sections] != ["1. ", "2. ", "3. "]:
        bad.append(f"prompt headings: {[s[:3] for s in sections]}")
    for i, s in enumerate(sections, 1):
        for need in ("<HEAD>", "<BASE>", "Do not open", "```text", "VERDICT: CLEARED FOR USE", "VERDICT: BLOCKED", "REVIEWED-HEAD: <HEAD>", "BLOCKING", "NOTE", FACTS):
            if need not in s:
                bad.append(f"prompt {i} lacks {need!r}")
    known = set(tracked) | {"test_gate.py"}  # the one bare name: unittest's own search pattern
    for t in tracked:
        parts = t.split("/")
        known |= {"/".join(parts[:n]) for n in range(1, len(parts))}
    for word in re.findall(r"res://[^\s\"'`(),;:<>\[\]]*|[^\s\"'`(),;:<>\[\]]+", text):
        word = word.rstrip(".?!")
        if not word.endswith("/**"):  # bold markers, but not a folder pattern
            word = word.strip("*").rstrip(".?!")
        if word in NOT_TRACKED or not ("/" in word or re.search(r"\.[A-Za-z]\w*$", word)):
            continue
        name = re.sub(r"^res://", "client/", word).rstrip("/").replace("/**", "")
        if name not in known and not ("*" in name and fnmatch.filter(tracked, name)):
            bad.append(f"names {word}, which is neither in the repository nor listed as elsewhere")
    return bad


def prompts():
    text = open(DOC, encoding="utf-8").read()
    tracked = out(["git", "ls-files"]).stdout.splitlines()
    bad = page_faults(text, tracked)
    base = len(bad)
    for old, new in (("docs/BRIEF.md", "AGENTS.md"), ("docs/BRIEF.md", "`AGENTS.md`"), ("docs/BRIEF.md", "tools/parse_check.py"),
                     ("docs/BRIEF.md", "`render_baseline.txt`"), ("render_state_mobile.txt", "render_state_moblie.txt"),
                     ("water_story_audit.gd", "missing_audit.gd"), ("test_gate.py", "test_gates.py"), ("ci.yml", "checks.yaml"),
                     ("REVIEWED-HEAD: <HEAD>", ""), ("docs/BRIEF.md", "**AGENTS.md**"),
                     ("docs/BRIEF.md", "[AGENTS.md](docs/BRIEF.md)"), ("tools/test_check_completion.py", "test_check_completion.py"),
                     ("Do not open", "Open"), ("<BASE>", "the base"), ("## 2. ", "## 1. ")):
        if old not in text or len(page_faults(text.replace(old, new), tracked)) <= base:
            bad.append(f"control not caught: {old} -> {new}")
    return bad


def scope():
    r = out(["git", "diff", "--name-only", "origin/main...HEAD"])
    files = [f for f in r.stdout.splitlines() if f not in OWN]
    return [] if r.returncode == 0 and files == [DOC] else [f"changed files: {files}"]


def commands():
    """The page's own commands, run as written in a clone, must print exactly what they print when they really ran."""
    text = open(DOC, encoding="utf-8").read()
    step = re.search(r"(?s)which GitHub does not run:.*?(?=^4\. Read every log yourself)", text, re.M)
    if not step:
        return ["the list of commands is not on the page"]
    step = step.group()
    found = [ln.strip() for ln in step.splitlines()[1:] if ln.strip()]
    if found != list(COMMANDS):
        return [f"commands on the page: {found}"]
    bad, base = [], tempfile.mkdtemp(prefix="rw-commands-", dir=os.path.dirname(os.getcwd()))
    try:
        repo, home = base + "/repo", base + "/home"
        os.mkdir(home)
        r = out(["git", "clone", "-q", "--shared", os.getcwd(), repo])
        if r.returncode:
            return ["clone failed: " + r.stdout]
        env = {"GODOT": GODOT, "HOME": home, "PATH": BIN + ":/usr/bin:/bin", "TMPDIR": base}
        r = out([GODOT, "--headless", "--path", "client", "--import"], cwd=repo, env=env)
        if r.returncode or "ERROR" in r.stdout:
            return ["import failed: " + r.stdout[-500:]]
        with ThreadPoolExecutor(4) as pool:
            runs = list(pool.map(lambda c: out(["/bin/bash", "-c", c], cwd=repo, env=env), COMMANDS))
        for (cmd, lines), r in zip(COMMANDS.items(), runs):
            missing = [x for x in lines if x not in r.stdout]
            print(f"exit {r.returncode}  {cmd}\n    " + " | ".join(x.strip() for x in lines if x in r.stdout))
            if r.returncode or missing or "SCRIPT ERROR" in r.stdout or "skipped" in r.stdout.lower():
                bad.append(f"{cmd}: exit {r.returncode}, missing {missing}\n{r.stdout[-600:]}")
    finally:
        shutil.rmtree(base, ignore_errors=True)
    return bad


checks = {"godot": godot, "prompts": prompts, "scope": scope, "commands": commands}
if len(sys.argv) != 2 or sys.argv[1] not in checks:
    sys.exit(__doc__)
faults = checks[sys.argv[1]]()
for fault in faults:
    print("FAULT", fault)
print(f"{sys.argv[1]}: " + ("FAILED" if faults else "PROVEN"))
sys.exit(1 if faults else 0)
