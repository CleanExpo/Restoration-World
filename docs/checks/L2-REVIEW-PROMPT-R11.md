# L2 review brief, round 11 (final head)

You are an independent reviewer of level L2, the technician claim, in a Godot 4.7.2 client with a TypeScript service that holds every rule. The approved check list is docs/checks/L2-exact-checks.md. The service did not change (rw-service head 99984f47).

Round 10 on ae273b0: Kimi K3 and MiniMax-M3 said CLEARED FOR USE (0 blocking). The Claude reviewer with a shell said BLOCKED on one finding: a control that draws on NOTIFICATION_DRAW, or from its draw signal, read as not covering a label, because draws_itself() looked only for a method named _draw (headed render: 4284 red pixels over the label while it read as shown). Its headed renders found every other round 9 fix closed. Codex is not run: its usage limit resets 25 Oct 2026. This round reviews the two commits after ae273b0 (diff below):
- cd90a19 (Kimi and MiniMax round 10 notes):
  - covered(): an ancestor of the label covers it when its z index is above the label's. Text sunk below its own card by an absolute negative z draws under the card's background (Kimi note 2).
  - paints(): an item that draws for itself paints whatever its class, so an empty Label that draws covers (Kimi note 3).
  - Not changed: Kimi note 1 says z_of() should look past a plain Node. Measured in 4.7.2, a canvas item under a plain Node does not inherit from the canvas items above it: the grandparent moved 100 px and the item stayed at x 0. So stopping there matches the engine.
- 89ccc33 (the Claude round 10 report):
  - draws_itself() is now true for any canvas item with a script, or with anything connected to its draw signal. Such an item covers the whole screen (EVERYWHERE) and always paints (finding 1). No shipped control or 2D node has a script or a draw connection; the shipped UI scripts extend CanvasLayer.
  - Line2D reach:
    - a box cap at either end reaches sqrt(2) half-widths (note 2);
    - a sharp corner reaches max(1 / cos(min(sharp_limit, 1.5) / 2), sharp_limit) half-widths, because Godot uses sharp_limit as a length ratio (note 3; the old formula gave up to 100 half-widths);
    - a width curve still multiplies the reach by max(1, width_curve.max_value).
  - z_of() holds the summed z to RenderingServer's CANVAS_ITEM_Z_MIN..CANVAS_ITEM_Z_MAX (note 4).
- client/tests/test_l2_claim.gd has cases for each: a label at absolute z -10, an empty Label with _draw, a control drawing on NOTIFICATION_DRAW, a script-less control drawing from its draw signal, a diagonal box-capped line whose cap corner reaches the text, and a 3000 + 3000 cover tying with a label at 4096 so the later label stays on top.
- Both commits also add round 10 receipts and HANDOFF notes (docs only).

Evidence the author ran on 89ccc33 (you cannot rerun it):
- gdUnit L2 suite: 7 of 7.
- claim_audit with controls: PASS, 26 controls caught, the untouched world clean.
- 34 mutants, each switching off one check from rounds 8 to 11: each turned the tests or the audit red.
- donectl verify on 89ccc33: PASS, 12 of 12 criteria PROVEN, including the filmed L2 run (C10) and the filmed L1 runs (C5, C8).

Check:
1. Does each change close its note? Name any input that still passes wrongly.
2. Does any change weaken an earlier guarantee, or make a correctly drawn card, label or piece read as hidden in the real scenes? For example: a shipped node that has a script or a draw connection, an ancestor whose z ties, or a box cap on a horizontal line.
3. Scope: anything beyond these notes?

Describe each finding as a plain test case: input, expected, actual, file and line. Number the findings and tag each BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <the head named in the run facts>`.
