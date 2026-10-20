Reviewer: openrouter/moonshotai/kimi-k3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff dc687a7965a42c957db84a0a818732643583de82..71a49e6d5fd01d27fd99761e74588533bff10188, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..71a49e6d5fd01d27fd99761e74588533bff10188 (receipts, logs, binaries excluded); usage {"prompt_tokens": 56153, "completion_tokens": 39625, "total_tokens": 95778, "cost": 0.4240086, "is_byok": false, "prompt_tokens_details": {"cached_tokens": 0, "cache_write_tokens": 0, "audio_tokens": 0, "video_tokens": 0}, "cost_details": {"upstream_inference_cost": 0.4240086, "upstream_inference_prompt_cost": 0.0673836, "upstream_inference_completions_cost": 0.356625}, "completion_tokens_details": {"reasoning_tokens": 37516, "image_tokens": 0, "audio_tokens": 0}}

# L2 review, round 14 — head 71a49e6

Reviewed from the diff only. I cannot run Godot, gdUnit, the audits, or mutants, and I cannot view images or renders; the author's evidence (7/7, 56 mutants red, verify 12/12 PROVEN) is taken as stated. What I *could* do, and did: hand-check every new reach formula against every red-pixel bounding box quoted in the brief, trace `_draws`/`paints`/`style_reach` for shipped and adversarial inputs, and audit `_broken_scripts` logic.

## Verification of each change against its note

**StyleBoxLine reach (Codex 2, Kimi 1, Claude 1) — closed.** Checked against all four quoted measurements:
- H, 100x40 @ (500,300), t10, gb50, ge20 → measured x450..619, y300..309. Code: left 51, right 21, top 1, bottom max(0,10−40)+1=1 → paint rect 449..621 × 299..341. Contains the paint with ≤1 px spare. ✓
- H, t60 → measured y300..359. Code bottom = 60−40+1=21 → rect bottom 361 ≥ 359. ✓ (Claude 1: old formula gave 110.5, under-reaching.)
- V, 40x100, same grows → measured x500..509, y250..419. Code: left 1, top 51, right max(0,10−40)+1=1, bottom 21. ✓
- H, t1, gb2000, 1x1 → measured 1 px row at the top edge; code's +1 top/bottom over-reaches by 1 px (fail-safe), matching the engine's `r.grow(1)` the comment cites. ✓
- Negative grow: clamped to 0, then +1; Godot shrinks the line inside its box, so reach 1 px is over-reach, fail-safe. ✓
- The removed round-12 test case (grow-2000 line at (1900,1060) "covering" the card) was correctly deleted: under the measured geometry that line paints y1059..1062 and does not touch the card; the replacement case (grow 400 at (700,310) over "Target" at (300,300), with the 50 px above/below non-covering controls) pins both directions. Old code would fail the new above/below controls; new code passes them. ✓

**StyleBoxFlat skew (Claude 3) — closed for the measured cases.** sx = 0.8·60/2+1 = 25 vs measured ±24 on 200x60; 0.8·120/2+1 = 49 vs ±48 on 100x120; sy = 0.5·200/2+1 = 51 vs ±50; 0.5·100/2+1 = 26 vs ±25. ✓ The skew box in the test (leaner, 100x120 @ (380,250), skew 0.8) reaches x331, overlapping "Target" (x300..~355); its unskewed twin stops at x380 and must not cover — both pinned. ✓ The basis (size + top/bottom reach) correctly handles asymmetric expand margins and shadow *size*, since the shear pivots about the expanded rect's center.

**`_draws` (Codex 1, Claude 4) — closed.** StyleBoxEmpty → false; StyleBoxTexture with `texture == null` → false (matches the quoted 0-red-pixel render); StyleBoxFlat false exactly when fill, border and shadow are each invisible (draw_center off or bg alpha 0; border widths 0 or border alpha 0; shadow 0 or shadow alpha 0). A StyleBoxFlat with anti-aliasing but nothing to draw: AA feathers drawn shapes only, so nothing renders — false is correct. Shipped theme sets no Label stylebox → default StyleBoxEmpty → unchanged shipped behavior. The two new non-covering tests (draw_center=false flat, textureless texture) pin it. ✓ No input found where `_draws` returns false for something that visibly paints (transparent-but-present cases all resolve to `true`, fail-safe).

**claim_audit compile gate — closed for its purpose.** `_init` runs `_broken_scripts("res://")` before everything and exits 2; the author's positive control (parse error appended to screen_read.gd → exit 2, clean copy → PASS) matches the code. Load failure or `can_instantiate() == false` both flagged. ✓

## Findings

**1. NOTE — skew × diagonal shadow offset: the reach basis misses the offset cross-term, if the engine shears the shadow.**
Input: Panel at (500,300), size 100x100, StyleBoxFlat with skew (0.8, 0), shadow_size 10, shadow_color opaque, shadow_offset (0, −40), in a layer over a label occupying x 410..428, y 300..400.
Expected (if the skew transform applies to the shadow draw, which I cannot verify from the diff): the shadow rect (490..610 × 250..350) sheared about the centre (550,350) reaches x′ = 490 + 0.8·(250−350) = **410** on the left → the label is covered and `_shown` must return "".
Actual per the code: side[0] = 10, sx = 0.8·(100 + 50 + 0)/2 + 1 = 61 (side[1]+side[3] = 50 covers the shadow's *size* and part of the offset, not all of it) → left reach 71 → paint rect starts at x 429 → the label at 410..428 reads **shown while painted over** (the unsafe direction). Shortfall here is 19 px; in general ≈ |skew.x|·(shadow_size + |shadow_offset.y|)/2 − 1 when the offset dominates, |skew.x|·|shadow_offset.y| − 1 when the size dominates (and the skew.y/offset.x pair symmetrically).
File/line: client/ui/screen_read.gd:178-180.
Tagged NOTE, not BLOCKING, for two reasons: (a) whether Godot 4.7.2 shears a StyleBoxFlat's *shadow* with the box is engine behaviour I cannot confirm from the diff — the author's renders measured skew only with no shadow; if the shadow is drawn unskewed, the current basis merely over-reaches (fail-safe); (b) no shipped stylebox uses skew at all, so no shipped scene is affected either way. One headed render (skew 0.8, shadow offset (0,±40), record red pixels left of x 429) settles it; if the shadow shears, this becomes a blocking under-reach. The new tests pin skew alone but not this combination.

**2. NOTE — `can_instantiate()` conflates "compiles" with "instantiable".**
Input: a valid `@abstract class_name RWBase extends RefCounted` added under res://core/ (supported since Godot 4.5).
Expected: audit runs — the script compiles.
Actual: `can_instantiate()` returns false for abstract scripts → exit 2 with "scripts do not compile: [res://core/rw_base.gd]".
File/line: client/harness/claim_audit.gd:47. Fail-safe (the audit blocks loudly and cannot print PASS), but the gate and its message are wrong for a valid script. No shipped script is abstract or editor-only, so nothing shipped trips it today; flagged so a future abstract base isn't a surprise. (A script failing to load because its base class vanished is still correctly caught.)

**3. NOTE — the extension filter is case-sensitive.**
Input: res://ui/broken.GD (uppercase extension) with a parse error.
Expected: exit 2.
Actual: `file.get_extension() == "gd"` fails for "GD" → the file is skipped and the standalone audit can print PASS with a broken game script (the engine's loader resolves it on a case-insensitive filesystem).
File/line: client/harness/claim_audit.gd:45. Marginal: lowercase is the project convention and the phase-4 parse check scans `*.gd` case-insensitively, so the done gate would still catch it; the standalone audit would not.

## Checks I could not perform

No command execution: I did not rerun the gdUnit suite, claim_audit, the 56 mutants, or donectl verify; those are accepted as the author's stated evidence. The red-pixel bounding boxes are taken as given; each was matched against the formulas by hand arithmetic. Not among the quoted measurements: a *vertical* line thicker than its box's width (code extrapolates from the measured horizontal case via the same engine draw path) and any skew+shadow render (finding 1). Engine internals for skew-on-shadow are unverifiable from here (finding 1).

Scope: the commit touches only claim_audit.gd, test_l2_claim.gd, screen_read.gd and docs — nothing beyond the round-13 notes. Earlier guarantees intact: focus-skip, SubViewport status, clip-parent and z-order handling are untouched; the verify run's C10 filmed L2 run passing means no shipped card, label or piece reads hidden under the new reaches.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 71a49e6d5fd01d27fd99761e74588533bff10188