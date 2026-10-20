# GAME SYSTEMS CONTRACT (design v0.1, draft for review)

Implements: Spec 03 sections 9.1A, 9.1B, 9.7, 9.9, 10.1, 10.4. The contract between the Godot client and the service. Rules live only on the service side.

## Command and event model
- Client sends a command: { id, type, actor, payload, expectedRevision }.
- Service validates permission, revision and rule, then appends events and returns the new revision and a read model.
- Stale expectedRevision -> rejected with the current revision. Replay of the event log rebuilds identical state (parity tested against scenario.ts).
- The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).

## Rule families (service-owned)
- Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
- Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
- Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
- Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
- Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
- Mastery: a mastered scenario gives no repeat major points (RUL-17).
- Documentation: poor documentation lowers claim quality (RUL-11).

## Read models
- Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
- Every value carries provenance; simulated values carry the label "simulation".

## Schema
- One JSON schema defined once; GDScript types generated from it (PLAN Phase 3). The client build fails if generated types are stale.

## Debug and privilege (BRIEF playtest harness)
- DebugConsole is an autoload compiled out of player builds, checked by an export scan and an exported-client smoke test.
- Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.

## Determinism
- Service logic is deterministic given the event log and an explicit seed. No wall-clock or random calls inside rules.
