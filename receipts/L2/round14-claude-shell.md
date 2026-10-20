Reviewer: Claude (reviewer subagent with a shell, this session), 19/10/2026. Reviewed head 71a49e6d5fd01d27fd99761e74588533bff10188. Report relayed below.

Round 14 Claude-lane review of 71a49e6. Copy: scratchpad/r14rev (git archive of client tools docs/checks). Probe scripts: scratchpad/probe14.gd and probe14e.gd, with outputs probe14.out and probe14e.out.

Commands and exit codes (Godot 4.7.2 console, `timeout 300`):
- `--headless --import`: 0
- gdUnit test_l2_claim.gd: 0, "7 test cases | 0 errors | 0 failures | 0 skipped | PASSED", 7/7
- claim_audit `-- --control`: 0, "CLAIM AUDIT: PASS"
- claim_audit without control: 0, "CLAIM AUDIT: PASS"
- run_level l2-claim.json: 0, "LEVEL RUN: PASS"
- run_level l1-home-base.json: 0, "LEVEL RUN: PASS"
- Probes ran headed, Vulkan, 1000x700, second frame, label (500,300) 100x40, white text on black, red covers: exit 0.

Closure by measurement (white = white text pixels left in the label rect; red bbox / paint_rect):
- Thick horizontal line, t220 on a 200x60 box: red 4000 px in the label, white 0, hidden. Red bbox x500..699, y200..419; paint_rect y199..421. CLOSED.
- Thick vertical line, t220 on a 40x100 box: white 0, hidden. Red x400..619; paint_rect x399..621. CLOSED.
- Skew 0.8 on 200x60 at x=626 (red starts 603): shown, white 556, matches. Same at x=630, skew -0.8, and the unskewed twin. At x=610 (red 587) it is hidden. CLOSED.
- Under-reach hunt: every red bbox drawn sits inside paint_rect: skew 3, skew -2.5, skew plus asymmetric expand, skew plus shadow offset in four directions, negative expand, rotation -45 with scale (2,0.5), rotation 70 with a line, scale (3,1), vertical grows, fractional positions. Zero false shows. Every case with white <= 250 was hidden.
- Textureless StyleBoxTexture on an empty Label: white 556, red 0, shown. CLOSED. Also shown: flat with draw_center off, flat with an alpha-0 fill and anti_aliasing on, corner_detail only, a border with alpha 0, a textureless StyleBoxTexture with expand margins.
- Codex "line reaches across itself": a line no longer reaches across. It is still hidden when the box edge sits 0 to 1 px from the label (N1).

Compile check: in a scratch project, load() plus can_instantiate() returned true for `@abstract`, `@tool`, extends EditorPlugin, extends EditorScript, extends EditorImportPlugin and a static-only class. It returned false only for a parse error, a type error and an unknown identifier. No wrong refusals. The shipped tree has 21 non-addon, non-test .gd files; none uses @tool, @abstract or extends Editor*. client/tests_control/test_must_fail.gd is scanned and compiles.

Findings (no BLOCKING):
1. NOTE. StyleBoxLine horizontal, thickness 10, box 100x40 at (500,289), label at (500,300). Expected: shown (red is only y289..298). Actual: hidden, red in label 0, white 556. paint_rect includes the whole box (y288..330), not just the drawn strip. Same for vertical lines and for negative grow (grow_end -30 leaves paint_rect at x399..501, drawn x400..469). Safe side; shipped scenes have no StyleBoxLine, HSeparator or skew.
2. NOTE. Horizontal line with a 40 px box whose edge touches the label (box y260..300, label y300): hidden because of the +1 px slack (paint_rect y259..301). With a 50 px gap it is shown. An HSeparator with zero separation would hide an adjacent label.
3. NOTE. An empty Label whose "normal" stylebox draws nothing visible but passes _draws() reads hidden (safe): StyleBoxTexture with a texture and modulate alpha 0; with a texture and draw_center off; StyleBoxLine with colour alpha 0; flat with only a shadow and draw_center off; bg alpha 0.004. screen_read.gd _draws.
4. NOTE. Skew paint_rect is the bounding box of the parallelogram. Skew 0.8 at x=610 hides a label the shape does not touch; x=626 shows. Conservative.
5. NOTE. A negative StyleBoxLine thickness (-5) draws upward, y295..299, outside paint_rect. Not reachable in practice.

Scope: the diff holds only the stated changes. No other behaviour changed.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 71a49e6d5fd01d27fd99761e74588533bff10188
