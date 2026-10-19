Reviewer: Claude (reviewer subagent with a shell, this session), 19/10/2026. Reviewed head ae273b0abf30fa5af26c921596e82edb1018f509. Report relayed below.

Round 10 review of ae273b0. Round 9 F1, F2, F3 and Kimi r9 note 2 are closed. One input of the F1 class still passes wrongly (1, BLOCKING); 2 to 4 are NOTE. No false hide in the shipped scenes.

Trees: a copy made with `git archive ae273b0 client tools docs/checks` (client/addons/gdUnit4 is tracked); cmp against `git show ae273b0:` identical for client/ui/screen_read.gd and client/tests/test_l2_claim.gd. The repo was not touched. Probe scripts sat beside the copy; temporary probes inside the copy were deleted before the filmed runs. Every Godot run went through timeout; filmed runs used python -I from the copy.

Commands and exit codes (G = Godot 4.7.2 console, all in the copy):
1. timeout 300 G --headless --path client --import: exit 0.
2. gdUnit test_l2_claim.gd: exit 0, 7 of 7, 0 errors, 0 failures.
3. claim_audit.gd -- --control: exit 0, CLAIM AUDIT: PASS, aftermath clean (controls not counted).
4. tools/run_level.py client/harness/runs/l2-claim.json: exit 0, LEVEL RUN: PASS, 23 PASS lines.
5. tools/run_level.py client/harness/runs/l1-home-base.json: exit 0, LEVEL RUN: PASS, 16 PASS lines.
6. Headed probes pa.gd, pb.gd, pc.gd, pd.gd (Vulkan, GTX 1050): all exit 0; they count red pixels in the real framebuffer against RWClaimPanel._shown and RWScreenRead.screen_rect.
7. grep of client/ outside addons and tests for func _draw, z_index, z_as_relative, Line2D, show_behind_parent, top_level, clip_children, draw_rect: hits only in screen_read.gd, harness/claim_audit.gd and harness/scene_audit.gd (the harness hits are _drawn() helpers).

Closure:
- F1 closed: a zero-size Control whose _draw fills Rect2(300,300,200,50) red, after a label at (300,300): 4284 red pixels over the label, _shown "". The same node earlier in the tree: text, 3464 red pixels. A derived script inheriting a base _draw also reads "" and draws (4284). (The first probe case in a run draws nothing for one frame: a Godot first-frame effect.)
- Kimi r9 note 2 closed: 3-point lines at interior angles 175 to 6 degrees for sharp_limit 0.5, 1, 2, 3, pi and 5, width 40: the drawn pixels' bounding box was inside screen_rect in every case (minimum margin 0.5 px at sl 0.5 and 12 degrees, 1.0 px at sl 2 and 60 degrees). Godot miters up to sl x half-width (tips 1.95 half-widths at sl 2, 3.75 at sl 5) and bevels beyond. Also covered: closed triangle, round joint, round cap, horizontal box cap, width_curve max 3 and 0.5, antialiased, scaled Line2D.
- F2 closed (pixels and _shown agree): ColorRect z 100 earlier in tree ""; z 0 earlier text; z -1 later text; cover z 5 z_as_relative=false under a z 100 parent, earlier ""; cover z -5 absolute, later text; label z 200 with a later cover z 0 text; label in a z 50 parent with cover z 49 text.
- F3 closed: PinJoint2D, GrooveJoint2D, DampedSpringJoint2D, PhysicalBone2D, NavigationLink2D and ParallaxLayer over the text: 0 red pixels, text shown.

False hides in the real scenes: none (audit, gdUnit and both filmed runs pass; no shipped node with _draw, a z index or a Line2D). Scope: within the four notes and the receipts; the "not changed" claims hold.

1. BLOCKING, client/ui/screen_read.gd:73-74 (local_rect) and :155-163 (draws_itself). A script paints with NOTIFICATION_DRAW in _notification, or with a draw-signal connection, instead of _draw. Input A: zero-size Control with `func _notification(what): if what == NOTIFICATION_DRAW: draw_rect(Rect2(300,300,200,50), Color.RED)`, after the label. Input B: zero-size Control with `draw.connect(func(): draw_rect(...))` in _ready. Expected "". Actual for both: 4284 red pixels over the label and _shown returns "Cost: AUD 1,850"; draws_itself sees only a method named _draw. A sized Control with a script drawing outside its rect passes wrongly the same way. A scripted Node2D adding canvas items through RenderingServer does read as covering (EVERYWHERE). Smallest fix: treat any scripted Control as EVERYWHERE. Not shipped.
2. NOTE, screen_read.gd:79-87 (Line2D). LINE_CAP_BOX on a diagonal 2-point line (300,300)-(500,500), width 40: drawn pixels span 272 to 528, screen_rect 280 to 520; 8 px of the cap corner (0.41 half-width) lies outside. Not a regression, none shipped.
3. NOTE, screen_read.gd:79-87. With sharp_limit 2.5 or more the reach is far larger than drawn: sl 3 gives 14.1 half-widths, pi or more gives 100 (screen_rect about 6000 px wide) while the tip is at most sl x half-width (2.55 to 3.75 measured). The 1/cos(sl/2) term treats sl as an angle; Godot uses it as a length ratio. Fail-safe.
4. NOTE, screen_read.gd z_of. Godot clamps the summed z to 4096. Label z 4096; an earlier cover under a z 3000 parent with its own z 3000: expected text (the clamped z ties, tree order puts the label on top); actual "" (sum 6000). Fail-safe, not shipped.

VERDICT: BLOCKED
REVIEWED-HEAD: ae273b0abf30fa5af26c921596e82edb1018f509
