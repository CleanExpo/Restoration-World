# L2 review brief, round 13 (final head)

You are an independent reviewer of level L2, the technician claim, in a Godot 4.7.2 client with a TypeScript service that holds every rule. The approved check list is docs/checks/L2-exact-checks.md. The service did not change (rw-service head 99984f47).

Round 12 on 23fdf49: MiniMax-M3 said CLEARED FOR USE (no findings). Kimi K3 said CLEARED FOR USE (0 blocking, 4 notes). The Claude reviewer with a shell said BLOCKED on 4 findings, all caused by the round 12 stylebox change (style_reach), measured with headed pixel counts:
1. The default "focus" stylebox (expand margin 2 px) grew every Label and Button by 2 px. Labels in rows 0 to 3 px apart, and labels at x 0 or y 0, read hidden although fully drawn.
2. A StyleBoxFlat with both an expand margin and a shadow under-reached: the shadow's reach replaced the margin's.
3. A Label with empty text and a drawing "normal" stylebox painted but read as not covering.
4. A clip_contents parent's grown rectangle let a label it cut off read as shown.
Notes: 5. an ancestor in a higher CanvasLayer over a nested lower-layer label read as not covering; 6. StyleBoxLine thickness and grow were ignored; 7 and 8 fail-safe.
Codex is not run: its usage limit resets 25 Oct 2026. This round reviews the one commit after 23fdf49 (diff below). All changes are in client/ui/screen_read.gd unless named otherwise:

- **paint_rect(c), new:** the rectangle an item may paint, which is local_rect grown by style_reach for a Control that does not draw itself. Only the cover tests use it: covered() and claim_site.gd _covers(). screen_rect(c) is the box only again, so the label's own rectangle and a clip parent's rectangle no longer grow (Claude 1, 4, 8).
- **style_reach():**
  - skips the "focus" stylebox unless the control has focus (Claude 1);
  - StyleBoxFlat: per side, max(expand, expand + shadow_size ± shadow_offset), so a shadow adds to the expand margin (Claude 2);
  - StyleBoxLine: max(grow_begin, grow_end, 0) + thickness / 2 on every side (Claude 6, Kimi 2).
- **paints() for a Label:** true when the text is not empty, or when its "normal" stylebox is not a StyleBoxEmpty (Claude 3). The shipped theme hud_theme.tres sets no Label stylebox.
- **covered(), ancestor case:** an ancestor in a higher canvas layer of the same window covers the label (Claude 5, Kimi 1).
- **client/tests/test_l2_claim.gd** adds: two labels in a row with separation 0 and a label at x 0, which must both read shown; a panel with expand 400 and shadow offset 300, which must cover; an empty Label with a StyleBoxFlat "normal", which must cover; a clip Panel with shadow 150 cutting off a label at local (250, 20), which must read hidden; and the ancestor-layer and StyleBoxLine cases.
- **Not changed (fail-safe):** a cover with z -5 under nested plain Nodes, and a label under a plain Node, may read hidden (Claude 7). Drawing through RenderingServer from another script cannot be seen from the item.
- **Kimi 12 note 2, other half, rejected:** get_theme_stylebox already resolves the control's theme type variation, and a native control draws only its own class's stylebox names.
- The commit also adds the round 12 receipts and HANDOFF notes (docs only).

Evidence the author ran on dc687a7 (you cannot rerun it):
- gdUnit L2 suite: 7 of 7.
- claim_audit with controls: PASS, 26 controls caught, the untouched world clean.
- 48 mutants, each switching off one check from rounds 8 to 13: each turned the tests or the audit red.
- donectl verify on dc687a7: PASS, 12 of 12 criteria PROVEN, including the filmed L2 run (C10) and the filmed L1 runs (C5, C8).

Check:
1. Does each change close its finding? Name any input that still passes wrongly.
2. Does any change weaken an earlier guarantee, or make a correctly drawn card, label or piece read as hidden in the real scenes? Examples to look at: a focused shipped Button next to a label; a shadow with a negative offset; a stylebox on a Control that also draws itself; the ancestor-layer rule when the label sits in a sub-window.
3. Scope: anything beyond these findings?

Describe each finding as a plain test case: input, expected, actual, file and line. Number the findings and tag each BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <the head named in the run facts>`.
