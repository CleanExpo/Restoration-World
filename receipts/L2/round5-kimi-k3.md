Reviewer: openrouter/moonshotai/kimi-k3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff 17ca1abbde3657b5326aa531d5f3048848381e4c..e16a79d439a3cc2e362fb87504b3816f4e4ef504, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..e16a79d439a3cc2e362fb87504b3816f4e4ef504 (receipts, logs, binaries excluded); usage {"prompt_tokens": 44760, "completion_tokens": 27739, "total_tokens": 72499, "cost": 0.58392975, "is_byok": false, "prompt_tokens_details": {"cached_tokens": 0, "cache_write_tokens": 44753, "audio_tokens": 0, "video_tokens": 0}, "cost_details": {"upstream_inference_cost": 0.58392975, "upstream_inference_prompt_cost": 0.16784475, "upstream_inference_completions_cost": 0.416085}, "completion_tokens_details": {"reasoning_tokens": 25474, "image_tokens": 0, "audio_tokens": 0}}

# L2 review, round 5 — fix diff 17ca1ab..e16a79d

**Limits of this review, stated plainly:** I read the diff only. I could not run gdUnit, claim_audit, the mutants, the filmed run, or phase4_check, and I could not see frames. Every "passes" claim about the real scenes (the filmed L2 run, 7/7 tests, 16 controls, the mutants) is the author's evidence, not my verification. What I can and do check is whether the code as written implements each claimed behaviour, and whether any input defeats it. GDScript correctness below is by reading, not by parsing.

## 1. Does each fix close its round 4 note?

- **Kimi note 1 (cover class whitelist missed RichTextLabel/ProgressBar/custom `_draw`):** closed for every *Control*. `paints()` is now default-deny: anything not in `SILENT` paints, a `SILENT` class with a script paints, only a `Label` with empty text is exempt (screen_read.gd:31-36). The RichTextLabel test case proves the path. Two inputs still pass wrongly / fail wrongly — findings 1 and 2.
- **Kimi note 2 (sub-windows draw above every layer):** closed for controls directly inside a sub-window (`WINDOW_LAYER = 1 << 30`). One combination still passes wrongly — finding 3.
- **Claude note 1 (layer moved off screen; half-revealed text; see-through font colour):** closed. `screen_rect()` (screen_read.gd:41-42) includes the canvas-layer transform and is used in `_shown`, `covered()` and `claim_site._covers()`; `_shown` adds `visible_characters != -1 or visible_ratio < 1.0` and multiplies opacity by `font_color` alpha (claim_panel.gd:176-181). The new test cases exercise each one, including `panel.offset = Vector2(5000, 0)`.
- **Kimi note 3 (squeezed in either axis):** closed — `minf(absf(scale.x), absf(scale.y))` (claim_panel.gd:183-185).
- **Kimi note 4 (text outline inflated the line height):** closed — `_line_px` multiplies the outline height by `px.y / (px.y + 2*outline_size)` before dividing by line count (claim_site.gd:233-240). It is only reached with non-empty text (`_outline` returns null on `text == ""`), so no division by zero.
- **Claude note 2 (missing or hidden declared piece/prop):** closed for `piece_<i>` and `prop_<i>` by name, and for anything hidden, via the ancestor walk over `_visuals` (claim_audit.gd:113-127). A deleted yard slab still passes — finding 4.
- **Kimi note 5 (world root moved; mesh moved inside its piece; label off its anchor):** closed — identity check on the root, `_inside` composed transform against the file on disk, anchor equality on each label. One residual hole — finding 5.
- **Kimi note 6a (`--out` naming a file):** closed — exit 2 before any deletion (phase4_check.py:73-75). The same hunk also tightens ffcd506: a bare `phase4-check.json` no longer proves ownership, only the marker does. That is the safe direction; the cost is that a pre-marker receipts folder is now refused forever and must be deleted by hand. Acceptable.

## 2. Earlier guarantees

- **RUL-2a (rules only in the service):** intact. Every changed file is read-back, audit, test or tooling; no value or rule moved client-side. Zone values still come from `l2_zone_values.json`, still checked against the service reducer by `check_l2_values.py`.
- **Display equals service at every checkpoint:** the comparison machinery (`run_level.py`, `check_display`, C10/C11 forgery controls) is untouched by this diff; the read-back only got stricter.
- **Forged-effects refusal (NEG-2a):** service unchanged (99984f47), run file unchanged.
- **L1 on the same main scene:** `project.godot` is not in this fix diff.
- **False-failure risk of the broader cover rule in the real scenes:** the painted set in the real scenes is the HUD and the claim panel. Old code already counted Labels with text, PanelContainer, Panel, ColorRect, TextureRect, BaseButton; the new default-deny adds classes like RichTextLabel/ProgressBar/ScrollContainer/custom-draw — none of which the HUD or panel use (the panel deliberately has no ScrollContainer), and the containers actually used (VBox, HFlow, plain root Controls) are all in `SILENT`. Ancestors of a checked label are excluded from `covered()`, and empty boundary/consequence labels neither paint nor are visible. So on code reading, no correctly drawn card or label in the real scenes newly reads as hidden. The author's filmed-run PASS is consistent with that, but I could not confirm it on frames — this is the one place the verdict rests on the author's evidence.

## 3. Nested-transform check soundness

Sound. The reference is a fresh instantiation of the same imported file; the `holder` Node3D is necessary and correct — without it `_piece()` would stop one node too early (the GLB root would have no parent, and the walk stops at the *child* of the root). `_inside()` composes `n.transform` from the mesh up to but excluding the piece root on both sides, so both sides measure the same thing; a moved mesh, a moved intermediate node, or a renamed internal node all fail closed (mismatch or "no mesh node in the file on disk"). A mesh reparented to another piece is caught by the existing declared-file check. Minor caveat, not a defect: `_inner` is keyed by file base name, sharing the namespace with `_reference`; all current names are unique.

## 4. Scope

Everything maps to a round 4 note; the docs changes (HANDOFF, the committed R4 brief) are record-keeping; the phase4_check tightening belongs to the F-6/delete-guard finding. Nothing beyond the round 4 notes.

## 5. Look

No rendering changed in this diff — read-back, audit and tooling only. Nothing new reads as unreal. The already-recorded look gaps (roof cutaway, labels through walls, flat carpet, grey yard ring) stand as before.

## Findings

**Finding 1 — NOTE.** Input: a `Sprite2D` (or any `Node2D` that draws) placed in a `CanvasLayer` with `layer = 50`, sized and positioned over the decision card's boundary line. Expected: `panel.displayed().options[3].boundary` reads `""` (the text is painted over). Actual: it still reads `"SIMULATION BOUNDARY: unsafe shortcut"` — `painted()` only collects `n is Control`, so non-Control canvas items never count as covers. File: client/ui/screen_read.gd:60 (`if n is Control and paints(n as Control)`). Out of the round 4 claim (which promised only "any Control"), and the game paints no Node2D UI, but the read-back hole remains.

**Finding 2 — NOTE.** Input: an empty `RichTextLabel` (`text = ""`), size 40×40, in a layer above the panel, over the boundary line — or a `Label` with text whose `font_color` alpha is 0 in the same position. Expected: the boundary still reads (nothing visible is painted). Actual: it reads `""` — the empty-text exemption applies only to `c is Label`, and a Label's font-colour alpha and `visible_characters` are not considered by `paints()`. File: client/ui/screen_read.gd:31-36. A false *failure* (safe direction), and no such control exists in the real scenes; the filmed run passing supports that.

**Finding 3 — NOTE.** Input: a sub-window containing a `CanvasLayer` (layer 0) containing an opaque `ColorRect` over the card. Expected: the card reads as covered (sub-windows draw above every main-window layer). Actual: not covered — `layer_of()` returns the *nearest* ancestor match, so the inner CanvasLayer's 0 masks the window's `WINDOW_LAYER`. File: client/ui/screen_read.gd:67-75. The game has no sub-windows; noted for correctness of the note-2 fix.

**Finding 4 — NOTE.** Input (claim_audit control): `d[0].get_node("yard_0_0").free()` before audit. Expected: a "missing" finding — a piece of the declared scene is gone. Actual: no finding; the missing-node check enumerates only `piece_<i>` and `prop_<i>` (claim_audit.gd:113-118), yard slabs are not in it, and there is no exact triangle count to notice the loss. (A *hidden* yard slab is caught, since the ancestor walk starts from its mesh.) Note the fix commit's own wording covers only "a declared piece or prop", so this is the boundary of the claim, not a breach of it.

**Finding 5 — NOTE.** Input: a zone label left at its anchor but given `label.offset = Vector2(2000, 0)` (Label3D's pixel offset). Expected: flagged as off its anchor / read back displaced. Actual: the audit's anchor check compares only `transform.origin` (claim_audit.gd, the `ZONE_ANCHORS` comparison), and `claim_site._outline()` computes the outline from `global_position` without `offset`, so both pass while the text renders half a screen away. File: client/harness/claim_audit.gd (anchor check) and client/levels/l2_claim_site/claim_site.gd (`_outline`). Exotic; nothing in the codebase sets `offset`.

No finding rises to BLOCKING: each round 4 note is closed as claimed for every input the note named, the residual holes are outside those claims or outside anything the real scenes do, and all earlier guarantees are structurally untouched.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: e16a79d439a3cc2e362fb87504b3816f4e4ef504