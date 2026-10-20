Reviewer: Claude (reviewer subagent with a shell, this session), 19/10/2026. Reviewed head ffcd5067bcdc4c496289106c9871e9ecfcbf32d7. Report relayed verbatim below.

REVIEW of ffcd5067 (rw/l2-claim). No BLOCKING finding; seven NOTEs. Source files never edited; all mutants ran from copies/scripts under %TEMP%/r4scratch/; git status --short after: only " M .claude/settings.json" and "?? docs/session-handoffs/handoff-20261018-r7-session-a-worktree.md".

Ran (all exit 0): check_types.py "TYPES CURRENT"; check_l2_values.py --control (control caught, PASS); check_kit.py --control PASS; claim_audit.gd -- --control CLAIM AUDIT PASS (4 new placement/prop controls caught, e.g. "piece_13: placed at (3,0,3) ... declares (3,0,2)"); gdUnit test_l2_claim.gd 6/6; filmed run run_level.py l2-claim.json --out %TEMP%/r4rev: LEVEL RUN PASS (22 controls PASS; C10/C11 controls and forged-effects refusal NEG-2a still in the run, so no earlier guarantee weakened).
Not run: phase4_check.py (forbidden; delete guard read: phase4_check.py:70-76 returns 2 on a non-empty folder without the marker; receipts/phase4/.phase4-out committed so the default --out still works); the author's unit-test mutants; headed Godot.

MiniMax claims: F-18 FALSE: the a7babda..ffcd506 diff of client/core is empty; SCHEMA_SHA256 683c92d2 came with c2b7465 (git log -S), outside the round-4 diff (MiniMax read the wider diff); check_types.py exit 0; rw-service HEAD 99984f47. F-3 FALSE: in my claim-wide PNG zone-label lines sit about 28 px apart (y=264 vs y=292); all three labels read back shown at every checkpoint (run PASS); the size test measures about 34 px vs the 12 px floor. Caveat: it divides a height that includes outline_size 12, so it overstates a real line by about 20%; not material at this camera.

Findings:
1. NOTE. The new read-back still passes wrongly on: CanvasLayer.offset = (5000,0) (claim_panel.gd:171; get_global_rect ignores the layer offset); label.visible_ratio = 0; a font_color override with alpha 0; a cover that is a Polygon2D, Sprite2D, RichTextLabel, ProgressBar or LineEdit (screen_read.gd:25-28 whitelist). Caught correctly: a ColorRect under a zero-size root in a higher layer, a zero-alpha ColorRect, a ColorRect in a lower layer. None is in the app today. (mut_panel.gd via --script)
2. NOTE. The placement audit misses: delete piece_13, hide piece_13, hide prop_0, delete prop_2, move the child MeshInstance of piece_13 or prop_0 by 1 m, lift a zone label 5 m: findings=0 each. claim_audit.gd:130-134 compares only the top node's transform and nothing counts the declared pieces. The two added controls are caught; the gap predates the round.
3. NOTE. The zone-label opacity, size and cover checks (claim_site.gd:219-227) have no test and no control. Hand mutants: faded, font_size 4, pixel_size 0.0005 and a deep ColorRect cover all read "". A dark text colour reads as shown.
4. NOTE. check_l2_values.py compares label, wet area and progress against one replay path; its control mutates only after[...]. A service zone reorder is caught only through RWTypes.ZONEID_ALL (the types check). Acceptable.
5. NOTE. Row reuse is safe: options changed (1 row, right label, chosen, consequence); chosen/consequence cleared ("Chosen: -", "Consequence: -"); one cost changed (new cost shown); all fields retexted every call. Residual: a harness-forged label now persists across refreshes instead of being healed (stricter, not weaker).
6. NOTE. world.show_view() (world.gd:76-83) already called _client.refresh(); the added level.refresh() is a second read and masks nothing new; layout finishes before the camera move.
7. NOTE. Look (own PNGs %TEMP%/r4rev/checkpoints/): washing machine a tiny white box behind the laundry wall at claim-wide, absent in zone-close and consequence; no water, tide line or standing water; wet carpet a dark grey slab turning tan; dehumidifier and air movers outside on the yard slab, unchanged before and after the decision; no roof, labels float over walls; laundry tiles not made out at claim-wide; the bottom-left business panel covers the house's lower-left corner; "dried 100%" instantly after the decision; the HUD shows "Stage: briefing" and reputation 0 while the claim is decided.

Nothing found breaks RUL-2a or display-equals-service at the checkpoints.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: ffcd5067bcdc4c496289106c9871e9ecfcbf32d7
