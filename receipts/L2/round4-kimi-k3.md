Reviewer: openrouter/moonshotai/kimi-k3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff a7babdacf15190702efa312fbe3f67005634802b..17ca1abbde3657b5326aa531d5f3048848381e4c, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..17ca1abbde3657b5326aa531d5f3048848381e4c (receipts, logs, binaries excluded); usage {"prompt_tokens": 49159, "completion_tokens": 29068, "total_tokens": 78227, "cost": 0.44583027, "is_byok": false, "prompt_tokens_details": {"cached_tokens": 0, "cache_write_tokens": 0, "audio_tokens": 0, "video_tokens": 0}, "cost_details": {"upstream_inference_cost": 0.44583027, "upstream_inference_prompt_cost": 0.07521327, "upstream_inference_completions_cost": 0.370617}, "completion_tokens_details": {"reasoning_tokens": 28053, "image_tokens": 0, "audio_tokens": 0}}

# L2 round 4 review — fix commit a7babda..17ca1ab (service unchanged at 99984f47)

Review basis: diffs only. I could not run Godot, gdUnit, the audit, the values check, or view frames. Where a claim rests on the author's evidence (filmed run, 11 controls, 6/6 tests, mutants, check_kit, delete-guard behaviour) I say so. One diff-reading note: `claim_site.gd` shows `label.text.count("` split across two lines; a literal newline there would not parse, and the reported gdUnit/audit passes require the file to parse, so I read it as an escaped `"\n"` mangled in the diff, not a defect.

## 1. Does each fix close its note?

- **Note 3 (read-back): closed for the gaps named.** `screen_read.gd` multiplies `self_modulate.a` and every ancestor `modulate.a` (correct for Godot's draw model); `paints()` excludes non-painting containers (the zero-size-root miss) while `painted()` walks full depth and skips hidden layers; `covered()` orders by canvas layer then `is_greater_than` and excludes the cover being the label itself or its ancestor (so the PanelContainer stylebox behind each label is not self-occlusion). The panel adds opacity/scale/cover checks; zone labels add opacity and per-line height checks and now take covers from all layers. The unit test's three mutants (alpha 0, 0.1 scale, ColorRect at depth under a zero-size root in layer 50) each go red per the evidence. Residual inputs that still pass wrongly are findings 1–4 below.
- **Note 4: closed.** `camera_ready()` awaits `_active()`, which resolves from live visibility.
- **Note 5: closed for the stated case.** Non-empty folder with neither `.phase4-out` nor `phase4-check.json` → refusal, exit 2, before `rmtree`. Residual edges: finding 6.
- **Note 6: closed at the declared scope.** Every mesh must sit under a declared piece (`{}` → finding), and each piece's local transform is compared with `PIECES`/`PROPS`/the yard name via `is_equal_approx` (default epsilon ~1e-5 m, so any visible move or turn fails). Controls for a 1 m move, a 90° turn, a role-material swap and a prop move are present and, with the seven older controls, match the reported 11. Boundary of the check: finding 5.
- **Note 7: closed.** The audit now reads one JSON file; `check_l2_values.py` requires byte-level JSON equality with the service's own `replayWorld` output (zones, labels, wet areas, on-arrival and per-option progress), fails closed (exit 2 on any runner problem, recorded as FAIL in C12), and its control is a real single-value forgery. I found no drift class in the values the audit draws that escapes: option add/remove/rename, label, wet area, progress, and zone-order changes all alter the compared JSON; `ZONEID_ALL` order is separately pinned by `check_types`. Values outside the file (costs, hours) are not drawn by the audit and are still compared live each filmed run.
- **Note 8: closed as scoped.** Props are declared, built, painted by disk-role and audited for role material and placement; wide cameras are much steeper (~74° elevation); card is 700 px with content height via min-size clamping on `PRESET_TOP_RIGHT`. The deferred look items are documented for the founder. I could not verify the GLB's 472 triangles/sha256, its surface role names, prop-to-wall clearances, or the new framing — these rest on the author's check_kit/audit/frames evidence.

## 2. Earlier guarantees

No regression found. The service is untouched; the client still sends `optionId` only and the forged-effects command and its 400 assertion in `l2-claim.json` are unchanged (NEG-2a); all new client code renders or reads back, holds no outcomes (RUL-2a); the display-vs-service comparison in `run_level.py` is unchanged and the audit's older controls are retained (baseline and aftermath checks intact); the main scene, `home_base.gd` and the L1 paths are untouched by this commit (`world.gd` changes are no-ops when home is active); `check_types`, parse and material audits are unaffected. The role-material path reuses the home base's `ROLE_MATERIALS` and adds a mapping audit for it.

## 3. Row-reuse safety

Safe. Rows encode only the options array; they are rebuilt iff `var_to_str(options)` changes (option add/remove/reorder/any field change all change the string; a spurious key-order difference would only cause an extra rebuild). `chosen`, `consequence` and `learning_outcome` are recomputed from the fresh claim on every `show_claim`, so no stale line can survive; `show_claim({})` clears rows and `_row_source`. Old rows are `remove_child`'d synchronously and `_rows` cleared, so `displayed()` cannot read freed rows. Tampered row text still reads back tampered (the designed failure).

## 4. `world.show_view()` refresh-before-move

It does not change what a checkpoint compares: the recorded states per checkpoint are the same, and no commands are issued between action and checkpoint, so the refresh returns identical state. It cannot hide a rendering fault — any wrong label still mismatches `expected_display`. The level's display was never driven by the world's 1 s timer (the level renders only from its own client via `refresh()`), so the change closes the same-frame race rather than papering over a live-refresh defect; with a 1 s camera move after the refresh, any legitimately rebuilt rows are laid out before the snapshot.

## 5. Scope

Everything in the fix diff maps to notes 3–8 or to bookkeeping for them (HANDOFF, ASSET_LOG, manifest, real-dimensions, .import). The row-reuse and `show_view` changes are disclosed as the race the note-3 work exposed. The `D:\ug-wt-rw-service` → `D:\Restoration World\rw-service` default changes appear only in the context diff (they predate round 3), not in this commit.

## 6. Look

Still reads as unreal to a working technician (founder-deferred items acknowledged): the roofless cutaway, floating labels drawn through walls, the instant wet→dry swap at decide-claim, flat-colour carpet, no tide line/standing water, no burst hose or water at the machine, no furniture, grey slab yard. Additions this round: the props are simple painted solids (from the build script coordinates, the door glass sits ~7.5 mm proud of the door ring and the detergent drawer ~5 mm proud of the control panel); the drying gear waits on the slab outside the east wall rather than being set up in the wet rooms; at ~74° the wide view reads more as a floor plan than a house.

## Findings

**Finding 1 — NOTE.** `paints()` whitelists control classes and misses others that paint.
Input: an opaque `RichTextLabel` with text (or `TextEdit`, `ItemList`, `ProgressBar`, `VideoStreamPlayer`, `SubViewportContainer`, or a custom `_draw` Control) in a CanvasLayer at layer 50, rect over the decision card's boundary line. Expected: `displayed().options[3].boundary == ""`. Actual: `"SIMULATION BOUNDARY: unsafe shortcut"`. File: `client/ui/screen_read.gd`, `paints()` (~lines 28–33).

**Finding 2 — NOTE.** Popup windows are invisible to `covered()`: a control under a `Window` has no `CanvasLayer` ancestor, so `painted()` files it at layer 0 and it can never cover the layer-11 card.
Input: an `AcceptDialog`/`Window` containing a `Panel` opened over the claim card. Expected: covered card labels read `""`. Actual: their text is returned. File: `client/ui/screen_read.gd`, `painted()`/`covered()` (~lines 38–66).

**Finding 3 — NOTE.** The panel size test reads only the vertical scale.
Input: `(panel.get_child(0) as Control).scale = Vector2(0.05, 1.0)` (text squished horizontally to unreadability, line height unchanged). Expected: `displayed().title == ""`. Actual: title text returned. File: `client/ui/claim_panel.gd`, `_shown()` (~lines 172–175).

**Finding 4 — NOTE.** The zone-label size test measures `Rect2` height including `2 * outline_size`, inflating per-line height up to 1.5× for a one-line label (outline 12 at font 48), so glyphs rendering at ~9 px/line pass the 12 px floor.
Input: a zone label whose `pixel_size` puts the glyph line height at 9–11 px at the checkpoint camera. Expected: label reads `""`. Actual: text returned. File: `client/levels/l2_claim_site/claim_site.gd`, `_label_shown()` (~lines 219–223) with `_outline()` (~line 240).

**Finding 5 — NOTE.** The placement audit compares only the piece node's local transform against the declaration: transforms above the piece (the `World` root) or inside a multi-node GLB instance are unchecked.
Input: in a control, `d[0].position = Vector3(2, 0, 0)` (whole site shifted; frames would show it), or moving a child node inside a prop instance. Expected: an audit finding. Actual: pass. File: `client/harness/claim_audit.gd`, `audit()` (~lines 128–134).

**Finding 6 — NOTE.** `phase4_check.py --out` edges: (a) `--out` at an existing regular file crashes with `FileExistsError` instead of the clean refusal; (b) the legacy exception deletes any non-empty folder that merely contains a `phase4-check.json`.
Input A: `--out D:\work\notes.txt`. Expected: refusal, exit 2. Actual: traceback. Input B: `--out D:\backup\old-receipts` holding a copied `phase4-check.json` plus `precious.txt`. Expected: refusal. Actual: folder deleted. File: `tools/phase4_check.py`, `main()` (~lines 70–78).

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 17ca1abbde3657b5326aa531d5f3048848381e4c