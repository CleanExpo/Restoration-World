Reviewer: Codex (codex exec, model gpt-6.1-sol, --sandbox workspace-write), 19/10/2026, in an exact git archive copy of dc687a7 with ROUND13-FIX.diff (23fdf49..dc687a7), L2-WHOLE.diff, the round 13 brief and the round 12 Claude report. Codex could not start Godot in its sandbox (spawn EPERM), so this review is read-only. Live probe before the run, 2026-10-19T05:12:57Z: "Reply with the single word OK." returned OK, exit 0 (the usage limit had reset before the 25 Oct date it gave).

No blocking findings found by inspection. Two NOTE cases remain.

1. **NOTE — An empty Label can falsely count as a cover.**  
   Input: a readable `"Target"` label at `(300,300)`, beneath an empty Label at `(250,250)`, size `(300,100)`, in CanvasLayer 50. Give the empty Label a normal StyleBoxFlat with `draw_center=false`, zero border widths and `shadow_size=0`.  
   Expected: `_shown(target)` returns `"Target"`; the stylebox draws nothing. [StyleBoxFlat documentation](https://docs.godotengine.org/en/stable/classes/class_styleboxflat.html#class-styleboxflat-property-draw-center).  
   Actual, inferred from code: `paints()` returns true solely because the stylebox is not StyleBoxEmpty, so `_shown(target)` returns `""`.  
   File: `client/ui/screen_read.gd:40`. Conservative false hide; the shipped theme supplies no Label stylebox. **Read only; not runtime-proved.**

2. **NOTE — StyleBoxLine end growth falsely expands perpendicular to the line.**  
   Input: the added test’s horizontal StyleBoxLine, thickness 1, `grow_begin=2000`, on a `(1,1)` Panel at `(1900,1060)` in CanvasLayer 50.  
   Expected: the card’s cost label remains readable; extending a horizontal line’s ends does not extend it vertically over the card. [StyleBoxLine documentation](https://docs.godotengine.org/en/stable/classes/class_styleboxline.html).  
   Actual, inferred from code: all four sides grow by 2000.5 pixels, causing the cost label to read `""`; the new test explicitly expects that false hide.  
   Files: `client/ui/screen_read.gd:169`; `client/tests/test_l2_claim.gd:460`. No shipped StyleBoxLine identified. **Read only; not runtime-proved.**

The brief’s three checks:

- **Closure:** the original inputs for findings 1–6 are addressed by inspection. Separating box bounds from paint bounds also addresses note 8. The shadow formula preserves the body with positive or negative offsets. I found no remaining false acceptance in those specific cases.
- **Earlier guarantees and shipped scenes:** no blocking regression identified. Shipped HUD buttons disable focus (`client/ui/hud.gd:35`). Scripted controls retain the conservative `EVERYWHERE` bounds. The ancestor-layer change checks window identity, preventing an outer-window ancestor from hiding a label in its sub-window.
- **Scope:** the fix is confined to visibility geometry, its two consumers, regression tests and documentation. No service-rule or claim-effect changes.

**Verification limitation:** no claims were proved by running Godot. Process creation failed before import: the shell reported an unsupported sandbox configuration, and the alternate launch returned `spawn EPERM`. Tests and audit were therefore not independently rerun; the supplied author results remain unverified by this lane.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: dc687a7965a42c957db84a0a818732643583de82