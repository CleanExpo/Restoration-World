Reviewer: Claude (reviewer subagent with a shell, this session), 19/10/2026. Reviewed head eb6355f3c7acf7c95582f4def28331a90ddd9dc7. Report relayed below.

Round 9 review of eb6355f. 1 BLOCKING (F1), 2 NOTE (F2, F3).

Trees used: suite, audit and filmed runs ran in a scratch copy whose five reviewed files were byte-identical (cmp) to `git archive eb6355f`; probes ran in a git archive of eb6355f. Nothing ran in the repo root; the repo was not edited.

Commands and exit codes (G = Godot 4.7.2 console):
1. timeout 300 G --headless --path client --script res://harness/claim_audit.gd -- --control: exit 0, CLAIM AUDIT: PASS, 26 controls caught, aftermath clean.
2. gdUnit test_l2_claim.gd: exit 0, 7 test cases, 0 failures.
3. tools/run_level.py client/harness/runs/l2-claim.json: exit 0, LEVEL RUN: PASS, 22 PASS lines.
4. tools/run_level.py client/harness/runs/l1-home-base.json: exit 0, LEVEL RUN: PASS, 15 PASS lines.
5. probes probe.gd, probe2.gd (headless) and probe3.gd (headed Vulkan render): exit 0.

Closed: the round 6 and 7 notes (tests and audit controls green; not mutant-tested by the reviewer); yard slabs from yard_cells(); Kimi r8 notes 1, 3, 4, 5 and MiniMax r8 note 1 (new test cases pass). Probe 1: a Line2D with two equal points and width 10 over a label reads "" (covered); a vertical 2-point Line2D and a width-30 horizontal Line2D also read "". Probe 2: a Label with clip_text or ellipsis at exactly its minimum size (122 x 23, text width 122.0) reads shown, no false hide. Probe 3: a 0-wide Panel with 20 px StyleBoxFlat borders draws 0 pixels in a headed render and reads shown.

F1 (BLOCKING), client/ui/screen_read.gd local_rect and overlaps(). Input: a visible Control with a script that has _draw(), size (0,0), later in tree order than the label, drawing draw_rect(Rect2(300,300,200,50), WHITE) over it. Expected "": the headed render shows 5000 white pixels over the card. Actual: RWClaimPanel._shown returns the text. local_rect gives Rect2(0, size) for a Control and the new has_area() rule drops it; before round 8, Rect2.intersects returned true for that zero-width rect. The author's uncommitted draws_itself() (EVERYWHERE) addresses it; not run by the reviewer.

F2 (NOTE), covered() and painted(). Input: a ColorRect or Sprite2D with z_index 100 earlier in the tree than the label, over it. Expected "". Actual: shown; only canvas layer and tree order are used. Same as ccc906c; no shipped scene uses z_index.

F3 (NOTE), SILENT_2D and SILENT are deny-lists. A transparent ScrollContainer (or any Control class not in SILENT) later in the tree hides a label under it (fail-safe). SILENT_2D lacks PinJoint2D, GrooveJoint2D, DampedSpringJoint2D, PhysicalBone2D, NavigationLink2D and ParallaxLayer, which would wrongly count as painting (fail-safe). No shipped node under client/ (outside addons, tests, audit and screen_read) uses any 2D node, Window, SubViewport, ScrollContainer, clip_contents or clip_text; grep found only claim_panel.gd:180.

Kimi r8 note 2 refuted: a Label with label_settings font_size 16 and a theme override of 22 has minimum width 146; theme 22 alone 200; theme 16 alone 146.

Other: no false hide in the audit or either filmed run; the full stored-property label compare passes the real world and catches the 5 new controls; the switch from l.get_viewport() to the main window is correct for the shipped scenes (no SubViewport).

VERDICT: BLOCKED
REVIEWED-HEAD: eb6355f3c7acf7c95582f4def28331a90ddd9dc7
