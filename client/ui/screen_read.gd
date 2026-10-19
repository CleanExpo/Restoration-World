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


## True if a Control paints something a viewer sees: a panel, a button, a picture or colour, or a label with text.
## Plain containers draw nothing, so a zero-size or empty root control does not hide what is behind it.
static func paints(c: Control) -> bool:
	if not c.is_visible_in_tree() or opacity(c) <= 0.0:
		return false
	if c is Label:
		return (c as Label).text != ""
	return c is PanelContainer or c is Panel or c is BaseButton or c is ColorRect or c is TextureRect or c is NinePatchRect


## Every control that paints over the 3D world, at any depth, in every visible CanvasLayer under `root`, as
## [layer, control]. Layers that are hidden draw nothing.
static func painted(root: Node) -> Array:
	var out := []
	var stack: Array = [root]
	while not stack.is_empty():
		var n: Node = stack.pop_back()
		if n is CanvasLayer and not (n as CanvasLayer).visible:
			continue
		if n is Control and paints(n as Control):
			var layer := n.get_parent()
			while layer != null and not (layer is CanvasLayer):
				layer = layer.get_parent()
			out.append([(layer as CanvasLayer).layer if layer != null else 0, n])
		stack.append_array(n.get_children())
	return out


## True if something paints over `l`: a control in a higher canvas layer, or one later in the same layer (drawn after
## it), whose rectangle overlaps the label's.
static func covered(l: Control) -> bool:
	var own := l.get_parent()
	while own != null and not (own is CanvasLayer):
		own = own.get_parent()
	var own_layer: int = (own as CanvasLayer).layer if own != null else 0
	var rect := l.get_global_rect()
	for entry in painted(l.get_tree().root):
		var c: Control = entry[1]
		if c == l or c.is_ancestor_of(l) or not c.get_global_rect().intersects(rect):
			continue
		if entry[0] > own_layer or (entry[0] == own_layer and c.is_greater_than(l)):
			return true
	return false
