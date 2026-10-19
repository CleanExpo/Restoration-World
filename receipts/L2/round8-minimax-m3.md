Reviewer: minimax/MiniMax-M3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff ccc906cf044917372a4926df118b345bbaaaa721..bdbad47b258af94fb36087335fe34d704c15a973, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..bdbad47b258af94fb36087335fe34d704c15a973 (receipts, logs, binaries excluded); usage {"input_tokens": 52882, "output_tokens": 2193, "cache_creation_input_tokens": 0, "cache_read_input_tokens": 128, "service_tier": "standard"}

Looking at the round 8 diff, I'll review each change against the open notes and check for unintended weakening.

## Check 1: Does each change close its note? Any input that still passes wrongly?

**Claude r7 N1 + Kimi r7 note 5 (Label3D property list):**
The switch from `LABEL_SETTINGS` (16 names) to iterating `lbl.get_property_list()` filtered by `PROPERTY_USAGE_STORAGE` and excluding only `text` and `transform` correctly closes this. `material_override`, `custom_aabb`, `horizontal_alignment` and any other stored property now compare against the fresh label. The duplicate of `_fresh_label` via `.duplicate()` after the fresh world is freed — a Label3D is a Node freed with its parent; `.duplicate()` returns an independent Node3D. The audit then frees the duplicated label only when the audit script exits (it's stored in `_fresh_label`, no explicit `free()`). The five new controls prove the new logic catches the four noted cases plus the shadow-only piece.

**Kimi r7 note 2 (mesh shadow-only / custom_aabb):**
The new check `cast_shadow == SHADOW_CASTING_SETTING_SHADOWS_ONLY or custom_aabb != AABB()` is in the mesh loop and surfaces in the two new piece controls. Correct.

**Kimi r6 note 5 (yard ring bounds in both files):**
Both now call `RWClaimSite.yard_cells()`. The single source returns `Vector2i(x, z)`, used by `build_world` (`yard.position = Vector3(cell.x, 0, cell.y)`) and the audit (`yard_%d_%d" % [cell.x + 3, cell.y + 3]`). Closed.

**Kimi r7 note 4 (label off the camera's render layers):**
The new `_culled` function checks `label.layers & cam.cull_mask == 0`. But note the label test in `test_l2_claim.gd` sets `carpet.layers = 2` AND `site._cam.cull_mask = 1`, then later restores `carpet.layers = 1` but never restores `cull_mask`. In `test_zone_label_faded_tiny_or_covered_reads_as_not_shown` the test never restores `_cam.cull_mask = 0xFFFFFF` (or whatever the default is). After the test runs the camera's mask is still 1; future tests in the suite, if any reuse `site`, would see all layers not in bit 0 as hidden. The L2 headless test uses one site and frees it; this is a NOTE, not BLOCKING, because the site is freed at the end of the test.

**Claude r6 F1 (sub-window position in screen_rect):**
`window_offset` walks parents and sums `Window.position` values. The test `w3` at (10,20) inside `w1` at (300,200) → `in_w3` offset (310,220). Correct.

**Claude r6 F3 (Line2D, MeshInstance2D, custom _draw Node2D, etc.):**
`local_rect` handles Control, Sprite2D, Polygon2D, Line2D, AnimatedSprite2D, MeshInstance2D, MultiMeshInstance2D, GPUParticles2D. `paints_2d` returns true unless the class is in `SILENT_2D` AND has no script. Custom `_draw` Node2D has a script → `paints_2d` returns true → returns `EVERYWHERE` from `local_rect` (fall-through). CPUParticles2D is not in `SILENT_2D`, so it's treated as painting → `local_rect` returns `EVERYWHERE` for any unknown class. The test confirms all six cover. Correct.

But — `CPUParticles2D` reaches the `return EVERYWHERE` branch (not handled explicitly). The test inverts a Polygon2D with `invert_border = 5000.0` and expects it to cover. `local_rect` returns `r.grow(invert_border)` = grown by 5000 px in each direction → a rectangle that covers the boundary label area. Correct.

Note: a custom `_draw` Node2D falls through to `EVERYWHERE` regardless of what `_draw` paints. The comment says "drawn without a known size," but the unknown-painter branch also fires for `CPUParticles2D`, `BackBufferCopy`, `CanvasGroup`, etc. when they have scripts. Test covers it; behavior matches the intent ("an unknown painter covers everywhere").

**Kimi r6 note 2 (inverted Polygon2D):**
`r.grow(pg.invert_border) if pg.invert_enabled else r`. Correct for the test (invert_border = 5000).

**Kimi r6 note 4 (two sub-windows stacking):**
`may_draw_over(w1, w2) → true` and the reverse → true. `may_draw_over(w3, w1) → true` (w3 is inside w1, drawn over it). `may_draw_over(w1, w3) → false` (w1 doesn't draw over its own sub-window). `may_draw_over(w1, null) → true` (sub-window over main), `(null, w1) → false` (main window doesn't draw over sub-window). Test matches.

**Kimi r7 note 3 (text cut by clipping parent / trim overrun):**
The test sets `cost.position.x -= card.size.x` to move the label outside the card, then `card.clip_contents = true` to read "" — covers the ancestor-clip case. Then `cost.clip_text = true` with a 20 px box (`autowrap = OFF`) to read "" — covers the wide-line clip. Then `cost.autowrap_mode = WORD_SMART` with `size.y = 2` — covers the trimmed-height case. Visibility layer 0 → "". All close the note.

## Check 2: Does any change weaken an earlier guarantee or fail the audit in real scenes?

- **Switching from the label's viewport to the main window's `get_visible_rect()`** in `_shown`: a `RWClaimPanel` is a `CanvasLayer` (whose viewport is the tree root), so `get_viewport()` already returned the root. In the test, the panel is `add_child`'d and `get_viewport()` is the test viewport. Identical behaviour for the shipped scene; the change is a no-op when the viewport is the root and a safety net if the viewport is not the root. Not weakening.

- **`screen_rect` now adds `window_offset(c)` to the position**. For the claim panel (main window, no sub-window), `window_offset` returns zero. Same rectangle as before. Not weakening.

- **`local_rect` for Control**: still returns `Rect2(Vector2.ZERO, size)`, transformed as before. Same.

- **Label property list loop**: iterates all `PROPERTY_USAGE_STORAGE` properties except `text` and `transform`. The audit already had a separate check for `transform` (basis identity, then origin). Text is checked in the next block. Every other stored property of a fresh-built label has the value `build_world` set. For shipped scenes: every `zone_*` label is built in `build_world` and then read; the `_fresh_label.duplicate()` captures the template before any per-zone mutation, so the comparison is well-defined. Not weakening.

- **Mesh shadow-only / custom_aabb check**: shipped meshes have `cast_shadow = ON` and `custom_aabb = AABB()`. The new check is a no-op on shipped scenes. Not weakening.

- **Removed `LABEL_SETTINGS = [..., "visible", ...]`**: in the old code `visible` was compared; if `build_world` set `visible = true` and a zone label was somehow set `visible = false`, the audit caught it. The new loop, with `PROPERTY_USAGE_STORAGE`, still includes `visible` (it's stored). Same coverage. Not weakening.

- **`clipped()` integration in `_shown()`**: now a label is "" if clipped by an ancestor or window. In shipped scenes the panel card has `clip_contents` defaulting to false, the label sits well inside its container. Same.

- **`visibility_layer` check** for UI labels: `l.visibility_layer & l.get_viewport().canvas_cull_mask`. Default `visibility_layer = 1`, default `canvas_cull_mask = 0xFFFFFF` (all layers). No shipped label masks itself; new check is a no-op. Not weakening.

- **Audit keeps `layers == 1` for meshes** (Kimi called stricter than cameras in round 7; kept as fail-safe). Consistent with shipped meshes on layer 1.

## Check 3: Scope beyond these notes?

The bulk diff is the world set, types, runs, asset log, claim panel, claim site and tests. The scope is exactly what's enumerated. No drive-by change to the home-base or service code outside the noted items.

However, I notice one side effect of test code that is not strictly a code defect:

**NOTE 1 (NOT a code defect; heads-up for round-9 if the L2 test ever wraps a `cull_mask` reset):** In `test_zone_label_faded_tiny_or_covered_reads_as_not_shown`, `site._cam.cull_mask = 1` is set and never restored. The site is freed at the end of the test, so it does not leak into the world or other tests. *File: client/tests/test_l2_claim.gd, around the new cull-mask assertion.* **NOTE.**

Nothing else of concern.

## Verdict

All five notes from rounds 6 and 7 are closed by the changes, the audit-level read-backs and the UI-level read-backs. The five new audit controls prove the new catches; the test additions exercise every new UI-side guard. Shipped scenes are unaffected by the changes in either direction (correctly drawn pieces still pass, hidden pieces still hide). The service held its head.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: bdbad47b258af94fb36087335fe34d704c15a973