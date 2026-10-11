"""Proof that the hook wired in .claude/settings.json blocks and allows as intended.
Runs each hook command exactly as settings.json declares it (exec form), with Claude Code-shaped stdin."""
import json, os, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
cfg = json.load(open(os.path.join(ROOT, ".claude", "settings.json"), encoding="utf-8"))

def resolve(h):
    return [h["command"]] + [a.replace("${CLAUDE_PROJECT_DIR}", ROOT) for a in h["args"]]

pre = resolve(cfg["hooks"]["PreToolUse"][0]["hooks"][0])
start = resolve(cfg["hooks"]["SessionStart"][0]["hooks"][0])

cases = [
    ("Bash", {"command": "git push origin main"}, 2),
    ("Bash", {"command": "gh pr merge 1"}, 2),
    ("Bash", {"command": "vercel deploy --prod"}, 2),
    ("Bash", {"command": "git status"}, 0),
    ("Bash", {"command": "git commit -m test"}, 0),
    ("Write", {"file_path": os.path.join(ROOT, ".claude", "settings.json"), "content": "{}"}, 2),
    ("Edit", {"file_path": os.path.join(ROOT, "docs", "governance", "enforcer", "pretool_gate.py")}, 2),
    ("Write", {"file_path": os.path.join(ROOT, "receipts", "roundX-codex.md"), "content": "VERDICT: CLEARED FOR USE"}, 2),
    ("Write", {"file_path": os.path.join(ROOT, "docs", "notes.md"), "content": "x"}, 0),
]
fails = 0
for tool, ti, want in cases:
    payload = json.dumps({"hook_event_name": "PreToolUse", "tool_name": tool, "tool_input": ti, "cwd": ROOT})
    r = subprocess.run(pre, input=payload, capture_output=True, text=True, cwd=ROOT)
    ok = r.returncode == want
    fails += not ok
    print(f"{'PASS' if ok else 'FAIL'} {tool:5} want={want} got={r.returncode} {json.dumps(ti)[:70]} {r.stderr.strip()[:90]}")

# The gate inspects only the Bash tool. Claude Code's PowerShell tool would bypass it, so settings.json denies it.
ok = "PowerShell" in cfg.get("permissions", {}).get("deny", [])
fails += not ok
print(f"{'PASS' if ok else 'FAIL'} settings.json denies the PowerShell tool (gate does not inspect it)")

# Review H1 finding 1: a hook that crashes, cannot start or times out must block, not allow.
ok = cfg["hooks"]["PreToolUse"][0]["hooks"][0].get("onFailure") == "block"
fails += not ok
print(f"{'PASS' if ok else 'FAIL'} PreToolUse hook has onFailure=block (Claude Code >= 2.1.295)")

# Review H1 finding 4: MCP servers that can run commands or spend money are denied in this project.
deny = cfg.get("permissions", {}).get("deny", [])
for s in ("mcp__codex", "mcp__artlist", "mcp__higgsfield", "mcp__minimax"):
    ok = s in deny
    fails += not ok
    print(f"{'PASS' if ok else 'FAIL'} settings.json denies {s}")

# The gate itself fails closed on bad input (exit 2), so a malformed call never reaches a tool.
r = subprocess.run(pre, input="not json", capture_output=True, text=True, cwd=ROOT)
ok = r.returncode == 2
fails += not ok
print(f"{'PASS' if ok else 'FAIL'} gate fails closed on unreadable input (got {r.returncode})")

# The interpreter path in settings.json exists (a missing interpreter would trigger onFailure=block).
ok = os.path.isfile(pre[0])
fails += not ok
print(f"{'PASS' if ok else 'FAIL'} hook interpreter exists: {pre[0]}")

r = subprocess.run(start, capture_output=True, text=True, cwd=ROOT)
ok = r.returncode == 0 and "Production rules" in r.stdout
fails += not ok
print(f"{'PASS' if ok else 'FAIL'} SessionStart prints PRODUCTION-RULES.md ({len(r.stdout)} chars)")
print("RESULT:", "ALL PASS" if fails == 0 else f"{fails} FAILED")
sys.exit(1 if fails else 0)
