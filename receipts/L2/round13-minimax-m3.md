Reviewer: minimax/MiniMax-M3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff 23fdf498e8594246ff620095a504d352274b57ae..dc687a7965a42c957db84a0a818732643583de82, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..dc687a7965a42c957db84a0a818732643583de82 (receipts, logs, binaries excluded); usage {"input_tokens": 54774, "output_tokens": 1900, "cache_creation_input_tokens": 0, "cache_read_input_tokens": 128, "service_tier": "standard"}

**Limits.** No headed Godot run; I cannot rerun the gdUnit suite, the audit, the 48 mutants, or the donectl verify on dc687a7. I am reading the diff, the run facts and the prior briefs.

**Round 12 findings versus the fix:**

1. Default "focus" stylebox (expand 2 px) grew every Label/Button → labels 0 to 3 px apart and labels at x 0 or y 0 read hidden. Fix: `paint_rect()` keeps a grown box only for covers, `screen_rect()` (the value's own) stays at the control's box, and `style_reach()` skips the "focus" box unless `c.has_focus()` (`screen_read.gd:142–148`). The new test packs two Labels with `separation = 0` at y 700 and a Label at position (0, 900), and asserts both still read (`test_l2_claim.gd:448–470`). Closed by diff and test. A focused shipped Button next to a label still has focus and still grows its own `paint_rect` only; the label's `screen_rect` and the row layout are unaffected. A focused Button on the card (it is the row's click target) is exactly the case the row-spacing test guards.

2. StyleBoxFlat with both expand and shadow under-reached. Fix: per side, `max(side[i], side[i] + s + off[i])` with `off = [-shadow_offset.x, -shadow_offset.y, +shadow_offset.x, +shadow_offset.y]` (`screen_read.gd:158–166`). The box itself always paints, so each side is the larger of the expand and the expand-grown shadow. The test uses `expand_margin_left = 400`, `shadow_size = 2`, `shadow_offset = (300, 0)` over a panel at (700, 280) sized (1, 100), with the label at (300, 300) (`test_l2_claim.gd:482–495`). Closed. A negative shadow offset (`shadow_offset = (-1, 0)`, `shadow_size = 2`) is symmetric: `off[0] = -(-1) = 1`, so `side[0]` takes `max(0, 0 + 2 + 1) = 3` — the box actually reaches further left, never less. The math is correct for any sign of `shadow_offset`.

4. Clip parent's grown rectangle held text it cut off. Fix: `paint_rect()` is only for covers; `screen_rect()` and the clip check (line 67–80 of the prior head, unchanged here) use `Rect2(Vector2.ZERO, size)` only, so a clip panel's box is its box, and a label inside it is not held by its parent's grown rectangle. The test puts a clip Panel with `shadow_size = 150` at (250, 250) sized (300, 100) holding a Label at local (250, 20) and asserts `cut` reads `""` (`test_l2_claim.gd:509–519`). Closed. A control that draws itself (`draws_itself` true) does not go through `style_reach()` in `paint_rect()`, so a self-drawn clipping control keeps `EVERYWHERE` as its painted rectangle — that is intentional, a script can draw anywhere.

3. Empty Label whose "normal" stylebox painted read as not covering. Fix: `paints(Label)` returns `text != "" or not (get_theme_stylebox("normal") is StyleBoxEmpty)` (`screen_read.gd:39–40`). The shipped theme sets no Label stylebox, so a default theme lookup returns a `StyleBoxEmpty` and an empty shipped Label still reads as not covering — that is the unchanged guarantee. The test overrides a blank Label's "normal" to a `StyleBoxFlat` at (250, 250) sized (300, 100) and asserts the target at (300, 300) reads `""` while covered and `"Target"` once freed (`test_l2_claim.gd:498–506`). Closed. A Label whose text is empty and whose "normal" is a `StyleBoxEmpty` still reads as not covering; a Label with text always covers.

**Round 12 notes (Kimi 1, Claude 5):** ancestor in a higher canvas layer covers. Fix: when an ancestor and the label are in different canvas layers of the same window, the ancestor covers only if `entry[0] > own_layer` (`screen_read.gd:285–290`). The test places an ancestor `ColorRect` in layer 5 and a Label in layer 1 under it, and asserts the label reads `""` (`test_l2_claim.gd:431–445`). Closed. When the label is in a sub-window, `window_of(c) == own_window` is false, so the ancestor rule falls through to the `cw != own_window` branch which uses `may_draw_over` — a sub-window ancestor does not automatically cover, matching Godot's draw order. The Kimi 12 note 2 other half is rejected with reason in the brief and the diff.

**Round 12 notes (Kimi 2, Claude 6):** StyleBoxLine grow and thickness. Fix: `style_reach()` adds a `StyleBoxLine` branch, `max(0, max(grow_begin, grow_end)) + thickness/2` on every side (`screen_read.gd:170–173`). The test covers a Panel with a `StyleBoxLine` of `grow_begin = 2000` at (1900, 1060) sized (1, 1) and asserts the card's first option is covered (`test_l2_claim.gd:478–482`). Closed.

**Scope:** all changes are in the named places (screen_read, claim_site, test_l2_claim, HANDOFF, round 12 brief). The L2 claim site, the world scene, the zone-values drift check, the equipment additions, the theme-type-variation test and the StyleBoxLine test are the scope of round 12/13 and are consistent with the reviewer brief (the new test for the variation theme resolves through `get_theme_stylebox`, as Kimi 12 note 2 expected).

**Not changed (fail-safe, confirmed):** a cover with z −5 under nested plain Nodes and a label under a plain Node may still read hidden, and RenderingServer drawings from another script are invisible from the item — unchanged.

**Other inputs I looked at:**

- A shipped Button next to a label, focused: `paint_rect` grows the Button by its style reach (focus counts while focused), but `screen_rect` of the label is its box; rows 0 px apart still read because `screen_rect` is unchanged.
- A shadow with a negative offset: math is symmetric; covers at least as wide as the box.
- A stylebox on a Control that also draws itself: `paint_rect` skips `style_reach()` (`if not draws_itself(c)`), and `local_rect` returns `EVERYWHERE` — the script's reach dominates. This is the intended fail-safe for a self-drawn cover.
- The ancestor-layer rule when the label sits in a sub-window: `window_of` makes the layer rule no-op and the sub-window rule applies; the test's sub-window block (`Window.new()` with `inner CanvasLayer`) checks `WINDOW_LAYER + inner.layer` only, so the behaviour is the one Godot draws.
- Theme type variation: `get_theme_stylebox` resolves overrides and variations (`screen_read.gd:145`), so `varied` panel reaches over the card — the test asserts exactly that.
- `paint_rect` is only used in `covered()` and `_covers()`; `screen_rect()` keeps the old `local_rect` for a Control (no growth). `clipped()` still uses `screen_rect(p)`, so a clipping parent is its box — Claude 4 stays closed.

**Files and lines:**
- `client/ui/screen_read.gd:39–40` (paints Label), `screen_read.gd:53–62` (paint_rect), `screen_read.gd:88–91` (local_rect Control unchanged), `screen_read.gd:142–176` (style_reach: focus skip, shadow, StyleBoxLine), `screen_read.gd:272–290` (covered ancestor across layers).
- `client/levels/l2_claim_site/claim_site.gd:290–296` (_covers uses paint_rect).
- `client/tests/test_l2_claim.gd:431–519` (the six new assertions).

No remaining input that passes wrongly, no scope creep, no weakened earlier guarantee.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: dc687a7965a42c957db84a0a818732643583de82