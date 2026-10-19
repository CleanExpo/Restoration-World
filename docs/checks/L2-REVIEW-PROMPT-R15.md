# L2 review brief, round 15 (final head)

You are an independent reviewer of level L2, the technician claim, in a Godot 4.7.2 client with a TypeScript service that holds every rule. The approved check list is docs/checks/L2-exact-checks.md. The service did not change (rw-service head 99984f47).

Round 14 on 71a49e6: all four lanes (MiniMax-M3, Kimi K3, Codex, and the Claude reviewer with a shell) said CLEARED FOR USE with 0 blocking findings. This round reviews the one commit after 71a49e6 (diff below), which fixes three round 14 notes. Each was measured first with headed renders that recorded the red pixels' bounding box (box at (500,300)):
- StyleBoxLine horizontal, thickness 40, grow_begin -300, box 100x40: red x 600..799. Grow_end -250, thickness 10: x 350..499. Vertical, grow_begin -300, box 40x100: y 400..599. Grow_begin -30: x 530..599.
- StyleBoxLine thickness -20, horizontal, box 100x1: y 280..299. Vertical, box 1x100: x 480..499.
- An `@abstract` script: load() gives a script with can_instantiate() true and is_abstract() true.
- Skew 0.8 with shadow 10, offset (0, -40) on 100x100: red x 453..646, y 253..399; paint_rect x 429..671, y 249..401. All 5 skew-plus-shadow cases drew inside paint_rect.

Changes:
- **client/ui/screen_read.gd, style_reach(), StyleBoxLine:** along the line it runs from -grow_begin to length + grow_end, in either order. The reach before the start is max(0, -min(from, to)) + 1, and past the end it is max(0, max(from, to) - length) + 1 (Codex 1). The near side across the line (top; left when vertical) is max(0, -thickness) + 1 (Claude 5). The far side is unchanged: max(0, thickness - box size) + 1.
- **client/harness/claim_audit.gd:** the compile check matches the extension without regard to case, so a broken .GD file also fails the audit (Kimi 3). Positive control: a broken ui/upper_probe.GD gives exit 2 "scripts do not compile: [res://ui/upper_probe.GD]"; the clean copy gives exit 0 PASS.
- **client/tests/test_l2_claim.gd:** must cover the text: a line turned over by grow_begin -300, a line turned back by grow_end -300, and a line with thickness -20 under the text.
- **Not changed:** an abstract script passes the compile check (measured: Codex 2 and Kimi 2 were wrong for 4.7.2). These all err on the safe side: the 1 px slack, a line's reach including its whole box, styleboxes that pass _draws but show nothing, and a skew's bounding box.
- The commit also adds the round 14 receipts and HANDOFF notes (docs only).

Evidence the author ran on 7c5eb36 (you cannot rerun it): gdUnit L2 suite 7 of 7; claim_audit with and without controls PASS; 59 mutants each turned the tests or the audit red; donectl verify on 7c5eb36 PASS, 12 of 12 criteria PROVEN.

Check:
1. Does each change close its note? Name any input that still passes wrongly.
2. Does any change weaken an earlier guarantee, or make a correctly drawn label read as hidden in the real scenes?
3. Scope: anything beyond these notes?

Describe each finding as a plain test case: input, expected, actual, file and line. Number the findings and tag each BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <the head named in the run facts>`.
