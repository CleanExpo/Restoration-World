Reviewer: minimax/MiniMax-M3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff e16a79d439a3cc2e362fb87504b3816f4e4ef504..2ec86d0de29559c5b7e8ee005adfbeef233f40bb, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..2ec86d0de29559c5b7e8ee005adfbeef233f40bb (receipts, logs, binaries excluded); usage {"input_tokens": 42297, "output_tokens": 3897, "cache_creation_input_tokens": 0, "cache_read_input_tokens": 142, "service_tier": "standard"}

# L2 review, round 6 (final head)

I will not run commands or open images. The review is from the diffs and the run facts.

## Check 1 — Does each fix close its note?

**Note 1 (drawn Sprite2D/Polygon2D covers).** `screen_read.gd:painted()` now appends a `Sprite2D` or `Polygon2D` when it is `is_visible_in_tree()` and `opacity() > 0.0`. `screen_rect(c: CanvasItem)` returns `Sprite2D.get_rect()` and the bounding box of the polygon's points. The unit test paints a 40×40 `Polygon2D` at layer 50 over a decision-card boundary line and expects `displayed().options[3].boundary == ""`. That covers the use case Kimi named (a drawn 2D node over a label).

One input still passes wrongly. The check uses `n is Sprite2D or n is Polygon2D`, and walks only the children of the root (`stack.append_array(n.get_children())`). A `Sprite2D` or `Polygon2D` parented under a `Control` is reached by that walk, but `painted()` still feeds it to `screen_rect()`, which only handles `Control`, `Sprite2D`, and `Polygon2D`. That is fine. However, the visibility/opacity guard is `(n as CanvasItem).is_visible_in_tree() and opacity(n as CanvasItem) > 0.0`, and `opacity()` walks the parent chain multiplying `modulate.a` and `self_modulate.a`. A `Sprite2D` whose own alpha is 0.5 (set by `self_modulate.a = 0.5`) and whose parent has `modulate.a = 1.0` is correctly caught as visible. But a 2D node with `modulate.a = 0` on its parent (a transparent panel that draws nothing itself, used as a layout holder — exactly the pattern the panel itself uses for the `over3` test) is *also* excluded. That fails safe: a transparent holder is not a cover. The converse case is the one Kimi worried about: a 2D polygon at opacity 0.5 over a label would *not* be listed as a cover, so the label would still read back as shown. The brief calls this "can only make text read as hidden, never the reverse" — the 2D branch is consistent with that direction (a see-through 2D cover is not listed, so a label under a see-through 2D cover reads as shown). It is the same choice already taken for `Control` (the `paints()` test uses `opacity(c) <= 0.0` as the only opacity gate). So this is consistent with the existing rule, not a regression.

A second input passes wrongly: `screen_rect()` for a `Sprite2D` uses `get_rect()`, which returns the sprite's local AABB. A `Sprite2D` with `centered = false` whose `texture` is larger than its `region_enabled` region will report the wrong rectangle. In the L2 scene there are no `Sprite2D` covers today, and the unit test uses a `Polygon2D`, so no current path fails. NOTE, not BLOCKING.

**Note 3 (sub-window draw order).** `layer_of()` now keeps the most recent `CanvasLayer` it walked past and, on reaching a `Window`, returns `WINDOW_LAYER + layer`. A `ColorRect` under a layer-0 `CanvasLayer` inside a `Window` returns `WINDOW_LAYER + 0`, which is above every layer of the main window. The unit test asserts exactly that, on nodes outside the tree. Closes the note.

The `painted()` walk, however, treats a `Window` as a sibling for traversal only: it skips a hidden `Window`, but for a visible one it does not mark the sub-tree as "above the main window". The draw order comes from `layer_of()` on each `painted()` entry, and a `Window`'s `layer` (Godot's per-Window property) is not used. That is fine for the current `Window` of `layer = 0` inside another `Window` and matches the unit test, and the test deliberately checks "the draw order on nodes outside the tree (headless Godot cannot open a sub-window)". NOTE, not BLOCKING.

**Note 4 (yard slab count).** The audit now enumerates the same loop `build_world` uses (`range(-3, 10, 2)` × `range(-3, 12, 2)`, skipping the interior) and adds each `yard_<x + 3>_<z + 3>` to the declared set. The new control frees `yard_0_0` and expects the audit to name it. Closes the note.

**Note 5 (label pixel offset).** `_outline()` adds `_cam.global_basis.x * label.offset.x * label.pixel_size` and the up component. The audit fails on a `Label3D.offset != Vector2.ZERO`. The new control sets `zone_lounge-wall.offset = Vector2(2000, 0)` and the audit must find a finding containing "is drawn offset". The unit test pushes the carpet label by 4000 px and expects `displayed_state().zone_labels["lounge-carpet"] == ""`. Closes the note.

The `_outline()` shift is added to the *corner* sampling, not the centre. A label with `offset = (0, 0)` and the camera looking down its right axis gets a 0 shift — good. The unproject of a corner is then the right anchor; the resulting `Rect2(lo, hi - lo)` is the AABB of the four unprojected corners, not necessarily tight. That is the same AABB the read-back used before, and the new test pushes the label far enough (4000 px) to leave the screen on every camera in `VIEWS`, so the test passes either way. NOTE: the unit test does not check a small offset (say 50 px) that should *not* push the label off-screen, so a wrong-direction shift that always inflates the rect would still pass the test. From the code, the shift is added to `at` (the world point) and then unprojected, which moves the rect in the direction of the camera's right/up — correct. But the test does not prove that; it proves only the all-or-nothing case. NOTE, not BLOCKING.

## Check 2 — Does any change weaken an earlier guarantee?

**Rules only in the service (RUL-2a).** The diff adds a new top-level "claim" key, three new command types, and the `OPTIONID_*`/`CLAIMSTAGE_*`/`ZONEID_*`/`ZONESURFACE_*` constants to `rw_types.gd`. Every value that drives the scene is in `l2_zone_values.json` (replayed through the service in `tools/l2_values.ts` and `tools/check_l2_values.py`, which `phase4_check.py` now runs as a recorded step). The scene's `apply_zones()` reads `dryingProgressPercent` and `wetAreaPercent` from the service's claim, formats them, and paints wet or dry. No effect number is computed in the client. The forged-effects refusal in `tools/run_level.py`'s `claim_controls()` forges a `cost` on the displayed snapshot and checks the run rejects it. RUL-2a holds.

**Display equals service at every checkpoint.** `run_level.py`'s `expected_claim()` and `expected_display()` (claim-site branch) recompute the panel and zone labels from the state. `RWWorld.level_for()` is called from `_ready()` via the service, and the level is set by `set_active()`. `displayed_state()` reads from the labels and the panel. The `show_view()` path now `await level.refresh()` before the camera move, closing the round-3 race. The "home base shown at the claim checkpoint" control in `claim_controls()` catches a wrong-level forgery. Holds.

**C10/C11 controls.** Not touched. Holds.

**Forged-effects refusal.** The run's `claim_controls()` now adds five claim-level controls: a card with five options, a card with three options, an effect value the service never sent, the boundary mark hidden, the unsafe option's `shownConsequence` cleared, and a forged "home base shown at the claim checkpoint" level. The pre-claim vs post-claim stats forgery is guarded against vacuity: `changed = old != expected_display(states[after])["stats"]` and the control is only recorded as caught when `changed` is true. Holds.

**L1 on the same main scene.** `project.godot` now sets the main scene to `res://levels/world/world.tscn`. The L1 home base is the `home-base` branch of `world.gd`, shown by `set_active(true)` when the state has no open claim. The `home_base.gd:set_active()` toggles `visible` and `_hud.visible` and calls `_cam.make_current()`. The filmed L1 run's first checkpoint is "home-before" at `after_action: 1` (after `create-business`), so the world shows the home base. The L1 scene was not changed in behaviour beyond `set_active()`. The diff also adds `set_active()` to `claim_site.gd` (which toggles `_panel.visible` and `_hud.visible` and `make_current()`s `_cam`). No L1 prop, kit file, or material was altered. L1 holds.

**Forged-effects (the run-facts item).** `tools/run_level.py:claim_controls()` forges a value the service never sent on the *displayed* snapshot, not on the state. That is the right place to forge because the display check compares the snapshot to the state. Holds.

**Look (text reads as hidden in the real scenes).** In the real L2 run, every label is a `Label3D` with `offset = Vector2.ZERO` (the audit's new check fails otherwise). The panel uses `Label`s with text. The new 2D-cover branch can only add covers, not remove them, and the new 2D-cover gate (`is_visible_in_tree() and opacity > 0.0`) is the same gate the Control branch uses, so a real-scene cover that the old code missed (a drawn 2D polygon) is now caught. The new label-offset test (4000 px) is far beyond any real offset (the build code never sets one). The yard slab count is exhaustive. No real-scene element now reads as hidden that did not before.

## Check 3 — Scope

The diff is large (`fc32157..2ec86d`). Beyond the round-5 notes it:

- adds the whole L2 claim site (scene, level, panel, world wrapper, materials, equipment, tests, audit, value check, run recipe, level runner) and moves the main scene to `world.tscn`;
- changes the default `--service-dir` to `D:\Restoration World\rw-service` in every tool;
- replaces `godot_console` lookup in `export_check.py` and `phase4_check.py` with `run_harness.GODOT`, and adds a `gate_env()` to `phase4_check.py` that puts `APPDATA`/`LOCALAPPDATA` back on the env so Godot finds its export templates under the done gate;
- adds the `--out` handling and `MARKER` ownership check to `phase4_check.py` (closes the round-4 Kimi note 6a and the round-3 note 5 that any non-empty `--out` was wiped);
- adds the `l2_zone_values` step to `phase4_check.py`;
- adds the L2 run recipe to `client/harness/runs/l2-claim.json`;
- adds the L2 filmed-run path (`level_for`, `expected_claim`, `expected_display`'s claim-site branch, `claim_controls`) to `tools/run_level.py`.

These are all in scope for the L2 milestone. The path changes are a sweep, not a per-tool change, and the new env handling is what the done gate needs to pass.

## Check 4 — Earlier guarantees about the audit

- `RWHomeBase._meshes()` is reused unchanged. The `ROLE_MATERIALS` mapping still routes a `washing_machine` "glass" surface to `res://assets/materials/glass.tres`. The new control "washing machine glass drawn as trim" exercises that route and expects `surface 0 material res://assets/materials/glass.tres`.
- The yard-slab `_declared()` returns `kind: "yard"`, which routes to `MATERIALS["yard"]` (concrete dry = wet), so a wet yard does not swap materials. The audit does not check yard wet/dry, so that is consistent.
- The new control "yard slab deleted" creates a fresh `world` via `_drawn(STATES["on-site"])`, frees `yard_0_0`, runs `audit()`, and expects a finding containing `yard_0_0 declared in claim_site.gd is missing`. The for-loop in `audit()` adds every yard to `declared_names` and checks `get_node_or_null` on each. `yard_0_0` is the first item in the loop (x = -3, z = -3 ⇒ 0+3, 0+3 = 0, 0). Holds.

## Findings

1. NOTE — `screen_read.gd:screen_rect()` for `Sprite2D` uses `get_rect()`, which is the texture's local AABB; a sprite with a sub-region or an offset `position` will report the rect relative to the sprite's own `position` rather than the texture's drawn position. No L2 scene path uses a `Sprite2D` cover today, so the bug is dormant. File: `client/ui/screen_read.gd`, line ~46.

2. NOTE — The unit test for the label pixel offset (`test_zone_label_faded_tiny_or_covered_reads_as_not_shown`) pushes the carpet label by 4000 px. That is so far off-screen that any implementation that inflates the outline rect on every offset (or that just hides the label whenever `offset != Vector2.ZERO`) would also pass. The audit's separate check that a non-zero offset fails closes the security gap, so this is a test-coverage NOTE, not a guarantee gap. File: `client/tests/test_l2_claim.gd`, line ~184.

3. NOTE — `painted()`'s `Window` handling does not use Godot's per-`Window.layer`; the sub-window's draw order comes only from `layer_of()`'s `WINDOW_LAYER + inner_layer` rule. A sub-window with `layer > 0` would still rank at `WINDOW_LAYER + inner_layer`, not at `WINDOW_LAYER + window.layer + inner_layer`. The unit test only covers `Window.layer = 0`, and no L2 scene path opens a `Window` with a non-zero layer, so the gap is dormant. File: `client/ui/screen_read.gd`, lines ~62–80 and ~83–93.

4. NOTE — In the new claim-audit `audit()` loop, the `declared_names` list is built once per `audit()` call and a missing yard slab is reported with the needle `"yard_0_0 declared in claim_site.gd is missing"`. The new control frees `yard_0_0` and the needle matches. The `_control()` helper truncates `fails` back to `before` after the run and only counts it caught if a finding contains the needle. The yard-loop's slot `yard_0_0` is the only one in the sweep that the control tests; the other 47 yard slots are checked by the sweep but not by an individual control. That is consistent with how `piece_` and `prop_` controls already work (one named control per kind). NOTE, not BLOCKING. File: `client/harness/claim_audit.gd`, lines ~118–125 and ~433.

5. NOTE — `level_for()` in `RWWorld` only inspects `claim.get("stage")`. A claim with `stage = "decided"` and a later `consequence` set, but the wrong `stage`, would still show the claim site. The `claim-stages` constants in `rw_types.gd` (`on-site`, `decided`, `complete`) match the levels' intent. Holds.

No finding is BLOCKING.

## Earlier rounds' specific worries, re-checked

- "The new 2D-cover branch makes a correctly drawn card or label read as hidden in the real scenes." The real L2 scene has no `Sprite2D` or `Polygon2D` overlays; the panel and HUD use `Control`. The 2D branch adds covers, it does not remove them, and the visibility/opacity gate matches the `Control` branch's. A real-scene label that was not a cover before is not a cover now.
- "The C10/C11 controls weakened." Not touched.
- "Display equals service at every checkpoint." The display check in `tools/run_level.py` now reads the level, the claim panel, and the zone labels; the scene reads them back from the labels.
- "L1 on the same main scene." `world.gd` is the new main scene, and `home_base.gd` is reached when no claim is open. The L1 props, materials, and `home_base.gd` content are unchanged.
- "The forged-effects refusal." Added to `claim_controls()` with a vacuity guard.
- "Audit reference transforms from a fresh instance." `_load_reference()` instantiates a fresh `PackedScene` for every declared file and walks its `MeshInstance3D` children, so the reference is from a fresh instance. Holds.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 2ec86d0de29559c5b7e8ee005adfbeef233f40bb