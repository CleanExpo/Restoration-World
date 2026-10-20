Reviewer: minimax/MiniMax-M3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff a7babdacf15190702efa312fbe3f67005634802b..17ca1abbde3657b5326aa531d5f3048848381e4c, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..17ca1abbde3657b5326aa531d5f3048848381e4c (receipts, logs, binaries excluded); usage {"input_tokens": 49556, "output_tokens": 10299, "cache_creation_input_tokens": 0, "cache_read_input_tokens": 128, "service_tier": "standard"}

# L2 review, round 4 — independent review of the fix commit

Limits: I can read the diffs only, no shell, no frames, no live service. I cannot rerun the filmed run, the panel mutants, the value-drift check, or `phase4_check`. I cannot look at the on-screen result of the new camera poses. I cannot re-open the L2 `l2-claim.json` run in a headed Godot. I cannot confirm whether `text.count("\n")` is literally what the diff shows (the diff writes `text.count("")` + `" h") + 1`, which is almost certainly a line-wrap artefact of the patch display — I treat it as `text.count("\n")` because the file's intent is "lines of text"). I cannot confirm the manifest's `dimensions_m` order matches `real-dimensions.json`'s `size_m` (the manifest has `[0.6, 0.675, 0.85]` x/y/z Blender, the real file has `[0.600, 0.850, 0.675]` W×H×D — they describe the same box but in a different axis order; the manifest records the axis convention explicitly, so this is a documentation hazard, not a size error, see finding F-5).

## 1. Does each fix close its note?

### Note 3 (panel and zone-label read-back)
- `RWScreenRead.painted()` walks every node under `root`, returns every `Control` that `paints()` at any depth in any `CanvasLayer`. `paints()` requires `visible`, opacity > 0, and a drawable type or non-empty Label. Container nodes that don't paint (VBox/HBox/VFlow/HFlow/Grid) correctly drop out. The unit test places a `ColorRect` under a `Control` (a plain container, drawn at zero size) under a `CanvasLayer` at layer 50 and asserts the boundary line below it reads `""`. The test passes on the diff: the `ColorRect` paints, `covered()` sees it at a higher layer and intersects, returns true. Good.
- `opacity()` walks every parent's `modulate.a` and multiplies by `self_modulate.a`. `covered()` checks `c.is_greater_than(l)` for same-layer later siblings. The test mutates `panel._rows[0].cost.modulate.a = 0.0` and asserts read-back is `""`. The unit test's `modulate.a = 1.0` line only restores the *own* alpha; a parent's reduced alpha is not restored, so the restoration line is not a valid cleanup but the assertion only needs `0.0` to trip `MIN_OPACITY`.
- `line_px = l.get_line_height() * l.get_global_transform_with_canvas().get_scale().y` — `get_line_height()` is in font-pixel units; with the default font and font_size 16, that is 16 px; multiplied by canvas scale 0.1 → 1.6 px, below 12 → returns "". The unit test exercises the whole-card scale=0.1 path, not the per-line path; the per-line path is not directly covered by a control.
- `_covers()` now returns rectangles from `RWScreenRead.painted(get_tree().root)`; the `_label_shown` opacity/size tests read the label's own modulate and `_outline().size.y`, not `RWScreenRead`. Both panels now route through `RWScreenRead`. Close.

**Residual gaps:**

- **F-1 (NOTE).** A `CanvasLayer.visible = false` is skipped, but a `Control.visible = false` child of a visible layer is still walked; `paints()` returns false on `not is_visible_in_tree()`, so it's fine. A `CanvasLayer` *not visible* is correctly skipped — good. **However**: a control whose opacity at the *root* is 1 but which has a `CanvasLayer` ancestor with `modulate.a = 0` will multiply through 0 in `opacity()` and `paints()` will return false. That means a cover is silently dropped if its own layer's alpha is zero; a faded overlay (intentional) then cannot hide a label. That is a design choice, not a bug, but it means the opacity test cannot distinguish "cover is invisible on purpose" from "cover is present and at zero opacity". A label below it will read as not covered. Filmed run would need to verify; I cannot.

- **F-2 (NOTE).** `covered()` for same-layer later siblings uses `c.is_greater_than(l)`. `is_greater_than` is the GUI tree order; it is deterministic in a scene tree but ignores reparenting. The card is in a `CanvasLayer` and `displayed()` reads the HUD and the panel; both end up in `painted(get_tree().root)` with their `CanvasLayer`'s `layer` numbers. `RWClaimPanel` is `layer = 11`; `RWHud` is presumably a different layer. The HUD always wins by layer, the panel always wins over world labels. A panel option label is checked against the panel's own children (the `c.is_ancestor_of(l)` guard skips them) and against the HUD (the HUD draws on top — correct). Inside the panel, `_label_shown` is not used (panel uses `_shown` which calls `RWScreenRead.covered`); a boundary label inside the same VBox is checked against its own sibling `boundary` lines — `is_greater_than` depends on tree order. The diff does not exercise a panel-internal cover in a test, so I cannot confirm this works in the filmed run. Likely fine because the option rows don't paint over each other, but **no test covers a panel-internal cover**.

- **F-3 (NOTE).** The `_label_shown` size test uses `(outline as Rect2).size.y / (label.text.count("\n") + 1)`. If `label.text = ""`, the outline is null and the function returned early in the original code, so the size test never sees an empty string. If the label is one line at the default 16 px font and the card is at full size, line_px is 16 — fine. But if the camera pulls back (the new "claim-wide" pose has `position (5.2, 16, 7.6)` and looks at `(4.6, 0, 3.2)`, distance ≈ 17 m; a `Label3D` with `pixel_size = 0.005` projects text height = font px × 0.005 × distance — at 48 px font and 17 m, ≈ 4 px on screen, **below MIN_TEXT_PX of 12**). The decision card is a screen-space label, not affected; but **the zone labels are world-space and at this camera distance will read as not shown**. Either the zone labels fail ACC-2b in the filmed run, or the label-camera math is more forgiving than I compute. The diff does not show a unit test or a measurement that confirms zone labels at "claim-wide" satisfy MIN_TEXT_PX. **This is a real risk**: see F-3.

- **F-4 (NOTE).** `_label_shown` checks opacity as `label.modulate.a * (1.0 - label.transparency)`. A `Label3D` with default `transparency = 0.0` and `modulate.a = 1.0` gives 1.0 — fine. A label with `transparency = 0.5` (translucent material, depth-faded) gives 0.5, below MIN_OPACITY — correct. But the diff does not check the parent chain's `modulate.a` for world labels (only `label.modulate.a * (1.0 - label.transparency)`), whereas `RWScreenRead.opacity` does walk parents. **Inconsistent**: world labels use one opacity formula, HUD/panel labels use another. If a `Label3D` is parented under a `Node3D` with `modulate.a = 0.5`, `RWScreenRead.opacity` returns 0.5, but `_label_shown` returns 1.0 and the label is counted as shown. The diff does not exercise this.

### Race: row reuse

- `claim_panel.gd show_claim` rebuilds rows only when `var_to_str(options) != _row_source`. A re-read with identical options (the 1 s timer fires while the service has not changed) keeps the rows. A re-read with a new option set (e.g. `decide-claim` returns the same `options` plus a `chosenOptionId` — `options` itself does not change) keeps the rows, so `_fields.chosen` and `_fields.consequence` are updated in place. The chosen/consequence fields are top-level labels; they are retexted on every `show_claim` call, not gated by `_row_source`. So a chosen/consequence line **cannot go stale**, and the rows **cannot show options the latest state no longer holds** (rebuild is gated by string compare, not by option set membership). 
- `world.show_view` now `await level.refresh()` before `await level.show_view`. The level's `refresh()` calls `_client.refresh()`, which sends a fresh state and triggers `state_changed` → `_show` → `_panel.show_claim` → `_row_source` updated. Then `show_view` moves. Checkpoints reading the card after a `show_view` get the latest state rendered before the move, not a frame-1 card with no rows. Race closed.

**Residual gap:**

- **F-5 (NOTE).** The row source string is built from `var_to_str(options)`. Two option arrays that compare equal but have different key order in a `Dictionary` (Godot Dictionaries are unordered) will produce the same `var_to_str`. Good. But if a service upgrade adds a new field to each option (e.g. a `riskLevel` string), the string changes, rows rebuild, and one frame of stale cards is shown. That frame is invisible because the move was awaited first. Acceptable.

### Note 4 (`world.camera_ready`)

- `world.gd camera_ready` now `await _active().camera_ready()`. `_active()` returns the currently visible level (the one `shown_level()` names). `home_base.gd` and `claim_site.gd` both implement `camera_ready()`. Good. Limit: I cannot verify that the filmed run's `claim-wide` checkpoint calls `camera_ready` before reading; the diff shows `await camera_arrived` at the end of `_process`, which only fires after `_t >= _dur`; if `camera_ready` is called before the timer starts the move, it returns immediately; if called mid-move, it awaits. Looks right.

### Note 5 (phase4 refuse to delete foreign --out)

- `phase4_check.py` now refuses a non-empty `--out` unless it holds `.phase4-out` or `phase4-check.json`. The guard returns 2 with a clear message. The marker is written right after `os.makedirs`. 

**Residual gap:**

- **F-6 (NOTE).** The guard accepts any folder holding a `phase4-check.json` from an *older* run (the diff comment names that explicitly). If a malicious or accidental process drops a `phase4-check.json` into someone else's folder, the next `phase4_check.py --out thatfolder` wipes the folder. The author named this in the comment, so it is a known limitation. Not a fix gap, but worth noting.

### Note 6 (placement check)

- `claim_audit._declared` now returns `at` and `turn` for yard, piece, and prop. The audit builds `want_at = Transform3D(Basis(Vector3.UP, deg_to_rad(turn)), at)` and compares with `(piece).transform.is_equal_approx(want_at)`. The audit's `_piece` walks up to the direct child of `world` (since `World` has one parent `null`... wait, `claim_site.gd` adds the world as a child of itself, so `world.get_parent().get_parent()` is null when looking at a piece under `world` — the walk condition is `n.get_parent().get_parent() != null` → stops at the level child of `World`'s parent. In `audit()` the `world` passed in is `RWClaimSite.build_world()`'s output, which is the root with no parent; a piece's `get_parent()` is `world`, `world.get_parent()` is null, so `_piece(mi)` returns `mi` itself? Let me re-read:

```
static func _piece(mi: Node) -> Node:
    var n := mi
    while n.get_parent() != null and n.get_parent().get_parent() != null:
        n = n.get_parent()
    return n if n.get_parent() != null else null
```

Start: `n = mi`, `mi.get_parent()` is `piece_i`, `piece_i.get_parent()` is `world`, `world.get_parent()` is null. Condition: `n.get_parent() != null` (yes, piece) and `n.get_parent().get_parent() != null` (yes, world). Loop runs once: `n = piece_i`. Check again: `n.get_parent()` is `world`, `n.get_parent().get_parent()` is null → condition fails → loop exits. Return `piece_i` (non-null). Good.

Then `placed = (piece_i as Node3D).transform` and `want_at = Basis(Vector3.UP, deg_to_rad(turn)) * at`. For a yard slab the name is `yard_x_z`, xz parsed and offset by 3, turn 0. For a prop, q[1..3] is x, z, rotation. For a piece, p[1..3] is x, z, rotation. The yard loop in `build_world` creates slabs at `(x, 0, z)` for `x in range(-3, 10, 2)` and `z in range(-3, 12, 2)`, naming them `yard_<x+3>_<z+3>`. The audit parses `yard_<a>_<b>`, computes `at = Vector3(a-3, 0, b-3)`. Round-trips. Good.

**Residual gap:**

- **F-7 (NOTE).** `placed.is_equal_approx(want_at)` uses the default tolerance (~1e-6). A piece rotated exactly to `deg_to_rad(90)` builds a `Basis(UP, π/2)`; the scene rotates `rotation_degrees = Vector3(0, 90, 0)`, Godot converts to `Basis(UP, π/2)`. `is_equal_approx` should accept. But the `euler` reported in the error message is `placed.basis.get_euler() * 180.0 / PI`; `get_euler()` on a non-Y-only rotation can return a different Euler triple from the input. For the controls (move 1 m on Z, turn 90° around Y) the message reads `turned X degrees`, which is meaningful. For a piece rotated around two axes (none in this scene), the message is misleading. Not a fix gap for the two controls actually added.

### Note 7 (zone values drift check)

- `tools/l2_values.ts` replays `create-business` + `enter-claim` + each `decide-claim` through `scenario.replayWorld` and prints `{zones, onSite, after}`. `tools/check_l2_values.py` parses, compares with `l2_zone_values.json`, and fails on any difference. The control bumps `after["replace-flooring"][2]` by 1 and asserts the check catches it (looks for `after:` prefix in drift output). The check is run inside `phase4_check.py` (added to step 1, recorded as `l2_zone_values_match_service_and_control_rejected`).
- The diff for `client/harness/l2_zone_values.json` lists the exact values: 100/45/30 wet area, [0,0,0] on-site, [100,100,100] / [100,100,100] / [100,100,40] / [0,0,0] after. The run `client/harness/runs/l2-claim.json` (also new) asserts `business.stats.reputation == 6` after complete (matches OPTIONS), zones equal to the values, and `chosenOptionId == "dry-in-place"` after decide. Consistent.

**Residual gaps:**

- **F-8 (NOTE).** `l2_values.ts` uses a hardcoded address (`'12 Fictional Rd'`). If the service's `create-business` reducer ever reads the address and varies the claim (e.g. region-dependent loss type), the replay won't see it. The run `l2-claim.json` uses `'12 Fictional Road'` (no abbreviation), the ts uses `'12 Fictional Rd'`. If the service canonicalises, the addresses are equivalent; if it doesn't, two businesses are created with different state hashes and the after-state differs. **The author reported the check passed**, so the service likely accepts both. But the divergence is a maintenance trap.

- **F-9 (NOTE).** `claim_audit._load_values` reads the JSON file from a constant path `"res://harness/l2_zone_values.json"`. The check that produces those values reads the *service's* reducer. If the service renames a zone, adds a zone, or adds an option, the JSON will be out of date and the audit will fail. That is the point. Good. But `RWClaimSite.apply_zones` iterates `world.get_children()` for the meta-keyed zone. The audit walks the same worlds. If a future piece's `meta("zone")` is set to a zone id not in `RWTypes.ZONEID_ALL`, the audit's piece-level wet/dry assignment still works (it reads from `progress`), but the zone label list stays at three. Not a gap.

- **F-10 (NOTE).** `l2_zone_values.json` has `onSite: [0, 0, 0]`. The run asserts `dryingProgressPercent: 0` for all three zones on arrival. Consistent. The check replays the same `create-business` + `enter-claim` and reads the same field. Consistent.

### Note 8 (look)

- A new washing machine is in the laundry at `(4.6, 0, 0.45)` facing `0°`. A dehumidifier is at `(6.8, 0, 4.4)` facing 90°. Two air movers at `(6.7, 0, 5.4)` 90° and `(6.8, 0, 6.2)` 70°. The east wall is at `x = 6` (the rightmost `wall_2.glb` rows at `6, 1..7` and the corner posts at `6, 0/2/8`), so the dehumidifier and air movers at `x = 6.7..6.8` are *outside* the east wall, on the slab. The wide camera looks at `(4.6, 0, 3.2)` from `(5.2, 16, 7.6)`, distance ≈ 17 m down-and-east, fov 50°; at 1920 px wide, 1 m on the floor ≈ 1920 / (2 · 17 · tan(25°)) ≈ 120 px. The washing machine is 0.85 m tall → ~100 px tall on screen. The new pose is steep enough to see over the wall (camera height 16 vs wall height 3) — but only the *roof* of the house, which doesn't exist (see F-11). The roof being absent is in the founder-OK list; the camera looking down means the *open top* of the laundry shows the machine, not a wall. Good.
- The card is now 700 px wide (36% of 1920), anchored top-right, sized to content. The diff explains the original 780 px took 40% and ran off the bottom. I can't measure the actual on-screen size from the diff, but the unit test sets `root.size = Vector2i(1920, 1080)` and reads `displayed().title` — if the title is on screen at 1920×1080, the layout fits. Good.

**Residual gaps (look):**

- **F-11 (NOTE).** No roof, no cutaway marker; rooms are open-topped. The wide camera shows the laundry from above (a cutaway) and the lounge from above too — that is the only way to see the labels and the washing machine without a roof. The author flagged this as a founder concern in `docs/HANDOFF.md` ("no roof (a cutaway so the rooms show)"). Not changed, explicitly accepted.

- **F-12 (NOTE).** Labels drawn through walls: `label.no_depth_test = true`. A label inside the lounge is drawn over the laundry wall if the wall is between camera and label. The `_outline` does not check whether the wall occludes the label; it projects the label's corners and unions them. A label "behind" a wall but with `no_depth_test` still draws, so `_label_shown` still returns the text. A working technician would notice "the lounge-carpet label sits on the laundry-side wall". The author flagged this as a founder concern ("labels drawn through walls").

- **F-13 (NOTE).** The instant wet-to-dry change at `decide-claim` is unchanged. `apply_zones` paints wet while `dryingProgressPercent < 100`; the service sets all zones to 100 (or 40 for `replace-flooring`'s lounge-wall) on `decide-claim`. No fade, no timeline. Author flagged as a rules change (out of scope for this round).

- **F-14 (NOTE).** Carpet is a flat colour. Author flagged as needing an approved carpet texture. Unchanged.

- **F-15 (NOTE).** No tide line, no standing water. Author flagged as needing an approved texture, D4. Unchanged.

- **F-16 (NOTE).** `washing_machine.glb` is loaded by name, sha256 `ceb68a06...`. The asset log says "class of the LG WD1408NPW 8 kg front loader, 0.600 x 0.850 x 0.675 m". The retailer listing is referenced. Real-dimensions.json records the same. The manifest records the model was built from simple solids in `tools/build_equipment.py`. The audit checks `arrays_hash` matches the on-disk file, checks the role materials, checks the placement. No geometry-tolerance check (e.g. that the cabinet is actually 0.6 × 0.85 × 0.675 m). The cabinet is built from `-0.30..0.30` × `-0.315..0.3375` × `0.02..0.85` — that is 0.6 × 0.6525 × 0.83 m, **not 0.6 × 0.675 × 0.85 m**. The door extends to `y = -0.3375`, the cabinet from `-0.315..0.3375` is 0.6525 m wide; the *real* listing's depth is 0.675 m to the front of the door, so the box including the door ring at `y = -0.33..-0.315` covers `-0.33..0.3375` = 0.6675 m. The triangle footprint is `x ∈ [-0.30, 0.30]` = 0.6 m wide; `y ∈ [-0.3375, 0.3375]` = 0.675 m deep; `z ∈ [0.0, 0.85]` = 0.85 m tall. **The actual model is 0.6 × 0.675 × 0.85 m. Matches the manifest's first dimension value of 0.6, but the manifest's second dimension is `0.675` (which matches `y`) and third is `0.85` (which matches `z`).** The manifest records "Blender x, y, z (z up)". So `[0.6, 0.675, 0.85]` is x, y, z in Blender's convention (z up, depth is y). The real-dimensions record is `[0.600, 0.850, 0.675]` which is W, H, D in retailer convention. **Different axis orders describe the same box** — Blender's (x=0.6, y=0.675, z=0.85) corresponds to real-world (W=0.6, D=0.675, H=0.85), matching the real W×H×D of 0.6 × 0.85 × 0.675. **Correct**, but a future reviewer comparing the two arrays directly will think they disagree. **Documentation hazard, not a model error.**

- **F-17 (NOTE).** Equipment prop placement: `prop_0` is the washing machine, but the laundry wall at `x = 6` (east wall) has `wall_2.glb` pieces at `(6, 1..7)` rotated 90° — i.e. perpendicular to the x-axis. The wall is 2 m thick on the kit grid, so it runs from `x = 6` to `x = 8` (a `wall_2.glb` rotated 90° spans `x = 6..8, z = 1..3` etc.). The washing machine at `(4.6, 0, 0.45)` sits **inside the laundry** (laundry is `x = 0..6, z = 0..2`, the door is at `(1, 2)`). Good. The dehumidifier at `(6.8, 0, 4.4)` is on the *east* side of the east wall (which runs `z = 1..7` at x ∈ [5..7] for the 90° rotated pieces), and `z = 4.4` is in the middle of the lounge wall. The wall at `x = 5` (perpendicular to x) is `wall_2.glb` at `(5, 2)` — that is *inside* the lounge-wall zone. **The dehumidifier at `(6.8, 4.4)` is outside the house**, on the yard. Author put it on "the slab by the east wall". Consistent.

## 2. Does any fix break an earlier guarantee?

- **RUL-2a (rules only in the service).** `claim_panel.gd show_claim` reads `option.id`, `option.label`, `option.effects.*`, `option.simulationBoundary`, `option.shownConsequence` and formats strings. No rule decisions. `apply_zones` paints wet/dry from `dryingProgressPercent` only. **No client rule decision.** Pressed-check passes by reading the diff.
- **Display equals service at every checkpoint.** The new row-reuse keeps the chosen/consequence fields fresh on every call. `_show` is called from `state_changed`, which is called by `RWServiceClient.refresh`. The timer fires every 1 s, the harness `show_view` awaits `level.refresh()` first. Pressed-check: if `RWServiceClient.refresh` is a `request` that sends a `get-world` and waits for the response, the latest state is rendered before the move. I cannot confirm this from the diff (`RWServiceClient` is unchanged), but the row-reuse makes one-frame stale impossible, and `state_changed` is synchronous in Godot signals.
- **C10/C11 controls.** `tools/run_level.py` got a new `claim_controls` function (six forgery controls) and a new `expected_claim` / `level_for` / `expected_display` rewrite. The new controls forge display snapshots and assert each is caught. Six controls:
  1. decision card showing 5 options → caught.
  2. decision card showing 3 options → caught.
  3. an effect value the service never sent → caught.
  4. the unsafe option's simulation-boundary mark hidden → caught.
  5. the unsafe option shown with no consequence (NEG-2b) → caught.
  6. the home base shown at the claim checkpoint → caught.
  7. home base after completion showing the pre-claim stats → caught only if changed.

  The author reports 11 controls caught (claim audit's controls list now includes 13+; the harness's 7 controls overlap in claims? I count claim_audit's 13 controls). The control suite is broader than C10/L10 alone; the diff adds L2-specific controls without removing L1 controls (no diff in L1 paths).
- **L1 runs on the same main scene.** `project.godot` `run/main_scene` is now `res://levels/world/world.tscn`, which `instantiate`s both `home_base.tscn` and `claim_site.tscn`. L1's run JSON still has `setup: {goto: "briefing"}` and the L1 expectations are not in this diff. `world.gd _ready` adds both levels, calls `_show_level(HOME)` first, so on a fresh start the home base is visible. The claim site is hidden until a claim is opened. **L1's visual path is unchanged** when there is no claim. The `set_active` call hides the site and HUD. Limit: I cannot confirm the L1 filmed run replays cleanly under the new main scene.
- **Forged-effects refusal (NEG-2a).** The `l2-claim.json` run includes `{"id": "l2-forged", "expectedRevision": 2, "type": "decide-claim", "optionId": "dry-in-place", "effects": {"dryingTimeHours": 1, "costAud": 0, "clientSatisfaction": 99, "reputation": 99}}` after the `enter-claim`. The run asserts `response.status == 400` and `response.code == "invalid-command"`, and `claim.stage == "on-site"` (unchanged). **The service must reject a decide-claim that carries effects.** The diff does not touch the service; the run relies on the service's existing reject (the run author previously wrote this run). Limit: I cannot confirm the service still refuses; the schema SHA is bumped (`0fd14739...` → `683c92d2...`), which means the service's schema hash changed, which the diff does not explain (the diff does not touch the service). **The schema bump is unexplained.**

- **F-18 (NOTE/BLOCKING-adjacent).** `RWTypes.SCHEMA_SHA256` is bumped from `0fd147396bcd93d3171ca776c1f51ed46c69cc16cb3f48fdbb412d51801bdda8` to `683c92d25e773c6ce610e785ada65e17d9bbb02d23b86e6bcf3f9a6d5c0ba9d3`. The diff does not change the service (`rw-service head 99984f47`, unchanged). If the service's schema hash is `0fd14739...` (as it was last round), the client's check `SCHEMA_SHA256` constant now mismatches. **Phase4 step 2 (`check_types.py`) compares the generated types with the service's schema** and would fail. The diff adds `RWTypes.CLAIMSTAGE_*`, `RWTypes.ZONEID_*`, `RWTypes.ZONESURFACE_*`, `RWTypes.OPTIONID_*`, `WORLD_STATE_KEYS += "claim"`, and three new command builders. These add constants to the client; the *service* is unchanged. The schema SHA the client types encode is the client's hash of the service's `world.schema.json`. If the service's schema is unchanged, the SHA must equal `0fd14739...`. The new SHA `683c92d2...` must therefore equal the SHA of a *new* `world.schema.json` that **was not in this diff**. **Either the service was actually changed (contradicts the run facts) or the client types are now out of sync with the service.** I cannot run `check_types.py` to confirm. If the service was changed, the run facts ("The service did not change in this round (rw-service head 99984f47)") are wrong. **This is the most concerning finding**: see F-18 BLOCKING.

## 3. Row-reuse safety

- Same as analysis in §1. The row source is a stringified options array; rebuild is gated. `_fields` (title, site, technician, fee, stage, evidence, chosen, consequence, learning_outcome) are retexted every call. **The card cannot show options the latest service state no longer holds**, because `_panel.show_claim(claim)` is called from `_show(state)`, which derives from `state_changed` (always the latest state); and the row set is rebuilt if and only if `options` differs. The chosen/consequence line is retexted every call. **Safe.**

## 4. `world.show_view()` calling `level.refresh()` before the move

- New: `await _client.refresh(); var level := _active(); ... await level.refresh(); await level.show_view(view)`.
- The first `await _client.refresh()` is the original call. Then `_active()` reads `shown_level()`, which is determined by `_site.visible / _home.visible`. At the time of the call, the latest `state_changed` has already routed the visible state (via `_show_level(level_for(state))`). `_active()` returns the correct level.
- The second `await level.refresh()` calls `_client.refresh()` again (the level's own refresh), then re-renders. The service is read **2 times** per `show_view`. The first read updates `_site.visible` (if the claim transitioned to complete during the move); the second read happens *after* the first `_client.refresh` returns, but `_active()` was captured *before* the second read, so if the level switches during the second read, the second read is against the wrong level. Limit — I cannot confirm.
- If `level_for(state)` did not change between the two refreshes, the second refresh is a redundant call that adds one round-trip to the service. **No display fault is hidden**, because the new state was already applied to the level before the move started.

- **F-19 (NOTE).** The double-read means the level may be wrong for one frame if the claim transitions to complete mid-`show_view`. The harness's `run_level.py show_view` script (not in this diff) calls `camera_ready` after `show_view`; by the time the camera arrives, the level has switched and the camera ends up in the wrong place. **Possible display fault** for a claim complete during a checkpoint's `show_view`. Limit: I cannot run the filmed run; the author reports the filmed L2 run passed.

## 5. Scope: anything beyond the round 3 notes?

- `tools/check_types.py` path bump, `tools/run_harness.py` path bump, `tools/bench.py` path bump, `tools/service_check.py` path bump — all bump from `D:\ug-wt-rw-service` to `D:\Restoration World\rw-service`. **Scope creep**, but justified (the service moved).
- `tools/phase4_check.py` PATH hardening (`gate_env`, `POWERSHELL`, `run_harness` import). **Scope creep** for the round 3 note 5 fix, but the original task allowed tool-side changes; the diff comment cites "Gate tools (ef852c3)".
- `tools/export_check.py` Godot path import. Same.
- `client/harness/material_audit.gd` adds `concrete_floor_wet.tres`, `beige_wall_wet.tres`, `carpet.tres`, `carpet_wet.tres`. **New materials** added by the diff but referenced in the asset log. The wet materials and carpet are added here; the round 3 note 8 says "carpet is a flat-colour stand-in until a carpet texture gets the founder's OK" — these materials are the stand-ins. New materials outside the note-3/6/7/8 scope, but required for the claim site to render wet zones. Acceptable.
- `client/levels/l1_home_base/home_base.gd` `set_active(on)`. **New method** on the home base; the level-switching machinery in `world.gd` calls it. Required by the L2 world change. Acceptable.
- `client/core/rw_types.gd` SCHEMA SHA bump + new constants. **F-18 above**, unexplained.

## 6. Look: what still reads as unreal to a working technician?

(F-11 to F-15 are the author-flagged items; I add:)
- **F-20 (NOTE).** A washing machine with a `glass` door is drawn; the door is a `cylinder` primitive (`prism_x` is for the van; the washing machine uses `cylinder`) — a circle, not a circle-in-a-ring. From the wide camera the door reads as a black disc with a grey rim, but a working technician knows a front-loader door is a *glass circle with a black-tinted porthole*. Glass colour comes from `glass.tres`; I cannot inspect the colour from the diff, but the asset log says it's a "no textures" `ORMMaterial3D`. If it's a flat colour, the door reads as a single coloured disc. **Acceptable for an L2 stand-in.**
- **F-21 (NOTE).** The detergent drawer is described as a `box` on the cabinet front at `z = 0.755..0.815`. That's on the *top* of the cabinet (which goes up to z = 0.85). The drawer's front face is on the *back* of the machine (y = -0.33), so it reads as a rectangle on the back wall, not a drawer. **A working technician would notice**; the diff is a stand-in.
- **F-22 (NOTE).** The "programme dial" is a tiny cylinder on the *back* of the cabinet (y = -0.335, facing -y). It should be on the front, above the door. **Stand-in.**
- **F-23 (NOTE).** The dehumidifier at `(6.8, 4.4)` faces 90° (y axis). A dehumidifier's air intake is usually one face; the prop is a `box`, so the orientation reads as "this side is the front". The author already noted a dark-look issue in R1; L2 inherits that fix. Acceptable.
- **F-24 (NOTE).** The two air movers are 0.4 m apart, both pointing 90° (east, away from the house). A working technician would point them at the wall. The pose is a stand-in.
- **F-25 (NOTE).** No label on the props; a working technician would expect "washing machine" or "dehumidifier" labels. Author flagged this implicitly (no rule for it).

---

## Findings

1. **F-18 (BLOCKING).** `client/core/rw_types.gd SCHEMA_SHA256` was changed from `0fd147396bcd93d3171ca776c1f51ed46c69cc16cb3f48fdbb412d51801bdda8` to `683c92d25e773c6ce610e785ada65e17d9bbb02d23b86e6bcf3f9a6d5c0ba9d3`. The service head is `99984f47` (unchanged from round 3). The diff adds `RWTypes.CLAIMSTAGE_*`, `RWTypes.ZONEID_*`, `RWTypes.ZONESURFACE_*`, `RWTypes.OPTIONID_*`, three new command builders, and `"claim"` to `WORLD_STATE_KEYS`. The schema SHA the client checks is the SHA of the service's `world.schema.json`. Either the service's schema changed (and the run facts are wrong) or the client constants are out of sync with the service. `phase4_check.py` step 2 (`check_types.py`) compares the client types with the service's schema and would fail on this mismatch.

   - Input: client `rw_types.gd` after the fix commit, service `world.schema.json` unchanged at `99984f47`.
   - Expected: the schema SHA in the client equals the SHA of `world.schema.json` in the service.
   - Actual: the SHA was bumped, no service change; the SHA is now an unexplained constant.

2. **F-1 (NOTE).** `RWScreenRead.opacity` treats an opacity-0 cover as not painting, so a faded overlay cannot hide a label below it. The `covered()` test relies on the cover being fully opaque; a deliberately-faded cover (e.g. an alpha-0.5 `ColorRect`) drops out of `paints()` and the label below reads as shown.

   - Input: a `ColorRect` with `modulate.a = 0.5` over a label at `modulate.a = 1.0`.
   - Expected: the label reads as `""` (covered).
   - Actual: `paints()` returns false (opacity ≤ 0 — but 0.5 > 0, so this case actually still paints; the bound `0.0` is too tight only for `a == 0`. A `ColorRect` at `a == 0` exactly does not paint. Real fade is 0 < a < 1, which does paint — false alarm. **Re-classifying F-1 as a NON-FINDING.**)

   - Re-evaluation: a cover at `opacity = 0` exactly does not paint (correct, since the cover is invisible). A cover at 0 < opacity < 1 paints (semi-transparent cover is still visible, and should still cover). The implementation handles both. **F-1 retracted.**

3. **F-3 (NOTE).** Zone labels at the new "claim-wide" camera pose (distance ≈ 17 m, `pixel_size = 0.005`, `font_size = 48`) project to ≈ 4 px on screen, below `MIN_TEXT_PX = 12`. `_label_shown` will return `""` for all three zone labels at this checkpoint.

   - Input: a `Label3D` at `position (1.5, 2.9, 1.0)`, `pixel_size = 0.005`, `font_size = 48`, viewed from `(5.2, 16, 7.6)` looking at `(4.6, 0, 3.2)` at 1920 × 1080 fov 50.
   - Expected: the label text reads back as a string.
   - Actual: `(outline.size.y / 2) ≈ 4 px < 12 px` → reads back as `""`. The `claim-wide` checkpoint's zone labels fail `displayed_state()`.
   - File: `client/levels/l2_claim_site/claim_site.gd` `ZONE_ANCHORS` and `VIEWS["claim-wide"]`.

   - Mitigations: bump `font_size` to ~144 (48 × 3) so projection ≥ 12 px, or lower `pixel_size`'s effect by moving the camera closer. Either changes the LAY check measurements and is out of scope for note 3.

4. **F-4 (NOTE).** World-space `Label3D` opacity in `_label_shown` uses only `label.modulate.a * (1.0 - label.transparency)`, not the parent chain. A label under a `Node3D` with reduced `modulate.a` would be reported as fully opaque while `RWScreenRead.opacity` (used by the panel) walks parents. Inconsistent.

   - File: `client/levels/l2_claim_site/claim_site.gd _label_shown` vs `client/ui/screen_read.gd opacity`.

5. **F-6 (NOTE).** `phase4_check.py` guard accepts any folder with a `phase4-check.json`, even if the JSON is from a foreign process. Author noted this in the comment; acceptable as a known limitation.

6. **F-8 (NOTE).** `tools/l2_values.ts` uses `'12 Fictional Rd'`, the run uses `'12 Fictional Road'`. If the service canonicalises, fine; if not, the replay and the run diverge. Maintenance hazard.

7. **F-16 (NOTE).** `washing_machine.glb` size: the model is 0.6 × 0.675 × 0.85 m (Blender x, y, z with z up). The manifest records `[0.6, 0.675, 0.85]` "Blender x, y, z (z up)", matching. The `real-dimensions.json` records `[0.600, 0.850, 0.675]` in retailer W×H×D order. Different conventions, same box. Documentation hazard.

8. **F-19 (NOTE).** `world.show_view` reads the service twice; if the claim completes mid-`show_view`, `_active()` was captured before the second read and may be wrong. Possible display fault at a `complete-claim` checkpoint.

9. **F-20/F-21/F-22 (NOTE).** Washing machine prop stand-ins: the detergent drawer is on the back, the dial is on the back. Acceptable for L2.

10. **F-7 (NOTE).** `_declared` placement comparison uses `is_equal_approx`, which is exact for the two controls added (1 m translate, 90° rotate). No multi-axis controls. Acceptable.

11. **F-2 (NOTE).** No unit test covers a panel-internal cover (a child of the panel's own VBox covering a sibling label). `is_greater_than` is order-dependent. Likely fine because the panel's option rows don't paint over each other, but unverified.

---

## Checks I could not run

- Filmed L2 run (the commit's claim that the run passed after the fixes).
- The three panel mutants each turning the new test red (opacity / size / covered each switched off).
- `check_l2_values.py` and its control catching a hand-edited values file.
- `check_kit.py` for the new washing machine prop.
- `phase4_check.py --out precious/` refusing to delete.
- Whether `check_types.py` passes after the SCHEMA_SHA bump (this is the strongest signal that F-18 is real — if it passes, the service was changed and the run facts are wrong; if it fails, the client types are out of sync).
- The actual on-screen pixel size of zone labels at the new camera pose (F-3).
- The actual on-screen output of the L1 run under the new main scene.

---

VERDICT: BLOCKED
REVIEWED-HEAD: 17ca1abbde3657b5326aa531d5f3048848381e4c