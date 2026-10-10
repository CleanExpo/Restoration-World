# GOVERNANCE v1.1 — status and design (9 October)

Design (decided):
- Canonical copies live in this repo under docs/governance/, each with a SHA-256 fingerprint recorded here.
- Desktop copies are mirrors. Every run compares fingerprints. A mismatch stops the run.
- Only the founder approves a rule change. The agent may propose a change; it may not apply one.
- Every protected action needs a receipt naming the exact rule fingerprints it passed under.

Status of each gate:
- Self-improvement charter: ADOPTED with the sandbox swapped for a local folder on the desktop. Canonical copy to be written to docs/governance/charter.md.
- Enforcer: PROVISIONAL. Enforcer-v1 brief sits in the Pi-Dev-Ops repo (docs/rules/PRODUCTION-RULES.md and docs/briefs/enforcer-v1.md per memory). Must be read, then adapted to this repo before it counts. Until adopted, no push, deploy, merge or publish runs.
- Standing loop: PROVISIONAL. Existing doctrine plus the blocked-level rule. Canonical copy to be written to docs/governance/standing-loop.md after founder confirms.
- Desktop status (checked): autonomy-ladder and proof-discipline found under .claude\skills. Named skills enforcer, self-improvement-charter and standing-loop not found at expected paths; enforcement-loop not at its expected path.

Gate for this repo right now: no protected action runs until the enforcer is adopted and fingerprinted. Local, reversible steps only until then.

Fingerprints (SHA-256, recorded 9 October):
- docs/governance/charter.md: F131F59B954A9617DB80FD84B5F589C41F24C9B47AA08B60474D1EA0C34DF5A6


## Grill decisions and enforcer status
- Hard boundary for pushing to staging: GitHub branch protection on Restoration-World, no push credentials for the agent, merges founder-only. The local enforcer is a speed bump, not the lock.
- Enforcer review: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (reviewer provider cyber-content block). Recorded as unavailable, NOT cleared.
- After round 9 fixed: redirect-before-subcommand, dd/cp into protected files, review-runner reviewer swap, receipts/ protected. Proof: 34 tests, RED 20 failures, GREEN pass (receipts/proof-r10.txt).
- Phase 2 proceeds local only. Nothing is pushed until the founder confirms branch protection is on. This is the recorded exception to PLAN Phase 2's G1/G2 requirement; it covers local Phase 2 steps only (see PLAN.md Phase 2).
- Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified; conflict logged as DR-001 in DECISION_REGISTER.md). Applied in LEVEL_MANIFEST v0.5.
- Gate G1: founder approved the new enforcer being written (enforcer itself NOT cleared; see above). Gate G2: founder ratified the manifest v0.4 structure "as written"; the v0.5 onboarding change awaits ratification. Gate G3: no GAP rows approved yet.
- Identity: test identity only for the build. L23-L24 stay blocked. Assessors: two independent CARSI instructors, not yet named; blocks L24.
