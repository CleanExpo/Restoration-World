Reviewer: openrouter/moonshotai/kimi-k3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff 89ccc331ee97d51c5d0ab3fd51c69fac372ffa22..23fdf498e8594246ff620095a504d352274b57ae, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..23fdf498e8594246ff620095a504d352274b57ae (receipts, logs, binaries excluded); usage {"prompt_tokens": 52498, "completion_tokens": 22109, "total_tokens": 74607, "cost": 0.1083254, "is_byok": false, "prompt_tokens_details": {"cached_tokens": 0, "cache_write_tokens": 0, "audio_tokens": 0, "video_tokens": 0}, "cost_details": {"upstream_inference_cost": 0.1083254, "upstream_inference_prompt_cost": 0.0419984, "upstream_inference_completions_cost": 0.066327}, "completion_tokens_details": {"reasoning_tokens": 20631, "image_tokens": 0, "audio_tokens": 0}}

# L2 review, round 12 — head 23fdf49

**What I cannot check:** I cannot run Godot, gdUnit, the audit or the mutants, and I cannot view the filmed frames. The engine-behavior claims (detached items drawn as root items of the canvas, box-cap rectangle geometry, shadow drawn around the expanded stylebox rect, `Curve.max_value` semantics) are verified only for internal consistency against the code and the cited 4.7.2 measurements. The gdUnit 7/7, audit PASS, 40-mutant and donectl 12/12 results are taken as reported. Everything else below is from static reading of the diff.

## Check 1 — does each change close its note?

- **paints_2d() (Claude 1):** closed. Old code required a script to rescue a SILENT_2D class; new code rescues any class via `draws_itself()` (script *or* draw connection), and `local_rect()` returns EVERYWHERE for such a node. The round-12 test (script-less Node2D + draw connection) pins it. Strictly widens coverage; nothing that painted before stops painting.
- **Ancestor z, same canvas only (Claude 2, Kimi 3):** closed for the reported case — `canvas_of()` correctly walks to the nearest CanvasLayer/Window, the test (z-3 ColorRect, CanvasLayer-5 label) pins the new behavior, and the round-10 guarantee (label sunk below its own card by absolute z reads "") is preserved because card and label share the panel's CanvasLayer. One residual input passes wrongly: see finding 1.
- **detached() same-layer case (Claude 3 input A):** closed; the test (ColorRect under a plain Node moved to child 0 of the panel) pins it. The round-9 guarantee (earlier sibling under the text does not cover) survives because that sibling is not detached. Fail-safe direction only.
- **style_reach() (Claude 4):** the math is right — expand margins per side, and shadow reach `expand + shadow_size ∓ shadow_offset` per side matches Godot drawing the shadow around the expanded style rect; negative sides are clamped by the `maxf(m[i], …)` baseline; StyleBoxTexture margins included; overrides resolved via `get_theme_stylebox`. The 1×1 panel test pins it. Residual gap: finding 2.
- **Box-cap corners (Kimi 2):** closed and exact. The two far corners `end + (d ± n) × hw` are exactly the box cap's rectangle; `grow(hw)` provably contains the thickened body (hull ⊕ disc ⊆ AABB ⊕ square), so removing the flat sqrt(2) introduces no under-reach. The level-line test (ends 25 px away, cap reaches exactly 20 px, 5 px gap) pins the over-reach fix; the diagonal case from round 10 is still covered exactly.
- **Corner-reach pin (Kimi 1):** reach formula unchanged from round 10 (swept in 640 renders); the sharp_limit-3 corner 100 px above the text reaches at most 3 × 20 = 60 px and the test pins "shown".
- **Kimi 4 / Claude 3 input B:** explicitly unchanged; acknowledged as findings 3 and 4 (both documented, one fail-open by design acceptance, one fail-safe).

## Check 2 — regressions in the real scenes?

None found. Shipped UI is pure Controls under CanvasLayers (panel, HUD), so `detached()` is false everywhere shipped; no shipped Node2D/Control has a script or draw connection; the engine default theme and (per the passing filmed runs C5/C8/C10 on this head) hud_theme carry no expand margins or shadows, so `style_reach()` returns zeros for shipped controls and the on-screen/clipping/`covered()` rect math is unchanged for them. The zone-label cover path (`_covers()`) is untouched in behavior for the shipped tree.

## Check 3 — scope

Only screen_read.gd, test_l2_claim.gd, and docs. In scope.

## Findings

**1. NOTE** — A painting ancestor nested in a *higher* canvas than the label no longer counts as a cover.
*Input:* `CanvasLayer(layer=5) → ColorRect(z_index=3, rect over the label) → CanvasLayer(layer=1) → Label("X")`. Godot draws layer 5 over layer 1, so the ColorRect paints over the label. *Expected:* `covered(label)` true, label reads "". *Actual:* the ancestor branch `continue`s because `canvas_of(c) != canvas_of(l)` — the label reads "X". *File:* client/ui/screen_read.gd, `covered()` ancestor branch, ~line 253 (`if canvas_of(c) == canvas_of(l) and z_of(c) > z_of(l)`). Before this commit the z-comparison caught the z-raised variant by luck. Pathological tree; no shipped scene nests a CanvasLayer under a painting control, and the narrowing fixes the far more plausible Claude-2 case. Correct rule for differing canvases would be layer order, not "ignore".

**2. NOTE** — `style_reach()` enumerates stylebox names only from the engine default theme for the native class.
*Input:* a shipped control whose assigned theme (e.g. hud_theme.tres) defines a stylebox under a name the engine default theme does not list for that class (or via `theme_type_variation`), with `expand_margin_left = 2000`, positioned 1×1 far off-screen over a label. *Expected:* its grown rect covers the label, label reads "". *Actual:* the name is never queried, reach is 0, the cover is missed, label reads shown. Also: a StyleBoxLine's `grow_begin`/`grow_end` is ignored. *File:* client/ui/screen_read.gd, `style_reach()`, ~lines 128–148 (`ThemeDB.get_default_theme().get_stylebox_list(c.get_class())`). Fail-open, but no shipped theme is known to do this and the filmed runs on this head pass.

**3. NOTE** — residual, documented as not changed (Kimi 4).
*Input:* a script on node A draws into canvas item B via RenderingServer while B itself has no script or draw connection. *Expected:* B's drawn content counts as a cover. *Actual:* B is not counted; a label under that content reads shown. Accepted in the brief.

**4. NOTE** — residual, documented as not changed (Claude 3 input B).
*Input:* a label itself sitting under a plain Node, drawn on top of a cover. *Expected:* shown. *Actual:* may read hidden. Fail-safe; accepted in the brief.

All five round-12 code changes close their stated notes for the inputs those notes described, the new tests pin each one, the tightened Line2D cap math is exact rather than merely smaller, and nothing in the shipped tree changes behavior (confirmed structurally here and by the reported filmed runs on this head). The two new findings are fail-open only in trees the game does not build.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 23fdf498e8594246ff620095a504d352274b57ae