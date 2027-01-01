"""UNI-4368 checks. Usage: check.py godot|prompts|scope|suite   (run from the repository root; exit 0 = proven)"""
import os
import re
import shutil
import subprocess
import sys
import tempfile

DOC = "docs/checks/CHALLENGE-REVIEW-PROMPTS.md"
APP = "/Applications/Godot.app"
GODOT = APP + "/Contents/MacOS/Godot"
WRAPPER = os.path.expanduser("~/.local/bin/godot")
PYTHON = os.path.expanduser("~/.local/bin/python3")
# Named in the prompts on purpose although this repository does not hold them (rules service, or files no change may add).
ELSEWHERE = {"world.schema.json", ".agents/mcp_config.json", ".claude/gate-receipt.json"}


def out(cmd, **k):
    return subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors="replace", **k)


def godot():
    bad = []
    for exe in (GODOT, WRAPPER):
        try:
            r = out([exe, "--version"])
        except OSError as e:
            bad.append(f"{exe}: {e.strerror}")
            continue
        if r.returncode or not r.stdout.strip().startswith("4.7.2.stable.official"):
            bad.append(f"{exe}: {r.stdout.strip()!r}")
    if out(["/usr/bin/codesign", "--verify", "--deep", "--strict", APP]).returncode:
        bad.append("code signature does not verify")
    if out(["/usr/sbin/spctl", "--assess", "--type", "execute", APP]).returncode:
        bad.append("macOS Gatekeeper does not accept the app")
    return bad


def prompt_faults(text, tracked):
    bad = []
    sections = re.split(r"(?m)^## (?=\d\. )", text)[1:]
    if len(sections) != 3:
        bad.append(f"{len(sections)} prompts, want 3")
    for i, s in enumerate(sections, 1):
        for need in ("<HEAD>", "VERDICT: CLEARED FOR USE", "VERDICT: BLOCKED", "REVIEWED-HEAD: <HEAD>", "BLOCKING", "NOTE",
                     "docs/research/IICRC-S500-facts.md"):
            if need not in s:
                bad.append(f"prompt {i} lacks {need!r}")
    names = set(re.findall(r"(?<![\w./*-])((?:client|docs|tools|receipts|\.claude|\.agents)/[\w./*-]+)", text))
    names |= {"client/" + m for m in re.findall(r"res://([\w./-]+)", text)}
    names |= set(re.findall(r"(?<![\w./*$-])([\w.-]+\.(?:md|py|gd|json|ps1))\b", text))
    names |= {f"client/harness/{m}.gd" for m in re.findall(r"(?m)^audit (\S+)", text)}
    if len(names) < 20:
        bad.append(f"only {len(names)} names found; the reader is not reading")
    for n in sorted(names):
        p = n.rstrip("./")
        if p in ELSEWHERE:
            continue
        rx = re.compile("(^|/)" + re.escape(p).replace(r"/\*\*", "/.*").replace(r"\*", "[^/]*") + "(/|$)")
        if not any(rx.search(t) for t in tracked):
            bad.append(f"names {n}, which the repository does not have")
    return bad


def prompts():
    if not os.path.isfile(DOC):
        return [f"{DOC} does not exist"]
    text = open(DOC, encoding="utf-8").read()
    tracked = out(["git", "ls-files"]).stdout.splitlines()
    bad = prompt_faults(text, tracked)
    # Controls: the faults in the first draft must each add a fault.
    base = len(bad)
    for label, t in (("AGENTS.md", text + "\nRead `AGENTS.md`.\n"),
                     ("AGENTS.md without quotes", text.replace("docs/BRIEF.md", "AGENTS.md, docs/BRIEF.md")),
                     ("an audit that does not exist", text.replace("audit scene_audit", "audit missing_audit")),
                     ("parse_check.py", text + "\npython3 tools/parse_check.py\n"),
                     ("lost head", text.replace("REVIEWED-HEAD: <HEAD>", "REVIEWED-HEAD:"))):
        if len(prompt_faults(t, tracked)) <= base:
            bad.append(f"control not caught: {label}")
    return bad


OWN = re.compile(r"\.claude/done/work/(w_a26a0c0fcc71|w_91dcbe652efd|w_6e7609b19806|w_c876efbe24ab)/(check\.py|contract\.json|lock\.json)")


def scope():
    r = out(["git", "diff", "--name-only", "origin/main...HEAD"])
    files = [f for f in r.stdout.splitlines() if not OWN.fullmatch(f)]
    return [] if r.returncode == 0 and files == [DOC] else [f"changed files: {files}"]


HOUSE = "client/assets/see_through_house/textures/textures-manifest.json"
STUB = """#!/bin/bash
[ "$1" = --version ] && echo 4.7.2.stable.stub
exit 0
"""


def plant(d, files):
    """Commit the planted files in the copy: the checks copy the commit, not the folder."""
    for name, data in files.items():
        with open(os.path.join(d, name), "wb") as f:
            f.write(data)
    return out(["git", "add", "-A"], cwd=d).returncode or out(
        ["git", "-c", "user.name=check", "-c", "user.email=check@localhost", "commit", "-q", "-m", "planted"], cwd=d).returncode


def suite():
    if not os.path.isfile(DOC):
        return [f"{DOC} does not exist"]
    text = open(DOC, encoding="utf-8").read()
    blocks = re.findall(r"(?ms)^<!-- client-checks -->\n```bash\n(.*?)^```", text)
    if len(blocks) != 1:
        return [f"{len(blocks)} client-checks blocks, want 1"]
    root, jobs, bad = os.getcwd(), [], []
    house = open(HOUSE, "rb").read()
    base = tempfile.mkdtemp(prefix="rw-suite-", dir=os.path.dirname(root))
    # name: (planted files, Godot, extra PATH folder, expected exit, lines that must appear)
    stubs = os.path.join(base, "stubs")
    cases = {
        "clean": ({}, GODOT, "", 3, ["ok   import", "ok   see_through_house_audit", "ok   gdunit", "ok   parse"]),
        "faults": ({"client/tests/zz_planted.gd": b"extends Node\nfunc broken(:\n", HOUSE: house.replace(b'"sha256"', b'"sha_256"', 1)},
                   GODOT, "", 1, ["BAD  client/tests/zz_planted.gd", "FAIL parse", "FAIL see_through_house_audit"]),
        "import": ({"client/zz_planted.png": b"\x89PNG\r\n\x1a\n"}, GODOT, "", 1, ["client/zz_planted.png.import", "FAIL import"]),
        "no-parser": ({}, GODOT, stubs, 1, ["ok   import", "ok   gdunit", "FAIL parse (0 of 82 scripts parse)"]),
        "idle-godot": ({}, os.path.join(base, "godot"), "", 1, ["missing res://.godot/imported/", "FAIL import"]),
        "old-python": ({}, GODOT, "", 2, ["set PYTHON to Python 3.11"]),
    }
    try:
        os.mkdir(stubs)
        for name, body in ((os.path.join(base, "godot"), STUB), (os.path.join(stubs, "xargs"), "#!/bin/bash\nexit 0\n")):
            with open(name, "w") as f:
                f.write(body)
            os.chmod(name, 0o755)
        for name, (files, exe, path, _, _) in cases.items():
            d = os.path.join(base, name)
            r = out(["git", "clone", "-q", "--shared", root, d])
            if r.returncode or (files and plant(d, files)):
                return [f"could not set up {name}: " + r.stdout]
            script = os.path.join(base, name + ".sh")
            python = "/usr/bin/python3" if name == "old-python" else PYTHON
            with open(script, "w") as f:
                f.write(f"export GODOT='{exe}' PYTHON='{python}' PATH='{path}':\"$PATH\"\n" + blocks[0])
            log = open(os.path.join(base, name + ".log"), "w+", errors="replace")
            jobs.append((name, d, log, subprocess.Popen(["/bin/bash", script], cwd=d, stdin=subprocess.DEVNULL, stdout=log,
                                                        stderr=subprocess.STDOUT)))
        for name, d, log, p in jobs:
            p.wait()
            log.seek(0)
            said = log.read()
            _, _, _, code, need = cases[name]
            print(f"--- {name}: exit {p.returncode}\n{said[-3000:]}")
            missing = [n for n in need if n not in said]
            if p.returncode != code or missing:
                bad.append(f"{name}: exit {p.returncode}, want {code}; missing {missing}")
            left = out(["git", "status", "--porcelain", "--ignored"], cwd=d).stdout.strip()
            if left:
                bad.append(f"{name}: files left in the repository: {left[:200]}")
            if name == "clean":
                ok, skipped = re.findall(r"(?m)^ok +(\S+)", said), re.findall(r"(?m)^NOT RUN (\S+)", said)
                if len(ok) != 16 or skipped != ["profile_desktop", "profile_mobile"]:
                    bad.append(f"clean: {len(ok)} ok (want 16), not run {skipped}")
            for o in re.findall(r"(?m)^full output in (\S+)$", said):
                shutil.rmtree(o, ignore_errors=True)
    finally:
        shutil.rmtree(base, ignore_errors=True)
    return bad


faults = {"godot": godot, "prompts": prompts, "scope": scope, "suite": suite}[sys.argv[1]]()
print("\n".join("FAULT " + f for f in faults) or f"{sys.argv[1]}: PROVEN")
sys.exit(1 if faults else 0)
