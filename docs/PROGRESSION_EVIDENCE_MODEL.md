# PROGRESSION AND EVIDENCE MODEL (design v0.1, draft for review)

Implements: Spec 03 sections 9.12, 10.2, 10.3. Language rules from BRIEF decisions 6 and the Evidence and Language section.

## Ladder
- LEARNED -> REMEMBERED -> SIMULATED -> DEMONSTRATED -> VERIFIED.
- NRPG onboarding modules record LEARNED only, never DEMONSTRATED (ACC-18b).
- Simulation can reach SIMULATED and no higher (NEG-24a).
- DEMONSTRATED needs a named practical assessor's sign-off, recorded with the assessor's identity (ACC-24a). Assessors are not yet named (D-assessors), so L24 stays blocked.
- VERIFIED needs a qualification record or employer sign-off (ACC-24b).

## Record rules
- Every record has an issued date, source, and expiry. Expired shows as expired, never current (NEG-24b). Revoked shows as revoked and cannot be used toward DEMONSTRATED or VERIFIED (NEG-24c).
- Provenance tags on every displayed value: verified, self-declared, simulated, inferred. No value without one (NEG-7).
- Never use "certified" or "ready for certification" against a person.

## Four separate progression values (10.2)
- Reputation, Business Credits, Capability, Industry Contribution. Kept separate in storage and display (NEG-4b). Simulated scores never create professional status.

## Learning weighting (10.3)
- attendance < completed learning < practical demonstration < later application (ACC-16, RUL-16).
- Mentoring raises a mentee's capability more than attendance alone (RUL-9).

## NRPG eligibility (L19)
- Shown only when all onboarding modules and evidence rules are met (ACC-19b). Fewer than all fails (NEG-19). "All modules" means all 21 (LEVEL_MANIFEST v0.5). Blocked until D-assessors and D-identity are resolved (via the L24 prerequisite).

## Anti-engagement-trap rules
- No streak loss, timers or purchase-to-progress in the first-session flow (NEG-8). Spending buys supplies, not earned value (RUL-15).

## Open
- Assessor names (D-assessors). Real identity model (D-identity). Both block L24 and L19.
