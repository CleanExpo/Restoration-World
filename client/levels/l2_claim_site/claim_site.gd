class_name RWClaimSite
extends Node3D
## L2 claim site: the technician's first job, a fictional single-storey house with a water loss in the laundry and the
## lounge. Built from the audited room kit. The service holds the claim; this scene renders it: one label per moisture
## zone with the service's values, the wet look on each zone's pieces while the service says the zone is not yet dry, and
## the claim panel with the decision card. The client computes no effect. The claim audit (harness/claim_audit.gd)
## walks build_world() and apply_zones().

const KIT := "res://assets/kit/"
## Material for every piece kind, dry and wet. A piece is drawn wet only while its zone's drying progress is below 100.
const MATERIALS := {
	"tile": {"dry": "res://assets/materials/concrete_floor.tres", "wet": "res://assets/materials/concrete_floor_wet.tres"},
	"carpet": {"dry": "res://assets/materials/carpet.tres", "wet": "res://assets/materials/carpet_wet.tres"},
	"wall": {"dry": "res://assets/materials/beige_wall.tres", "wet": "res://assets/materials/beige_wall_wet.tres"},
	"yard": {"dry": "res://assets/materials/concrete_floor.tres", "wet": "res://assets/materials/concrete_floor.tres"},
}
## The house on the kit's 2 m grid, y up: laundry x 0..6, z 0..2 (tiles); lounge x 0..6, z 2..8 (carpet).
## [file, x, z, rotation, kind, zone id or ""]. Zone ids are the service's (RWTypes.ZONEID_*).
const PIECES := [
	["floor_2x2.glb", 1, 1, 0, "tile", "laundry-floor"], ["floor_2x2.glb", 3, 1, 0, "tile", "laundry-floor"],
	["floor_2x2.glb", 5, 1, 0, "tile", "laundry-floor"],
	["floor_2x2.glb", 1, 3, 0, "carpet", "lounge-carpet"], ["floor_2x2.glb", 3, 3, 0, "carpet", "lounge-carpet"],
	["floor_2x2.glb", 1, 5, 0, "carpet", "lounge-carpet"], ["floor_2x2.glb", 3, 5, 0, "carpet", "lounge-carpet"],
	["floor_2x2.glb", 5, 3, 0, "carpet", ""], ["floor_2x2.glb", 5, 5, 0, "carpet", ""],
	["floor_2x2.glb", 1, 7, 0, "carpet", ""], ["floor_2x2.glb", 3, 7, 0, "carpet", ""], ["floor_2x2.glb", 5, 7, 0, "carpet", ""],
	## The wall between the laundry and the lounge, with the laundry door at x 1. The two plain panels are the wet wall.
	["wall_door_2.glb", 1, 2, 0, "wall", ""], ["wall_2.glb", 3, 2, 0, "wall", "lounge-wall"], ["wall_2.glb", 5, 2, 0, "wall", "lounge-wall"],
	["wall_2.glb", 1, 0, 0, "wall", ""], ["wall_2.glb", 3, 0, 0, "wall", ""], ["wall_2.glb", 5, 0, 0, "wall", ""],
	["wall_2.glb", 1, 8, 0, "wall", ""], ["wall_door_2.glb", 3, 8, 0, "wall", ""], ["wall_2.glb", 5, 8, 0, "wall", ""],
	["wall_2.glb", 0, 1, 90, "wall", ""], ["wall_2.glb", 0, 3, 90, "wall", ""], ["wall_2.glb", 0, 5, 90, "wall", ""], ["wall_2.glb", 0, 7, 90, "wall", ""],
	["wall_2.glb", 6, 1, 90, "wall", ""], ["wall_2.glb", 6, 3, 90, "wall", ""], ["wall_2.glb", 6, 5, 90, "wall", ""], ["wall_2.glb", 6, 7, 90, "wall", ""],
	["corner_post.glb", 0, 0, 0, "wall", ""], ["corner_post.glb", 6, 0, 0, "wall", ""], ["corner_post.glb", 0, 2, 0, "wall", ""],
	["corner_post.glb", 6, 2, 0, "wall", ""], ["corner_post.glb", 0, 8, 0, "wall", ""], ["corner_post.glb", 6, 8, 0, "wall", ""],
]
## Equipment props (L2 review round 3, note 8): the washing machine whose hose burst stands in the laundry, and the
## technician's drying equipment waits on the slab along the east wall. [file in RWHomeBase.EQUIPMENT, x, z, rotation].
## Each surface takes the material for its role (RWHomeBase.ROLE_MATERIALS). Props belong to no zone.
const PROPS := [
	["washing_machine.glb", 4.6, 0.45, 0],
	["dehumidifier.glb", 6.8, 4.4, 90], ["air_mover.glb", 6.7, 5.4, 90], ["air_mover.glb", 6.8, 6.2, 70],
]
## Where each zone's label floats (x, height, z).
const ZONE_ANCHORS := {
	"laundry-floor": Vector3(1.5, 2.9, 1.0),
	"lounge-carpet": Vector3(2.0, 0.8, 4.6),
	"lounge-wall": Vector3(4.3, 1.7, 2.3),
}
## Camera poses: [position, look-at target, fov]. The claim panel covers the right 36% of the screen, so each target
## sits right of the house and the house is drawn on the left. The wide views look down steeply enough to see the
## washing machine over the laundry wall.
const VIEWS := {
	"claim-wide": [Vector3(5.2, 16.0, 7.6), Vector3(4.6, 0.0, 3.2), 50.0],
	"zone-close": [Vector3(7.8, 4.8, 10.0), Vector3(5.4, 0.9, 3.0), 55.0],
	"decision-card": [Vector3(5.2, 16.0, 7.6), Vector3(4.6, 0.0, 3.2), 50.0],
	"consequence": [Vector3(8.5, 7.5, 11.5), Vector3(5.8, 0.5, 3.5), 50.0],
}
const VIEW_MOVE_S := 1.0

signal camera_arrived

var _client: RWServiceClient
var _hud: RWHud
var _panel: RWClaimPanel
var _cam: Camera3D
var _world: Node3D
var _from: Array = []
var _to: Array = []
var _t := 0.0
var _dur := 0.0
var _moving := false


func _ready() -> void:
	_world = build_world()
	add_child(_world)
	# The sky and post effects come from the home base's WorldEnvironment (one per tree); the sun is this level's own.
	add_child(RWHomeBase.build_sun())
	_cam = Camera3D.new()
	add_child(_cam)
	_set_pose(VIEWS["claim-wide"])
	_hud = RWHud.new()
	add_child(_hud)
	_panel = RWClaimPanel.new()
	add_child(_panel)
	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
	_client = RWServiceClient.new(url)
	add_child(_client)
	_client.state_changed.connect(_show)


## Called by the world when this level is shown or hidden (L2: the level follows the service state).
func set_active(on: bool) -> void:
	visible = on
	_hud.visible = on
	_panel.visible = on
	if on:
		_cam.make_current()


## Builds the house and one label per zone. Deterministic; needs no scene tree or service. Every piece starts dry.
static func build_world() -> Node3D:
	var world := Node3D.new()
	world.name = "World"
	for i in PIECES.size():
		var p: Array = PIECES[i]
		var piece: Node3D = (load(KIT + p[0]) as PackedScene).instantiate()
		piece.name = "piece_%d" % i
		piece.position = Vector3(p[1], 0, p[2])
		piece.rotation_degrees = Vector3(0, p[3], 0)
		piece.set_meta("kind", p[4])
		piece.set_meta("zone", p[5])
		piece.set_meta("file", p[0])
		_paint(piece, MATERIALS[p[4]]["dry"])
		world.add_child(piece)
	for i in PROPS.size():
		var q: Array = PROPS[i]
		var prop: Node3D = (load(RWHomeBase.EQUIPMENT + q[0]) as PackedScene).instantiate()
		prop.name = "prop_%d" % i
		prop.position = Vector3(q[1], 0, q[2])
		prop.rotation_degrees = Vector3(0, q[3], 0)
		prop.set_meta("kind", "equipment")
		prop.set_meta("zone", "")
		prop.set_meta("file", q[0])
		for mi in RWHomeBase._meshes(prop, []):
			for s in mi.mesh.get_surface_count():
				mi.set_surface_override_material(s, load(RWHomeBase.ROLE_MATERIALS[mi.mesh.surface_get_name(s)]))
		world.add_child(prop)
	for cell: Vector2i in yard_cells():
		var yard: Node3D = (load(KIT + "floor_2x2.glb") as PackedScene).instantiate()
		yard.name = "yard_%d_%d" % [cell.x + 3, cell.y + 3]
		yard.position = Vector3(cell.x, 0, cell.y)
		yard.set_meta("kind", "yard")
		yard.set_meta("zone", "")
		yard.set_meta("file", "floor_2x2.glb")
		_paint(yard, MATERIALS["yard"]["dry"])
		world.add_child(yard)
	for id in ZONE_ANCHORS:
		var label := Label3D.new()
		label.name = "zone_" + id
		label.text = ""
		label.font_size = 48
		label.pixel_size = 0.005
		label.outline_size = 12
		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		# Drawn over the walls: a zone label half hidden by the wall it names cannot be read.
		label.no_depth_test = true
		label.position = ZONE_ANCHORS[id]
		world.add_child(label)
	return world


## The (x, z) of every yard slab: a ring of 2 m slabs round the house. One list for build_world and the claim audit
## (round 6, Kimi note 5: the bounds were written in both files).
static func yard_cells() -> Array:
	var cells := []
	for x in range(-3, 10, 2):
		for z in range(-3, 12, 2):
			if not (x > 0 and x < 6 and z > 0 and z < 8):
				cells.append(Vector2i(x, z))
	return cells


## Draws each zone the service sent: its label shows the service's values, and its pieces are wet while the zone's drying
## progress is below 100. A zone the service did not send keeps an empty label and dry pieces.
static func apply_zones(world: Node3D, zones: Array) -> void:
	var by_id := {}
	for z in zones:
		if typeof(z) == TYPE_DICTIONARY:
			by_id[String(z.get("id", ""))] = z
	for piece in world.get_children():
		if not piece.has_meta("zone") or String(piece.get_meta("zone")) == "":
			continue
		var zone: Variant = by_id.get(String(piece.get_meta("zone")))
		var wet := typeof(zone) == TYPE_DICTIONARY and int(zone.get("dryingProgressPercent", 100)) < 100
		_paint(piece, MATERIALS[String(piece.get_meta("kind"))]["wet" if wet else "dry"])
	for id in ZONE_ANCHORS:
		var label: Label3D = world.get_node_or_null("zone_" + id)
		var zone: Variant = by_id.get(id)
		label.text = zone_text(zone) if typeof(zone) == TYPE_DICTIONARY else ""


static func zone_text(zone: Dictionary) -> String:
	return "%s\nwet area %d%% | dried %d%%" % [zone.get("label", ""), int(zone.get("wetAreaPercent", 0)), int(zone.get("dryingProgressPercent", 0))]


static func _paint(piece: Node, path: String) -> void:
	var mat: Material = load(path)
	for mi in RWHomeBase._meshes(piece, []):
		for s in mi.mesh.get_surface_count():
			mi.set_surface_override_material(s, mat)


func refresh() -> Dictionary:
	return await _client.refresh()


func _show(state: Dictionary) -> void:
	_hud.show_state(state)
	var claim: Variant = state.get("claim")
	_panel.show_claim(claim if typeof(claim) == TYPE_DICTIONARY else {})
	apply_zones(_world, claim.get("zones", []) if typeof(claim) == TYPE_DICTIONARY else [])


## Exactly what is on screen: HUD values, the claim panel and the zone labels, read back from the controls and labels.
func displayed_state() -> Dictionary:
	var shown := _hud.displayed()
	shown["claim"] = _panel.displayed()
	var outlines := {}
	for id in ZONE_ANCHORS:
		outlines[id] = _outline(_world.get_node_or_null("zone_" + id))
	var labels := {}
	for id in ZONE_ANCHORS:
		labels[id] = _label_shown(_world.get_node_or_null("zone_" + id), id, outlines)
	shown["zone_labels"] = labels
	return shown


## A zone label's text if a viewer can read it, else "": the label is visible, in front of the camera, wholly on screen,
## clear of every panel drawn over the world and of every other zone label (L2 review round 1: the old read-back reported
## labels under the claim panel; the frames also showed two labels drawn over each other).
func _label_shown(label: Label3D, id: String, outlines: Dictionary) -> String:
	var outline: Variant = outlines[id]
	if outline == null:
		return ""
	if not get_viewport().get_visible_rect().encloses(outline):
		return ""
	# Faded or tiny text is not readable either (L2 review round 3, note 3).
	if label.modulate.a * (1.0 - label.transparency) < RWScreenRead.MIN_OPACITY:
		return ""
	if _culled(label, _cam):
		return ""
	if _line_px(label, outline) < RWScreenRead.MIN_TEXT_PX:
		return ""
	for cover in _covers():
		if RWScreenRead.overlaps(cover as Rect2, outline):
			return ""
	for other in outlines:
		if other != id and outlines[other] != null and (outlines[other] as Rect2).intersects(outline):
			return ""
	return label.text


## True if the camera may not draw the label as its text: on no render layer the camera sees (round 7, Kimi note 4), drawn
## as a shadow only, culled by distance or by a moved bounding box, or drawn with a material that replaces or overlays its
## text (round 7, Claude note N1; round 8, Kimi note 3). The last three can still draw it, so they read as not shown rather than guessed at.
static func _culled(label: Label3D, cam: Camera3D) -> bool:
	return (label.layers & cam.cull_mask) == 0 or label.cast_shadow == GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY \
		or label.visibility_range_begin != 0.0 or label.visibility_range_end != 0.0 or label.custom_aabb != AABB() \
		or label.material_override != null or label.material_overlay != null


## The on-screen height of one line of the label's glyphs: the outline's height with the text outline taken off,
## divided by the number of lines (round 4, Kimi note 4: the outline inflated a 48 px line by 24 px).
static func _line_px(label: Label3D, outline: Rect2) -> float:
	var font: Font = label.font if label.font != null else ThemeDB.fallback_font
	var px := font.get_multiline_string_size(label.text, HORIZONTAL_ALIGNMENT_CENTER, -1, label.font_size)
	var glyphs := px.y / (px.y + 2.0 * label.outline_size)
	return outline.size.y * glyphs / (label.text.count("\n") + 1)


## The label's outline on screen, or null when it is hidden, empty or partly behind the camera. The label always faces
## the camera, so its outline is its text's width and height along the camera's right and up. The size is measured from
## the font: a billboard Label3D's get_aabb() is a cube as tall as the text is wide.
func _outline(label: Label3D) -> Variant:
	if label == null or not label.is_visible_in_tree() or label.text == "":
		return null
	var font: Font = label.font if label.font != null else ThemeDB.fallback_font
	var px := font.get_multiline_string_size(label.text, HORIZONTAL_ALIGNMENT_CENTER, -1, label.font_size)
	# The label's own scale shrinks or grows its text on screen (round 6, Claude note F5).
	var scale := label.global_basis.get_scale()
	var size := (px + Vector2.ONE * 2 * label.outline_size) * label.pixel_size * Vector2(scale.x, scale.y)
	var right := _cam.global_basis.x * size.x * 0.5
	var up := _cam.global_basis.y * size.y * 0.5
	# The label's pixel offset shifts its text along the camera's right and up (round 5, Kimi note 5).
	var shift := (_cam.global_basis.x * label.offset.x + _cam.global_basis.y * label.offset.y) * label.pixel_size
	var lo := Vector2(INF, INF)
	var hi := Vector2(-INF, -INF)
	for corner in [-right - up, -right + up, right - up, right + up]:
		var at: Vector3 = label.global_position + shift + corner
		if _cam.is_position_behind(at):
			return null
		var p := _cam.unproject_position(at)
		lo = lo.min(p)
		hi = hi.max(p)
	return Rect2(lo, hi - lo)


## The screen rectangles of every control that paints over the world, at any depth in any canvas layer (L2 review round
## 3, note 3: only the HUD's and panel's direct children counted, so a cover under a zero-size root was missed).
func _covers() -> Array:
	var out := []
	for entry in RWScreenRead.painted(get_tree().root):
		out.append(RWScreenRead.screen_rect(entry[1] as CanvasItem))
	return out


func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
	if not VIEWS.has(view):
		push_error("unknown camera view: " + view)
		return
	_from = [_cam.position, get_meta("look_target", Vector3.ZERO), _cam.fov]
	_to = VIEWS[view]
	_t = 0.0
	_dur = maxf(seconds, 0.001)
	_moving = true
	await camera_arrived


func camera_ready() -> void:
	if _moving:
		await camera_arrived


func _process(delta: float) -> void:
	if not _moving:
		return
	_t = minf(_t + delta, _dur)
	var k := smoothstep(0.0, 1.0, _t / _dur)
	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
	if _t >= _dur:
		_moving = false
		camera_arrived.emit()


func _set_pose(pose: Array) -> void:
	_cam.position = pose[0]
	_cam.look_at(pose[1])
	_cam.fov = pose[2]
	set_meta("look_target", pose[1])
