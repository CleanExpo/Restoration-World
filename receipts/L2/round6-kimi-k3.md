Reviewer: openrouter/moonshotai/kimi-k3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff e16a79d439a3cc2e362fb87504b3816f4e4ef504..2ec86d0de29559c5b7e8ee005adfbeef233f40bb, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..2ec86d0de29559c5b7e8ee005adfbeef233f40bb (receipts, logs, binaries excluded); usage {"prompt_tokens": 41929, "completion_tokens": 20819, "total_tokens": 62748, "cost": 0.41668821, "is_byok": false, "prompt_tokens_details": {"cached_tokens": 0, "cache_write_tokens": 0, "audio_tokens": 0, "video_tokens": 0}, "cost_details": {"upstream_inference_cost": 0.41668821, "upstream_inference_prompt_cost": 0.10440321, "upstream_inference_completions_cost": 0.312285}, "completion_tokens_details": {"reasoning_tokens": 18860, "image_tokens": 0, "audio_tokens": 0}}

# L2 round 6 review — head 2ec86d0

## Limits of this review

I reviewed from the diffs only. I could not: rerun the gdUnit suite, claim_audit, the controls, the mutants, or the filmed run (the author's evidence for those is taken as given); inspect any frames; or execute Godot API calls. Where behavior depends on engine semantics (Sprite2D.get_rect() handling of offset/region, Label3D offset direction, sub-window stacking), I assessed from the API contract, not from execution. Files not in either diff (hud.gd, the service client, run_level.py's L1 paths) were reviewed only through their call sites.

## 1. Does each fix close its note?

**Note 1 (Sprite2D/Polygon2D as covers)** — Closed for the two named classes. `painted()` collects visible, non-zero-opacity Sprite2D/Polygon2D at any depth (screen_read.gd ~L76), `screen_rect()` measures them on screen through `get_global_transform_with_canvas()` (~L45-55), and the test proves a layer-50 Polygon2D hides the boundary row. Residual inputs that still pass wrongly: other 2D painters (`Line2D`, `AnimatedSprite2D`, `MeshInstance2D`, `TileMapLayer`, particles) and an inverted Polygon2D (Findings 1, 2). No false-failure risk to the real scenes: the shipped scenes contain no Sprite2D/Polygon2D at all (3D world is MeshInstance3D/Label3D, HUD/panel are Controls), so the new branch collects nothing in the real run.

**Note 3 (canvas layer inside a sub-window)** — Closed. `layer_of()` records the nearest inner CanvasLayer while walking up and returns `WINDOW_LAYER + layer` at the first Window (screen_read.gd ~L83-95). Main-window results are unchanged (nearest CanvasLayer's layer, else 0; the loop stops at the passed root so the main window is never treated as a sub-window). The detached-node test with `root = null` is valid for the arithmetic. Residual: relative stacking of *two* sub-windows is not modeled (Finding 4).

**Note 4 (deleted yard slab)** — Closed for current inputs. The audit's declared-name loop (claim_audit.gd ~L116-120) replicates build_world's ranges and interior test exactly (x ∈ {-3..9 step 2}, z likewise, skipping x∈{1,3,5} × z∈{1,3,5,7}), and the control "yard slab deleted" expects the matching message. A slab that is moved, swapped, or hidden is still caught by the pre-existing position/geometry/visibility checks. Residual: the bounds are duplicated logic, not shared data (Finding 5).

**Note 5 (label pixel offset)** — Closed for the audit side (non-zero offset refused, ~L205-206, with a control) and for the read-back's x direction. One unverified point: the y direction of the new shift in `_outline()` (claim_site.gd ~L254) and the fact that the test's 4000 px push is off-screen regardless of sign on either axis (Finding 3).

## 2. Earlier guarantees

Nothing in this diff touches the service boundary, run files, or checkpoint comparison (run_level.py, world.gd, rw_types.gd unchanged this round). The forged-effects refusal, C10/C11 controls, and L1 on the shared main scene are unaffected — screen_read.gd is consumed only by claim_panel and claim_site, and its changes are additive (new node classes collected; layer_of identical for main-window nodes). No correctly drawn card or label reads as hidden in the real scenes: the new cover classes do not exist there, zone-label offsets are zero and now audit-enforced, and the `_covers()` cast change is behavior-neutral for control-only scenes.

## 3. Scope

All code changes map to notes 1, 3, 4, 5. Beyond that: only docs (HANDOFF.md round 5 entry, the round 5 prompt file). Nothing else.

## Findings

**Finding 1 (NOTE)** — 2D cover list is still not exhaustive.
- Input: decision card shown; a `CanvasLayer` (layer 50) holding an opaque `Line2D` of width 30 with points across the "SIMULATION BOUNDARY" row; call `panel.displayed()`.
- Expected: `options[3].boundary == ""` (the row is painted over).
- Actual: `painted()` matches only `Control`, `Sprite2D`, `Polygon2D`; a `Line2D` (likewise `AnimatedSprite2D`, `MeshInstance2D`, `TileMapLayer`, `CPUParticles2D`/`GPUParticles2D`) is never collected, so the covered row reads back its text. File: client/ui/screen_read.gd, `painted()`, ~line 76. No such node exists in the shipped scenes.

**Finding 2 (NOTE)** — inverted Polygon2D is measured by its hole.
- Input: `Polygon2D` with `invert_enabled = true` and a small polygon placed away from the card, in a layer-50 CanvasLayer; it paints the whole screen except the small polygon.
- Expected: card labels read "".
- Actual: `screen_rect()` returns the bounding box of the polygon points (the hole), which does not intersect the labels, so they read as shown while painted over. File: client/ui/screen_read.gd, `screen_rect()`, Polygon2D branch, ~lines 50-54.

**Finding 3 (NOTE)** — zone-label offset: direction unproven on both axes, y likely mirrored.
- Input: zone label "lounge-carpet" with `offset = Vector2(0, 2000)` in the claim-wide pose (2000 px × 0.005 = 10 m of text displacement); call `displayed_state()`.
- Expected: `zone_labels["lounge-carpet"] == ""` when the real text is pushed off-screen.
- Actual: `_outline()` shifts by `+ _cam.global_basis.y * label.offset.y` — camera up — while Godot pixel offsets follow the y-down convention (as in Sprite2D/Label3D texture space), so the measured outline moves opposite to the real text vertically; a downward off-screen move can be measured as still enclosed and read back as shown. The new test pushes `offset.x = 4000`, which is off-screen whatever the sign, so a sign error on either axis stays green. Files: client/levels/l2_claim_site/claim_site.gd, `_outline()`, ~line 254; client/tests/test_l2_claim.gd, ~line 184. Mitigation: the audit now refuses any non-zero offset (claim_audit.gd ~L205), so the shipped run cannot hit this; it weakens only the read-back's own fidelity. Worth a y-direction test with a moderate offset.

**Finding 4 (NOTE)** — two sub-windows: stacking between windows not modeled.
- Input: label `l` in sub-window A (inner CanvasLayer layer 5); an opaque ColorRect in sub-window B (inner layer 0), B stacked above B... A and overlapping `l`.
- Expected: `l` reads "".
- Actual: A's own items rank `WINDOW_LAYER + 5` above B's `WINDOW_LAYER + 0`, so B's rect is never considered a cover of `l` (and equal-rank ties fall back to tree order, not window stacking); `l` can read as shown while B paints over it. File: client/ui/screen_read.gd, `layer_of()` ~lines 83-95, `covered()` ~lines 100-107. Exotic; the shipped scenes open no sub-windows and headless Godot cannot.

**Finding 5 (NOTE)** — yard-ring bounds duplicated between scene and audit.
- Input (future-change hazard): build_world's yard loop extended (e.g., `range(-3, 12, 2)`) without the matching edit in claim_audit.gd.
- Expected: a deleted slab in the new rows is caught.
- Actual: slabs outside the audited box are never declared, so deleting one raises no finding (a moved, hidden or retextured one is still caught via the mesh loop). Today the two copies match exactly and the "yard slab deleted" control passes; sharing the bounds (as PIECES/PROPS are shared) would remove the hazard. Files: client/harness/claim_audit.gd ~lines 116-120; client/levels/l2_claim_site/claim_site.gd, build_world() yard loop.

All five findings are notes: none produces a wrong pass or a false failure in the shipped scenes, each fix closes its round 5 note as tested, and earlier guarantees are untouched.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 2ec86d0de29559c5b7e8ee005adfbeef233f40bb