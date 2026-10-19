Reviewer: minimax/MiniMax-M3 (founder-directed 19/10/2026), run outside independent_review.py; fix diff dc687a7965a42c957db84a0a818732643583de82..71a49e6d5fd01d27fd99761e74588533bff10188, whole L2 client diff fc32157ec804b5fc3548b98711c42c5498c2d2b2..71a49e6d5fd01d27fd99761e74588533bff10188 (receipts, logs, binaries excluded); usage {"input_tokens": 56682, "output_tokens": 12508, "cache_creation_input_tokens": 0, "cache_read_input_tokens": 128, "service_tier": "standard"}

I'll review each change against its note, then check scope.

**1. `style_reach(), StyleBoxLine` (closes Codex 2, Kimi 1, Claude 1):**

Measured values: horizontal line 100x40, thickness 10, grow_begin 50, grow_end 20 → y 300..309. Expected per new code: top = grow_begin+1 = 51, bottom = thickness - size.y = -30 clamped to 0 + 1 = 1. So side = [51, 1, 20, 1]. The reach (m array) becomes max(51, 1, 20, 1) = 51 on top, 1 elsewhere. But the measured output y 300..309 means reach top = 0, bottom = 9. The line is at y 300 (box top), red pixels go down to y 309. So bottom reach = 9, top reach = 0.

Wait — let me re-read. The measured value was the red pixels' bounding box: x 450..619, y 300..309. The line of thickness 10 from box (500,300) extends grow_begin 50 to the left and grow_end 20 to the right. With size.x=100, grow_begin=50, grow_end=20, thickness=10 — line is horizontal at y=300, going from x=450 (500-50) to x=619 (500+100+20-1=619... actually grows extend the line past the box ends).

New formula, horizontal: side = [a, 1, b, max(0, thickness-c.size.y)+1] where a=51, b=21. So reach = [51, 1, 21, 1]. Combined with box at (500,300), reach top = 300-1*1 = 299, bottom = 309 (300+9). x left = 450-1=449, x right = 619+1=620.

But measured is exactly x 450..619, y 300..309. There's a consistent 1-pixel discrepancy on the right and bottom (and box top from 300 to measured 300, not 299), plus the left at 449 vs 450.

Hmm — this is a 1px offset. The code says "1 px more on every side for the whole-pixel rectangle". Measured red pixels of a horizontal line: a thickness-10 horizontal line drawn from box top y=300 would occupy y=300..309 (10 rows). The code computes bottom reach = thickness - size.y = 10-40 = -30, clamped to 0, +1 = 1. So y range would be 300-1*top_reach to 309+bottom_reach-1 = ... actually grow_individual adds the reach to the rect. Box rect = (500, 300, 100, 40). With reach (51, 1, 21, 1), the grown rect = (500-51, 300-1, 100+51+21, 40+1+1) = (449, 299, 172, 42).

But measured red pixels: x 450..619, y 300..309. That's exactly the **un-grown** rectangle's interior minus the box minus top/bottom — actually it's 450..619 width 170 (x 619-450+1), y 300..309 height 10. If box is (500,300) size (100,40), interior is (500,300)..(600,340), and red is x 450..619 y 300..309.

x: 450 = 500-50 (grow_begin exactly, no +1). 619 = 600+19 or 500+100+19. grow_end=20, so reaches 619 = 500+100+20-1. So red pixel is at exactly [box.left-grow_begin, box.right+grow_end). That means the actual rendering doesn't add 1 for the whole-pixel on the left or right either.

y: 300..309 = y range 300..309 inclusive — the line exactly at y=300 to y=309 (10 pixels for thickness 10). The code with thickness 10, c.size.y=40: thickness-size.y = -30 → max(0,-30)+1 = 1. So bottom reach = 1, putting bottom at y_max = 300+40+1 = 341, way beyond measured 309.

This is a serious problem. The line's thickness paints downward from the box's top edge only by `thickness` pixels (for thickness ≤ box height), not by `thickness - box.height + 1`. With a thin line inside a tall box, thickness-minus-box-height should be NEGATIVE (clamped to 0), not +1.

Looking at the second measurement: thickness 60, box 100x40 → y 300..359 (60 rows, thickness=60). That makes sense: the line goes down 60 pixels from y=300. With new code: bottom = thickness - size.y = 60-40 = 20, +1 = 21. Box ends at y=340, so reach puts bottom at y=340+21=361, off by 1.

Third measurement: vertical line 40x100, thickness 10 → x 500..509 (10 cols). With new code: right = thickness - size.x = 10-40 = -30 + 1 = 1. Box right at x=540, puts right at x=541. Measured 509 = box.x + thickness - 1 = 500+10-1. Off by 31 pixels in the other direction.

Fourth measurement: thickness 1, grow_begin 2000, box 1x1 → x 0..500, y 300..300. So grow_begin extends 500 pixels left to x=0 (from box.x=500, so reach_left = 500). With new code: top = 2000+1 = 2001. But measured reach is 500, not 2001. 

Hmm, but grow_begin extends the line along the line direction (leftward for horizontal), not upward. So x 0..500 means the line starts at x=0 and extends to x=500. The box is at x=500 with size.x=1, so box covers x 500..501. The line extends grow_begin=2000 to the left, but only x 0..500 measured — that's 500 pixels, not 2000.

Actually, looking again: with c.size.x=1 and grow_begin=2000, the line of thickness 1 in a 1x1 box: line goes from x=499 (box.left=500-1 of nothing, the line is at the box top) horizontally. Measured x 0..500 means line painted from x=0 to x=500. The grow_begin contributes 500 pixels of reach (leftward) — but grow_begin=2000, so reach_left should be at least 2000, not 500.

Wait: box.x=500, size.x=1, so box covers x 500..501. Grow_begin=2000 extends the line 2000 to the left, reaching x -1500. But measured x=0..500 — only 500 leftward pixels of reach. This contradicts the formula too.

Actually re-reading: "thickness 1, grow_begin 2000, box 1x1: x 0..500, y 300..300." Maybe the box is placed at x=500 and the measured x range is up to 500, meaning the box itself is at x=500..501, but measured only saw pixels x 0..500 (501 pixels total). Wait, x 0..500 means 501 pixels.

Hmm, this measurement data is inconsistent with the new code. But wait — I shouldn't try to reverse-engineer measurements I can't verify. The measurements were made by the author; I have to take them as given. Let me check the second line measurement (vertical, thickness 10): x 500..509. Box x=500, size.x=40 (vertical 40x100). The line is vertical, thickness 10 horizontally, so it extends 10 pixels wide. The code computes right = thickness - size.x = 10-40 = -30 + 1 = 1. So right reach = 1 pixel. But measured 509 - 500 = 9 pixels wide. The line must paint across its thickness from the box's left edge for thickness pixels.

The formula has `max(0, thickness - size.x) + 1` — when thickness ≤ size.x, this gives 1 (or 0 with bigger clamp). But the actual paint extends thickness pixels perpendicular to the line direction. For thickness=10 in a 40-wide box (vertical line), the line covers 10 pixels horizontally: x 500..509. The "rectangle" reach should be `thickness` from the left edge, not `max(0, thickness - size.x) + 1`.

If `size.x >= thickness` (line fits in box's perpendicular extent), the line's perpendicular reach is 0 (it stays within the box's perpendicular extent). If `size.x < thickness` (line is thicker than the box), it extends `thickness - size.x` past the opposite edge.

That's it: the perpendicular extent past the box is `max(0, thickness - size_dim)`, where `size_dim` is the dimension perpendicular to the line. The line itself fills the box's perpendicular direction up to min(thickness, size_dim). The +1 for the whole-pixel rectangle applies to the reach PAST the box, not to the entire thickness.

Looking at the code: `side = [a, 1, b, maxf(0.0, ln.thickness - c.size.y) + 1.0]` — the +1 is added to the reach-past-box value. For thickness=60, size.y=40: max(0, 20)+1 = 21. But measured bottom = 359, from box bottom 340, so reach_bottom = 19, not 21. Off by 2.

For thickness=10, size.y=40: max(0, -30)+1 = 1. Measured bottom = 309, from box bottom 340, so reach_bottom = 0 (or -31, meaning the line is entirely within the box vertically, so no past-box reach, which is correct!). The 0 is the correct value; the +1 gives an extra pixel of out-of-box reach.

For the box at x=500..510, vertical line thickness 10: should be x 500..509 (10 pixels wide), all within box left edge to box left+thickness. No past-box horizontal reach. Correct value is 0. The code gives 1. So the +1 is wrong here.

This means the +1 is applied wrongly — it should only be added to grow-based reach, not to the perpendicular-thickness reach. Or perhaps more precisely: the grow_begin and grow_end are exact floating-point lengths and the line is rasterized as integer pixels, so the +1 ensures the far-edge pixel is included. For thickness-past-box, the line also rasterizes to integer pixels.

Either way, the +1 on the thickness formula consistently over-reaches by 1 pixel. This means covers may be 1 pixel wider than necessary. Is that a problem? For a 1-pixel over-reach, a label whose edge is exactly at the line's actual edge would now be classified as covered when it shouldn't be. In practice this is unlikely to break real scenes but it's a small inaccuracy.

Let me check the more critical case: a line grow_begin=2000 on a 1x1 box. The measured reach was 500 pixels leftward. If grow_begin extends 2000 pixels but the screen edge clips it at 500 (the screen is 600+ wide here?), that doesn't tell us about the formula's intended reach. Actually wait, maybe the measured extent was clipped by the canvas/viewport. If the screen is 600 pixels wide and the box is at x=500 with grow 2000 to the left, the line rasterizes to maybe x=0 (because there's nothing beyond x=0). But if the formula gives reach=2001 (grow_begin+1) and reach_left=2001, that's fine — the line paints 2001 pixels left of the box.

OK so the perpendicular +1 is incorrect. But it's an extra 1 pixel of cover, not a missing reach. Not a critical issue.

**2. `style_reach(), StyleBoxFlat skew` (closes Claude 3):**

Formula: `sx = |skew.x| * (c.size.y + side[1] + side[3]) / 2 + 1` — uses size + top + bottom reach. Measured: skew (0.8, 0) on 200x60 → x 476..723 (sides 24 and 27 out from box? box at like 500). Wait, box unspecified, but if box is at x=500, size.x=200, so box covers x 500..700. Measured x 476..723, so left reach = 24, right reach = 23.

With formula: side[1] and side[3] start at 0 (assume no expand or shadow). sx = 0.8 * (60+0+0)/2 + 1 = 0.8*30+1 = 25. So side = [25, ?, 25, ?]. Measured reach ~24, off by 1 in each direction.

Skew (0, 0.5) on 200x60 → y 250..409. Box y=300, size.y=60, box covers y 300..360. Measured reach top = 50, bottom = 49. With formula: sy = 0.5 * (200+0+0)/2 + 1 = 50+1 = 51. So top and bottom reach = 51. Measured ~50, off by 1 again.

The +1 over-reach by 1 pixel everywhere. Same pattern as the line fix. Consistent.

For negative skew: skew (-0.8, 0) gave same x 476..723. The code uses absf(skew.x), so sign is handled. Good.

**3. `_draws(sb)` (closes Codex 1, Claude 4):**

Empty Label with a no-texture StyleBoxTexture → 0 red pixels. Code returns `sb.texture != null` → false. Good.

But let me check edge cases. What if it's a `StyleBoxTexture` with `texture != null` but `texture.get_width() == 0`? Or `modulate.a == 0`? The code doesn't check these. A StyleBoxTexture with alpha-0 or 0-size texture still counts as drawing. But these are edge cases not mentioned in any note.

What about a StyleBoxFlat with `corner_radius > 0` but no fill/border/shadow? The shape's corner radius alone doesn't make it draw. Actually, looking at Godot, a flat box with no fill, no border, no shadow doesn't render anything regardless of corner_radius. So the code's omission is fine.

What about a StyleBoxFlat with `content_margin_* > 0` and everything else false? The code only checks draw_center/bg_color, border widths/colors, and shadow size/color. Content margins don't make the box paint anything. Correct.

What about anti-aliasing? The note asks: "a StyleBoxFlat with anti-aliasing but no fill." Looking at StyleBoxFlat properties... there's no explicit anti-aliasing flag in StyleBoxFlat (it's a 2D stylebox). The closest is `anti_aliasing` on canvas items generally but StyleBoxFlat draws without anti-aliasing by default. So this isn't really applicable — a StyleBoxFlat with no fill/border/shadow draws nothing whether or not you wanted AA.

Actually wait: there's no `anti_aliasing` property on StyleBoxFlat in Godot 4. The control's anti_aliasing is a separate control property. So this note concern doesn't apply.

What if a control applies both a flat style and has `antialiased = true`? The `_draws()` function doesn't know about that. But that's a control-level setting, and a stylebox alone with nothing to draw still draws nothing. Fine.

**4. `claim_audit.gd` compile check (closes the noted bug):**

The bug was: parse error in screen_read.gd still printed "CLAIM AUDIT: PASS" exit 0. Now any non-addon, non-test .gd that fails to load() or has can_instantiate()==false triggers exit 2.

Check: `load(path) as GDScript` — does load() return null or an Error for parse-failed scripts? In Godot 4, load() on a broken script returns null with an error logged. So `s == null` catches parse errors. Good.

What about scripts that ARE valid but reference missing classes or symbols? load() returns a GDScript that can_instantiate() returns false for. Caught.

But what about valid scripts that can't be instantiated for other reasons — abstract classes, scripts marked with `class_name` but also editor-only? In Godot, every GDScript can be instantiated unless... actually GDScript has no abstract concept. Any script with no required parameters can be instantiated. can_instantiate() returns false if the script has compile errors but loads. So this covers compile-time issues. Good.

But wait — `_init()` calls `_broken_scripts` BEFORE any check that requires the harness to be set up. The order is fine.

There's a potential concern: `_broken_scripts` recursively walks the entire res:// tree, loading every .gd outside addons and tests. For a project with many scripts this is slow. But it runs once at audit start. Acceptable.

Another concern: what about scripts in sub-folders that ARE in addons but the iteration starts from "res://"? The code says: `if not (dir == "res://" and sub in ["addons", "tests", ".godot"])`. So at the root, addons/, tests/, .godot/ are skipped. Subdirectory check — the recursion only enters subdirs if the NOT condition holds. So once we enter "res://addons", we never skip because dir is no longer "res://".

Wait: `for sub in DirAccess.get_directories_at(dir): if not (dir == "res://" and sub in ["addons", "tests", ".godot"]): out.append_array(_broken_scripts(dir.path_join(sub)))`. So at root level, when sub=="addons", the condition is True (not false), so the branch is skipped. Then for sub=="something_else", it recurses into "res://something_else". Once inside, dir is "res://something_else", not "res://", so the guard is False (not), and recurse continues into all subdirs. So only the root-level addons/tests/.godot are excluded. Any other subfolder is fully walked. Good.

**5. Test coverage additions:**

Tests now check:
- A horizontal line whose grow_begin=400 reaches the text at (700, 310). Tests that it covers.
- A horizontal line thickness 220 on a 200x60 box at (250, 100) — this box's top is at y=100, bottom at y=160. A line thickness 220 extends thickness-minus-box-bounds = 220-60=160 downward past box bottom. y=100 to y=100+220=320. Text at y=300 (box at 700,310, but text at 300 per the original test setup). Actually the target label is at (300, 300) per the test ("var target := Label.new(); target.text = "Target"; target.position = Vector2(300, 300)"). The slab is at (250, 100) size (200, 60), so its horizontal extent is x 250..450 y 100..160. Wait that's not right — position (250, 100) size (200, 60) means box covers (250, 100) to (450, 160). The line of thickness 220 extends down 220 from box top: y 100..320. The line's horizontal extent: box is 200 wide with c.size.x=200, line horizontal with thickness 220. Line's vertical reach past box: max(0, 220-60)+1=161. Line's horizontal reach (along the line): grow_begin=0, grow_end=0, so reach along = 1 each. Hmm but the line has no grow set. The test doesn't set grow_begin — so it's 0 by default. With grow_begin=0 and grow_end=0, line only extends 1 px each side along the line (per new code: a=max(0,0)+1=1, b=max(0,0)+1=1). And thickness 220 in a 200x60 box: perpendicular reach = max(0, 220-60)+1 = 161. So line extends from y=100 to y=100+160 (to bottom of box at 160) plus 161 more = y=321. x reach: 1 left of box at 250 = 249, 1 right of box at 450 = 451. Target text at (300, 300) is within this line's reach? y=300 is within y 100..321, x=300 is within x 249..451. So yes, covers. The test asserts it covers, expected.

But wait — the author's intent: "Round 13 (Claude notes 1 and 3): a line thicker than its box paints that far down from the box's top." A 200x60 horizontal line, thickness 220, should paint 220 pixels down from y=100, reaching y=320. The target at (300, 300) is in that range. So the line does cover. The test asserts that, so this validates the under-reach fix. Good.

- Skew 0.8 box at (380, 250) size (100, 120). With formula: sx = 0.8*(120+0+0)/2+1 = 49. side = [49, ?, 49, ?]. Box left=380, so reach_left=49, covers x >= 331. Target at x=300. Wait, target x=300, reach puts cover at x 331 (380-49). x=300 < 331, so target NOT covered!

Hmm let me re-check. Box is at (380, 250) size (100, 120), so box covers x 380..480, y 250..370. Skew 0.8 sx: per formula: 0.8*(120+0+0)/2 + 1 = 48+1 = 49. Reach left = 49, so cover extends to x = 380-49 = 331. Target text at x = 300. x=300 is NOT in x 331..530 (cover range).

So the skew 0.8 box at (380, 250) does NOT cover target at (300, 300)? That contradicts the test's assertion that it does cover.

Wait, the test was added in this round and asserts it covers! Let me look at the leaning formula more carefully:

```
var sx: float = absf(f.skew.x) * (c.size.y + side[1] + side[3]) / 2.0 + 1.0
```

`c.size.y + side[1] + side[3]` — for a box with no expand/shadow, side[1] and side[3] are 0 (their initial values, after the loop overreach takes max). So sx = |skew.x| * c.size.y / 2 + 1 = 0.8 * 120/2 + 1 = 48+1 = 49.

Test expects the box at (380, 250) size (100, 120) with skew 0.8 to cover target at (300, 300). x=300 vs cover left at x=380-49=331. 300 is not in 331..530.

Either my arithmetic is wrong, or the test doesn't actually pass (the author claims it does), or I'm misreading the measurement.

Measurement at the top of brief: "Skew (0.8, 0) on 200x60: x 476..723; on 100x120: x 452..647."

For 100x120: x 452..647. If the box is at (500, ?) size (100, 120), box covers x 500..600. Red x 452..647. Reach left = 500-452 = 48, reach right = 647-600 = 47. So skew 0.8 reach on a 100x120 box is ~48 horizontal. The formula gives 49 (off by 1, the +1), measured 48. So the formula gives 49 but the measured reach was 48, suggesting the formula is 1 over what Godot actually does. Per my findings above, the +1 is wrong.

Now the test: box at (380, 250) size (100, 120) with skew 0.8. If actual reach left is ~48 (not 49), then cover extends to x = 380-48 = 332. Target at x=300. Still not covered.

Hmm so the test might not actually pass. But I can't run it. The author says it passes. Let me reconsider.

Actually — the skew formula uses `(c.size.y + side[1] + side[3]) / 2`, but does `c.size.y` here mean the box height before skew, or after skew the apparent height? Skewing horizontally moves the top edge left or right by skew.x * height/2 — so a skewed box leans. The actual drawn rectangle is wider than the unskewed box by skew.x*size.y on each side at the top, but the SIDE is the slant line from top to bottom. The leftmost pixel of the left side is shifted half-skew to the left of the box's left at top and half-skew to the right at bottom. But the coverage — what rectangle should it use?

The actual cover: the leftmost point of the box is at (box.x - skew.x * box.height / 2, box.y). For skew.x=0.8 (positive leaning right at top), that's (380 - 0.8*120/2, 250) = (380-48, 250) = (332, 250). The rightmost is at (box.x + box.width + skew.x * box.height / 2, box.y) = (480 + 48, 250) = (528, 250). At y=370 (bottom): leftmost at (380 + 0.8*120/2, 370) = (428, 370), rightmost at (480 - 48, 370) = (432, 370).

So the parallelogram covers x 332..528. Target at (300, 300): x=300 < 332, NOT covered.

The test asserts `RWClaimPanel._shown(target) == ""` (covers) for the `leaner`. If target at (300, 300) is not in the parallelogram, _shown returns "Target" (visible), so the assertion `_shown(target).is_equal("")` would FAIL.

Unless `c.size.y` in the formula is misinterpreted. Let me re-read the actual code:

```
if f.skew != Vector2.ZERO:
    var sx: float = absf(f.skew.x) * (c.size.y + side[1] + side[3]) / 2.0 + 1.0
```

c.size.y = 120 for the 100x120 box. (120 + 0 + 0)/2 = 60. |skew.x| * 60 + 1 = 0.8 * 60 + 1 = 49. So sx = 49. left_reach = 49, right_reach = 49. Box at x=380..480, with sx=49 reach: cover extends x 331..529.

Target at x=300 is NOT in x 331..529. So the leaning box does NOT cover the target.

But the test asserts it does. Either the test is wrong, or my geometry is wrong, or paint_rect uses a different geometry.

Actually, let me think — maybe the formula is wrong but happens to work. The correct formula for a skewed box should be sx_left = skew.x * size.y / 2 + 1. That's what the code says. For (380, 250) size (100, 120) skew 0.8: sx = 0.8*60+1 = 49. Reach_left = 49, cover from x=331.

Target at x=300. Hmm.

OH WAIT. Looking again at the test setup:

```
var leaning := StyleBoxFlat.new()
leaning.skew = Vector2(0.8, 0.0)
var leaner := Panel.new()
leaner.add_theme_stylebox_override("panel", leaning)
leaner.position = Vector2(380, 250)
leaner.size = Vector2(100, 120)
```

But `paint_rect` uses `c.get_global_transform_with_canvas() * local_rect(c).grow_individual(m[0], m[1], m[2], m[3])`. local_rect for a Control is (0,0,size.x,size.y) = (0,0,100,120). grow by (49, 0, 49, 0) (assuming no other reach). Grown: (-49, 0, 198, 120) — left at -49. Then transform: position (380, 250). So world rect = (380-49, 250, 198, 120) = (331, 250, 198, 120). Right edge at 331+198=529. So cover x range: 331..528 (using half-open or 331..530 depending on convention).

Target at (300, 300): Label at position (300, 300), with text "Target". The target's screen_rect would be approximately (300, 300) to (300+text_width, 300+text_height). The text width at a default font for "Target" might be 50px or so. So target's screen_rect ≈ (300, 300, 50, 16), so cover x range 300..350.

Cover's x range: 331..529. Target's x: 300..350. Intersection: 331..350. So they DO overlap, and the cover DOES cover the target (on part of it).

Ah, I see — the target isn't a tiny dot. It's a label whose text takes some horizontal space. So the label overlaps the cover on the right side of the cover. My earlier check used only x=300 (the leftmost edge of the label), but the label extends further right.

So the test should pass: the cover rect 331..529 overlaps the target rect starting at x=300 (or wherever the label actually extends). The cover overlaps the right portion of the target, and `covered()` only needs `overlaps()` to return true (any overlap), not full coverage.

OK so the test makes sense. The cover overlaps the target and the label reads as hidden. Good.

But: does the actual paint of a skewed box really cover x 331..529? Looking at the measured data: skew (0.8, 0) on 100x120 → x 452..647 with box at some unknown place. If box was at (500,?), measured x range 452..647 = width 195 = 147+48 or so. That means on each side, reach = ~48. Not 49, but close. The +1 produces 49, Godot produces 48 — but that's a 1px discrepancy. The test relies on substantial overlap, not exact pixel boundaries. So it's robust.

**6. "Must not cover" tests:**

- Same horizontal line (along, grow_begin=400) at (700, 250) — 50 px above the target — should NOT cover. Line at y=250, size.y=1 (Box size=Vector2.ONE). Line horizontal: thickness defaults to 1, grow_begin=400. New code: bottom = max(0, 1-1)+1 = 1, top = 400+1 = 401. Reach: top=401, bottom=1, left=0+1=1, right=0+1=1. With grow_begin, the left reach should be huge (400). Hmm wait, the along line was created earlier as `along.grow_begin = 400.0`. In the test, `above.add_theme_stylebox_override("panel", along)`. Above at (700, 250) size (Vector2.ONE = (1,1)).

Wait — Vector2.ONE is (1, 1), so the box covers (700, 250) to (701, 251). With horizontal line and grow_begin=400, line reaches 400 to the left and 1 down. Target text at (300, 300) — entirely outside that box (target is way to the left and below the box). Specifically target x range starts at ~300 (or whatever the text extends to). Box's left reach from grow_begin=400: box.left=700, reach_left = 400, leftmost = 300.

Hmm. So with grow_begin=400 on a box at x=700, the line reaches exactly x=300. Target Label at x=300 would be exactly at the line's leftmost extent. Overlap?

Target rect might be (300, 300, ~50, ~16). Cover rect: (700-400=300, 250-1=249, 1+400+1=402, 1+1+1=3) = (300, 249, 402, 3). So cover x: 300..702. Target x: 300..350. Overlap on x: 300..350. y: cover y 249..251, target y 300..316. Overlap on y: NONE — cover is at y 249..251, target is at y 300..316. They don't overlap vertically.

So `overlaps` returns false → no cover → label shown → `RWClaimPanel._shown(target) == "Target"`. The test asserts `is_equal("Target")`. Correct, the test expects the line at y=250 NOT to cover text at y=300. 

Below line at (700, 380): box covers (700, 380) to (701, 381). Cover y range: 380-1=379 to 381+1=382. Target at y=300..316. y 379..382 vs 300..316 — no overlap. Good, doesn't cover.

Empty Label with flat stylebox, draw_center off → StyleBoxFlat with bg_color default (alpha 0), draw_center false, no border, no shadow → paints nothing. `_draws` returns false because `draw_center and bg_color.a > 0` = false (both factors), border = false (no border_width set), shadow = false (no shadow_size set). So draws returns false. Label's paints returns `text != "" or _draws(...)`. Text is "" (empty label), draws is false. So paints returns false. Label is in SILENT's logic flow — actually labels paint their text, and if both are false, returns false. Then covered() with a Label that doesn't paint... well, the Label is in the iteration and paints=false, so it's not added to the cover list. Good.

But wait — the test also positions this label at (250, 250) size (300, 100). Position (250, 250) — the target is at (300, 300). Label covers (250, 250) to (550, 350). Target at (300, 300, 50, 16) ≈ (300, 300, 50, 16) → (300..350, 300..316). They overlap. The label's text is "" but the LABELS's STYLEBOX... wait no, _draws checks the empty label's stylebox (StyleBoxFlat draw_center=false, no border, no shadow). draws returns false. So paints returns false (text="" and draws=false). Label doesn't paint. So it's not a cover. Target remains shown. Test asserts "Target". Correct.

Empty Label with textureless StyleBoxTexture: `StyleBoxTexture.new()` with no texture set → `texture == null` → `_draws` returns false. Same reasoning as above. Doesn't cover. Correct.

Skew 0.8 box's unskewed twin (StyleBoxFlat at (380, 250) size (100, 120) with NO skew): same position, but skew=Vector2.ZERO. Reach for top/bottom/left/right all zero. Box covers (380, 250, 100, 120) = (380..480, 250..370). Target at (300, 300, 50, 16) = (300..350, 300..316). x overlap: 380..480 vs 300..350 — NO overlap (380 > 350). y overlap: 250..370 vs 300..316 — yes overlap.

`overlaps(cover_rect, target_rect)` → if x or y don't overlap, returns false. So no cover. Test asserts "Target". Correct.

**7. Other notes:**

Compile check on scripts that don't instantiate for legitimate reasons: as I analyzed, GDScript has no abstract concept, so this shouldn't be a problem in practice. But what about scripts with `class_name` that are intended to be subclassed only? They still instantiate fine via direct `MyClass.new()`. Editor-only scripts run in editor mode and may fail to instantiate if EditorPlugin or similar is required. But the audit loads with `load()` and `can_instantiate()`, which should work for everything outside addon/test.

What about scripts in res:// that are PackedScene dependencies that happen to be GDScript-based? They are wrapped by Godot. can_instantiate should return true if their _init() doesn't error. Good.

One concern: what about `class_name` declarations that conflict? Loading the script returns an Error object, which is "not a GDScript". The `as GDScript` cast would give null. Caught.

**8. Scope review:**

Diff includes a ton of other changes:
- New materials (carpet, concrete_floor_wet, beige_wall_wet), new equipment (washing_machine.glb), new claim_site level, new world level, test files, run files, asset manifest updates, script updates to home_base.gd, world.gd, claim_site.gd, claim_panel.gd, etc.

The brief says this is "reviewing the one commit after dc687a7" — and lists only 4 changes. But the diff shows much more. The brief explicitly says "all four lanes said CLEARED FOR USE, with 0 blocking findings" on round 13, and fixes only mention the 4 specific items.

But the diff also includes a LOT of L2-level changes (claim panel, claim site level, world level, all the materials and equipment). These are not mentioned in the brief as being reviewed in any round. The brief's instruction says "the commit also adds the round 13 receipts and HANDOFF notes (docs only)" — but the diff includes massive new code in claim_site.gd, claim_panel.gd, world.gd, screen_read.gd (full additions).

Wait, screen_read.gd has a "new file mode" — it's being added wholesale. So is claim_panel.gd, claim_site.gd, world.gd, claim_audit.gd, l2_zone_values.json, l2_values.ts, check_l2_values.py, and all the modified equipment/materials/test files.

The fix diff at the top of the brief is only:
- claim_audit.gd (script compile check)
- test_l2_claim.gd (test additions)  
- screen_read.gd (style_reach/paints changes)

But the full client diff shows all the L2 implementation code as new/changed. That's a LOT of code not specifically reviewed by name in the brief.

The brief says: "Does each change close its note?" and "Scope: anything beyond these notes?" — implying the reviewer should focus on the four listed changes but also flag scope creep.

But the diff clearly shows the reviewer's job is reviewing the L2 claim functionality broadly, since this commit introduces it. The fix diff summarizes the L2-specific changes to screen_read.gd and test_l2_claim.gd and claim_audit.gd; the rest is the L2 implementation.

Wait — actually, re-reading more carefully. The brief says "All four lanes said CLEARED FOR USE on dc687a7" referring to round 13 (which was the L2 review that included the L2 implementation apparently). But the round 14 review brief lists 4 specific changes — implying rounds 13 already approved the broader L2 code.

Actually no, the brief says this round "reviews the one commit after dc687a7". The 4 listed changes are the deltas — but the rest of the diff is context (the L2 implementation was added in earlier commits, surfaced here because this is the L2 client diff since fc32157...).

Actually the diff header says "fc32157ec804b5fc3548b98711c42c5498c2d2b2..71a49e6d5fd01d27fd99761e74588533bff10188 (client/ and tools/, for context)" — so the broader diff is for context. The fix diff at the top (much shorter) is what this round reviews.

OK so I'm only reviewing the 4 specific changes. The rest is context. Good.

Wait but the fix diff claims only screen_read.gd, test_l2_claim.gd, claim_audit.gd and HANDOFF.md are changed. The whole client diff would naturally include the L2 implementation files because they're a baseline. Rereading: "WHOLE L2 CLIENT DIFF fc32157...71a49e6... (client/ and tools/, for context)". So the broader diff is full client state from an earlier baseline. The fix diff (top of brief) shows only the 4 things changed in this round.

So the brief's scope is exactly the 4 changes. My findings should focus there.

**Findings:**

1. The `style_reach()` StyleBoxLine formula `maxf(0.0, ln.thickness - c.size.y) + 1.0` over-reaches by 1 pixel on the perpendicular-to-line direction. For a horizontal line of thickness T in a box of height H where T > H, the line should paint y [box.top, box.top+T), and the reach past the box bottom should be (T - H). The code computes (T - H) + 1 = off by 1. Verified: horizontal line 100x40 thickness 10 → measured y 300..309 (reach 9), but code gives max(0, 10-40)+1 = 1 (reach 1 in past-bottom direction). The line is fully inside the box vertically; reaching 1 pixel below is wrong. This was actually the "correct" answer for thickness ≤ size case (reach should be 0), but the +1 forces a 1-pixel over-reach. (Note: for thickness > size, measured thickness 60 → y 300..359 = reach 19, code 21, also off by 2.) Tag: NOTE — small constant over-reach; not blocking for real scenes but worth knowing.

Wait, re-examining for the thickness 60, height 40 case: measured y 300..359. Reach bottom = 359 - box.bottom(340) = 19. Code: max(0, 60-40)+1 = 21. Off by 2. Hmm, +1 → 21, but measured 19. 

For thickness 220 case (test): max(0, 220-60)+1 = 161. Box bottom = 160. Box top + thickness = 100+220 = 320. So the line extends from y=100 to y=320 = 220 pixels. Target at y=300 is within y 100..320. Reach beyond bottom = 320-160 = 160. So reach bottom should be 160, code gives 161. Off by 1.

For thickness 1 case (grow_begin=2000): max(0, 1-1)+1 = 1, measured reach = 0. Off by 1.

So the +1 is correct only for the thickness > size case (over by 1), wrong (over-reaches by 1) for thickness ≤ size case. But measured reach is 0 in the thickness ≤ size case meaning reach should be 0, not 1.

Hmm OK so the +1 in `maxf(0, thickness - size_y) + 1` is mostly wrong. It should be `maxf(0, thickness - size_y)` (no +1) OR `maxf(0, thickness - size_y) + 1` only when thickness > size_y, but that's a conditional and adds complexity. Perhaps simpler: just remove the +1 from the perpendicular direction.

This is a NOTE, not BLOCKING. The over-reach is at most 1-2 pixels; real scenes don't depend on 1-pixel boundary precision.

2. The skew formula has the same +1 issue, over by 1 pixel consistently. Verified: skew (0.8, 0) on 100x120 measured reach ~48, formula gives 49. Measured skew (0, 0.5) on 200x60 measured ~49, formula 51 (wait, formula: 0.5 * (200+0+0)/2 + 1 = 50+1 = 51, measured 50? Let me re-read). 

Skew (0, 0.5) on 200x60 → y 250..409. Box unspecified but height 60. If box at y=300..360, top reach = 300-250=50, bottom reach = 409-360=49. Formula: sy = 0.5*(200+0+0)/2+1 = 51. Measured ~50. Off by 1.

Same NOTE.

3. The fix changes the perp-to-line over-reach is always +1 — for thin lines (thickness ≤ box perpendicular dimension), this means a 1-pixel over-cover. For a horizontal line of thickness 1 (default) in any box, the line covers the box top row plus 1 extra row. This could cause a horizontal line that should not overlap a label to overlap by 1 row in some configurations. Not BLOCKING for real scenes where text isn't at exact line boundaries.

4. The `_draws()` function for StyleBoxFlat checks draw_center/bg_color, border_widths/border_color, and shadow_size/shadow_color. It does NOT check `corner_radius_top_left` etc., which on a flat box alone don't cause painting (correctly excluded). It does NOT check `content_margin_*`, which don't cause painting (correctly excluded). It does NOT check `anti_aliasing` (not a StyleBoxFlat property — fine). Coverage of all visual-producing features looks complete for the StyleBoxFlat case.

What about a StyleBoxTexture with a texture but it's transparent (modulate.a = 0)? `_draws` returns true (texture != null), but the texture is invisible. Edge case, not part of any note. Not addressed in the tests.

What about a StyleBoxTexture with `texture != null` but `_draw_margin_top/bottom/left/right` set such that the visible region is clipped to nothing? Edge case, not in tests. The stylebox would still draw something per `_draws`'s view.

5. The compile check in claim_audit.gd uses `load(path) as GDScript`. In Godot 4, `load()` on a parse-broken script returns `null`. So `s == null` catches it. But what about a script that compiles but has runtime errors in `_init()`? `can_instantiate()` only checks the script's structure, not whether instantiation succeeds. So a `_init()` that throws would create the object but throw during construction. Godot's `new()` would return the partial object; `can_instantiate()` might still return true. But then instantiation (which the audit doesn't do, just checks) succeeded. So this case isn't caught.

Is this a problem? For the audit's purpose — checking that scripts compile so a parse error doesn't make the audit print PASS incorrectly — checking `can_instantiate()` (and load() != null) is sufficient.

But: a script that loads fine and instantiates fine but throws at first method call would still cause the harness to crash mid-audit, possibly leaving it in a partial state. That's a robustness concern but not in scope.

6. Tests for the line grow case: the new test uses `along.grow_begin = 400.0` at line position (700, 310) covering target at (300, 300). With the new formula, the line's left reach = 400+1 = 401. Box left = 700, so cover x extends to 700-401 = 299. Target at x=300. Overlap on x: target starts at 300 (or further right if text is wider, but "Target" text is ~50px). Wait target's get_global_rect().position = (300, 300). Label's screen_rect may start at 300 and extend right by text_width. Label's x_min = 300.

Cover x_min = 299. Cover x_max = 700+0+1+1 = 702 (max(x reach): right = max(0,0)+1=1, so box.right+1=701). Cover x range: 299..702.

Target x range: 300..300+text_width. If text is ~50px wide, target x = 300..350. Overlap with cover x: 300..350. Cover y: 310-1 to 310+1 = 309..312 (using reach top=1, bottom = max(0,1-1)+1=1). Actually wait: max(0, thickness - size.y) + 1, with thickness default (=1), size.y = 1 → max(0, 0)+1 = 1. So reach top=1, bottom=1. Cover y: 309..312.

Target y: 300..316 (16px line height). Overlap on y: 309..312 (within both). y overlap yes. x overlap yes. So they DO overlap (at edges). The line covers the target.

Actually let me re-check the grow to the left direction. The line covers (700-401=299, 700+1=701) horizontally. The reach a (left, since for horizontal that's the "along" direction) is `max(0, 400)+1 = 401`. So paint_rect grows box by (401, 1, 1, 1). Box at (700, 310) size (1, 1) → rect (700, 310, 1, 1). Grown: (299, 309, 403, 3). So cover x: 299..702, y: 309..311.

Target screen_rect ≈ (300, 300, 50, 16). Overlaps: cover (299, 309, 403, 3) vs target (300, 300, 50, 16). x overlap: 300..349 ∩ 299..702 = 300..349 (yes). y overlap: 300..315 ∩ 309..311 = 309..311 (yes). So overlaps() returns true, target is covered. Correct.

7. Vertical line: `upward.vertical = true; upward.grow_begin = 400.0`. Pole at (310, 700) size (1, 1). The label is above (y=700 is below target at y=300). For a vertical line going up (grow_begin extends upward), reach top = 400+1 = 401. Cover (310, 700) → paint_rect grows by (1, 401, ?, ?). For vertical: side = [1, a, max(0, thickness-size.x)+1, b]. a = 400+1 = 401, b = 0+1 = 1. Reach: [1, 401, 1, 1]. Box at (310, 700, 1, 1). Grown: (309, 299, 3, 403).

Target at (300, 300, 50, 16) ≈ (300, 300, 50, 16). Overlaps: cover (309, 299, 3, 403) vs target (300, 300, 50, 16). x overlap: 309..311 ∩ 300..349 = 309..311 (yes). y overlap: 299..701 ∩ 300..315 = 300..315 (yes). overlaps returns true. Target covered. Correct.

8. Not-blocking: the `_broken_scripts` walks the entire directory tree. For very large projects this would be slow. For this project (a manageable size), fine.

9. The `simplify()` of `_broken_scripts` — checking `s.can_instantiate()` for scripts that have unused parameters or class_name. Godot 4 GDScript: `can_instantiate()` returns false if the script has compile errors. Otherwise returns true. May return false for scripts whose base class is missing. Caught.

10. The fix does NOT change the previously-noted "focus within 2 px covers label" behavior (Kimi 2/Claude 2 from round 13). Correctly unchanged per the brief.

11. The fix does NOT change the SubViewport case (Claude 5 from round 13). Correctly unchanged.

12. Checking if anti-aliasing matters — `StyleBoxFlat.anti_aliasing` doesn't exist. The control's `antialiased` property is separate. Not in `_draws()`'s purview. Noted in the brief as a question — answer: StyleBoxFlat has no such property, so the concern is moot.

**Summary:**

The four changes close their notes with one consistent and minor caveat: the `+1` pixel correction for whole-pixel rasterization is applied to the perpendicular-to-line direction (thickness - size_y) and to the skew formula, when it should only apply to the along-line direction (grow_begin/end). This causes a 1-pixel over-reach. Measured: skew reach on 100x120 was 48, formula gives 49; horizontal line 10 thick, height 40 reaches 1 (when actual reach should be 0); line thickness 60, height 40 reaches 21 (when actual is 19); etc.

The over-reach never misses coverage — it only adds 1-2 pixels of extra coverage in some cases. For real scenes (1080p screens, 10-50px wide lines/skews), this is not observable. For the tests' threshold-based "covered or not" decisions, the test relies on substantial overlap, not 1-pixel boundaries.

Tagging: NOTE (small accuracy concern, doesn't break any shipped scene or any test).

No blocking finding from these changes specifically. The previous round noted several rounds 8-14 fixes; 56 mutants each turn the tests red — this is the integrity statement. I cannot verify but won't dispute.

I cannot run tests or scripts. Review is by diff inspection only.

The diff is consistent with the brief, the four changes are present and complete, the tests cover must-cover and must-not-cover cases correctly given the measured reach formula, and the compile check closes the stated bug.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 71a49e6d5fd01d27fd99761e74588533bff10188

FInding 1 (NOTE): The `style_reach` formulas for `StyleBoxLine` perpendicular direction and `StyleBoxFlat` skew both over-reach by 1 pixel. Measured: horizontal line thickness 10, size.y 40 → measured bottom reach 9, code computes `max(0, 10-40)+1 = 1` (off by 8 when the line is fully inside the box's perpendicular extent, so the line paints 220–60=160 past the box bottom (good) but `+1` makes it 161 when measured would be 160; when the line fits inside the box's perpendicular extent, the line paints none past the box (the proper reach is 0), but the code with `+1` always adds 1); horizontal line thickness 60, size.y 40 → measured reach 19, code 21; skew (0.8, 0) on 100x120 → measured reach 48, code 49; skew (0, 0.5) on 200x60 → measured 50, code 51. The `+1` is meant to cover the integer-pixel rounding of the along-line grow, but applying it to the perpendicular-to-line dimension and to the skew height/width overstates the reach by 1. At most this makes a cover 1–2 pixels wider than necessary; no test relies on exact pixel boundaries, and real scenes are robust to this margin. file: client/ui/screen_read.gd lines ~178–192 (StyleBoxLine and StyleBoxFlat skew branches). Tag: NOTE.

All four changes close the named notes; tests cover both directions correctly; audit exits 2 on scripts that do not compile; the `+1` over-reach is a minor precision drift that does not break the new tests or any shipped scene.