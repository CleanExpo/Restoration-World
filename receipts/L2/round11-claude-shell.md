Reviewer: Claude (reviewer subagent with a shell, this session), 19/10/2026. Reviewed head 89ccc331ee97d51c5d0ab3fd51c69fac372ffa22. Report relayed below.

Round 11 Claude-lane review of 89ccc33. One BLOCKING finding: the draw-signal fix covers Controls but not Node2D. Notes 2, 3, 4 and Kimi r10 notes 2 and 3 closed. Kimi r10 note 1 rightly rejected on z, but a different cover-order gap (finding 3) is open. No shipped scene has a script, draw connection, z index or plain-Node parent on a painted item.

Trees: copy A (r11rev) = git archive 89ccc33 client tools docs/checks; screen_read.gd byte-identical to git show 89ccc33 (cmp exit 0). Copy B (r11inst) = A with print instrumentation in screen_read.gd only, used only for the "no shipped node" scans. The repo was not touched. Every Godot run wrapped in timeout.

Commands and exit codes:
1. G --headless --path client --import (A): 0.
2. gdUnit test_l2_claim.gd (A): 0; 7 cases, 0 errors, 0 failures, 0 skipped.
3. claim_audit.gd -- --control (A): 0; CLAIM AUDIT: PASS, aftermath clean.
4. claim_audit.gd (A): 0; PASS, 6 zone states, 3148 triangles.
5. python -I tools/run_level.py client/harness/runs/l2-claim.json (A): 0; LEVEL RUN: PASS, 23 PASS lines.
6. python -I tools/run_level.py client/harness/runs/l1-home-base.json (A): 0; LEVEL RUN: PASS, 16 PASS lines.
7. pa.gd, pb.gd headed (Vulkan GTX 1050) (A): 0; all 16 pa cases match; every pb Line2D case covers.
8. pe.gd: 640 renders, sharp_limit 0/0.2/0.5/1/1.5/2/3/5, angles 175 to 2 degrees, 4 rotations, open and closed, against screen_rect (A): 0; 0 under-reach.
9. pe_ctl.gd: same sweep with a half-width-only rect (control) (A): 0; 89 of 640 under-reach, so the sweep can fail.
10. pf.gd: sharp_limit 8, 10, 100 (A): 0; 0 of 240 under-reach.
11. pg.gd: 192 box-cap and round-cap lines (2 and 3 points, 24 rotations, widths 4 and 40) (A): 0; 0 under-reach.
12. ph.gd, pi.gd, pj.gd: headed cover and z probes, red and white pixel counts in the label's rect against RWClaimPanel._shown (A): 0.
13. films 5 and 6 and gdUnit rerun (B): 0; INST_DRAWS_ITSELF fired 0 times in the L2 film and 0 in the L1 film, and fired for the test's own drawers in gdUnit (the instrument works).
14. L2 film with a print at the top of painted() (B): 0; 136 calls; no painted item had a plain-Node parent or a non-zero z index.

Closure:
1. Round 10 finding 1 closed for Controls: zero-size Control drawing on NOTIFICATION_DRAW after the label: 4284 red px, white 0, _shown "" (A1); zero-size Control on its draw signal: same (A2); sized 10x10 Control far away drawing onto the label, by NOTIFICATION_DRAW or draw signal: both "" (A3, A3b); the same nodes earlier in the tree: 3464 red, 499 white, text shown (A1e, A2e); a zero-size draw-signal Control in CanvasLayer 50: "" (A6); an empty Label with _draw: "" (K3); a Node2D with a NOTIFICATION_DRAW script: "" (A5).
2. Note 2 closed: diagonal 2-point box cap width 40, margins 0.3 px each side; 0 of 192 under-reach; a horizontal box cap over-reaches by 8.3 px (fail-safe).
3. Note 3 closed: 0 of 640 under-reach; widest rect/drawn ratio 1.53 at sharp_limit 0, 1.63 at 2, 1.76 at 3, 2.07 at 5; at 8, 10 and 100 it is 2.6, 3.0 and 22, and Godot does draw tips that long. sharp_limit pi no longer gives 100 half-widths.
4. Note 4 closed: label absolute z 4096 with an earlier cover at 3000 under a z 3000 parent: text shown, 3464 red, 499 white (N4); the same cover later: "", 4284 red (N4b).
5. Kimi r10 note 2 closed: label at absolute z -10 or relative -1 inside a red PanelContainer: "", white 0 (K2, K2b); label at absolute z 0 inside a PanelContainer at z 5: "" (K2e); a normal card with inherited z 5: shown, 499 white (K2c, K2d).
6. Kimi r10 note 1 rightly rejected on z; see finding 3. A cover under a plain Node does not inherit z from the canvas item above it. The same structure with z 0 everywhere draws over the label too (V0), so the cause is draw order, not z.

Findings:
1. BLOCKING. A script-less Node2D with a draw-signal connection covers but reads as not covering. Input: a host Control with a black ColorRect and a Label "Cost: AUD 1,850" at (300,300); a script-less Node2D at the label's position with draw.connect(func(): n.draw_rect(Rect2(-300,-300,700,700), Color.RED)), after the label (A4). Variant: a Node2D at (900,600) whose draw rect reaches the label (pj N2a). Expected "". Actual: red 4284, white 0, _shown "Cost: AUD 1,850". A7 (the same Node2D under a plain Node): same. Cause: paints_2d() (screen_read.gd:142-145) tests only SILENT_2D.has(class) and n.get_script() == null and never calls draws_itself(). Smallest fix: if draws_itself(n): return true in paints_2d after the visibility check. Not shipped.
2. NOTE. An ancestor whose z is above the label's reads as covering even with a CanvasLayer between them. Input: a red PanelContainer at z 3, 300x100, with a CanvasLayer (layer 5) child holding the label (K2f). Expected shown (the label is in a higher layer). Actual: red 3464, white 499 (label drawn on top), _shown "". covered() (screen_read.gd:218-221) compares z_of() without checking layers. A false hide introduced by cd90a19. Not shipped.
3. NOTE (pre-existing). A canvas item under a plain Node draws as a root-level item, ordered against its tree position wrongly in both directions. A: a plain Node earlier than the label holding a red ColorRect over it (V0): red 4284, white 0, _shown "Cost: AUD 1,850" (covered but reads shown); placing the plain Node first, before the black background, still draws red over everything (V1); K1 (the same cover under a z 100 parent) behaves like V0. B: the label under a plain Node, the red cover a later sibling in the host (V3): the label is drawn on top (white 499) but _shown "" (false hide). Not shipped.
4. NOTE (pre-existing). A script-less Panel whose stylebox has expand_margin draws far outside its rect: a 1x1 Panel at (900,600), StyleBoxFlat red, expand_margin_left 700, expand_margin_top 400 (pj B1far): red 4284, _shown "Cost: AUD 1,850". Not shipped (the shipped panel uses default styleboxes).
5. NOTE (by design, fail-safe): any CanvasItem with a script covers the whole screen; a script-less item with nothing drawn would also read as covering (not separately tested). No shipped control has one.

Scope: the code diff is screen_read.gd (+36/-15 net) and test_l2_claim.gd (+67); every hunk maps to the notes. False hides in the real scenes: none.

VERDICT: BLOCKED
REVIEWED-HEAD: 89ccc331ee97d51c5d0ab3fd51c69fac372ffa22
