# L2 review brief, round 9 (final head)

You are an independent reviewer of level L2, the technician claim, in a Godot 4.7.2 client with a TypeScript service that holds every rule. The approved check list is docs/checks/L2-exact-checks.md. The service did not change (rw-service head 99984f47).

Round 8 on bdbad47 (the commit that fixed every follow-up from rounds 6 and 7): MiniMax-M3 and Kimi K3 both said CLEARED FOR USE (0 blocking). Codex is not run: its usage limit resets 25 Oct 2026. This round reviews the one commit after bdbad47 (diff below), which answers the round 8 notes:
- client/ui/screen_read.gd: TouchScreenButton is no longer in SILENT_2D, so it covers (Kimi note 1). overlaps(): a cover with no area covers nothing, used by covered() and the zone-label covers (Kimi note 4: an empty AnimatedSprite2D's zero-size rectangle inside a label counted as a cover). A Line2D is grown by half its width each side, not its full width (Kimi note 5).
- client/levels/l2_claim_site/claim_site.gd _culled(): a zone label with a material_overlay also reads "" (Kimi note 3).
- client/tests/test_l2_claim.gd: a TouchScreenButton cover, an empty AnimatedSprite2D and a 10 px Line2D 8 px above the text that must not cover, a material_overlay label; the camera mask is put back after its case (MiniMax note 1).
- Not changed: Kimi note 2 (`_text_width` uses LabelSettings.font_size when label_settings is set) is wrong. Measured in 4.7.2: a Label with label_settings (font_size 16) and a theme font size 22 is 271 px wide, equal to theme size 16 alone (271 px); theme size 22 alone is 366 px. So Godot draws at the settings' size, which is what _text_width reads.
- The commit also adds the round 8 receipts and HANDOFF notes (docs only).

Evidence the author ran on this code (you cannot rerun it): gdUnit L2 suite 7 of 7; claim_audit with controls PASS, 26 controls caught, the untouched world clean; 23 mutants (each check added in rounds 8 and 9 switched off in turn) each turned the tests or the audit red; donectl verify on eb6355f PASS, 12 of 12 criteria PROVEN, including the filmed L2 run (C10) and the filmed L1 runs (C5, C8).

Check: 1. Does each change close its note? Name any input that still passes wrongly. 2. Does any change weaken an earlier guarantee or make a correctly drawn card, label or piece read as hidden in the real scenes (for example a real cover whose rectangle has no area in one axis, such as a 0 px wide ColorRect border)? 3. Scope: anything beyond these notes?

Describe each finding as a plain test case: input, expected, actual, file and line. Number the findings and tag each BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <the head named in the run facts>`.
