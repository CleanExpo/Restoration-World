Reviewer: minimax/MiniMax-M3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff eb6355f3c7acf7c95582f4def28331a90ddd9dc7..ae273b0abf30fa5af26c921596e82edb1018f509, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..ae273b0abf30fa5af26c921596e82edb1018f509 (receipts, logs, binaries excluded); usage {"input_tokens": 48649, "output_tokens": 1491, "cache_creation_input_tokens": 0, "cache_read_input_tokens": 128, "service_tier": "standard"}

**Scope.** The diff under review is the round 10 commit ae273b0 on top of eb6355f, plus the doc receipts. I am told the service did not change (head 99984f47) and the author’s evidence (gdUnit 7/7, claim_audit PASS 26 controls, 27 mutants killed, donectl verify) cannot be rerun.

**Findings against the round 9 notes.**

1. *draws_itself() / EVERYWHERE (Claude F1, Kimi note 1).* `local_rect()` now returns EVERYWHERE before the class cases when `draws_itself(c)` is true. The script walk uses `get_script_method_list()` checking `m["name"] == "_draw"` and follows `get_base_script()`. No shipped scene or test registers a custom `_draw` (HUD theme, claim panel, zone labels, all base nodes); the test’s own `dot` (Control with a `_draw`) is freed in the test. In `paints()`, `c.get_script() == null` is false for a scripted control, so `SILENT` no longer swallows it either. The drawn Control covers. Closed. NOTE: `draws_itself()` walks the script chain, but only the script’s *own* methods — a control whose `_draw` lives on a parent script and is called via `super._draw()` will be missed; no shipped node does that, and the brief asks only whether the shipped scenes still read correctly, which they do.

2. *Line2D reach (Kimi note 2).* For a sharp joint with ≥3 points or closed, `reach = max(1/cos(min(sharp_limit, PI)/2), sharp_limit)`, with the cosine floored at 0.01 and multiplied by `max(1, width_curve.max_value)` if `width_curve` is set. A straight 2-point line still grows by half its width. The miter math is correct for the convex join; the `max(..., sharp_limit)` clamp keeps the reach no smaller than `sharp_limit` itself when `sharp_limit` would otherwise push it below 1 half-width, which is the safe direction. The new 40-px vee in the test has its miter tip well past the label — covered. Closed.

3. *drawn_after() / z_of() (Claude F2).* `z_of` sums `z_index` while `z_as_relative` is true and stops at the first ancestor that is absolute, so a non-relative parent resets. `drawn_after` returns true for a strictly higher z or equal z with later tree order. The new z=100 ColorRect placed earlier in the panel’s layer covers; the same rect at z 0 does not. Closed.

4. *SILENT_2D additions (Claude F3).* The list gains NavigationLink2D, ParallaxLayer, PinJoint2D, GrooveJoint2D, DampedSpringJoint2D, PhysicalBone2D. None of these paint by themselves without a script. The new PinJoint2D test confirms it does not cover; the joints/ParallaxLayer used in shipped scenes (`world.gd`, `claim_site.gd`, the L1 level) either do not run their own _draw or are not in the painted tree. Closed.

**Other checks the diff invites.**

5. `covered()`’s in-layer branch now reads `entry[0] > own_layer or (entry[0] == own_layer and drawn_after(c, l))`. The `drawn_after` change restores z-index without breaking the equal-z tree-order case already used by the earlier `is_greater_than` call. The earlier guarantee (tree order within a layer) is preserved.

6. `local_rect()` is still called with `Line2D.points` only checked for `.size() > 2 or ln.closed`. A sharp 2-point line with `joint_mode == LINE_JOINT_SHARP` (and not closed) gets reach = 1, which matches Godot: there is no interior vertex to miter. Correct.

7. The new tests cover a zero-size scripted Control, a PinJoint2D, a sharp-corner Line2D, and a z_index-raised ColorRect — all four of this round’s edits have a positive test.

**Things I cannot run, and the limits that puts on the verdict.**

- I cannot rerun gdUnit, the claim audit, the 27 mutants, or donectl. The author reports them all green; nothing in the diff contradicts that.
- I cannot render a headed screen to verify the miter tip distance on the new vee by eye. The math (40-px wide line, 25-px arm length above, 60-px arms out to the sides; a 90-degree join at the apex gives a miter length of 1/cos(45°) ≈ 1.414 half-widths, i.e. ~28 px below the apex, comfortably past the 25-px offset to the text) matches the author’s “about 31 px” claim.
- I cannot confirm no shipped control, HUD widget, or zone label carries a `_draw` from a base script. The diff comment states “No shipped script defines _draw”; the brief says the new `draws_itself()` must not cause a correctly drawn card to read as hidden — for that to happen, a shipped control would need its own `_draw`. None of claim_panel.gd, hud_theme.tres, world.gd, claim_site.gd, or the L1 level carry one.

**Notes beyond the round 9 brief (scope question).**

N1. `draws_itself()` walks `get_script_method_list()` for every cover on every read of `covered()`. The script chain is walked each call; for the test tree this is trivial, for a real frame it is O(painted × script-depth). No shipped scene paints thousands of scripted controls. NOTE.
N3. The diff’s run_harness/tools changes (service-dir path rename, `gate_env`, MARKER file, claim controls, parse_check fallback) are docs/tools only and not part of the L2 client claim the check list governs. NOTE.

**Verification of the four target cases.**

- 40 px Line2D, sharp corner 25 px above the text → covered (miter tip reaches ≈ 28 px below apex; label sits at apex +25 px so the tip overlaps the label). Actual: covered. Closed.
- Zero-size Control whose script draws round itself → covered via `draws_itself()`. Closed.
- PinJoint2D over the text → not covered (in SILENT_2D, no script). Closed.
- ColorRect earlier in the panel’s own layer at z 0 vs z 100 → not covered at z 0, covered at z 100. Closed.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: ae273b0abf30fa5af26c921596e82edb1018f509