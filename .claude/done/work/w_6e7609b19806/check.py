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
    names |= set(re.findall(r"`([\w.-]+\.(?:md|py|gd|json|txt|ps1))`", text))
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
                     ("parse_check.py", text + "\npython3 tools/parse_check.py\n"),
                     ("lost head", text.replace("REVIEWED-HEAD: <HEAD>", "REVIEWED-HEAD:"))):
        if len(prompt_faults(t, tracked)) <= base:
            bad.append(f"control not caught: {label}")
    return bad


def scope():
    r = out(["git", "diff", "--name-only", "origin/main...HEAD"])
    files = [f for f in r.stdout.splitlines() if not f.startswith((".claude/done/work/w_a26a0c0fcc71/", ".claude/done/work/w_91dcbe652efd/", ".claude/done/work/w_6e7609b19806/"))]
    return [] if r.returncode == 0 and files == [DOC] else [f"changed files: {files}"]


def suite():
    if not os.path.isfile(DOC):
        return [f"{DOC} does not exist"]
    text = open(DOC, encoding="utf-8").read()
    blocks = re.findall(r"(?ms)^<!-- client-checks -->\n```bash\n(.*?)^```", text)
    if len(blocks) != 1:
        return [f"{len(blocks)} client-checks blocks, want 1"]
    root, jobs, bad = os.getcwd(), [], []
    # Control: Apple's Python 3.9 must be refused at the start, not run into a misleading failure.
    r = out(["/bin/bash", "-c", f"export GODOT={GODOT} PYTHON=/usr/bin/python3\n" + blocks[0]])
    if r.returncode != 2 or "Python 3.11" not in r.stdout:
        bad.append("control not caught: Python 3.9")
    base = tempfile.mkdtemp(prefix="rw-suite-", dir=os.path.dirname(root))
    try:
        for name in ("clean", "planted"):
            d = os.path.join(base, name)
            r = out(["git", "clone", "-q", "--shared", root, d])
            if r.returncode:
                return ["clone failed: " + r.stdout]
            if name == "planted":
                with open(os.path.join(d, "client", "core", "zz_planted.gd"), "w") as f:
                    f.write("extends Node\nfunc broken(:\n")
            script = os.path.join(base, name + ".sh")
            with open(script, "w") as f:
                f.write(f"export GODOT={GODOT}\nexport PYTHON={PYTHON}\n" + blocks[0])
            log = open(os.path.join(base, name + ".log"), "w+", errors="replace")
            jobs.append((name, d, log, subprocess.Popen(["/bin/bash", script], cwd=d, stdin=subprocess.DEVNULL, stdout=log,
                                                        stderr=subprocess.STDOUT)))
        for name, d, log, p in jobs:
            p.wait()
            log.seek(0)
            text = log.read()
            print(f"--- {name}: exit {p.returncode}\n{text[-4000:]}")
            if name == "clean":
                # macOS: exit 3 (incomplete), with exactly the two checks it cannot match named as NOT RUN.
                skipped = re.findall(r"(?m)^NOT RUN (\S+)", text)
                if p.returncode != 3 or skipped != ["profile_desktop", "profile_mobile"] or len(re.findall(r"(?m)^ok ", text)) != 15:
                    bad.append(f"clean copy: exit {p.returncode}, not run {skipped}")
                if out(["git", "status", "--porcelain"], cwd=d).stdout.strip():
                    bad.append("the checks left changed files behind")
            elif p.returncode != 1 or "zz_planted.gd" not in text:
                bad.append("control not caught: a script that does not parse")
    finally:
        shutil.rmtree(base, ignore_errors=True)
    return bad


faults = {"godot": godot, "prompts": prompts, "scope": scope, "suite": suite}[sys.argv[1]]()
print("\n".join("FAULT " + f for f in faults) or f"{sys.argv[1]}: PROVEN")
sys.exit(1 if faults else 0)
