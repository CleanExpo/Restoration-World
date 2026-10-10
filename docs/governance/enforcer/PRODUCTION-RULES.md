# Production rules (Restoration World)

Injected at session start by hook. These are mechanical, not remembered.

- The only way an agent pushes is: python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>
- ship.py needs a signed receipt for the current commit: committed checks pass (re-run by ship.py itself), the tracked tree is clean, and a cross-vendor review of exactly this commit ends with the line "VERDICT: CLEARED FOR USE".
- Reviews are made with run_review.py, which stamps the commit it reviewed. A review of one commit never covers another.
- No self-certification. The agent that wrote the work never marks it reviewed.
- Merges, deploys, package publishes and the Paying Clients release are founder-only actions.
- No spend, rented compute, paid asset or credential without founder approval.
- If the gate refuses, fix the cause. Never edit the receipt, a review, the gate, or the signing key to get past it.
- Changing this file, the gate, push-target.txt or the charter is a founder decision, not an agent decision.
