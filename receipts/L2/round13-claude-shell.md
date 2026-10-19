Reviewer: Claude (reviewer subagent with a shell, this session), 19/10/2026. Reviewed head dc687a7965a42c957db84a0a818732643583de82. Report relayed below.

Round 13 review of dc687a7. Findings 1-4 and notes 5-6 are closed in the cases I measured. I found no BLOCKING issue, but one NOTE shows a wrong answer in the new thick-line reach.

Tree: scratchpad/r13rev, from `git archive dc687a7 client tools docs/checks`. I did not build r12cmp; I compared against the round 12 diff instead. Probe scripts are in scratchpad/probe/p13.gd, p13b.gd and p13c.gd, run headed on Vulkan against that tree. Film runs: one earlier attempt hit a PermissionError because I ran a probe at the same time; I re-ran the films alone.

Commands and exit codes:
- Import: 0.
- gdUnit test_l2_claim: 0, 7 of 7 cases, 0 failures.
- claim_audit with `-- --control`: 0, "CLAIM AUDIT: PASS", every control caught.
- claim_audit without `-- --control`: 0, "CLAIM AUDIT: PASS".
- Film l2-claim.json: 0, "LEVEL RUN: PASS".
- Film l1-home-base.json: 0, "LEVEL RUN: PASS".

Closure, measured (visible when white > 250; `_shown` is what RWClaimPanel._shown read):

| Case | White | Red | `_shown` | Result |
|---|---|---|---|---|
| F1 baseline | 1339 | 0 | shown | OK |
| F1 rows with separation 0 (both labels) | 1339 | 0 | shown | OK |
| F1 label at (0,0) | 1339 | 0 | shown | OK |
| F2 expand 20 + shadow 30, label top 152 (reach ends 190) | 0 | 4739 | hidden | OK |
| F2 same panel, label top 193 (past reach) | 1339 | 0 | shown | OK |
| F3 text label under an empty Label with red "normal" | 0 | 9600 | hidden | OK |
| F4 clip Panel with shadow 150 cutting a label at x 250 | 0 | 0 | hidden | OK |
| N5 ancestor in layer 5 over a nested layer 1 label | 0 | 9600 | hidden | OK |

- The StyleBoxLine rectangle matched in my cases. The line starts at the rectangle's top (horizontal) or left (vertical), not at its centre.
- A scripted Panel with a red "normal" stylebox hides a label: red 9600, read hidden.
- An empty Label with a StyleBoxTexture "normal" hides a label: red 9600, read hidden.
- An empty Label with a theme type variation and a red "normal" hides a label: red 9600, read hidden.
- paint_rect matches the painted pixel bounds within 1 px for: plain, expand, shadow with offsets (±30 on each axis), expand + shadow + offset, a 9-patch StyleBoxTexture, and a rotated and scaled panel with expand 10 (about 1 px).

Findings:
1. NOTE. StyleBoxLine thicker than twice the control's height under-reaches, so a covered label can read shown. Input: Panel 200x60 with a horizontal StyleBoxLine of thickness 200. Expected: paint_rect covers y 300 to 500. Actual: pixels span y 299 to 499, but paint_rect ends at y 461. A label at y 470 is fully covered and would read shown. Thickness 60 and below are fine. Location: screen_read.gd, the `g = max(grow...) + thickness / 2` line in style_reach. Fix: use thickness, not thickness / 2. No shipped scene uses a StyleBoxLine.
2. NOTE. A focused control closer than 2 px to a label makes the label read hidden although its text is fully drawn. Input: a focused Button flush left or right of a label, or a focused LineEdit 1 px below one. Expected: shown. Actual: white 1415 (button) and 1535 (LineEdit), read hidden. Only when the focused control is later in tree order and the gap is under 2 px; the default HBox separation is 4. Round 12 hit this on every Label. The same Button unfocused reads shown. The only focus line in the shipped client is `focus_mode = FOCUS_NONE` in hud.gd:35; both films pass.
3. NOTE. StyleBoxFlat.skew is ignored. Input: a Panel with skew 0.8. Expected: paint_rect includes the skew. Actual: pixels reach 24 px past the left edge, outside paint_rect, so a label under that sliver can read shown. Contrived.
4. NOTE. A label whose "normal" is a StyleBoxTexture with no texture counts as painting. Input: an empty label with StyleBoxTexture.new() over a text label. Expected: shown. Actual: the text label (white 1339) reads hidden. Conservative hide.
5. NOTE, unverified. Possible conservative hide with a SubViewport: an ancestor Panel in layer 5 holding a SubViewportContainer, SubViewport, CanvasLayer 1 and a Label read hidden, but the pixel count was invalid (the label's rectangle is in SubViewport coordinates).
6. Scope: the diff is only screen_read.gd, the one-line _covers change in claim_site.gd, tests, and docs. Nothing extra.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: dc687a7965a42c957db84a0a818732643583de82
