# L2 — Technician claim: loop proof and instance: exact checks (DRAFT, not approved)

Drafted 11 October 2026 from LEVEL_MANIFEST.md v0.5 (L2), GAME_SYSTEMS_CONTRACT.md (consequence, RUL-2a, NEG-2a)
and SCENARIO_AUTHORING_SPEC.md (decision cards, RUL-2b). Per the manifest rule, these checks are shown to the
founder before any L2 build starts. Nothing here is DONE until the filmed run is ACCEPTED and a cross-vendor
review of the exact commit returns CLEARED FOR USE.

## Setup
- Prerequisite L1 must be DONE (filmed, gated, reviewed CLEARED). L2 inherits L1's blockers.
- Fictional business from L1 (ACC-1a). One fictional technician assigned to it. Test identity only.
- One scenario: a fictional water-loss claim site (house, wet carpet and wall, two rooms), authored per
  SCENARIO_AUTHORING_SPEC.md with id, loss type water, tier beginner, starting site state, one decision card
  with four options, consequence table, safety boundary marker, learning outcome, evidence level SIMULATED at most.

## What the service must gain (today it holds a two-choice capacity scenario; see scenario.ts)
- A claim entity with moisture zones (per zone: label, wet-area percent, drying progress percent) and a stage.
- A decision card with exactly four options. Each option carries four effects: drying time (hours), cost (AUD),
  client satisfaction (points), reputation (points). The service computes and stores them; the client never sends one.
- One of the four options is an unsafe shortcut. It carries its consequence text and `simulationBoundary: true`.
- Commands: enter-claim, decide-claim (option id, expected revision), complete-claim. Each is a WorldCommand, replayable.
- On complete-claim the business stats change (reputation and businessCredits move by the chosen effects) and the
  home base shows the change (ACC-2e).

## Checks
- ACC-2a Enter the claim site. Pass: from home base the technician enters the claim site; the film shows the site
  (two rooms, wet surfaces) at the first checkpoint; the HUD names the claim. Fail: no transition, or the site is
  placeholder cubes.
- ACC-2b Moisture on film. Pass: each moisture zone is visible with its wet-area and drying-progress values, and the
  values on screen equal the service state. Fail: a zone missing, or a value the service does not hold.
- ACC-2c Decision card. Pass: four options shown, each with all four effects (drying time, cost, client
  satisfaction, reputation) read from the service. Fail: fewer or more than four options, any effect missing, or any
  effect text that differs from the service value.
- ACC-2d Choice changes state. Pass: after decide-claim the service revision rises by one, the stored consequence
  matches the chosen option, and the film shows the consequence text and the changed zone values. Fail: no revision
  change, or the display differs from the service.
- ACC-2e Instance returns to hub. Pass: complete-claim returns the technician to home base, and the home base HUD
  shows the changed stats (reputation and business credits) with the same values the service holds. Fail: no
  return, or home base shows the pre-claim values.
- RUL-2a Service computes effects. Pass: every effect value shown traces to the service response; the client code
  holds no effect numbers (grep of client/ for the effect values finds only display code). Fail: any effect constant
  in client code.
- RUL-2b Unsafe shortcut marked. Pass: the unsafe option shows its consequence text and a simulation-boundary mark
  in the same card. Fail: the option appears without either.
- NEG-2a Client-supplied effect rejected. Pass: a decide-claim carrying an `effects` field, or any effect value, is
  refused with `invalid-command`; state unchanged; attempt logged. Fail: it is accepted or alters state.
- NEG-2b Unsafe shortcut without consequence fails. Pass: a scenario file whose unsafe option lacks a consequence or
  the boundary marker is refused by the scenario check (authoring validation), and a client that hides the
  consequence fails the display control. Fail: either passes.

## Controls that must go red (the check is only trusted if these are caught)
- A client that shows five options, or three.
- A client that shows an effect value the service never sent.
- A client that hides the simulation-boundary mark on the unsafe option.
- A decide-claim with a forged `effects` object (NEG-2a).
- A film with the claim site missing at the first checkpoint.
- Home base after completion showing the pre-claim stats (ACC-2e).

## Evidence required
- Run recording (run.avi) and checkpoint PNGs at: home base before, claim site wide, moisture zone close-up,
  decision card, consequence, home base after.
- Completion record: actions run and assertions run equal the counts in the run file; mismatch fails the run.
- Service tests for every command, every refusal, replay equality, frozen state; whole-set tests for the new enums.
- Material audit and scene audit on every mesh in the claim site; triangle count recorded (budget 150,000).
- Performance: record only (pass conditions apply from L22).
- Cross-vendor review of frames and code: no blocking finding.

## Blocked until
- L1 is DONE (review CLEARED on the exact commit).
- The founder approves this check list ("go ahead with L2").
- R2 equipment at real scale is not a prerequisite, but the claim site reuses the L1 kit material rule and the
  same equipment props; procedural stand-ins are allowed at L2 and are marked in ASSET_LOG.
