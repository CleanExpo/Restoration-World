# L2 review brief, round 7 (final head)

You are an independent reviewer of level L2, the technician claim, in a Godot 4.7.2 client with a TypeScript service that holds every rule. The approved check list is docs/checks/L2-exact-checks.md. The service did not change (rw-service head 99984f47).

Round 6 on 2ec86d0: MiniMax-M3, Kimi K3 and a Claude reviewer with a shell all said CLEARED FOR USE (0 blocking). The Claude reviewer proved by a headed render that Kimi's round 6 note 3 (label offset y mirrored) is wrong. This round reviews the one commit after 2ec86d0 (diff below), which answers the Claude reviewer's notes F2, F4 and F5:
- client/ui/claim_panel.gd _shown(): also "" when max_lines_visible != -1 or lines_skipped != 0; the font colour alpha comes from label_settings when it is set, else from the theme.
- client/harness/claim_audit.gd: a mesh that is see-through (transparency != 0), distance-culled (visibility_range_begin/end != 0) or not on render layer 1 is a finding; a zone label whose drawing settings (billboard, no_depth_test, font_size, pixel_size, outline_size, modulate, outline_modulate, transparency, visible, layers, visibility range, font, double_sided, alpha_cut, texture_filter, fixed_size) differ from a label of a fresh build_world() is a finding, and so is a scaled or turned label; three new controls (21 in all).
- client/levels/l2_claim_site/claim_site.gd _outline(): the measured size is multiplied by the label's own scale.
- client/tests/test_l2_claim.gd: a see-through label_settings colour, max_lines_visible 0, and a zone label at scale 0.1 each read "".
Left as follow-ups (not in the shipped scenes): a real sub-window's position in screen rectangles; Line2D, AnimatedSprite2D, MeshInstance2D, particles and custom _draw Node2Ds as covers; an inverted Polygon2D; stacking between two sub-windows; the yard bounds written in two files.

Evidence the author ran on this commit (you cannot rerun it): gdUnit L2 suite 7 of 7; claim_audit with controls PASS, the three new controls caught and the untouched world still clean; three mutants (max lines, label_settings colour, label scale each switched off) each turned the tests red; the filmed L2 run PASS.

Check: 1. Does each change close its note? Name any input that still passes wrongly. 2. Does any change weaken an earlier guarantee or make a correctly drawn card, label or piece read as hidden or fail the audit in the real scenes (for example a label property that legitimately differs between the fresh label and a drawn one)? 3. Scope: anything beyond these notes?

Describe each finding as a plain test case: input, expected, actual, file and line. Number the findings and tag each BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <the head named in the run facts>`.
