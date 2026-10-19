# L2 review brief, round 10 (final head)

You are an independent reviewer of level L2, the technician claim, in a Godot 4.7.2 client with a TypeScript service that holds every rule. The approved check list is docs/checks/L2-exact-checks.md. The service did not change (rw-service head 99984f47).

Round 9 on eb6355f: Kimi K3 and MiniMax-M3 said CLEARED FOR USE (0 blocking). The Claude reviewer with a shell said BLOCKED on one finding, F1: a zero-size Control whose script draws over a label (a headed render showed 5000 white pixels over the card) read as not covering it, because round 8 made covers with no area cover nothing. Codex is not run: its usage limit resets 25 Oct 2026. This round reviews the one commit after eb6355f (diff below):
- client/ui/screen_read.gd:
  - draws_itself(): any canvas item whose script (or a base script) has its own _draw now has the EVERYWHERE rectangle, checked before the class cases, so it covers the whole screen (Claude F1, Kimi r9 note 1). No shipped script defines _draw.
  - Line2D: grown by half its width times a reach. With a sharp joint and a corner (3 or more points, or closed), reach = max(1 / cos(min(sharp_limit, PI) / 2), sharp_limit), with the cosine floored at 0.01. Where width_curve is set, reach is multiplied by max(1, width_curve.max_value) (Kimi r9 note 2). A straight 2-point line keeps half its width.
  - drawn_after() and z_of(): within one canvas layer, an item with a higher z index (summed up the parents while z_as_relative) draws over. Equal z falls back to tree order (Claude F2).
  - SILENT_2D adds NavigationLink2D, ParallaxLayer, PinJoint2D, GrooveJoint2D, DampedSpringJoint2D and PhysicalBone2D, which draw nothing without a script (Claude F3).
- client/tests/test_l2_claim.gd adds:
  - a 40 px Line2D whose sharp corner is 25 px above the text, which must cover;
  - a zero-size Control drawing round itself, which must cover;
  - a PinJoint2D over the text, which must not cover;
  - a ColorRect earlier in the panel's own layer, under the text at z 0 and covering it at z 100.
- Not changed: a transparent ScrollContainer and a TouchScreenButton with no texture still count as covers. Both are fail-safe and none is shipped.
- The commit also adds the round 9 receipts and HANDOFF notes (docs only).

Evidence the author ran on this code (you cannot rerun it):
- gdUnit L2 suite: 7 of 7.
- claim_audit with controls: PASS, 26 controls caught, the untouched world clean.
- 27 mutants, each switching off one check from rounds 8 to 10: each turned the tests or the audit red.
- donectl verify on ae273b0, including the filmed L2 run (C10) and L1 runs (C5, C8): PASS, 12 of 12 PROVEN. (Kimi and MiniMax were sent this brief with the placeholder "VERIFY_RESULT" here; the result was filled in afterwards.)

Check:
1. Does each change close its note? Name any input that still passes wrongly.
2. Does any change weaken an earlier guarantee, or make a correctly drawn card, label or piece read as hidden in the real scenes? For example: a shipped control whose script has _draw, a z index the shipped HUD or panel sets, or a sharp-limit reach far larger than the line draws.
3. Scope: anything beyond these notes?

Describe each finding as a plain test case: input, expected, actual, file and line. Number the findings and tag each BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <the head named in the run facts>`.
