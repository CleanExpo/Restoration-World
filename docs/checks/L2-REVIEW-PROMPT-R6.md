# L2 review brief, round 6 (final head)

You are an independent reviewer of level L2, the technician claim, in a Godot 4.7.2 client with a TypeScript service that holds every rule. The approved check list is docs/checks/L2-exact-checks.md. The service did not change (rw-service head 99984f47).

Round 5 on e16a79d: MiniMax-M3 and Kimi K3 both said CLEARED FOR USE (0 blocking). This round reviews the commit that answers Kimi's round 5 notes 1, 3, 4 and 5 (diff e16a79d..head below):
- client/ui/screen_read.gd: a visible, non-transparent Sprite2D or Polygon2D counts as a cover, measured on screen; screen_rect() takes any CanvasItem; layer_of() returns WINDOW_LAYER plus the inner canvas layer for a node inside a sub-window (so a layer 0 inside a sub-window still ranks above every main-window layer).
- client/levels/l2_claim_site/claim_site.gd: a zone label's pixel offset moves its measured outline along the camera's right and up.
- client/harness/claim_audit.gd: every yard slab build_world lays is counted (a deleted slab is a finding); a zone label with a non-zero pixel offset is a finding; two new controls (18 in all).
- client/tests/test_l2_claim.gd: a Polygon2D cover in a higher layer; the sub-window draw order checked on nodes outside the tree (headless Godot cannot open a sub-window); a zone label pushed 4000 px by its offset reads "".
- Kimi note 2 (an empty RichTextLabel or a see-through Label counted as a cover) was left: it can only make text read as hidden, never the reverse.

Evidence the author ran on this commit (you cannot rerun it): gdUnit L2 suite 7 of 7; claim_audit with controls PASS, both new controls caught; three mutants (2D cover, sub-window order, label offset each switched off) each turned the tests red, files restored byte for byte; the filmed L2 run PASS.

Check: 1. Does each fix close its note? Name any input that still passes wrongly. 2. Does any change weaken an earlier guarantee (rules only in the service, display equals service at every checkpoint, the C10/C11 controls, the forged-effects refusal, L1 on the same main scene), or make a correctly drawn card or label read as hidden in the real scenes? 3. Scope: anything beyond these notes?

Describe each finding as a plain test case: input, expected, actual, file and line. Number the findings and tag each BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <the head named in the run facts>`.
