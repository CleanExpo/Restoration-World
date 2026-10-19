Reviewer: openrouter/moonshotai/kimi-k3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff 71a49e6d5fd01d27fd99761e74588533bff10188..7c5eb3646be1129ae4852902f10b8815d09c040c, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..7c5eb3646be1129ae4852902f10b8815d09c040c (receipts, logs, binaries excluded); usage {"prompt_tokens": 54775, "completion_tokens": 16497, "total_tokens": 71272, "cost": 0.2786703, "is_byok": false, "prompt_tokens_details": {"cached_tokens": 0, "cache_write_tokens": 0, "audio_tokens": 0, "video_tokens": 0}, "cost_details": {"upstream_inference_cost": 0.2786703, "upstream_inference_prompt_cost": 0.032865, "upstream_inference_completions_cost": 0.2458053}, "completion_tokens_details": {"reasoning_tokens": 15206, "image_tokens": 0, "audio_tokens": 0}}

# L2 review, round 15 — head 7c5eb36

Scope reviewed: the one commit 71a49e6..7c5eb36 (three code changes plus docs). The whole-client diff was used as context only. **What I could not do:** run gdUnit, claim_audit, the mutant suite or donectl; re-measure any render; open the receipts. I verified the new reach arithmetic by hand against the six recorded pixel boxes in the brief, traced the three new test painters' rectangles against the target label's rect, and checked the audit change by reading.

## 1. Does each change close its note?

**Codex 1 (negative grows) — closed.** Tracing `from = -grow_begin`, `to = length + grow_end`, `a = max(0, -min(from,to))+1`, `b = max(0, max(from,to)-length)+1` against every recorded box:

- grow_begin −300, box 100 px at 500: paint 600..799 = local 100..299; reach b = 201 → covers local to 301. ✓
- grow_end −250: paint local −150..−1; reach a = 151 → covers. ✓
- grow_begin −30: paint local 30..99, inside box; reach = box + 1. ✓
- vertical grow_begin −300, box height 100: `length = c.size.y` gives paint local 100..299, recorded y 400..599. ✓

**Claude 5 (negative thickness) — closed.** `back = max(0, -thickness)+1`: thickness −20 → back 21; recorded paint 20 px above the box top (y 280..299) and 20 px left for vertical (x 480..499). Both inside reach, with the far side unchanged. ✓

**Kimi 3 (.GD casing) — closed.** `get_extension().to_lower() == "gd"` catches "GD", "Gd", "gD"; the external control (broken upper_probe.GD → exit 2, clean → exit 0) is consistent. No new false positive possible for the shipped tree.

**Tests pin the fixes non-vacuously.** I traced all three new painters against the target Label at (300,300), rect ≈ (300,300)-(352,323): `turned` reach (149,309)-(451,312), `returned` (249,309)-(551,312), `ledge` (279,309)-(381,332) — each intersects, so each asserts `""` under the new code and *fails* under the old code (old reach was box + 1 px in every case). The checklist's three required cases are exactly the three present. ✓

No input found that still passes wrongly within the measured paint model (paint spans [min(from,to), max(from,to)] along the line and [min(0,thickness), max(0,thickness)] across it; the reach bounds both, plus the box, plus 1 px).

## 2. Weakening / false-hidden check

For all non-negative grow/thickness values the new expressions reduce term-by-term to the old ones (`min(from,to)=from` when from ≤ 0 ≤ to, `back = 1` when thickness ≥ 0), so every round 13/14 test case gets byte-identical reach. The reach only ever grows, and only into regions the renders show actually painted. No shipped stylebox is a StyleBoxLine (the claim panel and HUD use flat theme boxes; zone labels are Label3D), so no correctly drawn label in the real scenes reads newly hidden.

## 3. Scope

The commit touches only claim_audit.gd (Kimi 3), screen_read.gd (Codex 1, Claude 5), test_l2_claim.gd (pins), plus docs (HANDOFF round-14 entry, R14 brief). Nothing beyond the notes.

## Findings

1. **NOTE** — Input: a Panel with a *vertical* StyleBoxLine, thickness −20, size (1,100), placed so its left-painted strip crosses the target label in `test_decision_card_label_faded_tiny_or_covered_reads_as_not_shown`. Expected: the suite pins this, so a mutant moving `back` from the left slot to the right slot for vertical lines goes red. Actual: no such test exists; the only negative-thickness painter (`ledge`) is horizontal, and the existing vertical painter (`pole`) has default thickness 1, for which either slot gives 1 px. The vertical `back` path is pinned only by the recorded measurement (x 480..499), not by an executable test. File: client/tests/test_l2_claim.gd ~line 540 (the `upturned`/`ledge` block); client/ui/screen_read.gd ~line 203 (`side = [back, a, ...]`).

2. **NOTE** — Input: a mutant reverting `file.get_extension().to_lower() == "gd"` to `== "gd"`, run under the plain audit on the shipped tree. Expected: tests or audit go red without external setup. Actual: red only via the author's scratch-copy control (ui/upper_probe.GD); the in-repo `--control` set has no case-variant fixture and no .GD file exists in the tree. Consistent with how the round 13 compile check was controlled, so not a regression — but the new branch is externally controlled only. File: client/harness/claim_audit.gd:48.

No blocking findings. The evidence I could not rerun (7/7 gdUnit, both audits, 59 mutants red, donectl 12/12) is taken as the author's record; everything checkable from the diff is internally consistent with it.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 7c5eb3646be1129ae4852902f10b8815d09c040c