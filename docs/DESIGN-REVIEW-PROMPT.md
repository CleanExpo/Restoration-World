# Design review brief (cross-vendor, manifest v0.5; round D4 re-checks the D3 findings in receipts/roundD3-codex.md)

Earlier rounds D1 and D2 used the previous version of this brief (see git history).

You are an independent reviewer. Read only these files: receipts/roundD3-codex.md (previous round's findings only), docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md, docs/DECISION_REGISTER.md, docs/RESTORATION_WORLD_BLUEPRINT.md, docs/PLAYER_PATHWAY_MAP.md, docs/GAME_SYSTEMS_CONTRACT.md, docs/PROGRESSION_EVIDENCE_MODEL.md, docs/SCENARIO_AUTHORING_SPEC.md.

Context you may rely on: Linear "Project $3B Spec 03", section 9.5 (Business Owner Path), contains the step "21-MODULE NRPG / BUSINESS ONBOARDING". You cannot open it; treat it as quoted.

This round checks LEVEL_MANIFEST v0.5, which applies one founder decision: onboarding is built to 21 modules (L18 = 1–12, L19 = 13–21) and D-onboarding no longer blocks.

Check:
- Is each finding in receipts/roundD3-codex.md resolved, or explicitly queued as stated in the manifest change log? In particular the BLOCKING finding on Phase 2 versus gates G1/G2.
- Is the 21-module change applied consistently across every file, with no remaining reference to 24 modules, 13–24, or D-onboarding as a blocker?
- Does v0.5 change anything beyond the onboarding count (levels, test IDs, prerequisites, crosswalk rows other than the added onboarding row)?
- Is the 24-vs-21 conflict stated accurately (24 unverified, logged, not silently resolved) and is v0.5 marked as awaiting founder ratification?
- Does any statement contradict the brief, the manifest, or another design document?
- Does any rule or test ID cited not exist in the manifest, or mean something different there?
- Does any document give the Godot client authority over a rule, or claim an evidence level the manifest forbids?
- Are the remaining open decisions (assessors, identity, GAP rows, PRF-22) stated accurately?

Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
