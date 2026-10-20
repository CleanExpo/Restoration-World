Reviewer: openrouter/moonshotai/kimi-k3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff ccc906cf044917372a4926df118b345bbaaaa721..bdbad47b258af94fb36087335fe34d704c15a973, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..bdbad47b258af94fb36087335fe34d704c15a973 (receipts, logs, binaries excluded); usage {"prompt_tokens": 52374, "completion_tokens": 24301, "total_tokens": 76675, "cost": 0.44339145, "is_byok": false, "prompt_tokens_details": {"cached_tokens": 0, "cache_write_tokens": 0, "audio_tokens": 0, "video_tokens": 0}, "cost_details": {"upstream_inference_cost": 0.44339145, "upstream_inference_prompt_cost": 0.1335537, "upstream_inference_completions_cost": 0.30983775}, "completion_tokens_details": {"reasoning_tokens": 22349, "image_tokens": 0, "audio_tokens": 0}}

# L2 round 8 review — static review of ccc906c..bdbad47

**Limits of this review (no shell, no images):** I could not rerun the claim audit, the gdUnit suite, the mutants, or the filmed runs; the PASS/caught/red results are the author's stated evidence taken on trust. I could not verify engine facts from a running 4.7.2 — notably that `Node.name` carries no `PROPERTY_USAGE_STORAGE` bit (if it did, the new property loop would flag every zone label and the author's "untouched world clean" evidence would be impossible, so the evidence itself corroborates it), and defaults I rely on below (`clip_contents=false`, `text_overrun_behavior=OVERRUN_NO_TRIMMING`, `canvas_cull_mask=1`, `visibility_layer=1`, `cast_shadow=ON`, `custom_aabb=AABB()`). Everything else is read from the diffs.

## Question 1 — does each change close its note?

- **Claude r7 N1 / Kimi r7 note 5 (fixed label-setting list):** closed. The loop over `get_property_list()` filtered by `PROPERTY_USAGE_STORAGE` minus `["text", "transform"]` is a strict superset of the old 17-name list; place and scale have their own checks (origin vs `ZONE_ANCHORS`, basis identity), and `offset` is still separately pinned to zero. Between two labels of one `build_world()` the only stored properties that legitimately differ are name/position/text, so the untouched world stays clean — consistent with the stated evidence. Controls for `material_override`, `custom_aabb`, `horizontal_alignment` are planted and named.
- **Kimi r7 note 2 (shadow-only / custom_aabb mesh):** closed; both the audit (`cast_shadow == SHADOWS_ONLY or custom_aabb != AABB()`) and two controls exist. `SHADOW_CASTING_SETTING_OFF`/double-sided still pass, correctly (they draw).
- **Kimi r6 note 5 (yard bounds in two files):** closed; `yard_cells()` is the single list and the audit's expected names are byte-identical to `build_world()`'s (`yard_%d_%d` of `cell + 3`). 44 slabs either way.
- **Kimi r7 note 4 (render layers / panel canvas cull mask):** closed. `_culled` uses `(label.layers & cam.cull_mask) == 0`; the panel uses `(l.visibility_layer & l.get_viewport().canvas_cull_mask) == 0`. Shipped defaults (1 & 1, 1 & all-layers camera mask) pass.
- **Kimi r7 note 3 (clipped/trimmed panel text):** closed, conservatively: any clipping ancestor or window that doesn't enclose the rect, and `clip_text`/trimming with hidden lines or an unwrapped line wider than the box, reads `""`. Shipped labels have `clip_text=false` and `OVERRUN_NO_TRIMMING`, so the branch never fires in the real scene.
- **Claude r6 F1 (sub-window position):** closed; `window_offset` sums ancestor `Window.position`s and correctly stops before the root window (loop guard `p.get_parent() != null`), matching the test's (310, 220).
- **Claude r6 F3 (all painters cover; unknown painter = whole screen):** closed, fail-safe (`EVERYWHERE` rect).
- **Kimi r6 note 2 (inverted Polygon2D):** closed (hole bounds grown by `invert_border`; over-covers inside the hole, fail-safe).
- **Kimi r6 note 4 (sibling sub-window stacking):** closed conservatively — either sibling may cover the other; child over parent; parent never over child; main window never over a sub-window. Semantics match the test.

**Residual inputs that still pass wrongly** (all synthetic-only; none reachable in the shipped scenes): see findings 1, 3, 4 below.

## Question 2 — weakened guarantees / false "hidden" readings in the real scenes

- The `get_viewport()` → `get_tree().root` switch in `_shown` is neutral for main-window labels (same rect at (0,0)) and correct once rects carry window offsets. No shipped sub-windows exist.
- `clipped()` is false for the shipped panel (PanelContainer/VBoxContainer/HFlowContainer default `clip_contents=false`; no ScrollContainer since round 3). The filmed L2/L1 PASSes on this code corroborate.
- `painted()` gains all painting Node2Ds; the shipped L1/L2 trees contain no Node2D painters, so no new false covers. `_culled`, the cull-mask and clip branches all sit on engine defaults in the shipped scenes. The audit keeps `layers == 1` for meshes (unchanged, deliberate).
- Two over-conservative edges that can read a *correctly drawn* value as hidden exist but only with nodes the shipped scenes don't have (findings 2 and 5); both fail safe.

## Question 3 — scope

The code diff touches exactly the five files the brief lists; the rest is HANDOFF and the archived R7 brief. Nothing beyond the notes.

## Findings

1. **NOTE** — Input: a visible `TouchScreenButton` (no script, `visibility_mode` default ALWAYS) with a 40×40 `texture_normal`, placed in a layer-50 CanvasLayer over the decision card's boundary label. Expected: `paints_2d` true → boundary reads `""` (the node paints its texture without any script). Actual: `"TouchScreenButton"` is in `SILENT_2D`, so it is treated as drawing nothing and the label reads as shown. File: `client/ui/screen_read.gd`, `SILENT_2D` const (~line 122). The class list claims "draw nothing without a script"; TouchScreenButton does. Not reachable in the shipped scenes (no TouchScreenButton), so fail-open only for synthetic trees.

2. **NOTE** — Input: a `Label` with `label_settings` set for colour only (`font == null`), theme font size 22, `clip_text = true`, `autowrap_mode = AUTOWRAP_OFF`, text whose true width at 22 pt exceeds `size.x` while its width at 16 pt (`LabelSettings.font_size` default) does not. Expected: `""` (text wider than its box, clipped). Actual: `_text_width` measures with the theme font but `label_settings.font_size` (16), underestimates, and returns the text. File: `client/ui/claim_panel.gd`, `_text_width` (~line 202). Synthetic only; the shipped panel sets neither `clip_text` nor trimming, so the branch never runs.

3. **NOTE** — Input: a zone label with an opaque `material_overlay` (audit already rejects `material_override`; `_culled` checks only `material_override`). Expected: read-back `""` (the overlay can replace the text's appearance). Actual: `_label_shown` returns the text. File: `client/levels/l2_claim_site/claim_site.gd`, `_culled` (~line 245). Fail-open in the read-back only; the audit's stored-property loop already refuses any shipped label with `material_overlay != null`, so the shipped scene cannot reach it.

4. **NOTE** — Input: an `AnimatedSprite2D` with `sprite_frames == null` (or unknown animation) whose origin sits strictly inside a value's rect in a higher layer. Expected: no cover (its `local_rect` is `Rect2()`, it draws nothing). Actual: `Rect2.intersects` with a zero-area rect whose position is strictly inside returns true, so the value reads `""`. File: `client/ui/screen_read.gd`, `local_rect` AnimatedSprite2D branch (~line 78) meeting `covered()` (~line 196). Over-conservative (fails safe), synthetic only.

5. **NOTE** — Input: a `Line2D` of width 10 whose stroke edge passes 4 px from (not over) a value's rect. Expected: no cover (a line extends `width/2` each side). Actual: `_bounds(...).grow(ln.width)` grows by the full width on both sides, doubling the stroke's footprint, value reads `""`. File: `client/ui/screen_read.gd`, `local_rect` Line2D branch (~line 75). Over-conservative, fails safe, no Line2D in the shipped scenes.

None of findings 1–5 is reachable in the shipped L1/L2 scenes, each fails safe or is gated by the audit, and the stated evidence (26 controls caught, untouched world clean, 7/7 gdUnit, 19 mutants red, both filmed runs PASS) is consistent with the diff as read.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: bdbad47b258af94fb36087335fe34d704c15a973