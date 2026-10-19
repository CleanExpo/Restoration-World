Reviewer: Claude (reviewer subagent with a shell, this session), 19/10/2026. Reviewed head 6c6c0200294fc3c92c35d25817322eb3e8315981. Report relayed below.

Round 16 review of 6c6c020, Claude lane with shell. The new "post" case pins the vertical negative-thickness branch. The diff changes no product code and the round 15 documents match their claims.

Work tree: `git archive` extracted to scratchpad r16rev (tar exit 0); `--import` exit 0. Debug code was added only inside that copy and restored.

1a. Label layout: gdUnit with a print added to the test copy gave exit 0 and `R16DBG rect=[P: (300.0, 300.0), S: (50.0, 23.0)] post=(355.0, 280.0) vis=true`. The label is laid out when post is built (50x23, not 0). The box (x 355) sits 5 px right of the label (x 300..350), so the box does not overlap it. The test reaches the label only through the -30 thickness.

1b. Mutation: `side = [back, a,` to `side = [1.0, a,` (only line 203 changed). gdUnit exit 100, `test_decision_card_label_faded_tiny_or_covered_reads_as_not_shown FAILED` (5 test cases, 1 failure). Restored: gdUnit exit 0, 7 test cases, 0 failures, 0 errors, 0 orphans. Both restored files byte-identical to 6c6c020.

1c. Headed Vulkan render, exit 0, GTX 1050, Vulkan 1.4.303. Same geometry with the line red (post at x 355, y 280, 1x100, thickness -30): 3060 red pixels, x 325..354, 575 inside the label rect (300,300,50,23).

2. Receipts and HANDOFF: the round 15 bullet matches the receipts (MiniMax CLEARED, 5 notes; Kimi CLEARED, 2 notes, cost 0.2787; Claude CLEARED, 566 cases, 0 false shows; all with REVIEWED-HEAD 7c5eb36). The Codex NOT RUN receipt carries the "out of credits" message, the 06:07Z probe, the token expiry dates, and records no credits bought and no fallback used. donectl-verify-7c5eb36.json has head 7c5eb36 and every evidence entry counted is PROVEN (the reviewer did not count to 12). round15-mutants.py has 60 entries including the `side = [1.0, a,` mutant.

3. Scope: the only change under client/ is one test case; screen_read.gd and claim_audit.gd untouched; the rest is docs and receipts.

Findings:
1. NOTE: the post x position depends on the label being laid out first. That holds today (50x23), and the mutation run proves the test is not passing through box overlap.
2. NOTE: the mutated gdUnit run reports 5 test cases instead of 7 (it stopped early after the failure). Does not affect the verdict.

No blocking findings.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 6c6c0200294fc3c92c35d25817322eb3e8315981
