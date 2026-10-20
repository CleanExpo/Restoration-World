# SCENARIO AUTHORING SPEC (design v0.1, draft for review)

Implements: Spec 03 sections 9.10, 9.15. Scope: validation only. Publishing governance, creator and event-participant roles are deferred with founder approval (decision 5).

## Purpose
- Scenarios are data, not code. The service loads them; the client only renders them.
- L17 needs 12 claim-loss scenarios x 3 tiers = 36 scenarios, all validated against one schema (ACC-17a).

## Scenario shape (fields to be finalised in the shared JSON schema)
- id, title, loss type, tier (beginner, reduced-guidance, independent), starting site state, decision cards, rule references, consequence tables, safety boundary markers, learning outcome, evidence level reachable (never above SIMULATED).
- Every decision card lists its effects (drying time, cost, client satisfaction, reputation) as service-computed values.
- Unsafe shortcut options must carry their consequence and a simulation-boundary marker (RUL-2b).

## Tiers (9.10)
- Beginner: guided. Reduced guidance: fewer prompts. Independent: none. Each tier changes the scenario as specified (ACC-17b).

## Validation
- Schema validation on load; failing scenarios are refused with a reason.
- Checks: every card has effects; every unsafe shortcut has a consequence; no scenario claims DEMONSTRATED or VERIFIED; all text has a non-game text alternative.
- Farming test: repeating a mastered scenario yields no repeat major points (RUL-17).

## Parity
- Service semantics follow scenario.ts (codex/uni-2774-world-playtest): command, expectedRevision, replay. A parity test runs the reducer and the service over the same event log and compares state and replay. A separate command-sequence parity test sends the same commands, including stale-revision ones, to both and compares the accept/reject responses, because replaying accepted events alone cannot show conflict rejection.

## Open
- Disciplines beyond water and drying (fire, mould, bio, asbestos, electrical, WHS, chemicals) are a GAP until the founder approves or defers them.
