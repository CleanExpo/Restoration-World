# Production gate: what it stops, and what it does not

Design: default-deny with ONE door. Agents push only through `ship.py`, which verifies a signed receipt and pushes
exactly the approved commit (by full SHA) to an approved remote. Every other publishing-shaped command is blocked
by the hook. The hook does not try to judge which refspec, directory or alias a command means; it refuses them.

Stops (all covered by tests):
- git push or merge by any route (quoted, escaped, line-split, -C/--git-dir, aliases, --repo=, --all/--branches), gh writes
  (pr merge, release, api with non-GET or data), bare or explicit vercel deploys, netlify/firebase/wrangler/fly/railway,
  package publishes, deploy scripts, interpreters or shells that name a gated tool, shell expansion next to a gated tool.
- ship.py with: no receipt, unsigned or edited receipt, no key, stale or future or NaN timestamp, receipt for another
  commit, any tracked change (including assume-unchanged and skip-worktree), a check that fails or that dirties the tree
  when re-run, a review that is not exactly "VERDICT: CLEARED FOR USE" as its last verdict line, a review edited after
  the receipt, a review not stamped as a review of this exact commit, and a remote URL outside push-target.txt.
- Edits to docs/governance, hook settings, the receipt and the signing key location (Write/Edit tools, redirects, and
  common file-mutating commands).

Does not stop (stated once; this is why the hard boundary sits elsewhere):
- A script the agent writes and runs can call any tool internally. The hook classifies commands it can see.
- A same-user process that reads the key, stamps its own review and signs its own receipt.
- Hidden command shapes assembled from variables with no gated word visible; tools other than Bash.
- Git operations that rewrite protected files without naming them (checkout of another branch, reset, rebase, merge).
- Directory changes the classifier cannot follow (subshells, variables): relative paths after an unknown cd are refused.
- Over-blocking is deliberate: anything that merely looks like publishing is refused.

The hard boundary is outside this code: no standing push credentials for agents, GitHub branch protection on the main
branch, merges by the founder only, and the Paying Clients release as a separate founder action. This gate makes drift
mechanical and puts a cross-vendor review in front of every push; it does not replace those.


## Round 9 addendum
Round 9 produced no verdict (reviewer provider block). Fixed afterwards: redirects no longer split a command, dd of= and cp --target-directory are checked, run_review has no --cmd and only writes inside receipts/, receipts/ is protected from typed commands and Write/Edit.
Still a limit: a script the agent writes and runs itself can hand-write a review file. The hook only sees typed commands and Write/Edit calls. The real boundary is branch protection, no push credentials, founder-only merges.
