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
	if c is Label:
		return (c as Label).text != ""
	return not (SILENT.has(c.get_class()) and c.get_script() == null)


## A control's rectangle on screen, with its canvas layer's offset, scale and turn (round 4, Claude note 1: a layer
## moved off screen kept its controls' get_global_rect() on screen), and the place of every sub-window it is in (round
## 6, Claude note F1: an item in a sub-window was measured as if the window sat at the screen's corner).
static func screen_rect(c: CanvasItem) -> Rect2:
	var r := c.get_global_transform_with_canvas() * local_rect(c)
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
		# Half the width each side, more where the line reaches further (round 9, Kimi note 2; round 10, Claude notes 2
		# and 3): a box cap's corner on a diagonal reaches sqrt(2) half-widths; a sharp corner's tip reaches up to
		# sharp_limit half-widths before Godot bevels it (measured in 4.7.2), and at a small limit up to 1 / cos(0.75).
		var reach := sqrt(2.0) if ln.begin_cap_mode == Line2D.LINE_CAP_BOX or ln.end_cap_mode == Line2D.LINE_CAP_BOX else 1.0
		if ln.joint_mode == Line2D.LINE_JOINT_SHARP and (ln.points.size() > 2 or ln.closed):
			reach = maxf(reach, maxf(1.0 / cos(minf(ln.sharp_limit, 1.5) / 2.0), ln.sharp_limit))
		if ln.width_curve != null:
			reach *= maxf(1.0, ln.width_curve.max_value)
		return _bounds(ln.points, Vector2.ZERO).grow(ln.width / 2.0 * reach)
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
	return not (SILENT_2D.has(n.get_class()) and n.get_script() == null)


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
		if c == l or not overlaps(screen_rect(c), rect):
			continue
		# An ancestor draws under its children, unless the label's z index sinks it below (round 10, Kimi note 2).
		if c.is_ancestor_of(l):
			if z_of(c) > z_of(l):
				return true
			continue
		var cw := window_of(c, root)
		if cw != own_window:
			if may_draw_over(cw, own_window):
				return true
			continue
		if entry[0] > own_layer or (entry[0] == own_layer and drawn_after(c, l)):
			return true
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


## True if part of `c` is cut off: an ancestor control that clips its contents, or a sub-window, does not hold all of
## its rectangle (round 7, Kimi note 3: text cut by a clipping parent still read as shown).
static func clipped(c: CanvasItem) -> bool:
	var rect := screen_rect(c)
	var p := c.get_parent()
	while p != null and p.get_parent() != null:
		if p is Control and (p as Control).clip_contents and not screen_rect(p as Control).encloses(rect):
			return true
		if p is Window and not Rect2(window_offset(p) + Vector2((p as Window).position), Vector2((p as Window).size)).encloses(rect):
			return true
		p = p.get_parent()
	return false
