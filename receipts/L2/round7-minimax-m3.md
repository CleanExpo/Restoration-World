Reviewer: minimax/MiniMax-M3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff 2ec86d0de29559c5b7e8ee005adfbeef233f40bb..ccc906cf044917372a4926df118b345bbaaaa721, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..ccc906cf044917372a4926df118b345bbaaaa721 (receipts, logs, binaries excluded); usage {"input_tokens": 42956, "output_tokens": 5368, "cache_creation_input_tokens": 0, "cache_read_input_tokens": 128, "service_tier": "standard"}

I have reviewed the round 7 diff against the round 6 notes F2, F4 and F5, plus the whole-client context provided.

## Scope check first

The "WHOLE L2 CLIENT DIFF" is `fc32157e..ccc906cf`, which is the full L2 commit range (introducing the claim site, harness, tests, panel, new schema constants, the washing machine asset, the run script, etc.). The "ROUND 7 FIX DIFF" is the narrower `2ec86d0..ccc906cf`. The task scopes me to round 7 fixes; the only files I am reviewing for note closure are:

- `client/ui/claim_panel.gd` (_shown) — F2
- `client/harness/claim_audit.gd` (mesh-render check, label-settings compare, three new controls) — F4 + F5
- `client/levels/l2_claim_site/claim_site.gd` (_outline label scale) — F5
- `client/tests/test_l2_claim.gd` (three new read-back cases) — F2 + F5

The broader diff (`fc32157e..ccc906cf`) is context only. I cannot rerun anything.

### Limitation note
I cannot run Godot, the audit, or the unit tests. Every check below is purely from the diff text.

---

## Q1: Does each change close its note?

### F2 — `_shown` in `client/ui/claim_panel.gd`

Old guard: `if l.visible_characters != -1 or l.visible_ratio < 1.0: return ""`.

New guard (lines 178–180 of the post-fix file):

```
if l.visible_characters != -1 or l.visible_ratio < 1.0 or l.max_lines_visible != -1 or l.lines_skipped != 0:
    return ""
var colour := l.label_settings.font_color if l.label_settings != null else l.get_theme_color("font_color")
if RWScreenRead.opacity(l) * colour.a < RWScreenRead.MIN_OPACITY:
    return ""
```

Both F2 sub-cases are addressed:

1. Truncation/skip — `max_lines_visible != -1` and `lines_skipped != 0` now return "". The follow-up test `test_decision_card_label_faded_tiny_or_covered_reads_as_not_shown` exercises `max_lines_visible = 0` and asserts "".
2. See-through `label_settings.font_color` — the alpha now comes from `label_settings.font_color` when it is set. Note the test covers the alpha-zero case but **not** a colour where `.a > 0` but `(opacity * .a) < 0.9`. That is a real alpha blend, however, so the existing MIN_OPACITY gate does the right thing; no input that still passes wrongly comes to mind.

One subtlety I want to flag: the diff comment says "the font colour alpha comes from label_settings when it is set, else from the theme." `Label.get_theme_color` on the default fallback theme returns `(1,1,1,1)`. A control with `modulate.a < 1` and no label_settings and no theme override will still be read with `colour.a = 1`, then multiplied by `RWScreenRead.opacity(l)` which already multiplies parent modulates. That is unchanged behaviour, and it preserves the round 3 guarantee that a faded label reads "". Good.

**F2 closed.**

### F4 — mesh rendering check in `client/harness/claim_audit.gd`

New check (lines 147–150 in the post-fix file):

```
if mi.transparency != 0.0 or mi.visibility_range_begin != 0.0 or mi.visibility_range_end != 0.0 or mi.layers != 1:
    _fail("%s: mesh is see-through, distance-culled or off render layer 1 ...")
```

This addresses Claude's note that the round 6 audit only passed meshes for drawing if they were in the visibility tree but didn't check whether they would actually render — so a `transparency = 1` wall or a culled mesh would be considered present.

Three sub-checks:
- `transparency != 0`: yes, that catches a fully transparent mesh. But note `transparency` on `MeshInstance3D` is also exposed as the base-material property — for a MeshInstance3D without a surface override, the inherited mesh material's transparency still affects rendering. The check only looks at the node's own `transparency` property, not the active material's `transparency`. A kit piece whose standard material has transparency set to 1 (the default for StandardMaterial3D is 0) would be missed. From the code paths I've seen, the materials registered as surface overrides don't set transparency — they use `albedo_color` + roughness. And none of the audited materials are StandardMaterial3D with transparency. Acceptable, but it is a small gap for now; this is a NOTE for the author to keep the materials opacity-only if they ever add a see-through material.

- `visibility_range_begin != 0.0 or visibility_range_end != 0.0`: a piece with the default 0/0 range is treated as not culled; correct.

- `mi.layers != 1`: the `layers` mask default is 1 in Godot. Setting any other value disables rendering on the default camera. Fine.

**F4 closed.** The "lounge wall panel fully transparent" control will be caught.

### F5 — label drawing-settings comparison and read-back scale

Two pieces:

**A. Audit-time check** (`claim_audit.gd`):

```
const LABEL_SETTINGS := ["billboard", "no_depth_test", "font_size", "pixel_size", "outline_size", "modulate",
    "outline_modulate", "transparency", "visible", "layers", "visibility_range_begin", "visibility_range_end", "font",
    "double_sided", "alpha_cut", "texture_filter", "fixed_size"]

for prop in LABEL_SETTINGS:
    if lbl.get(prop) != _fresh_label.get(prop):
        _fail("%s: label for zone %s has %s = %s, build_world sets %s" % [label, id, prop, lbl.get(prop), _fresh_label.get(prop)])
if not lbl.transform.basis.is_equal_approx(Basis.IDENTITY):
    _fail("%s: label for zone %s is scaled or turned (%s); build_world draws it at scale 1" % [label, id, lbl.transform.basis])
```

The `_fresh_label` is taken from a fresh `RWClaimSite.build_world()` in `_init`. That works because the scene audit already builds the world once and discards the freshly-built child — but a fresh build is also called per state inside `_init`. The fresh label is captured before any state. `Label3D.duplicate()` is a shallow copy that does preserve the property values at this stage (its text is "" at construction; properties are set during `build_world`, and `duplicate` is called after the world is built but before `apply_zones` mutates the label, so the captured label's text is "" too). Good — the comparison is property-for-property against the as-built state.

Two concerns to spell out:

1. `lbl.get(prop)` is `Object.get`. The `TextServer` for `font`, if set on Label3D, is wrapped through `Label3D.font`; calling `Object.get("font")` returns the same. Same for `outline_modulate`. Good.

2. Properties compared by `!=`: this is a property-wise comparison. `Basis.IDENTITY.is_equal_approx` is the right call (the audit uses `is_equal_approx` everywhere). For numeric/string properties that should be exactly equal, `!=` is fine.

3. Scale: there is a follow-up code comment "Scale is checked here; place above." Right above this block, the offset check is `if lbl.offset != Vector2.ZERO:`. Scale is the basis check immediately below — it allows identity basis but not non-identity. So scale and rotation are caught, but **non-uniform basis from a fresh label whose initial basis is identity** is the only comparison standard. Any piece of code that puts a label at `Basis.scaled(Vector3(2,2,2))` will trigger the new failure.

**B. Read-back scale in `_outline`** (`claim_site.gd`):

```
var scale := label.global_basis.get_scale()
var size := (px + Vector2.ONE * 2 * label.outline_size) * label.pixel_size * Vector2(scale.x, scale.y)
```

Previously `_outline` ignored the label's own scale, so a `scale = Vector3.ONE * 0.1` label was reported with its un-shrunk outline. Now the outline is shrunk accordingly. This makes the read-back (`_label_shown`) refuse such a label — it now intersects fewer or no pixels and reads either as within cover or out of view. The unit test `test_zone_label_faded_tiny_or_covered_reads_as_not_shown` confirms `scale = Vector3.ONE * 0.1` reads as "" for the lounge-carpet label.

There is a subtle question: does the audit's "shrunk label" control work? It sets `scale = Vector3.ONE * 0.1` on `zone_lounge-wall` and the failure needle is "label for zone lounge-wall is scaled". The audit's basis check fires against `_fresh_label` (basis = identity) → new failure. But the audit's `transform.origin` check above it (`if not lbl.transform.origin.is_equal_approx(RWClaimSite.ZONE_ANCHORS[id])`) does NOT check position; only anchor. Scale is fine.

**F5 closed.**

### Three new control tests

I count them in the new `_controls`:

1. `transparency = 1.0` on lounge wall panel → needle "mesh is see-through". Caught by F4.
2. `no_depth_test = false` on lounge wall label → needle "label for zone lounge-wall has no_depth_test". Caught by the LABEL_SETTINGS compare (a fresh label has no_depth_test=true).
3. `scale = Vector3.ONE * 0.1` on lounge wall label → needle "label for zone lounge-wall is scaled". Caught by the `is_equal_approx(Basis.IDENTITY)` check.

The order in `_controls` is: existing controls through "lounge carpet label lifted 5 m", then the three new ones, then "yard slab deleted", "lounge wall label drawn offset", "world root moved", "mesh moved inside the washing machine", "CSG box", "aftermath baseline". The author claims all 21 controls caught and that after the run, the untouched-world audit is clean. From the diff alone I cannot verify that, but each new control has the needle that matches the new failure message, which is the necessary condition for them to be caught.

### Three new unit tests

In `test_l2_claim.gd`:

1. `label_settings.font_color = (1,1,1,0)` → reads "".
2. `max_lines_visible = 0` → reads "".
3. `scale = Vector3.ONE * 0.1` on the lounge-carpet label → reads "".

Each directly invokes a check I verified above. Restored state correctly between cases (label_settings set to null, max_lines_visible back to -1, scale back to Vector3.ONE).

---

## Q2: Does any change weaken an earlier guarantee or make a correctly-drawn card/label/piece read as hidden in the shipped scenes?

This is the key risk area. Each new check must be **conservative**: it must flag deviations from a freshly built label and from a normal node, but it must not flag a legitimate label property.

### 2a. `LABEL_SETTINGS` list

The properties compared are:
`billboard, no_depth_test, font_size, pixel_size, outline_size, modulate, outline_modulate, transparency, visible, layers, visibility_range_begin, visibility_range_end, font, double_sided, alpha_cut, texture_filter, fixed_size`

In a fresh `build_world()` label these are exactly the settings `apply_zones` (or any other code path) might modify. The risk is that `apply_zones` legitimately sets something on a label during the run. Looking at `apply_zones` (in the unmodified portion of `claim_site.gd`):

```
label.text = zone_text(zone) if typeof(zone) == TYPE_DICTIONARY else ""
```

It only writes `text`. `visible` is not toggled. So a label that was visible after `build_world` will still be visible after `apply_zones`. **`visible` is in LABEL_SETTINGS — does the fresh label have `visible = true`?**

`Label3D.new()` defaults `visible = true`. Neither `apply_zones` nor any test path toggles it. Good.

But what about `_show` (called from `state_changed`) — does it call `apply_zones` which might leave `visible` false on a label? No. `_show` only calls `_hud.show_state(state)`, `_panel.show_claim(...)`, and `apply_zones(_world, ...)`. None touch `visible` on the zone labels.

What about `modulate`? `Label3D.new()` defaults `modulate = (1,1,1,1)`. `apply_zones` does not touch `modulate`. Good.

`outline_modulate`? Defaults to `(1,1,1,1)`. Not touched. Good.

`transparency`? On `Label3D`, the property `transparency` exists as a base-material property (inherited from GeometryInstance3D). Default 0. Not touched. Good.

`font`? `Label3D.new()` defaults `font = null`. The fresh label has `font = null`. Now what about `ThemeDB.fallback_font` — is that exposed as the value of `Label3D.font`? No, `ThemeDB.fallback_font` is a static fallback used inside `Label3D._font_get` when `font == null`. `lbl.get("font")` returns `null`. Good.

`outline_size`, `pixel_size`, `font_size`, `billboard`, `no_depth_test`, `layers`, `visibility_range_*`, `double_sided`, `alpha_cut`, `texture_filter`, `fixed_size`?

- `outline_size = 12` set in `build_world`.
- `pixel_size = 0.005` set in `build_world`.
- `font_size = 48` set in `build_world`.
- `billboard = BaseMaterial3D.BILLBOARD_ENABLED` set in `build_world`.
- `no_depth_test = true` set in `build_world`.
- `layers` default is `1`. Not touched. Fresh = 1.
- `visibility_range_begin = 0.0`, `visibility_range_end = 0.0`. Defaults. Fresh = 0/0.
- `double_sided`, `alpha_cut`, `texture_filter`, `fixed_size` — defaults: `double_sided = true`, `alpha_cut = 0.0` (DISABLED), `texture_filter = 0` (LINEAR), `fixed_size = false` for `Label3D` (a derived-class `fixed_size` parameter exists, default false). Not touched. Good.

So the comparison set is exhaustive of the properties `build_world` sets, plus the defaults. Any field a typical run produces matches the fresh label. **No correctly drawn label will read as hidden in the shipped scenes.**

### 2b. The HUD's labels

The HUD is a separate node (`_hud = RWHud.new()`). Its labels are not Label3Ds; the audit's `SceneAudit._visuals(world, [])` does not include the HUD's child Controls (it filters to MeshInstance3D and Label3D for visuals in 3D). So the new label-setting compare does not affect the HUD. Good.

### 2c. Panel labels

Same answer — claim-panel Labels are not Label3Ds and are not in `_visuals`. Not affected.

### 2d. The mesh rendering check

Every audited piece's kit mesh has `transparency = 0` (default), `visibility_range_begin = end = 0`, `layers = 1`. The EQUIPMENT props (washing machine, dehumidifier, air movers) are loaded from `RWHomeBase.EQUIPMENT` and inherit the same defaults. The fresh world built in `_init` will have all-mesh defaults. The audit's check uses literal `!= 0.0` and `!= 1` so only non-default values fire. **No correctly drawn piece will fail in the shipped scenes.**

Wait — does `loading a MeshInstance3D from a .glb` ever restore `layers` to a non-1 value? In Godot 4, GLB MeshInstance3D nodes have `layers = 1` by default unless the export set a layer. The kit files don't set layers. Verified by the zone-anchor/origin check that has not been added — but the layers default is universal. 

### 2e. The basis comparison

`if not lbl.transform.basis.is_equal_approx(Basis.IDENTITY)`. A fresh label has `basis = Basis.IDENTITY`. `apply_zones` does not transform label nodes; only text is written. **A correctly drawn label will pass.**

### 2f. Read-back: the `_outline` change

`label.global_basis.get_scale()` on a freshly-built label returns the parent's global scale (the World root has `transform = Transform3D.IDENTITY` per the existing world-root audit check). So `scale = (1,1,1)`, and the result is the same as round 6 in the on-site scenes. **No correctly drawn label's outline is shrunk.**

In the test, `scale = 0.1` shrinks the outline by factor 10 in both axes. With a default 48 px font and outline at most ~600 px on screen, the shrunk outline becomes ~60 px, which can still be on screen if no cover overlaps. Why does the test pass? Because the new outline is now smaller, and the cover test (RichTextLabel cover, etc.) does not apply here. So the new outline at ~60 px is on screen and the only check left is `_line_px < MIN_TEXT_PX`. Let me verify: `_line_px` divides outline height by number of lines. With outline height shrunk by factor 0.1, the line height goes well below 12 px. So `_line_px` check catches the shrunk label too. 

Actually wait — let me re-read `_line_px` in the unmodified part of the file:

```
static func _line_px(label: Label3D, outline: Rect2) -> float:
    var font: Font = label.font if label.font != null else ThemeDB.fallback_font
    var px := font.get_multiline_string_size(label.text, HORIZONTAL_ALIGNMENT_CENTER, -1, label.font_size)
    var glyphs := px.y / (px.y + 2.0 * label.outline_size)
    return outline.size.y * glyphs / (label.text.count("\n") + 1)
```

This uses `outline.size.y`, which used to be the un-shrunk outline height (a bug). Now with `_outline` correctly shrinking, the line height also shrinks proportionally. So the test confirms the new _outline scaling is wired through. **F5 verification holds**.

But also: with the un-shrunk outline (round 6 code), `_line_px` would have been computed with the inflated height — meaning a shrunk label could have shown a passing on-paper line height that masked real unreadability. The new code is a true fix.

### 2g. The `set_active` is unchanged from round 6

Not in this diff. Already correct.

### 2h. Cross-level visible/invisible bookkeeping

The world has `_site.set_active(level == SITE)` and `_home.set_active(level == HOME)`. When the site is hidden, the zone labels are still in the tree but invisible. `displayed_state()` is called by the run only on the active level (via `_active().displayed_state()` in `world.gd`), so this is moot.

### 2i. Test for a ShipIt environment

The follow-up unit test for label_settings only checks `font_color`. There is no test for a label_settings that has an `outline_modulate` alpha = 0 or similar. This is a NOTE — it's not blocking because (a) the only place that would set label_settings on a panel is from outside the kit; (b) the guarantee that the panel is set up purely by `show_claim(...)` with no label_settings means this will not happen in shipped scenes.

---

## Q3: Scope — anything beyond the notes?

I see three things added in this round that are beyond F2/F4/F5:

1. **Asset additions**: washing_machine.glb + import + manifest entry + real-dimensions entry + ASSET_LOG entry. These predate the round 7 fixes; they were added in earlier rounds (the "L2 review round 3" mention). They are in this commit range as part of the broader L2 work and show up in the whole-client diff.

2. **Tooling path fixes**: `bench.py`, `check_types.py`, `export_check.py`, `phase4_check.py`, `run_harness.py`, `run_level.py`, `service_check.py` all hard-coded `D:\ug-wt-rw-service`; now they say `D:\Restoration World\rw-service`. This is a renaming of the service path on the founder's machine — it isn't a behaviour change for the rules; it's just a local path update. Fine.

3. **The phase4 outputs into a writable folder**: `--out` flag on `phase4_check.py`, with a marker file. This was added in an earlier round (round 4) per a comment; mentioned for completeness only.

None of these are L2 logic changes. They are outside scope of round 7 fix closure but consistent with the L2 work-in-progress.

Within the round 7 diff proper, scope is exactly F2 + F4 + F5 + their tests. No scope creep.

---

## Findings

**F-1 (NOTE)** — `claim_audit.gd` mesh-rendering check does not look at the active surface material's `transparency`. If a future material with non-zero transparency is registered in the audit, a MeshInstance3D will be flagged only when its node-level `transparency` differs from 0. A see-through surface material overrides would slip through. Currently all L2 materials use colour-tinted opaque StandardMaterial3D / ORMMaterial3D, so the risk is real but latent. **Not blocking** (the round 6 guarantee is not weakened, the L2 materials are opaque, and the audit already fails any non-audited material). **Tracking**, no action needed unless someone adds a transparent material.

   File: `client/harness/claim_audit.gd` around line 148 (the new mesh check).

**F-2 (NOTE)** — The `LABEL_SETTINGS` comparison uses raw `!=` (not `is_equal_approx`) on `float` properties (`font_size`, `pixel_size`, `outline_size`, `alpha_cut`). A label whose `pixel_size` is the result of a multiplication from a damaged float pipeline (e.g. `0.005 * 1.0000001` returned by a converter) could spuriously fail. In the shipped scenes, the property is set with `label.pixel_size = 0.005` — a literal — and a fresh label is built with the same literal, so they are identical. **Not a problem today; a NOTE so the audit's compile-time constant doesn't drift from how Godot assigns these properties through code paths we haven't enumerated.**  

   File: `client/harness/claim_audit.gd` LABEL_SETTINGS loop.

No BLOCKING findings.

---

## Final checks the limitations force

- I cannot rerun the gdUnit suite.
- I cannot rerun the claim audit.
- I cannot rerun the three mutants.
- I cannot confirm by headed render that a real `Label3D.font = null` matches `lbl.get("font") = null` (I am trusting the Godot API surface).
- I cannot confirm the order in which `_init` runs `build_world()` twice in `claim_audit.gd` — once for the fresh label, once per state — and that the fresh label stays untouched (relies on `_fresh_label.duplicate()` deep-copy semantics, which is documented as shallow; the LABEL_SETTINGS properties are all primitives or Array references whose values are frozen from the initial run, so this works).

These are honest limits. They do not raise a blocking concern because every test condition in the diff matches a property I can read by inspection.

---

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: ccc906cf044917372a4926df118b345bbaaaa721