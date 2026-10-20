# Hook install review brief (cross-vendor, round H2 — re-checks receipts/roundH1-codex.md)

You are an independent reviewer. Read only: receipts/roundH1-codex.md (previous round's findings only), .claude/settings.json, docs/checks/hook_install_proof.py, receipts/hook-install-proof.txt, docs/governance/enforcer/PRODUCTION-RULES.md, docs/governance/enforcer/THREAT-MODEL.md, and the main() function of docs/governance/enforcer/pretool_gate.py.

Facts you may rely on (from the Claude Code hooks and permissions documentation, code.claude.com/docs/en/hooks and /permissions): `"onFailure": "block"` on a command hook handler makes a hook that cannot start, exits with a code other than 0 or 2, times out, or returns invalid JSON act like exit code 2 (block); it requires Claude Code v2.1.295 or later, and v2.1.296 is installed. A permissions rule `mcp__<server>` matches every tool from that server. The globally configured MCP servers on this machine are: artlist, codex, exa, higgsfield, minimax, playwright, ref, xapi.

This is a configuration review, not a review of the gate's classifier (a separate, open item; THREAT-MODEL.md is a protected governance file and is not edited here). Check:
- Is the H1 BLOCKING finding (hook failure allows execution) resolved?
- Does .claude/settings.json route every tool call through pretool_gate.py before it runs, and print PRODUCTION-RULES.md at session start?
- Is the Windows wiring sound (exec form, absolute interpreter, project-root placeholder, no shell or working-directory dependence)?
- Do the proof cases cover a blocked push, merge and deploy; allowed local git; blocked writes to hook settings, governance files and receipts; an allowed ordinary write; fail-closed on bad input; and the deny rules?
- Are the deny rules (PowerShell tool; codex, artlist, higgsfield, minimax MCP servers) a reasonable closure of the non-Bash command and spend paths visible in this configuration? Name any remaining path you can see.
- Is anything claimed as stronger than it is? The hard boundary remains branch protection, no agent push credentials and founder-only merges. Live loading by a running Claude Code session is not demonstrated by the proof script; treat that as a NOTE, not a blocker, unless you see a concrete defect.

Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
