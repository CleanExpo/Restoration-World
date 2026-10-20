Reviewer: openrouter/moonshotai/kimi-k3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff ae273b0abf30fa5af26c921596e82edb1018f509..89ccc331ee97d51c5d0ab3fd51c69fac372ffa22, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..89ccc331ee97d51c5d0ab3fd51c69fac372ffa22 (receipts, logs, binaries excluded); usage {"prompt_tokens": 50021, "completion_tokens": 38280, "total_tokens": 88301, "cost": 0.6244844, "is_byok": false, "prompt_tokens_details": {"cached_tokens": 64, "cache_write_tokens": 0, "audio_tokens": 0, "video_tokens": 0}, "cost_details": {"upstream_inference_cost": 0.6244844, "upstream_inference_prompt_cost": 0.0120044, "upstream_inference_completions_cost": 0.61248}, "completion_tokens_details": {"reasoning_tokens": 36378, "image_tokens": 0, "audio_tokens": 0}}

# L2 review, round 11 — head 89ccc33

## What this review could and could not do

I cannot run commands or open images. I reviewed the diff by hand and traced each new test case through the changed code. The following rest on the author's and the round-10 Claude reviewer's stated 4.7.2 measurements, which I could not rerun: `sharp_limit` being a length ratio in half-widths, the summed-z clamp to ±4096, the box-cap corner geometry, the plain-Node inheritance break, and the gdUnit/audit/mutant/donectl evidence. `client/ui/hud.gd` is not in the diff; the claim "no shipped control or 2D node has a script or a draw connection" is corroborated indirectly: if any visible canvas item carried a script, the new `draws_itself()` would make it cover EVERYWHERE and the filmed L2 run (C10, PROVEN on 89ccc33) would have gone red.

## 1. Does each change close its note?

- **Claude r10 F1 (NOTIFICATION_DRAW / draw signal):** closed. `draws_itself()` (client/ui/screen_read.gd ~line 115) no longer looks for a method name; both the scripted `_notification` control and the script-less control with a `draw` connection get EVERYWHERE and cover (test: `by_note`, `by_signal`).
- **Kimi r10 note 2 (absolute negative z sinks text under its card):** closed. In `covered()` (~line 217) a painting ancestor now covers when `z_of(c) > z_of(l)`; the card PanelContainer at 0 over the label at absolute −10 reads `""`, and restores correctly at tie (parent draws under child at equal z — matches engine tree order).
- **Kimi r10 note 3 (empty Label with `_draw` paints):** closed. `paints()` (~line 36) checks `draws_itself()` before the empty-text Label exemption.
- **Claude r10 note 2 (box cap):** closed. Reach √2 half-widths; the diagonal test is discriminating (old reach 1.0 misses by 4 px, new reaches 4.28 px past the label edge). The grown bounds contain the disk of radius √2·hw about the endpoint, so the true cap corner is always inside.
- **Claude r10 note 3 (sharp-corner reach):** implemented as `max(1/cos(min(sharp_limit, 1.5)/2), sharp_limit)`. It is ≥ `sharp_limit` and ≥ 1 for all inputs, so it is safe exactly when the measured semantics (miter drawn up to `sharp_limit` half-widths, bevel reach ≤ 1) hold. Not test-locked in the bevel regime — see finding 1.
- **Claude r10 note 4 (z clamp):** closed. Sum clamped once to CANVAS_ITEM_Z_MIN..MAX, matching the engine's clamp of the effective (summed) value; the 3000 + 3000 vs absolute-4096 tie test discriminates (unclamped 6000 would wrongly cover).
- **Kimi r10 note 1 (plain Node):** not changed, and the reasoning matches known engine behavior: a CanvasItem under a plain Node attaches to the canvas directly, breaking both transform and relative-z inheritance from canvas items above.

## 2. Weakened guarantees / wrongly-hidden in real scenes?

- **Shipped scripted canvas item:** none found in the shipped scenes (RWClaimPanel extends CanvasLayer, RWClaimSite/RWHomeBase extend Node3D, RWWorld extends Node, all shipped controls are script-less). If one existed, everything would read hidden and C10 would have failed; it passed on this head.
- **Ancestor z ties:** the ancestor branch uses strict `>`; shipped UI sets no z_index, so all tie and nothing changes. The round-9 raised-z and tie tests still trace correctly.
- **Box cap on a horizontal line:** overestimates (√2·hw vs 1 hw needed) — fail-safe direction only, and no shipped scene contains a Line2D. See finding 2.
- **Sharp reach reduction (was up to 100 hw):** for the default limit 2.0 old and new formulas agree (2.0), so the round-9 vee test is unaffected; the reduction only bites large limits. See finding 1.
- 3D piece/zone-label audit untouched by this diff.

## 3. Scope

The round-11 diff is confined to `client/ui/screen_read.gd`, `client/tests/test_l2_claim.gd`, and docs (HANDOFF, R10 prompt). The rest of the whole-L2 diff is previously reviewed context.

## Findings

1. **NOTE** — Sharp-corner reach rests on out-of-diff engine measurements and no test discriminates the regime. Input: `Line2D.new()`, `width = 40`, default `joint_mode = LINE_JOINT_SHARP`, default `sharp_limit = 2.0`, three points forming a corner with deviation ≈ 150° (miter reach 1/cos(75°) ≈ 3.86 half-widths ≈ 77 px), placed so the miter tip lands on the cost label ~60 px from the corner point. Expected: `panel.displayed().options[0].cost == ""` **if** 4.7.2 meters miters against full width; actual: `"Cost: AUD 1,850"` because the formula caps reach at `max(1.37, 2) = 2` half-widths (40 px). If the measured half-width semantics hold (asserted by both the author and the round-10 shell reviewer, whose six-limit sweep found the round-9 formula safe), the formula is tight and correct. The vee test passes identically under the old and new formulas, and a formula-revert mutant would not go red — recommend adding a corner with `1/cos(α/2)` between `sharp_limit` and `2·sharp_limit` to lock the semantics. client/ui/screen_read.gd, `local_rect()`, ~line 89 (`reach = maxf(reach, maxf(1.0 / cos(minf(ln.sharp_limit, 1.5) / 2.0), ln.sharp_limit))`).

2. **NOTE** — Box-cap reach is loose for axis-aligned lines (fail-safe). Input: horizontal `Line2D`, `width = 40`, `end_cap_mode = LINE_CAP_BOX`, endpoint 25 px left of the label's left edge. Expected: shown (the true cap ends 20 px past the endpoint, 5 px short of the label). Actual: `""` (reach √2·hw ≈ 28.3 px overlaps). √2 is the exact bound for diagonal caps and the over-cover only ever makes visible text read hidden (check fails loudly, never passes on hidden text); no shipped Line2D exists. client/ui/screen_read.gd, `local_rect()`, ~line 87.

3. **NOTE** — The ancestor-z branch treats node-ancestry as canvas-ancestry. Input: `ColorRect` with `z_index = 5` containing `CanvasLayer` (layer 50) containing the checked `Label`. Expected: shown (the ColorRect draws in layer 0, under the label's layer 50; a CanvasLayer breaks the canvas parent chain). Actual: `""`, because `c.is_ancestor_of(l)` is a node-tree test and `z_of` ignores the layer boundary (5 > 0). Fail-safe direction; no shipped scene nests a checked label under a painting control across a CanvasLayer. client/ui/screen_read.gd, `covered()`, ~lines 217–221.

4. **NOTE** — Residual drawing vector outside the note's scope: a zero-size, script-less `Control` over the label, with a script on a plain `Node` elsewhere calling `RenderingServer.canvas_item_add_rect(control.get_canvas_item(), ...)`. Expected: `""` (the rect draws); actual: shown, since the control has neither a script nor a `draw` connection. Arbitrary-script drawing through another node's RID is inherently unbounded and beyond what any on-item check can settle; no shipped code does this. client/ui/screen_read.gd, `draws_itself()`, ~line 116.

All other round-10 notes trace closed with discriminating tests; I found no input that makes a shipped, correctly drawn card, label, or piece read as hidden, and no blocking input that still passes wrongly under the measured engine semantics.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 89ccc331ee97d51c5d0ab3fd51c69fac372ffa22