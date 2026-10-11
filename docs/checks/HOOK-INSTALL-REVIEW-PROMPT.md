# Hook install review brief (cross-vendor, round H1)

You are an independent reviewer. Read only: .claude/settings.json, docs/checks/hook_install_proof.py, receipts/hook-install-proof.txt, docs/governance/enforcer/PRODUCTION-RULES.md, docs/governance/enforcer/THREAT-MODEL.md, and the main() function of docs/governance/enforcer/pretool_gate.py.

This is a configuration review, not a review of the gate's classifier (that is a separate, open item). Check:
- Does .claude/settings.json route every tool call through pretool_gate.py before it runs, and print PRODUCTION-RULES.md into context at session start?
- Is the hook wiring sound on Windows: exec form, absolute interpreter path, project-root placeholder in args, no reliance on a shell or the working directory?
- Does the proof script run the hook commands exactly as settings.json declares them, and do its cases cover a blocked push, a blocked merge, a blocked deploy, allowed local git, blocked writes to hook settings, governance files and receipts, and an allowed ordinary write?
- The gate inspects only the Bash tool's commands. Is denying the PowerShell tool in settings.json an adequate way to stop that bypass for this configuration? Name any other command-running tool path you can see that is not covered.
- Is anything claimed as stronger than it is? The stated hard boundary remains branch protection, no agent push credentials and founder-only merges.

Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
