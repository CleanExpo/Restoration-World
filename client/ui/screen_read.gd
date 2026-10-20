class_name RWScreenRead
extends RefCounted
## What a viewer can read on screen, shared by the claim panel and the zone labels (L2 review round 3, note 3): a value
## counts as shown only if it is opaque enough, large enough and not drawn under something else. Text that fails any
## of these reads back as "" so the run's display check fails instead of passing on text nobody can read.

## Lowest opacity (modulate alpha up the parent chain) at which text still counts as readable.
const MIN_OPACITY := 0.9
## Smallest on-screen line height, in pixels, that counts as readable at 1920 x 1080.
const MIN_TEXT_PX := 12.0


## The opacity a canvas item is drawn at: its own and every parent's modulate and self_modulate alpha multiplied.
static func opacity(item: CanvasItem) -> float:
	var a := item.self_modulate.a
	var n: Node = item
	while n != null:
		if n is CanvasItem:
			a *= (n as CanvasItem).modulate.a
		n = n.get_parent()
	return a


## True if a Control paints something a viewer sees. Every control counts except those known to draw nothing: a plain
## Control or layout container with no script of its own, and a label with no text (L2 round 4, Kimi note 1: a list of
## painting classes missed RichTextLabel, ProgressBar and custom _draw controls). So a zero-size or empty root control
## does not hide what is behind it, and anything else does.
const SILENT := ["Control", "BoxContainer", "HBoxContainer", "VBoxContainer", "FlowContainer", "HFlowContainer",
	"VFlowContainer", "GridContainer", "MarginContainer", "CenterContainer", "AspectRatioContainer", "Container"]


static func paints(c: Control) -> bool:
	if not c.is_visible_in_tree() or opacity(c) <= 0.0:
		return false
	# A script that draws for itself paints, whatever its class (round 10, Kimi note 3: an empty Label with _draw).
	if draws_itself(c):
		return true
	# A label paints its text, and its normal stylebox if that draws anything (round 12, Claude note 3).
	if c is Label:
		return (c as Label).text != "" or _draws((c as Label).get_theme_stylebox("normal"))
	return not (SILENT.has(c.get_class()) and c.get_script() == null)


## False for a stylebox that draws nothing: an empty one, a texture one with no texture, or a flat one with no fill,
## border or shadow to show (round 13, Codex note 1, Claude note 4).
static func _draws(sb: StyleBox) -> bool:
	if sb is StyleBoxEmpty:
		return false
	if sb is StyleBoxTexture:
		return (sb as StyleBoxTexture).texture != null
	if sb is StyleBoxFlat:
		var f := sb as StyleBoxFlat
		var border := f.border_width_left + f.border_width_top + f.border_width_right + f.border_width_bottom > 0
		return ((f.draw_center and f.bg_color.a > 0.0) or (border and f.border_color.a > 0.0)
				or (f.shadow_size > 0 and f.shadow_color.a > 0.0))
	return true


## A control's rectangle on screen, with its canvas layer's offset, scale and turn (round 4, Claude note 1: a layer
## moved off screen kept its controls' get_global_rect() on screen), and the place of every sub-window it is in (round
## 6, Claude note F1: an item in a sub-window was measured as if the window sat at the screen's corner).
static func screen_rect(c: CanvasItem) -> Rect2:
	var r := c.get_global_transform_with_canvas() * local_rect(c)
	r.position += window_offset(c)
	return r


## What a cover paints on screen: its rectangle, and for a control, grown by the styleboxes it draws past its box. Only
## covers use this; a value's own rectangle and a clipping parent's are their boxes (round 12, Claude notes 1 and 4: a
## grown box pushed readable labels off screen and let a clip parent hold text it cut off).
static func paint_rect(c: CanvasItem) -> Rect2:
	var local := local_rect(c)
	if c is Control and not draws_itself(c):
		var m := style_reach(c as Control)
		local = local.grow_individual(m[0], m[1], m[2], m[3])
	var r := c.get_global_transform_with_canvas() * local
	r.position += window_offset(c)
	return r


## Where the sub-windows an item is in place it on the main screen: their positions added up.
static func window_offset(n: Node) -> Vector2:
	var at := Vector2.ZERO
	var p := n.get_parent()
	while p != null and p.get_parent() != null:
		if p is Window:
			at += Vector2((p as Window).position)
		p = p.get_parent()
	return at


## Drawn without a known size: a 2D node that paints in its own _draw, or particles with no bounds. Counted as covering
## the whole screen, so a value under it reads as not shown rather than guessed at (round 6, Claude note F3).
const EVERYWHERE := Rect2(-1e7, -1e7, 2e7, 2e7)


## What a 2D item paints, in its own coordinates.
static func local_rect(c: CanvasItem) -> Rect2:
	# A script that draws for itself can paint anywhere, even from a zero-size control (round 9, Kimi note 1).
	if draws_itself(c):
		return EVERYWHERE
	if c is Control:
		return Rect2(Vector2.ZERO, (c as Control).size)
	if c is Sprite2D:
		return (c as Sprite2D).get_rect()
	if c is Polygon2D:
		var pg := c as Polygon2D
		var r := _bounds(pg.polygon, pg.offset)
		# An inverted polygon paints everything round it out to the border, not its inside (round 6, Kimi note 2).
		return r.grow(pg.invert_border) if pg.invert_enabled else r
	if c is Line2D:
		var ln := c as Line2D
		# Half the width each side (more where the width curve rises above 1), and more where the line reaches further
		# (round 9, Kimi note 2; round 10, Claude note 3): a sharp corner's tip reaches up to sharp_limit half-widths
		# before Godot bevels it (measured in 4.7.2), and at a small limit up to 1 / cos(0.75).
		var hw := ln.width / 2.0 * (maxf(1.0, ln.width_curve.max_value) if ln.width_curve != null else 1.0)
		var reach := 1.0
		if ln.joint_mode == Line2D.LINE_JOINT_SHARP and (ln.points.size() > 2 or ln.closed):
			reach = maxf(1.0 / cos(minf(ln.sharp_limit, 1.5) / 2.0), ln.sharp_limit)
		var r := _bounds(ln.points, Vector2.ZERO).grow(hw * reach)
		# A box cap's corners stand half a width past the end and half a width to each side of it (round 10, Claude
		# note 2; round 11, Kimi note 2: a flat sqrt(2) over-reached on a level line).
		var n := ln.points.size()
		if n >= 2 and not ln.closed:
			for cap: Array in [[ln.begin_cap_mode, ln.points[0], ln.points[1]], [ln.end_cap_mode, ln.points[n - 1], ln.points[n - 2]]]:
				if cap[0] == Line2D.LINE_CAP_BOX and cap[1] != cap[2]:
					var d: Vector2 = (cap[1] - cap[2]).normalized()
					r = r.expand(cap[1] + (d + d.orthogonal()) * hw).expand(cap[1] + (d - d.orthogonal()) * hw)
		return r
	if c is AnimatedSprite2D:
		var a := c as AnimatedSprite2D
		if a.sprite_frames == null or not a.sprite_frames.has_animation(a.animation) \
				or a.frame >= a.sprite_frames.get_frame_count(a.animation):
			return Rect2()
		var tex := a.sprite_frames.get_frame_texture(a.animation, a.frame)
		var size := Vector2(tex.get_size()) if tex != null else Vector2.ZERO
		return Rect2(a.offset - (size / 2.0 if a.centered else Vector2.ZERO), size)
	if c is MeshInstance2D:
		var m := (c as MeshInstance2D).mesh
		return _flat(m.get_aabb()) if m != null else Rect2()
	if c is MultiMeshInstance2D:
		var mm := (c as MultiMeshInstance2D).multimesh
		return _flat(mm.get_aabb()) if mm != null else Rect2()
	if c is GPUParticles2D:
		return (c as GPUParticles2D).visibility_rect
	return EVERYWHERE


## True if the item has a script or anything connected to its draw signal: either can draw anywhere, in _draw, on
## NOTIFICATION_DRAW or from the signal, so no method name settles it (round 10, Claude note 1). No shipped control or
## 2D node has a script or a draw connection.
static func draws_itself(c: CanvasItem) -> bool:
	return c.get_script() != null or not c.get_signal_connection_list("draw").is_empty()


## How far a control's styleboxes paint past its box on each side [left, top, right, bottom]: their expand margins and,
## for a flat box, its shadow (round 11, Claude note 4: a 1 x 1 panel with a large expand margin painted over text).
static func style_reach(c: Control) -> Array:
	var m := [0.0, 0.0, 0.0, 0.0]
	# A native control draws only the stylebox names its class has in the engine theme; get_theme_stylebox resolves each
	# through the control's type variation, its themes and its overrides (round 12, Kimi note 2). The focus box is drawn
	# only while the control has focus (round 12, Claude note 1: its 2 px margin grew every label and button).
	for name in ThemeDB.get_default_theme().get_stylebox_list(c.get_class()):
		if name == &"focus" and not c.has_focus():
			continue
		var sb := c.get_theme_stylebox(name)
		var side := [0.0, 0.0, 0.0, 0.0]
		if sb is StyleBoxFlat:
			var f := sb as StyleBoxFlat
			side = [f.expand_margin_left, f.expand_margin_top, f.expand_margin_right, f.expand_margin_bottom]
			# The shadow is drawn round the expanded box, moved by its offset; the box still paints too (round 12,
			# Claude note 2).
			if f.shadow_size > 0 and f.shadow_color.a > 0.0:
				var s := float(f.shadow_size)
				var off := [-f.shadow_offset.x, -f.shadow_offset.y, f.shadow_offset.x, f.shadow_offset.y]
				for i in 4:
					side[i] = maxf(side[i], side[i] + s + off[i])
			# Measured: a skew moves the left and right sides out by half the box's height times skew.x, and the top
			# and bottom by half its width times skew.y (round 13, Claude note 3).
			if f.skew != Vector2.ZERO:
				var sx: float = absf(f.skew.x) * (c.size.y + side[1] + side[3]) / 2.0 + 1.0
				var sy: float = absf(f.skew.y) * (c.size.x + side[0] + side[2]) / 2.0 + 1.0
				side = [side[0] + sx, side[1] + sy, side[2] + sx, side[3] + sy]
		elif sb is StyleBoxTexture:
			var t := sb as StyleBoxTexture
			side = [t.expand_margin_left, t.expand_margin_top, t.expand_margin_right, t.expand_margin_bottom]
		elif sb is StyleBoxLine:
			# Measured: the line paints from the box's top edge (its left edge, when vertical), as thick as its
			# thickness, and past its two ends by its grows (round 12, Claude note 6; round 13, Codex note 2: not across
			# the line). 1 px more on every side for the whole-pixel rectangle it is drawn as.
			var ln := sb as StyleBoxLine
			# Along the line it runs from -grow_begin to its length + grow_end, either way round: measured, a grow_begin
			# of -300 on a 100 px box paints 100 to 300 (round 14, Codex note 1).
			var length := c.size.y if ln.vertical else c.size.x
			var from := -ln.grow_begin
			var to := length + ln.grow_end
			var a := maxf(0.0, -minf(from, to)) + 1.0
			var b := maxf(0.0, maxf(from, to) - length) + 1.0
			# Measured: a negative thickness paints that far above the box (left of it, when vertical) (round 14,
			# Claude note 5).
			var back := maxf(0.0, -ln.thickness) + 1.0
			if ln.vertical:
				side = [back, a, maxf(0.0, ln.thickness - c.size.x) + 1.0, b]
			else:
				side = [a, back, b, maxf(0.0, ln.thickness - c.size.y) + 1.0]
		for i in 4:
			m[i] = maxf(m[i], side[i])
	return m


static func _bounds(points: PackedVector2Array, shift: Vector2) -> Rect2:
	if points.is_empty():
		return Rect2()
	var r := Rect2(points[0] + shift, Vector2.ZERO)
	for v in points:
		r = r.expand(v + shift)
	return r


static func _flat(box: AABB) -> Rect2:
	return Rect2(Vector2(box.position.x, box.position.y), Vector2(box.size.x, box.size.y))


## 2D nodes that draw nothing themselves when they have no script. Every other visible 2D node paints over what is below
## it (round 6, Claude note F3: only Sprite2D and Polygon2D counted, so a Line2D or a custom _draw node did not cover).
const SILENT_2D := ["Node2D", "Marker2D", "Camera2D", "RemoteTransform2D", "VisibleOnScreenNotifier2D",
	"VisibleOnScreenEnabler2D", "AudioListener2D", "AudioStreamPlayer2D", "Path2D", "PathFollow2D", "Skeleton2D", "Bone2D",
	"CollisionShape2D", "CollisionPolygon2D", "Area2D", "StaticBody2D", "CharacterBody2D", "RigidBody2D",
	"AnimatableBody2D", "RayCast2D", "ShapeCast2D", "CanvasGroup", "BackBufferCopy", "PointLight2D", "DirectionalLight2D",
	"LightOccluder2D", "NavigationRegion2D", "NavigationObstacle2D", "NavigationLink2D", "Parallax2D", "ParallaxLayer",
	"PinJoint2D", "GrooveJoint2D", "DampedSpringJoint2D", "PhysicalBone2D"]


static func paints_2d(n: Node2D) -> bool:
	if not n.is_visible_in_tree() or opacity(n) <= 0.0:
		return false
	# A draw connection paints on any 2D node, scripted or not (round 11, Claude note 1).
	if draws_itself(n):
		return true
	return not SILENT_2D.has(n.get_class())


## Draw order of a sub-window: above every canvas layer of the main window (L2 round 4, Kimi note 2).
const WINDOW_LAYER := 1 << 30


## Every control that paints over the 3D world, at any depth, in every visible CanvasLayer or sub-window under `root`,
## as [layer, control]. Hidden layers and windows draw nothing.
static func painted(root: Node) -> Array:
	var out := []
	var stack: Array = [root]
	while not stack.is_empty():
		var n: Node = stack.pop_back()
		if n is CanvasLayer and not (n as CanvasLayer).visible:
			continue
		if n is Window and n != root and not (n as Window).visible:
			continue
		if n is Control and paints(n as Control):
			out.append([layer_of(n, root), n])
		elif n is Node2D and paints_2d(n as Node2D):
			out.append([layer_of(n, root), n])  # round 5, Kimi note 1: a drawn 2D node covers as a control does
		stack.append_array(n.get_children())
	return out


## The draw layer of a node: WINDOW_LAYER plus the inner layer inside a sub-window (a sub-window draws above every layer
## of the main window, round 5 Kimi note 3), else its nearest CanvasLayer's layer, else 0.
static func layer_of(n: Node, root: Node) -> int:
	var layer := 0
	var found := false
	var p := n.get_parent()
	while p != null and p != root:
		if p is CanvasLayer and not found:
			layer = (p as CanvasLayer).layer
			found = true
		if p is Window:
			return WINDOW_LAYER + layer
		p = p.get_parent()
	return layer


## The innermost sub-window a node is in, or null in the main window.
static func window_of(n: Node, root: Node) -> Window:
	var p := n.get_parent()
	while p != null and p != root:
		if p is Window:
			return p as Window
		p = p.get_parent()
	return null


## True if an item in window `cw` may draw over one in window `lw` (null = the main window). Within one window the canvas
## layers decide. A sub-window draws over the main window and over the window it sits in. Two windows side by side are
## stacked by focus, which a script cannot read, so either may be on top (round 6, Kimi note 4).
static func may_draw_over(cw: Window, lw: Window) -> bool:
	if cw == lw or cw == null:
		return false
	return lw == null or not cw.is_ancestor_of(lw)


## True if something paints over `l`: a control in a higher canvas layer, or one later in the same layer (drawn after
## it), or one in a sub-window that may draw over the label's window, whose rectangle overlaps the label's.
static func covered(l: Control) -> bool:
	var root := l.get_tree().root
	var own_layer := layer_of(l, root)
	var own_window := window_of(l, root)
	var rect := screen_rect(l)
	for entry in painted(root):
		var c: CanvasItem = entry[1]
		if c == l or not overlaps(paint_rect(c), rect):
			continue
		# An ancestor draws under its children, unless the label's z index sinks it below; only within one canvas layer,
		# since a canvas layer between them draws the label apart (round 10, Kimi note 2; round 11, Claude note 2).
		if c.is_ancestor_of(l):
			if canvas_of(c) == canvas_of(l):
				if z_of(c) > z_of(l):
					return true
			# Across canvas layers in one window the layer order decides (round 12, Kimi note 1: an ancestor in a
			# higher layer than the label paints over it).
			elif entry[0] > own_layer and window_of(c, root) == own_window:
				return true
			continue
		var cw := window_of(c, root)
		if cw != own_window:
			if may_draw_over(cw, own_window):
				return true
			continue
		if entry[0] > own_layer or (entry[0] == own_layer and (detached(c) or drawn_after(c, l))):
			return true
	return false


## The canvas layer or window a node draws in: its nearest CanvasLayer or Window ancestor.
static func canvas_of(n: Node) -> Node:
	var p := n.get_parent()
	while p != null and not (p is CanvasLayer or p is Window):
		p = p.get_parent()
	return p


## True if a plain node sits between the item and its canvas layer: Godot then draws the item as a root item of the
## canvas, outside tree order, so it may be drawn over anything in its layer (round 11, Claude note 3).
static func detached(n: Node) -> bool:
	var p := n.get_parent()
	while p != null and not (p is CanvasLayer or p is Window):
		if not (p is CanvasItem):
			return true
		p = p.get_parent()
	return false


## True if `c` is drawn after (over) `l` in one canvas layer: a higher z index, or the same z index and later in the tree
## (round 9, Claude note F2: a cover raised by z_index was counted as under the text).
static func drawn_after(c: CanvasItem, l: CanvasItem) -> bool:
	var cz := z_of(c)
	var lz := z_of(l)
	return cz > lz or (cz == lz and c.is_greater_than(l))


## The z index an item is drawn at: its own, plus its parents' while it is relative to them, held to Godot's range
## (round 10, Claude note 4: the sum was not clamped).
static func z_of(item: CanvasItem) -> int:
	var z := 0
	var n: Node = item
	while n is CanvasItem:
		z += (n as CanvasItem).z_index
		if not (n as CanvasItem).z_as_relative:
			break
		n = n.get_parent()
	return clampi(z, RenderingServer.CANVAS_ITEM_Z_MIN, RenderingServer.CANVAS_ITEM_Z_MAX)


## True if a cover's rectangle overlaps a value's. A cover with no area paints nothing (round 8, Kimi note 4: an empty
## AnimatedSprite2D's zero-size rectangle inside a label counted as covering it).
static func overlaps(cover: Rect2, value: Rect2) -> bool:
	return cover.has_area() and cover.intersects(value)


## True if the viewport does not draw `item`: Godot draws a canvas item only when it and every canvas-item parent share a
## visibility layer with the viewport's canvas cull mask (gate review of 80ad87d, P1-CLAIM-PARENT-LAYER: a culled panel
## left its label reading as shown).
static func culled(item: CanvasItem) -> bool:
	var mask := item.get_viewport().canvas_cull_mask
	var n: Node = item
	while n is CanvasItem:
		if ((n as CanvasItem).visibility_layer & mask) == 0:
			return true
		n = n.get_parent()
	return false


## True if part of `c` is cut off: an ancestor control that clips its contents, or a sub-window, does not hold all of
## its rectangle (round 7, Kimi note 3: text cut by a clipping parent still read as shown). An ancestor that clips its
## children to its own drawn pixels (clip_children) cuts by a shape this read-back cannot measure, so it counts as cut
## off (gate review of 80ad87d, P1-CLAIM-CHILD-MASK).
static func clipped(c: CanvasItem) -> bool:
	var rect := screen_rect(c)
	var p := c.get_parent()
	while p != null and p.get_parent() != null:
		if p is CanvasItem and (p as CanvasItem).clip_children != CanvasItem.CLIP_CHILDREN_DISABLED:
			return true
		if p is Control and (p as Control).clip_contents and not screen_rect(p as Control).encloses(rect):
			return true
		if p is Window and not Rect2(window_offset(p) + Vector2((p as Window).position), Vector2((p as Window).size)).encloses(rect):
			return true
		p = p.get_parent()
	return false


## Each Label3D's text if a viewer can read it, else "". `labels` maps an id to its label, or to null when the level has
## none. Shared by the L1 area labels and the L2 zone labels (gate review of 80ad87d, P1-L1-HIDDEN-LABEL).
static func labels3d_shown(labels: Dictionary, cam: Camera3D) -> Dictionary:
	var outlines := {}
	for id in labels:
		outlines[id] = label3d_outline(labels[id], cam)
	# Every control that paints over the world, at any depth in any canvas layer (L2 review round 3, note 3: only the
	# HUD's and panel's direct children counted, so a cover under a zero-size root was missed).
	var covers := []
	for entry in painted(cam.get_tree().root):
		covers.append(paint_rect(entry[1] as CanvasItem))
	var screen := cam.get_viewport().get_visible_rect()
	var shown := {}
	for id in labels:
		shown[id] = _label3d_shown(labels[id], id, outlines, cam, screen, covers)
	return shown


## A label's text if a viewer can read it, else "": the label is visible, in front of the camera, wholly on screen, clear
## of every panel drawn over the world and of every other label in the set (L2 review round 1: the old read-back reported
## labels under the claim panel; the frames also showed two labels drawn over each other).
static func _label3d_shown(label: Label3D, id: String, outlines: Dictionary, cam: Camera3D, screen: Rect2,
		covers: Array) -> String:
	var outline: Variant = outlines[id]
	if outline == null:
		return ""
	if not screen.encloses(outline):
		return ""
	# Faded or tiny text is not readable either (L2 review round 3, note 3).
	if label.modulate.a * (1.0 - label.transparency) < MIN_OPACITY:
		return ""
	if label3d_culled(label, cam):
		return ""
	if label3d_line_px(label, outline) < MIN_TEXT_PX:
		return ""
	for cover in covers:
		if overlaps(cover as Rect2, outline):
			return ""
	for other in outlines:
		if other != id and outlines[other] != null and (outlines[other] as Rect2).intersects(outline):
			return ""
	return label.text


## True if the camera may not draw the label as its text: on no render layer the camera sees (round 7, Kimi note 4), drawn
## as a shadow only, culled by distance or by a moved bounding box, or drawn with a material that replaces or overlays its
## text (round 7, Claude note N1; round 8, Kimi note 3). The last three can still draw it, so they read as not shown rather than guessed at.
static func label3d_culled(label: Label3D, cam: Camera3D) -> bool:
	return (label.layers & cam.cull_mask) == 0 or label.cast_shadow == GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY \
		or label.visibility_range_begin != 0.0 or label.visibility_range_end != 0.0 or label.custom_aabb != AABB() \
		or label.material_override != null or label.material_overlay != null


## The on-screen height of one line of the label's glyphs: the outline's height with the text outline taken off,
## divided by the number of lines (round 4, Kimi note 4: the outline inflated a 48 px line by 24 px).
static func label3d_line_px(label: Label3D, outline: Rect2) -> float:
	var font: Font = label.font if label.font != null else ThemeDB.fallback_font
	var px := font.get_multiline_string_size(label.text, HORIZONTAL_ALIGNMENT_CENTER, -1, label.font_size)
	var glyphs := px.y / (px.y + 2.0 * label.outline_size)
	return outline.size.y * glyphs / (label.text.count("\n") + 1)


## The label's outline on screen, or null when it is hidden, empty or partly behind the camera. The label always faces
## the camera, so its outline is its text's width and height along the camera's right and up. The size is measured from
## the font: a billboard Label3D's get_aabb() is a cube as tall as the text is wide.
static func label3d_outline(label: Label3D, cam: Camera3D) -> Variant:
	if label == null or not label.is_visible_in_tree() or label.text == "":
		return null
	var font: Font = label.font if label.font != null else ThemeDB.fallback_font
	var px := font.get_multiline_string_size(label.text, HORIZONTAL_ALIGNMENT_CENTER, -1, label.font_size)
	# The label's own scale shrinks or grows its text on screen (round 6, Claude note F5).
	var scale := label.global_basis.get_scale()
	var size := (px + Vector2.ONE * 2 * label.outline_size) * label.pixel_size * Vector2(scale.x, scale.y)
	var right := cam.global_basis.x * size.x * 0.5
	var up := cam.global_basis.y * size.y * 0.5
	# The label's pixel offset shifts its text along the camera's right and up (round 5, Kimi note 5).
	var shift := (cam.global_basis.x * label.offset.x + cam.global_basis.y * label.offset.y) * label.pixel_size
	var lo := Vector2(INF, INF)
	var hi := Vector2(-INF, -INF)
	for corner in [-right - up, -right + up, right - up, right + up]:
		var at: Vector3 = label.global_position + shift + corner
		if cam.is_position_behind(at):
			return null
		var p := cam.unproject_position(at)
		lo = lo.min(p)
		hi = hi.max(p)
	return Rect2(lo, hi - lo)
