Reviewer: Claude (reviewer subagent with a shell, this session), 19/10/2026. Reviewed head ccc906cf044917372a4926df118b345bbaaaa721. Report relayed below.

Review of ccc906c (rw/l2-claim). 0 BLOCKING, 1 NOTE. Runs used copies in the scratchpad and the reviewer's own scratch projects. git status --short afterwards: only " M .claude/settings.json" and "?? docs/session-handoffs/handoff-20261018-r7-session-a-worktree.md".

1. Closure of F2, F4, F5.
- F2 (label_settings colour alpha 0 and max_lines_visible 0 on a panel label, claim_panel.gd:176-180): gdUnit test_l2_claim.gd on ccc906c 7 of 7, exit 0. A copy with claim_panel.gd and claim_site.gd restored from 2ec86d0 fails the card test with "Cost: AUD 1,850" shown (test_l2_claim.gd:157), two tests failing, exit 100.
- F4 (mesh transparency, distance culling, render layer, claim_audit.gd:149): mutants on piece_13's mesh caught for transparency 1.0 and 0.5, visibility_range_end 0.1, visibility_range_begin 50, layers 0, 2 and 3, and visible=false. The --control run shows 21 controls caught.
- F5 (label drawing settings and scale, claim_audit.gd:219-225 and claim_site.gd:250-252): no_depth_test=false and scale 0.1 caught by the audit; the scale 0.1 read-back is covered by the new gdUnit test.

2. False failures in the real scenes: none.
- claim_audit.gd -- --control: CLAIM AUDIT: PASS, exit 0, the untouched world clean after all controls.
- tools/run_level.py client/harness/runs/l2-claim.json: LEVEL RUN: PASS, exit 0.
- tools/run_level.py client/harness/runs/l1-home-base.json: LEVEL RUN: PASS, exit 0.
- tools/check_l2_values.py --control, tools/check_kit.py --control and tools/check_types.py: all exit 0.
- The _outline change multiplies by a scale of 1 in the shipped scenes, so it changes nothing there.

Kimi round 7 note 1 is false. Headed 4.7.2 scene, theme font_color white: a Label with label_settings.font_color alpha 0 drew 0 white pixels, against 4462 for the plain label and 4462 for label_settings colour alpha 1. max_lines_visible=0 also drew 0. Godot draws nothing with an alpha 0 settings colour, so the new check reads hidden text as hidden.

3. Weakened or out of scope: nothing weakened, nothing beyond the three notes.

N1 (NOTE). The label check compares a fixed property list, so hiding properties outside it still pass.
- Input: get_node("zone_lounge-wall") with material_override = StandardMaterial3D.new(), or custom_aabb = AABB((100,100,100),(1,1,1)), or shaded = true.
- Expected: an audit finding. Actual: no finding. In a headed 3D render these drew 0 white pixels, against 7280 for the base label.
- Same gap on a mesh: custom_aabb or extra_cull_margin on a piece; also label shaded, render_priority and geometry_material_override.
- Where: LABEL_SETTINGS at claim_audit.gd:32 and the mesh check at claim_audit.gd:149.
- NOTE because no shipped scene sets these properties. Fix when convenient by comparing every Label3D property against the fresh label.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: ccc906cf044917372a4926df118b345bbaaaa721
