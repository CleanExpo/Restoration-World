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
	if c is Label:
		return (c as Label).text != ""
	return not (SILENT.has(c.get_class()) and c.get_script() == null)


## A control's rectangle on screen, with its canvas layer's offset, scale and turn (round 4, Claude note 1: a layer
## moved off screen kept its controls' get_global_rect() on screen).
static func screen_rect(c: CanvasItem) -> Rect2:
	var local := Rect2()
	if c is Control:
		local = Rect2(Vector2.ZERO, (c as Control).size)
	elif c is Sprite2D:
		local = (c as Sprite2D).get_rect()
	elif c is Polygon2D and not (c as Polygon2D).polygon.is_empty():
		var poly := (c as Polygon2D).polygon
		local = Rect2(poly[0], Vector2.ZERO)
		for v in poly:
			local = local.expand(v)
	return c.get_global_transform_with_canvas() * local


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
		elif (n is Sprite2D or n is Polygon2D) and (n as CanvasItem).is_visible_in_tree() and opacity(n as CanvasItem) > 0.0:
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


## True if something paints over `l`: a control in a higher canvas layer, or one later in the same layer (drawn after
## it), whose rectangle overlaps the label's.
static func covered(l: Control) -> bool:
	var root := l.get_tree().root
	var own_layer := layer_of(l, root)
	var rect := screen_rect(l)
	for entry in painted(root):
		var c: CanvasItem = entry[1]
		if c == l or c.is_ancestor_of(l) or not screen_rect(c).intersects(rect):
			continue
		if entry[0] > own_layer or (entry[0] == own_layer and c.is_greater_than(l)):
			return true
	return false
