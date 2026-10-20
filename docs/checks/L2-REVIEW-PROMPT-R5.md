# L2 review brief, round 5 (fixes to the round 4 notes)

You are an independent reviewer of level L2, the technician claim, in a Godot 4.7.2 client with a TypeScript service that holds every rule. The approved check list is docs/checks/L2-exact-checks.md. The service did not change (rw-service head 99984f47).

Round 4: MiniMax-M3 on 17ca1ab said BLOCKED on two findings that were checked and are false (F-18: rw_types.gd is not in that round's diff and check_types passes; F-3: the zone labels read back in the filmed run). Its real finding (the delete guard trusted any phase4-check.json) is fixed in ffcd506. Kimi K3 on 17ca1ab and a Claude reviewer with a shell on ffcd506 both said CLEARED FOR USE with notes. The fix diff below (17ca1ab..head) covers ffcd506 and the round 4 fix commit.

What the round 4 fix commit claims:
- client/ui/screen_read.gd: a cover is any visible, non-transparent Control except a plain Control or layout container (Box, Flow, Grid, Margin, Center, AspectRatio, Container) with no script, and except a Label with no text (no class whitelist any more). Controls inside a sub-window draw above every canvas layer. Rectangles are measured on screen through get_global_transform_with_canvas(), so a canvas layer offset counts.
- client/ui/claim_panel.gd _shown(): also "" when visible_characters != -1 or visible_ratio < 1, when opacity times the font colour's alpha is below 0.9, and when the text is squeezed below 12 px a line in either axis.
- client/levels/l2_claim_site/claim_site.gd: the zone-label size test measures the glyph line height without the text outline; covers use screen rectangles; a string literal that held a raw line break is now "\n".
- client/harness/claim_audit.gd: fails when the world root is moved, when a mesh is moved inside its piece (against the same node in the file on disk), when a declared piece or prop is missing or hidden, and when a zone label is off its anchor; five new controls (16 in all).
- tools/phase4_check.py: refuses an --out that names a file (exit 2).
- client/tests/test_l2_claim.gd: the panel test adds a RichTextLabel cover, half-revealed text, a see-through font colour and a layer moved off screen; a new test builds the real claim site and proves faded, tiny and covered zone labels read "".

Evidence the author ran on the fix commit (you cannot rerun it): gdUnit L2 suite 7 of 7; claim_audit with controls PASS, 16 controls caught; seven mutants (one per new read-back check) each turned the tests red and every file was restored byte for byte; the filmed L2 run PASS; phase4_check --out <a file> exit 2 with the file unchanged.

Check each and say whether the code supports it:
1. Does each fix close its round 4 note? Name any input that still passes wrongly.
2. Does any fix break or weaken an earlier guarantee: rules only in the service (RUL-2a), display equals service at every checkpoint, the C10/C11 controls, the forged-effects refusal, the L1 runs on the same main scene? In particular: can the broader cover rule make a correctly drawn card or label read as hidden (a false failure) in the real scenes?
3. Is the audit's new nested-transform check sound (the reference transforms are taken from a fresh instance of the same file)?
4. Scope: anything beyond the round 4 notes?
5. Look: anything new that reads as unreal.

Describe each finding as a plain test case: input, expected, actual, file and line. Number the findings and tag each BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <the head named in the run facts>`.
