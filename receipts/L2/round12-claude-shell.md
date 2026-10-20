Reviewer: Claude (reviewer subagent with a shell, this session), 19/10/2026. Reviewed head 23fdf498e8594246ff620095a504d352274b57ae. Report relayed below.

Round 12 Claude-lane review of 23fdf49. All round 11 findings closed; the style_reach change introduced four new wrong answers (findings 1 to 4). Nothing in the repo was edited or run.

Trees: A = r12rev, git archive 23fdf49 client tools docs/checks (clean, imported). B = r12inst, A with print instrumentation in client/ui/screen_read.gd only (style_reach, painted). C = r11rev = 89ccc33 (cmp against git show 89ccc33:client/ui/screen_read.gd exit 0), used only to prove the regressions. Probes q1 to q5 and scan.gd, plus the unchanged pe.gd, pe_ctl.gd and pg.gd, in the scratchpad. Method: headed Vulkan renders counting red and white pixels in the label's rectangle against RWClaimPanel._shown (visible when white > 250; a fully drawn label gives 499); each case rendered twice, the second used.

Commands and exit codes (G = Godot console exe, every run in timeout):
- A --headless --path client --import: 0
- A claim_audit.gd -- --control: 0 (PASS, 26 caught, aftermath clean)
- A claim_audit.gd: 0 (PASS, 6 zone states, 3148 triangles)
- A gdUnit -a res://tests/test_l2_claim.gd: 0 (7 cases, 0 errors, 0 failures, 0 skipped); a first try without --ignoreHeadlessMode exited 103
- A python -I tools/run_level.py client/harness/runs/l2-claim.json: 0 (LEVEL RUN: PASS, 22 PASS lines)
- A python -I tools/run_level.py client/harness/runs/l1-home-base.json: 0 (LEVEL RUN: PASS, 15 PASS lines)
- B claim_audit, gdUnit (7 of 7) and both films: all 0
- A q1, q2, q3, q4, scan.gd: 0
- A pg.gd (192 box-cap and round-cap lines): 0, UNDER 0
- A pe.gd (640 sharp-corner renders): 0, UNDER 0; pe_ctl.gd (half-width control): 0, UNDER 89 of 640
- A q5.gd (box caps against drawn pixels): 0
- C q3/q4 variants: 0

Closure (pixels): round 11 finding 1 (script-less Node2D drawing from its draw signal; zero-size, far, under a plain Node, plain Node first, inside a Node2D parent, in CanvasLayer 1): red 4800, white 0, shown false; controls F1e (earlier in tree) and F1i (layer -1) shown, white 499. Finding 2: F2a, F2b shown (white 499); F2c same layer ancestor z3, label absolute z 0 hidden (white 0); F2d shown. Finding 3 input A: F3a, F3b, F3c, F3h hidden (white 0); F3d, F3e shown. Finding 4: Panel, PanelContainer, Button and a Label with text and a "normal" override with a large expand margin hidden; StyleBoxTexture on Panel, PanelContainer, Button hidden; a shadow-only Panel hidden. Kimi notes 1 and 2: q5 box caps, rotations 0 to 347 degrees, widths 4 and 40, width-curve, begin-only, duplicate-point variants: level lines slack 0.00 px for two points and the curve variant, at least 2 px for others, no under-reach; diagonal lines exceed the rectangle by at most 0.36 px (inside the 0.75 px tolerance).

Findings:
1. BLOCKING. Every default Label and Button gets a 2 px reach, so correctly drawn neighbouring labels read hidden (regression against 89ccc33). style_reach (screen_read.gd:130-147) reads every stylebox of the class; the default "focus" StyleBoxFlat has expand margin 2 (Label, Button, LineEdit, RichTextLabel, CheckBox, ...; ScrollContainer 4); a Label never draws "focus", a Button only when focused. local_rect grows every such control by 2 px, as a cover and as the label's own rectangle. q4: a VBoxContainer with the card label and a second Label, separation 0, 1, 2, 3: hidden (U0 to U3); HBoxContainer separation 0 or 3: hidden (V0, V3); 4 and above shown; all shown at 89ccc33. q3: a default Label at x 0 (T1), y 0 (T2), at (0,0) inside a clip_contents Control (T3) or Panel (T4), fully readable (white 499 to 507): hidden at 23fdf49, shown at 89ccc33. Shipped: the claim panel column uses separation 4 (claim_panel.gd:38), the exact boundary; in the instrumented L2 film every style_reach result was [2,2,2,2] on a Label or Button and both films passed.
2. BLOCKING. A StyleBoxFlat with both an expand margin and a shadow under-reaches (screen_read.gd:138-141): the shadow's reach replaces the body's. q2 S11: Panel at (700,280), 1x100, red, expand_margin_left 400, shadow_size 2, shadow alpha 0.5, shadow_offset (300,0) paints x 300..701 over the label at x 300..430: red 4800, white 0, _shown returns text (computed left reach 102). S12 (expand right 400, offset (-300,0)) and S13 (expand top 450, offset (0,300)) the same. Fix: each side max(expand, expand + s -/+ offset).
3. BLOCKING. A Label with empty text and a "normal" stylebox override paints but reads as not covering: paints() returns text != "" for a Label (screen_read.gd:38-39). q2 S5: empty Label, normal override StyleBoxFlat red, (250,250), 300x100, over the card label: red 4800, white 0, shown. S6 (empty Label, expand L700 T400, 1x1 at (900,600)) the same.
4. BLOCKING. A clip parent's grown rectangle makes a clipped label read shown (screen_read.gd:319, screen_rect(p) includes style_reach); clipping applies to the parent's real box. q3 S17b: Panel 300x100 at (250,250), clip_contents, StyleBoxFlat shadow_size 150, shadow alpha 0.02, a label child at local (250,20) straddling the right edge: about one third drawn (157 white px), read shown. S17c: expand_margin_right 150 instead: same. A plain clip Panel (S18) reads hidden.
5. NOTE. An ancestor in a higher layer over a nested lower-layer label reads shown (screen_read.gd:253-256). q1 F2e: CanvasLayer(10) holding a red ColorRect (250,250) 300x100 holding CanvasLayer(1) holding the label: red 4800, white 0, shown. F2f (reverse) shown, correctly.
6. NOTE. StyleBoxLine can paint outside its box and style_reach ignores it. q2 S14: 1x100 Panel, StyleBoxLine thickness 100, grow_end 600, red: red 4800, shown.
7. NOTE (fail-safe). F3g: a cover with z -5 under nested plain Nodes, drawn below the black background (red 0, white 499), reads hidden. F3j (input B): the label under a plain Node with a later red sibling cover reads hidden as drawn or not.
8. NOTE. A label's own authored shadow can push it off screen or out of a clip parent: S15 Label at x 0 with a transparent flat normal stylebox, shadow_size 8, reads hidden though white 499; S16 shadow 6 inset 3 px inside a clip_contents parent, hidden though white 499. Same cause as 1.

False hides in the real scenes: tree B films printed INST_ODD (detached or self-drawing painted item) 0 times in L2 and L1 (it prints in gdUnit for the test's drawers). Shipped scenes hold no Control nodes (scan.gd); the UI is built in code. INST_REACH printed only [2,2,2,2] on Labels and Buttons; hud_theme.tres sets no shadow or larger margin. L1 never reached style_reach. Both films passed.

Scope: client/ui/screen_read.gd (+80/-13) and client/tests/test_l2_claim.gd (+64); the rest receipts and docs.

VERDICT: BLOCKED
REVIEWED-HEAD: 23fdf498e8594246ff620095a504d352274b57ae
