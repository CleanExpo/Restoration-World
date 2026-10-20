Reviewer: minimax/MiniMax-M3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff bdbad47b258af94fb36087335fe34d704c15a973..eb6355f3c7acf7c95582f4def28331a90ddd9dc7, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..eb6355f3c7acf7c95582f4def28331a90ddd9dc7 (receipts, logs, binaries excluded); usage {"input_tokens": 47417, "output_tokens": 1778, "cache_creation_input_tokens": 0, "cache_read_input_tokens": 128, "service_tier": "standard"}

I will review the round 9 diff against the brief, considering each note from round 8.

**Files I cannot rerun:** I can only review the diffs; the gdUnit suite, the claim audit, the 23 mutants and the donectl verify run are the author's evidence (cited in the brief), so I rely on what those changes say, not on my own runs.

**Naming the notes in the diff:**
- `client/ui/screen_read.gd`: Line2D rect uses `grow(width / 2.0)`; `TouchScreenButton` is no longer in `SILENT_2D`; new `overlaps(cover, value)` returns `cover.has_area() and cover.intersects(value)`; `covered()` now calls `overlaps(screen_rect(c), rect)` instead of `intersects`.
- `client/levels/l2_claim_site/claim_site.gd`: zone labels use `RWScreenRead.overlaps(...)`; `_culled()` adds `material_overlay != null`.
- `client/tests/test_l2_claim.gd`: panel test adds a `TouchScreenButton`, an empty `AnimatedSprite2D`, a 10 px `Line2D` 8 px above the text, and resets `cull_mask` after its case.

---

**Note-by-note check:**

1. **Kimi r8 note 1 (TouchScreenButton covers).** Removed from `SILENT_2D`; the test added a `TouchScreenButton` with `texture_normal = tex` and asserts it covers. The class otherwise has the same `_draw`-less coverage semantics as Sprite2D; removing it from the silent list is correct and the test exercises it. NOTE: its `local_rect` falls through to `EVERYWHERE` (TouchScreenButton is not Sprite2D/Polygon2D/Line2D/… in `local_rect`), so the new `overlaps()` early-out on `has_area()` is not even reached for this class. That's fine here — `EVERYWHERE` definitely intersects — but the indirect path is brittle: if `local_rect` ever adds a touch case before `EVERYWHERE`, removing it from `SILENT_2D` alone would not give it area coverage. No blocker for shipped scenes; the receipted test covers it.

2. **Kimi r8 note 3 (`material_overlay` on a zone label).** `_culled()` now adds `label.material_overlay != null`. The zone-label test sets it and asserts `""`, then resets it. A `material_overlay` is drawn over the base material; a `ShaderMaterial` overlay can paint the label completely opaque to its own color and hide the text below, so the "may still draw it" framing in the docstring is correct. Closed.

3. **Kimi r8 note 4 (cover with no area covers nothing).** New static `RWScreenRead.overlaps(cover, value)` = `cover.has_area() and cover.intersects(value)`. The empty `AnimatedSprite2D` test (no `sprite_frames`) produces a zero-size `local_rect` (`Rect2()`); with the new check its intersection is skipped and the boundary reads back as `SIMULATION BOUNDARY: unsafe shortcut`. The `get_rect()` of a TouchScreenButton, Sprite2D and Polygon2D is non-empty when they paint; Line2D's was previously inflated by full width and is now by half-width — see note 5. Closed.

4. **Kimi r8 note 5 (Line2D grew by full width on both sides).** The diff changes to `grow(ln.width / 2.0)`. A Line2D of `width = 10` drawn along `[spot, spot+40]` was inflated from `40x10` to `80x20`; it now stays `40x10` and stops covering the 40-px boundary line 8 px above it (the test plants exactly that). `Line2D.width` is documented as the visual pen width centred on the path, so half-each-side is the right model. Closed.

5. **MiniMax r8 note 1 (camera mask leakage).** After asserting `carpet.layers = 2; site._cam.cull_mask = 1` reads `""`, the test sets `carpet.layers = 1` **and** `site._cam.cull_mask = 0xFFFFF` before the next `cast_shadow` case. Closed.

6. **Kimi r8 note 2 (left wrong by the author on purpose).** The brief records the measurement: a `Label` with `label_settings` (font_size 16) and a theme font_size 22 is 271 px wide at 16, equal to theme 16 alone; theme 22 alone is 366 px. `_text_width` reads `label_settings.font_size`, which matches what the renderer uses. The note is correct as not-changed-with-cause; flagged only so it doesn't drift in a future pass.

7. **Zone-label cover loop in `claim_site.gd`.** All zone-label covers now go through `RWScreenRead.overlaps`. Same `has_area()` gate as the panel path; consistent. Closed.

---

**Search for weakened guarantees or false hidden reads:**

1. **`covered()` (panel path) and `_label_shown()` (zone-label path) are now both gated by `overlaps()`.** A `ColorRect` border that is 0 px wide or 0 px tall will not cover; that matches what the renderer does (it draws nothing in that axis). A real `ColorRect` border in the HUD is sized to paint, not to a zero axis, so the read-back stays accurate; the receipted test plant (the panel test's `block = ColorRect` is `Vector2(40, 40)`) does not regress.

2. **`SILENT_2D` minus TouchScreenButton.** I scanned the new list against classes that paint on their own: BackBufferCopy, CanvasGroup, LightOccluder2D and Parallax2D are silent; the others are physical bodies / collision / navigation / audio that do not paint pixels. Removing only TouchScreenButton matches the note and is targeted. No scope creep detected here.

3. **Line2D's `_bounds` on a zero-point array.** `points.is_empty()` returns `Rect2()` and the test then `grow(0.5 * 0)` → `Rect2()`; `has_area()` is false; skip. Matches behaviour.

4. **TouchScreenButton `local_rect` path.** Not in any case of `local_rect`, so falls through to `EVERYWHERE`. A `TouchScreenButton` with `texture_normal = null` (visible-only button) would then be reported as covering the whole screen via the `EVERYWHERE` branch even with no image. The receipted test does not exercise that, but it is consistent with the previous-rounds rule "unknown 2D painter covers everywhere." Not a regression; noted only.

5. **Scope check.** The diff is restricted to the four source files and the two checks that test them; docs/ and run facts only add prompt, HANDOFF line and receipts. No `tools/`-side L2 logic changes that would shift what the level can claim. The service head is unchanged (`99984f47`).

I find no input that still passes wrongly, no correctly drawn card/label/piece that would now read as hidden in the shipped scenes, and no scope beyond the five round-8 notes.

---

**Findings:**

1. (NOTE) `client/ui/screen_read.gd` `local_rect` for `TouchScreenButton` falls into `EVERYWHERE`; the test only exercises the painted case. Not a regression — a `TouchScreenButton` with no texture does not draw pixels either, so a future "no texture → no cover" rule could be added without changing the level.
2. (NOTE) `client/harness/claim_audit.gd` `_culled` check on mesh `material_overlay` was added in round 7 already (`or mi.material_overlay != null`); unchanged in round 9. Cross-checked only.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: eb6355f3c7acf7c95582f4def28331a90ddd9dc7