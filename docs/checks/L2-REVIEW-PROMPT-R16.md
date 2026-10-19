# L2 review brief, round 16 (final head)

You are an independent reviewer of level L2, the technician claim, in a Godot 4.7.2 client with a TypeScript service that holds every rule. The service did not change (rw-service head 99984f47).

Round 15 on 7c5eb36: MiniMax-M3, Kimi K3 and the Claude reviewer with a shell said CLEARED FOR USE with 0 blocking findings. The Claude reviewer measured 0 false shows in 566 line cases. Codex did not run: "Your workspace is out of credits". Kimi note 1 said no test pinned the vertical negative-thickness branch of style_reach (`side = [back, a, ...]`).

This round reviews the one commit after 7c5eb36 (diff below). It changes no product code:
- **client/tests/test_l2_claim.gd:** a new must-cover case. A Panel 1x100 at (target's right edge + 5, 280) has a vertical StyleBoxLine with thickness -30, so it paints left of its box, over the "Target" label at (300, 300). It is added to the painter list, which asserts RWClaimPanel._shown(target) == "".
- Measured earlier: a vertical line with thickness -20 on a 1x100 box at (500,300) painted x 480..499.
- A new mutant replaces `side = [back, a,` with `side = [1.0, a,`. It turns the suite red, so the test depends on the negative thickness and not on the box itself overlapping the label.
- The commit also adds the round 15 receipts and HANDOFF notes (docs only).

Evidence the author ran on 6c6c020 (you cannot rerun it): gdUnit L2 suite 7 of 7; 60 mutants, each turned the tests or the audit red; donectl verify on 6c6c020 PASS, 12 of 12 criteria PROVEN.

Check:
1. Does the test pin the vertical negative-thickness branch? Could it pass for another reason, for example because the label's size is read before layout, so the box itself overlaps the label?
2. Does anything in the diff change product behaviour or weaken an earlier guarantee?
3. Do the round 15 receipts and HANDOFF notes match what the brief says?

Describe each finding as a plain test case: input, expected, actual, file and line. Number the findings and tag each BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <the head named in the run facts>`.
