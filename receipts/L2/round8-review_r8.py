"""L2 round 8 cross-vendor review (founder-directed 19/10/2026: Codex, MiniMax and Kimi on OpenRouter).

Lanes: kimi = OpenRouter moonshotai/kimi-k3 (key ~/.claude/secrets/openrouter.key); minimax = MiniMax-M3 through the
Anthropic-compatible API, called on the Mac mini, which reads MINIMAX_API_KEY from its own ~/.hermes/.env (the key never
leaves that machine and is never printed). Codex is out of quota until 25 Oct 2026 and is not a lane here.
Writes <out>.md only when the reply ends with a VERDICT line and REVIEWED-HEAD equal to the head sent; otherwise
<out>.md.rejected. Usage: python review_r8.py <kimi|minimax> <out>
"""
import json
import os
import re
import subprocess
import sys
import tempfile
import urllib.request

LANE, OUT = sys.argv[1], sys.argv[2]
CLIENT = r"D:\Restoration World\restoration-world-r0"
BRIEF = os.path.join(os.path.dirname(os.path.abspath(__file__)), "L2-REVIEW-PROMPT-R8.md")
L2_BASE, R3_HEAD = "fc32157ec804b5fc3548b98711c42c5498c2d2b2", "ccc906cf044917372a4926df118b345bbaaaa721"
EXCLUDE = [":(exclude)receipts", ":(exclude)*.log", ":(exclude)*.glb", ":(exclude)*.png"]


def git(*args):
    return subprocess.run(["git", "-C", CLIENT, *args], capture_output=True, text=True, encoding="utf-8", check=True).stdout


head = git("rev-parse", "HEAD").strip()
if git("status", "--porcelain", "--untracked-files=no").strip() not in ("", "M .claude/settings.json"):
    sys.exit("tracked files other than .claude/settings.json are dirty; commit first")
fix_diff = git("diff", R3_HEAD, head, "--", ".", *EXCLUDE)
full_diff = git("diff", L2_BASE, head, "--", "client", "tools", *EXCLUDE)
prompt = (open(BRIEF, encoding="utf-8").read()
          + "\n\nYou cannot run commands or open images. Review from the diffs below; say plainly which checks that limits."
          + f"\n\n=== ROUND 8 FIX DIFF (since the head all three reviewers cleared in round 7) {R3_HEAD}..{head} (receipts, logs and binaries excluded) ===\n" + fix_diff
          + f"\n\n=== WHOLE L2 CLIENT DIFF {L2_BASE}..{head} (client/ and tools/, for context) ===\n" + full_diff
          + f"\n\n=== RUN FACTS (these override any SHA above) ===\nThe reviewed head is {head}. "
          + f"End with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: {head}`.\n")
print(f"lane {LANE}; prompt {len(prompt)} chars; fix diff {len(fix_diff)}; full diff {len(full_diff)}; head {head}", flush=True)

if LANE == "kimi":
    model = "moonshotai/kimi-k3"
    key = open(os.path.join(os.environ["USERPROFILE"], ".claude", "secrets", "openrouter.key"), encoding="utf-8-sig").read().strip().splitlines()[0].strip()
    key = key.split("=", 1)[1].strip().strip("\"'") if key.startswith("OPENROUTER_API_KEY=") else key
    req = urllib.request.Request("https://openrouter.ai/api/v1/chat/completions",
                                 data=json.dumps({"model": model, "max_tokens": 120000,
                                                  "messages": [{"role": "user", "content": prompt}]}).encode(),
                                 headers={"Authorization": "Bearer " + key, "Content-Type": "application/json"})
    with urllib.request.urlopen(req, timeout=1800) as r:
        d = json.load(r)
    text = (d.get("choices") or [{}])[0].get("message", {}).get("content") or ""
    usage, served = d.get("usage", {}), "openrouter/" + str(d.get("model"))
elif LANE == "minimax":
    model = "MiniMax-M3"
    body = json.dumps({"model": model, "max_tokens": 60000, "messages": [{"role": "user", "content": prompt}]})
    fd, local = tempfile.mkstemp(suffix=".json")
    with os.fdopen(fd, "w", encoding="utf-8") as f:
        f.write(body)
    remote = "/tmp/rw-l2-r8-body.json"
    subprocess.run(["scp", "-q", "-o", "BatchMode=yes", local, f"macmini:{remote}"], check=True)
    os.remove(local)
    # On the mini: the key goes into a 600 header file read by curl and removed on exit; it is never echoed.
    script = ("set -e; H=$(mktemp); trap 'rm -f \"$H\" " + remote + "' EXIT; chmod 600 \"$H\"; "
              "K=$(grep -E '^MINIMAX_API_KEY=' \"$HOME/.hermes/.env\" | head -1 | cut -d= -f2- | tr -d \"\\r\\\"'\"); "
              "[ -n \"$K\" ] || { echo NO_KEY >&2; exit 3; }; printf 'x-api-key: %s\\n' \"$K\" > \"$H\"; unset K; "
              "curl -sS --max-time 1800 https://api.minimax.io/anthropic/v1/messages -H @\"$H\" "
              "-H 'anthropic-version: 2023-06-01' -H 'content-type: application/json' --data-binary @" + remote)
    r = subprocess.run(["ssh", "-o", "BatchMode=yes", "macmini", script], capture_output=True, text=True, encoding="utf-8",
                       timeout=2000)
    if r.returncode != 0:
        sys.exit(f"minimax call failed, exit {r.returncode}: {r.stderr[-600:]}")
    d = json.loads(r.stdout)
    if "content" not in d:
        sys.exit("minimax returned no content: " + r.stdout[:800])
    text = "".join(b.get("text", "") for b in d["content"] if b.get("type") == "text")
    usage, served = d.get("usage", {}), "minimax/" + str(d.get("model"))
else:
    sys.exit("lane must be kimi or minimax")

print("model", served, "usage", json.dumps(usage), flush=True)
verdict = re.findall(r"^\**VERDICT: (CLEARED FOR USE|BLOCKED)\**\s*$", text, re.M)
reviewed = re.findall(r"^\**REVIEWED-HEAD: `?([0-9a-f]{40})`?\**\s*$", text, re.M)
if not verdict or not reviewed or reviewed[-1] != head:
    open(OUT + ".rejected", "w", encoding="utf-8").write(text)
    sys.exit(f"REPORT REFUSED: verdict {verdict}, reviewed head {reviewed}, expected {head}")
open(OUT, "w", encoding="utf-8").write(
    f"Reviewer: {served} (founder-directed 19/10/2026), run outside independent_review.py; fix diff {R3_HEAD}..{head}, "
    f"whole L2 client diff {L2_BASE}..{head} (receipts, logs, binaries excluded); usage {json.dumps(usage)}\n\n" + text)
print("VERDICT:", verdict[-1])
