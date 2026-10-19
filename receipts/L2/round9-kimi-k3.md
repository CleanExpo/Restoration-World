Reviewer: openrouter/moonshotai/kimi-k3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff bdbad47b258af94fb36087335fe34d704c15a973..eb6355f3c7acf7c95582f4def28331a90ddd9dc7, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..eb6355f3c7acf7c95582f4def28331a90ddd9dc7 (receipts, logs, binaries excluded); usage {"prompt_tokens": 46984, "completion_tokens": 9753, "total_tokens": 56737, "cost": 0.4308705, "is_byok": false, "prompt_tokens_details": {"cached_tokens": 0, "cache_write_tokens": 0, "audio_tokens": 0, "video_tokens": 0}, "cost_details": {"upstream_inference_cost": 0.4308705, "upstream_inference_prompt_cost": 0.211428, "upstream_inference_completions_cost": 0.2194425}, "completion_tokens_details": {"reasoning_tokens": 8597, "image_tokens": 0, "audio_tokens": 0}}

## Round 9 review — eb6355f

**Limits of this review:** I could not run gdUnit, claim_audit, the mutant suite, or donectl, and could not render anything. Engine semantics (Rect2.intersects on zero-area rects, LabelSettings vs theme font size, Line2D joint geometry, TouchScreenButton being a Node2D) are assessed from Godot 4.x knowledge, not measured. The author's run evidence (7/7, audit PASS, 23 mutants red, verify 12/12) is taken as reported.

### 1. Does each change close its note?

- **Kimi note 1 (TouchScreenButton):** Closed. It is a Node2D; removed from SILENT_2D, so `paints_2d()` returns true (screen_read.gd:117, 128-131). `local_rect()` falls through to EVERYWHERE (screen_read.gd:98), so it covers conservatively — over-cover, the safe direction. Test added.
- **Kimi note 3 (material_overlay on zone label):** Closed. `_culled()` now includes `label.material_overlay != null` (claim_site.gd:250). No real label sets an overlay, and the audit's stored-property sweep against a fresh label already covers `material_overlay`, so scene and audit agree. Test added.
- **Kimi note 4 (zero-area cover):** Closed for the reported case. `overlaps()` guards with `has_area()` (screen_read.gd:205-208), used by `covered()` (screen_read.gd:193) and `_label_shown()` (claim_site.gd:235). A 0 px wide ColorRect genuinely paints zero pixels, so the guard is correct, not just convenient. Empty-AnimatedSprite2D test added. See finding 1 for the residual hole.
- **Kimi note 5 (Line2D width):** Closed for straight segments. `grow(ln.width / 2.0)` (screen_read.gd:78) is exact for the sides and for round/square caps with default LINE_CAP_NONE; the 10 px line 8 px above the text correctly no longer covers, and the on-text line still does. See finding 2 for the residual.
- **MiniMax note 1 (camera mask):** Closed. `site._cam.cull_mask = 0xFFFFF` restores the Camera3D default after the layer case (test_l2_claim.gd), and every later knob is reset before the final `shown` assertion.
- **Kimi note 2 (not changed):** The rebuttal is plausible. In Godot 4, a Label with `label_settings` set ignores the theme font/size, so `_text_width()` reading `ls.font_size` (claim_panel.gd) matches engine behaviour; the author's pixel measurements (271 = 271 vs 366) are decisive if accurate. I cannot re-measure; accepting as NOTE-free.

### 2. Weakened guarantees / false "hidden" in real scenes

No shipped-scene regression found: no TouchScreenButton, Line2D, zero-area painter, or material_overlay exists in home base or claim site, so nothing correctly drawn now reads as hidden. The EVERYWHERE rect still has area and still covers. Two residual wrong-pass inputs, both adversarial-only:

**Finding 1 — NOTE.** Input: a scripted Control with `size = (0,0)` and `_draw(): draw_rect(Rect2(-200,-200,400,400), Color.WHITE)`, placed over the boundary label in a CanvasLayer at layer 50. Expected: `panel.displayed().options[3].boundary == ""`. Actual: the label reads as shown, because `screen_rect()` has no area and `overlaps()` returns false (client/ui/screen_read.gd:193, 205-208). Before this commit the zero-size rect inside the label intersected and covered, so the `has_area()` guard opens this one narrow case (Node2D scripted painters still get EVERYWHERE; the asymmetry for scripted Controls predates the commit, this widens it to zero-size). No shipped scene contains such a node; suggest counting zero-area painters that carry a script as covering.

**Finding 2 — NOTE.** Input: a Line2D, width 40, default sharp (miter) joint, two segments meeting at ~20° with the corner 25 px outside a label's rect, in a higher layer. Expected: label reads "" — the miter tip reaches ~`(w/2)/sin(10°)` ≈ 115 px from the corner and overlaps the text. Actual: label reads as shown, since the rect is grown only `width/2` = 20 px (client/ui/screen_read.gd:76-78). The same applies to a `width_curve` with values > 1. The old `grow(width)` was equally unbounded for acute angles, so this is a tightened approximation, not a new hole class; no Line2D ships in the real scenes.

### 3. Scope

The commit touches only the three code files named in the notes plus docs (HANDOFF entry, archived R8 brief). Nothing beyond the round 8 notes.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: eb6355f3c7acf7c95582f4def28331a90ddd9dc7