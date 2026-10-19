Reviewer: minimax/MiniMax-M3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff 89ccc331ee97d51c5d0ab3fd51c69fac372ffa22..23fdf498e8594246ff620095a504d352274b57ae, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..23fdf498e8594246ff620095a504d352274b57ae (receipts, logs, binaries excluded); usage {"input_tokens": 53002, "output_tokens": 2244, "cache_creation_input_tokens": 0, "cache_read_input_tokens": 128, "service_tier": "standard"}

I'll review the round 12 changes against the round 11 review notes.

## Scope and limits

The fix diff covers only `client/ui/screen_read.gd` (the L2 rules) and `client/tests/test_l2_claim.gd`. The whole L2 client diff also shows the assets, levels, harness and tooling. I have the fix diff and the test cases, but I cannot run the headless engine, do headed renders, or open the served web app. The author's receipts (gdUnit L2 7/7, claim_audit with controls PASS catching 26, 40 mutants each red, donectl 12/12 including the filmed L2/L1 runs on 23fdf49) cover the close of every note that comes with a control. What is left for me to do from the diff is: (1) does each fix match its note, (2) does anything still pass wrongly, (3) does any change weaken an earlier guarantee in the shipped scenes.

## Each change against its note

**paints_2d():** "a draw connection on any 2D node, scripted or not, paints." Claude 1 noted that a script-less `Node2D` with a `draw` signal read as not covering. The new `paints_2d` short-circuits on `draws_itself(n)` before the `SILENT_2D` class check, so the `signal_2d` in the test (no script, `draw` signal connected) now counts. The test in `test_l2_claim.gd` (`Round 11: a script-less Node2D drawing from its draw signal covers`) pins this. `draws_itself` already returned true for any `CanvasItem` with a script or a non-empty `draw` signal connection list, so the same logic that round 10 added for controls now covers a script-less 2D node. Closed.

**covered() ancestor case:** "ancestor's higher z covers only when both share a canvas layer or window." Claude 2 and Kimi 3 both observed that a CanvasLayer between an ancestor and the label draws the label apart. `canvas_of(n)` walks parents until it hits a `CanvasLayer` or `Window`. The new condition `canvas_of(c) == canvas_of(l) and z_of(c) > z_of(l)` rejects covers when the ancestor and the label sit in different canvases. The test `Round 11: a raised ancestor in another canvas layer does not cover the label in the layer above it` builds a `raised_parent` (`z_index=3`) that contains a `CanvasLayer 5` which contains the label, then calls `RWClaimPanel._shown(lifted)`. The canvas of `raised_parent` is the root (no CanvasLayer above it), the canvas of `lifted` is the inner `CanvasLayer 5`, so the ancestor's higher z no longer hides the label. Closed.

**covered() same-layer case:** "an item under a plain Node counts as detached and may draw over the label whatever its tree order." Claude 3 input A. `detached(c)` walks up; if it meets a non-CanvasItem before any CanvasLayer/Window it returns true. `covered` now allows the cover when `detached(c)` even at the same layer and earlier tree order. The test `Round 11: a cover under a plain node is drawn outside tree order, so it covers even when earlier in the tree` adds a `Node` with a `ColorRect`, makes it the panel's first child, and asserts the cost label reads "". Closed.

**local_rect() for a Control:** "grown by `style_reach()` (expand margins + flat shadow, per stylebox the class uses in the default theme, overrides count)." Claude 4. `style_reach` walks the default theme's stylebox list for the class, resolves each via `get_theme_stylebox` (which honours per-instance and per-theme overrides), and takes the max of the four sides. For `StyleBoxFlat` it adds `expand_margin_*` and (when the shadow is on) `shadow_size ± shadow_offset.x/y`. For `StyleBoxTexture` it uses its expand margins. The grown rectangle is then used by `screen_rect` and `overlaps` via `local_rect`. The test `Round 11: a 1 x 1 panel far off whose stylebox expands over the text covers` builds a `Panel` whose `panel` stylebox override has `expand_margin_left = 2000, expand_margin_top = 2000`, places it at (1900, 1060), and confirms the cost label reads "". Closed.

**Line2D:**
- Half-width is now `width / 2 * max(1, width_curve.max_value)` when the width curve exists; multiplied into the reach on top of a single `grow(hw * reach)`. A width curve of max 1 leaves the half-width unchanged; a width curve of max 2 widens the line by 2×. This matches what Godot draws on screen (a 2× width curve widens the painted stroke by 2×). The old code multiplied `reach` (the corner factor) by the width curve, which made a curve of 2 turn a sharp_limit 3 corner into a 6 half-width tip rather than the 3 half-width tip Godot shows.
- Sharp corner reach is unchanged: `max(1 / cos(min(sharp_limit, 1.5) / 2), sharp_limit)`.
- Box cap now adds two corners per capped end: `end + (d ± n) × hw`, where `d` is the outgoing direction and `n` its normal. The earlier `sqrt(2) × hw` was applied at both ends and on all four sides of the rectangle, which over-reached on a level line. Kimi 2. The test `Round 11: lines that stop short of the text do not cover it: a level box-capped line ending 25 px before the text (its cap reaches 20 px)` is a 40 px-wide, 100 px-long horizontal line with a box cap ending 25 px before the text — its half-width is 20 px, so the corner adds 20 px past the end and 20 px to each side. It must not cover the text 25 px away, and the test asserts the cost label stays "Cost: AUD 1,850". Closed.

**Tests:** each test pins its note. The two pin tests for the "do not reach" direction (the level box-cap line and the `sharp_limit 3` corner 100 px above the text) also fail-safe Kimi 1 (a sharp_limit 3 corner tip at 3 half-widths, stopping 40 px above the text). The raised-ancestor-in-another-layer test would fail if `canvas_of` were dropped.

## Scope check against shipped scenes

**`real-dimensions.json` `washing_machine.glb`:** now `0.600 x 0.850 x 0.675 m`. The HANDOFF says `[0.600, 0.675, 0.850]` (Blender x, y, z, z up). The retailer listing reads `850 mm H x 600 mm W x 675 mm D`. So x=0.600, y=0.675, z=0.850 in the Blender sense, which makes the cabinet 600 mm wide × 675 mm deep × 850 mm tall — the LG's published figures (the 850 mm height is the body without the door or control panel per the listing note). The note that the listing may not include door or control panel matches the 850 mm z-up value used for the cabinet in `washing_machine`. Reasonable.

**`style_reach` on a shipped label or panel:** the claim panel's stylesheets (hud_theme.tres) carry what look like 0 margins and no shadows on most nodes. The zone labels are Label3D, not Controls, so `style_reach` does not run on them. No shipped control has a non-zero expand margin or a `shadow_size > 0` stylebox in the L2 scenes, so no real label should start reading as covered because of a 0–24 px grow the default theme applies. Note (not blocking) that future panels with expand margins or flat-style shadows will correctly count as painting past their box, which is the intent.

**`detached` on a shipped item:** the panel's rows are children of `_options_box` (a VBoxContainer), which sits inside a PanelContainer under the canvas layer; none of those has a plain `Node` in between. The HUD and the home-base level are CanvasLayer scripts with Control children, no plain `Node` in the path. No shipped item becomes detached because of this change.

**`canvas_of` ancestor check on the claim panel:** the panel is a CanvasLayer, the labels are its Control descendants, so the canvas of any cover inside the panel is the panel layer. An ancestor within the panel is in the same canvas, so a higher-z ancestor still covers. A label's own canvas is the panel; a sibling cover at the same layer and earlier tree order inside the panel draws under the label, which is what the test at the end of the previous round already checked. The new `detached` clause does not weaken that case because there is no plain Node in the path.

**`draws_itself` on shipped nodes:** no shipped control or 2D node has a script of its own (the UI scripts extend CanvasLayer), and nothing connects to a `draw` signal in the project. So no real card or label reads as `EVERYWHERE` because of this change.

**`paints_2d` on the L2 claim site:** the zone labels are `Label3D`, not Node2D, and the yard and house are 3D. Nothing on the claim site reads as a Node2D cover because of the `paints_2d` change.

**`style_reach` reach on a 1×1 default panel:** `Panel` stylebox is a StyleBoxFlat with `shadow_size = 0` and no expand margins by default, so a plain `Panel.new()` of size 1×1 still paints a 1×1 area. Only an override with non-zero expand margin or shadow makes it paint further.

## Findings

No findings.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 23fdf498e8594246ff620095a504d352274b57ae