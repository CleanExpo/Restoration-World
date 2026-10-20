"""L2 cross-vendor review on OpenRouter (moonshotai/kimi-k3), founder-directed 19/10/2026.

Sends the L2 brief, the client diff (receipts excluded) and the service diff; the reply must end with the brief's two
lines. Writes the reply to the out file only when its REVIEWED-HEAD equals the head sent. Never prints the key.
Usage: python kimi_review.py <out.md>
"""
import json
import os
import re
import subprocess
import sys
import urllib.request

MODEL = "moonshotai/kimi-k3"
CLIENT = r"D:\Restoration World\restoration-world-r0"
SERVICE = r"D:\Restoration World\rw-service"
BASE, SVC_BASE, SVC_HEAD = "fc32157ec804b5fc3548b98711c42c5498c2d2b2", "b21b932255ce41049cf503cf0b06f58804323dae", "99984f47270a4b6ef4b7ac4daa3706ddbfadfdff"


def git(repo, *args):
    return subprocess.run(["git", "-C", repo, *args], capture_output=True, text=True, encoding="utf-8", check=True).stdout


head = git(CLIENT, "rev-parse", "HEAD").strip()
if git(CLIENT, "status", "--porcelain", "--untracked-files=no").strip() not in ("", "M .claude/settings.json"):
    sys.exit("tracked files other than .claude/settings.json are dirty; commit first")
brief = open(os.path.join(CLIENT, "docs", "checks", "L2-REVIEW-PROMPT.md"), encoding="utf-8").read()
client_diff = git(CLIENT, "diff", BASE, head, "--", ".", ":(exclude)receipts", ":(exclude)*.log")
service_diff = git(SERVICE, "diff", SVC_BASE, SVC_HEAD, "--", "apps/web/src/lib/restoration-world")
prompt = (brief
          + "\n\nYou cannot run commands or open images. Review from the diffs below; say plainly which checks that limits."
          + f"\n\n=== CLIENT DIFF {BASE}..{head} (receipts/ and *.log excluded; they are evidence files) ===\n" + client_diff
          + f"\n\n=== SERVICE DIFF {SVC_BASE}..{SVC_HEAD} (apps/web/src/lib/restoration-world) ===\n" + service_diff
          + f"\n\n=== RUN FACTS (these override any SHA above) ===\nThe reviewed head is {head}. "
          + f"End with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: {head}`.\n")

key = open(os.path.join(os.environ["USERPROFILE"], ".claude", "secrets", "openrouter.key"), encoding="utf-8-sig").read().strip().splitlines()[0].strip()
key = key.split("=", 1)[1].strip().strip("\"'") if key.startswith("OPENROUTER_API_KEY=") else key
req = urllib.request.Request("https://openrouter.ai/api/v1/chat/completions",
                             data=json.dumps({"model": MODEL, "max_tokens": 120000,
                                              "messages": [{"role": "user", "content": prompt}]}).encode(),
                             headers={"Authorization": "Bearer " + key, "Content-Type": "application/json"})
print(f"prompt {len(prompt)} chars; client diff {len(client_diff)}; service diff {len(service_diff)}; head {head}", flush=True)
with urllib.request.urlopen(req, timeout=1200) as r:
    d = json.load(r)
text = (d.get("choices") or [{}])[0].get("message", {}).get("content") or ""
usage = d.get("usage", {})
print("model", d.get("model"), "usage", json.dumps(usage), flush=True)
verdict = re.findall(r"^VERDICT: (CLEARED FOR USE|BLOCKED)\s*$", text, re.M)
reviewed = re.findall(r"^REVIEWED-HEAD: ([0-9a-f]{40})\s*$", text, re.M)
if not verdict or not reviewed or reviewed[-1] != head:
    open(sys.argv[1] + ".rejected", "w", encoding="utf-8").write(text)
    sys.exit(f"REPORT REFUSED: verdict {verdict}, reviewed head {reviewed}, expected {head}")
open(sys.argv[1], "w", encoding="utf-8").write(
    f"Reviewer: openrouter/{d.get('model')} (founder-directed 19/10/2026), run outside independent_review.py; "
    f"client {BASE}..{head} (receipts excluded), service {SVC_BASE}..{SVC_HEAD}; usage {json.dumps(usage)}\n\n" + text)
print("VERDICT:", verdict[-1])
