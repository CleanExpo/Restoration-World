# L2 review brief, round 14 (final head)

You are an independent reviewer of level L2, the technician claim, in a Godot 4.7.2 client with a TypeScript service that holds every rule. The approved check list is docs/checks/L2-exact-checks.md. The service did not change (rw-service head 99984f47).

Round 13 on dc687a7: all four lanes said CLEARED FOR USE, with 0 blocking findings. MiniMax-M3 had no findings. Kimi K3, Codex and the Claude reviewer with a shell gave notes; the fixed ones are below. This round reviews the one commit after dc687a7 (diff below). Each geometry rule was measured first with headed renders that recorded the red pixels' bounding box:
- StyleBoxLine, horizontal, box (500,300) 100x40, thickness 10, grow_begin 50, grow_end 20: red x 450..619, y 300..309. Thickness 60: y 300..359. Vertical 40x100, same grows: x 500..509, y 250..419. Thickness 1, grow_begin 2000, box 1x1: x 0..500, y 300..300.
- StyleBoxFlat skew (0.8, 0) on 200x60: x 476..723; on 100x120: x 452..647. Skew (-0.8, 0): the same. Skew (0, 0.5) on 200x60: y 250..409; on 100x120: y 275..444.
- An empty Label with a StyleBoxTexture "normal" that has no texture: 0 red pixels.

Changes, all in client/ui/screen_read.gd unless named otherwise:
- **style_reach(), StyleBoxLine:** horizontal reach is [grow_begin, 0, grow_end, thickness - height], vertical [0, grow_begin, thickness - width, grow_end], each side at least 0 and then plus 1 px for the whole-pixel rectangle Godot draws. Before, every side got max(grow) + thickness / 2. This reached across the line (Codex 2, Kimi 1) and under-reached a line thicker than twice its box (Claude 1).
- **style_reach(), StyleBoxFlat skew:** left and right grow by |skew.x| × (expanded height) / 2 + 1, top and bottom by |skew.y| × (expanded width) / 2 + 1 (Claude 3).
- **_draws(sb), new; paints() for an empty Label uses it:** false for a StyleBoxEmpty, for a StyleBoxTexture with no texture, and for a StyleBoxFlat with no visible fill, border or shadow; true otherwise (Codex 1, Claude 4).
- **client/harness/claim_audit.gd:** exits 2 before any check when a .gd file outside addons and tests does not compile (load() fails or can_instantiate() is false). Found this round: with a parse error in screen_read.gd, the audit still printed "CLAIM AUDIT: PASS" and exited 0. Positive control in a scratch copy: clean copy exit 0 PASS; screen_read.gd with a parse error appended exit 2, "scripts do not compile: [res://ui/screen_read.gd]".
- **client/tests/test_l2_claim.gd:** must cover the text: a horizontal line whose grow reaches it, a line of thickness 220 on a 200x60 box above it, a skew 0.8 box beside it, and a vertical line whose grow reaches it. Must not cover: the same horizontal line 50 px above and 50 px below it, an empty Label with a flat stylebox that has draw_center off, an empty Label with a textureless StyleBoxTexture, and the skew box's unskewed twin (the control for the skew case).
- **Not changed:** a focused control less than 2 px from a label covers it, because its focus ring draws there (Kimi 2, Claude 2); shipped HUD buttons have focus off (hud.gd:35). A label inside a SubViewport is not supported (Claude 5, unverified); the shipped client has no SubViewport.
- The commit also adds the round 13 receipts and HANDOFF notes (docs only).

Evidence the author ran on 71a49e6 (you cannot rerun it):
- gdUnit L2 suite: 7 of 7.
- claim_audit with and without controls: PASS, exit 0.
- 56 mutants, each switching off one check from rounds 8 to 14: each turned the tests or the audit red.
- donectl verify on 71a49e6: PASS, 12 of 12 criteria PROVEN, including the filmed L2 run (C10) and the filmed L1 runs (C5, C8).

Check:
1. Does each change close its note? Name any input that still passes wrongly.
2. Does any change weaken an earlier guarantee, or make a correctly drawn card, label or piece read as hidden in the real scenes? Examples: the line reach when grow is negative; skew combined with a shadow offset; the compile check on a script that is valid but cannot be instantiated for another reason (for example an abstract or editor-only script); a StyleBoxFlat with anti-aliasing but no fill.
3. Scope: anything beyond these notes?

Describe each finding as a plain test case: input, expected, actual, file and line. Number the findings and tag each BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <the head named in the run facts>`.
