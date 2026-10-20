Reviewer: Claude (reviewer subagent with a shell, this session), 19/10/2026. Reviewed head 7c5eb3646be1129ae4852902f10b8815d09c040c. Report relayed below.

Round 15 Claude-lane review of 7c5eb36. I found no false show in 566 measured cases.

Copy: scratchpad/r15rev, from git archive of 7c5eb36. Probe: scratchpad/probe15.gd, output scratchpad/probe15.out. The probe was removed from the copy before the test runs.

Commands (Godot 4.7.2 console, timeout 300):
- `--headless --import`: exit 0
- gdUnit test_l2_claim.gd: exit 0, "7 test cases | 0 errors | 0 failures | 0 skipped | PASSED", 7/7
- claim_audit `-- --control`: exit 0, "CLAIM AUDIT: PASS"
- claim_audit without control: exit 0, "CLAIM AUDIT: PASS"
- run_level l2-claim.json: exit 0, "LEVEL RUN: PASS"
- run_level l1-home-base.json: exit 0, "LEVEL RUN: PASS"
- Probe, headed Vulkan, 1000x700, second frame, red line on black, panel at (500,300): exit 0, "DONE cases=566 false_shows=0". No case drew nothing, so the check can see red.

Coverage (horizontal box 100x40, vertical box 40x100):
- grow_begin x grow_end grid, 11x11 per orientation, thickness 10. Values -1000, -300, -150, -101, -100, -99, -50, -1, 0, 30 and 300: smaller than, equal to and larger than the box length.
- Thickness -1, -5, -20, -60, -200, 1, 40, 120 and 300, each against 6 grow pairs, including negative grows.
- Rotation 0, 30, 90 and 200 degrees, scale 0.5, 2 and 3, 3 grow pairs, thickness -20, 10 and 80, in both orientations.

Sample rows (red bbox vs paint_rect, rect as position and size):

| Input | Red bbox | paint_rect | Inside |
|---|---|---|---|
| H t10 gb-300 | (600,300) 200x10 | (499,299) 302x42 | yes |
| H t-200 gb-300 | (600,100) 200x200 | (499,99) 302x242 | yes |
| V t10 gb-300 | (500,400) 10x200 | (499,299) 42x302 | yes |
| V t-200 gb-300 | (300,400) 200x200 | (299,299) 242x302 | yes |
| H t10 gb-300 sc3 | (700,260) 600x30 | (397,257) 906x126 | yes |
| H t-20 gb-300 rot30 sc2 | (657,301) 366x234 | (440.7,198.0) 585x409 | yes |
| H t10 gb-300 rot200 sc3 | (0,152) 399x173 (clipped at screen edge) | (-179,3) 894x428 | yes |

All 566 cases are inside.

Findings (no BLOCKING):
1. NOTE. Scope: the diff touches only client/ui/screen_read.gd, client/harness/claim_audit.gd and client/tests/test_l2_claim.gd. Nothing beyond the three notes.
2. NOTE. The earlier conservative notes still hold: 1 px slack, a line's reach includes its whole box, a rotated or scaled line gets a loose axis-aligned bound. They only err toward hidden. Example: H t10 gb-300 rot30 sc2 draws red at y336 to 551, while paint_rect starts at y232. Shipped scenes have no StyleBoxLine.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 7c5eb3646be1129ae4852902f10b8815d09c040c
