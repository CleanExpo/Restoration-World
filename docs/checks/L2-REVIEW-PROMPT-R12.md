# L2 review brief, round 12 (final head)

You are an independent reviewer of level L2, the technician claim, in a Godot 4.7.2 client with a TypeScript service that holds every rule. The approved check list is docs/checks/L2-exact-checks.md. The service did not change (rw-service head 99984f47).

Round 11 on 89ccc33: MiniMax-M3 and Kimi K3 said CLEARED FOR USE (0 blocking). The Claude reviewer with a shell said BLOCKED on one finding: a script-less Node2D drawing from its draw signal read as not covering. paints_2d() never called draws_itself(), so the node was never counted as painting. Its headed renders found 0 under-reach in 640 sharp-corner lines and 192 capped lines. Codex is not run: its usage limit resets 25 Oct 2026. This round reviews the one commit after 89ccc33 (diff below). All changes are in client/ui/screen_read.gd unless named otherwise:

- **paints_2d():** a 2D node with a script or a draw connection paints, whatever its class (Claude 1).
- **covered(), ancestor case:** an ancestor's higher z covers the label only when both are in the same canvas layer or window, by canvas_of() (Claude 2, Kimi 3: a CanvasLayer between them draws the label apart).
- **covered(), same-layer case:** an item with a plain Node between it and its canvas layer (detached()) counts as possibly drawn over the label, whatever the tree order. Godot draws such an item as a root item of the canvas, outside tree order (Claude 3 input A).
- **local_rect() for a Control:** grown by style_reach(). That is the widest expand margin, plus the shadow of a StyleBoxFlat, over the styleboxes its class uses in the default theme. Each stylebox is resolved through get_theme_stylebox, so overrides count (Claude 4).
- **Line2D:**
  - the half-width is scaled by the width curve;
  - a sharp corner reaches max(1 / cos(min(sharp_limit, 1.5) / 2), sharp_limit) half-widths (unchanged);
  - a box cap now adds its two real corners: end + (d ± n) × half-width, with d the outgoing direction and n its normal. This replaces a flat sqrt(2) (Kimi 2).
- **client/tests/test_l2_claim.gd** adds:
  - a draw-signal Node2D, which must cover;
  - a 1 x 1 panel whose stylebox expands over the text, which must cover;
  - a cover under a plain Node earlier in the tree, which must cover;
  - a level box-capped line ending 25 px before the text, which must not cover;
  - a sharp_limit 3 corner 100 px above the text, which must not cover; this pins the corner reach, per Kimi 1;
  - a z 3 ColorRect holding a CanvasLayer 5 label, which must not cover.
- **Not changed:**
  - A separate script drawing into another item through RenderingServer cannot be seen from that item (Kimi 4).
  - A label under a plain Node may read hidden when it is drawn on top (Claude 3 input B). This is fail-safe.
- The commit also adds the round 11 receipts and HANDOFF notes (docs only).

Evidence the author ran on 23fdf49 (you cannot rerun it):
- gdUnit L2 suite: 7 of 7.
- claim_audit with controls: PASS, 26 controls caught, the untouched world clean.
- 40 mutants, each switching off one check from rounds 8 to 12: each turned the tests or the audit red.
- donectl verify on 23fdf49: PASS, 12 of 12 criteria PROVEN, including the filmed L2 run (C10) and the filmed L1 runs (C5, C8).

Check:
1. Does each change close its note? Name any input that still passes wrongly.
2. Does any change weaken an earlier guarantee, or make a correctly drawn card, label or piece read as hidden in the real scenes? Examples to look at: a default-theme stylebox with an expand margin or shadow on a shipped control near a label; a shipped painted item under a plain Node; style_reach on the label's own rectangle, which feeds the on-screen and clipping checks.
3. Scope: anything beyond these notes?

Describe each finding as a plain test case: input, expected, actual, file and line. Number the findings and tag each BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <the head named in the run facts>`.
