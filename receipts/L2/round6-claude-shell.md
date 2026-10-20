Reviewer: Claude (reviewer subagent with a shell, this session), 19/10/2026. Reviewed head 2ec86d0de29559c5b7e8ee005adfbeef233f40bb. Report relayed below.

Review of 2ec86d0 (rw/l2-claim). 0 BLOCKING, 6 NOTE. No source file was edited. Mutants ran from scripts and a copied audit under %TEMP%/r5rev/scr. git status --short afterwards: only " M .claude/settings.json" and "?? docs/session-handoffs/handoff-20261018-r7-session-a-worktree.md".

Ran, all exit 0: claim_audit.gd -- --control (CLAIM AUDIT PASS, 18 controls caught); gdUnit test_l2_claim.gd 7/7; check_l2_values.py --control PASS; check_kit.py --control PASS; check_types.py TYPES CURRENT; run_level.py l2-claim.json --out %TEMP%/r5rev/run (LEVEL RUN PASS, 22 controls PASS; the C10/C11 controls and the "effect value the service never sent" control are in it); run_level.py l1-home-base.json (LEVEL RUN PASS, so L1 on the same main scene still works). Not run: phase4_check, donectl, a real sub-window (headed embedded only).

1 (Q1, round 4 notes fixed). All now read "" or are caught: layer offset 5000; layer scale 0.1; visible_ratio 0; visible_characters 0; font_color alpha 0; self_modulate alpha 0; font_size 4; ColorRect, RichTextLabel, Panel, Polygon2D, Sprite2D, ProgressBar, LineEdit and ScrollContainer covers; a cover under a zero-size root; a cover on a moved layer; zone label faded, pixel_size .0005, font_size 4, offset x/y +-4000, hidden, deep ColorRect, Polygon2D and Sprite2D covers. A lower-layer cover and a hidden Polygon2D correctly still read.
1 (audit, round 4). Each gives findings=1: delete or hide piece_13; hide prop_0; delete prop_2; mesh moved 1 m inside piece_13, prop_0 or a yard slab; label lifted 5 m; label pixel offset (0,40); label moved 0.3 m; yard slab deleted, hidden or moved; extra piece or prop added; piece turned 0.5 degrees; world root scaled.
2 (Q2). No earlier guarantee weakened and no false hide. In the filmed run all three zone labels and every card line read back at the four checkpoints.
3 (Q3, label offset y). The code is right. Headed render (off.gd, Vulkan), camera pitched, billboard on, offset (0,+100): the drawn pixel centre y moved 300.0 to 269.0, up 31 px; _outline() centre y moved 300.0 to 269.19. Offset (0,-100): 330.5 vs 330.81. Offset (100,0): 430.5 vs 430.81. Direction and size agree to under 1 px. Kimi round 6 is wrong.
4 (Q4, look). Same as round 4: no roof, a washing machine like a white box in claim-wide, floating labels, a flat carpet, a grey yard slab ring; "Stage: briefing" in the HUD while the claim is decided. Nothing new reads as unreal.

Findings (all NOTE):
F1. Embedded sub-window (position = label position, visible, embedded=true) holding a ColorRect at local (0,0) over the cost label: expected "", actual "Cost: AUD 1,850". RWScreenRead.screen_rect (screen_read.gd:53) uses window-local coordinates, so a window's offset is ignored; a window far away with content at the label's coordinates would falsely cover.
F2. LabelSettings.font_color alpha 0 on a panel label: expected "", actual shown (claim_panel.gd:178 reads get_theme_color, which ignores label_settings). max_lines_visible = 0 also reads shown (claim_panel.gd:176).
F3. Line2D, AnimatedSprite2D, MeshInstance2D, or a Node2D with _draw in layer 50 over a panel label (Line2D also over a zone label): expected "", actual shown. screen_read.gd:73 lists only Sprite2D and Polygon2D.
F4. Audit mutants on piece_13's mesh: transparency=1, visibility_range_end=0.1, layers=0: expected a finding, actual findings=0. The hidden check (claim_audit.gd:112-120) tests visible only.
F5. Zone label with scale 0.1, billboard disabled, or no_depth_test=false: audit findings=0 and the read-back shows the text. no_depth_test=false matters because the round 3 fix for a wall hiding its own label depends on it. Pre-existing gap.
F6. Round 5 added no test for the sub-window position (F1) or for the new audit checks in the gdUnit file; the controls cover them.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 2ec86d0de29559c5b7e8ee005adfbeef233f40bb
