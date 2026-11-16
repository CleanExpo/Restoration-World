class_name RWClaimSite
extends Node3D
## L2 claim site: the technician's first job, a fictional single-storey house with a water loss in the laundry and the
## lounge. Built from the audited room kit. The service holds the claim; this scene renders it: one label per moisture
## zone with the service's values, the wet look on each zone's pieces while the service says the zone is not yet dry, and
## the claim panel with the decision card. The client computes no effect. The claim audit (harness/claim_audit.gd)
## walks build_world() and apply_zones().

const KIT := "res://assets/kit/"
## Material for every piece kind, dry and wet. A piece is drawn wet only while its zone's drying progress is below 100.
## Demo slice item 2a: white walls, ceramic laundry tiles and a woven carpet, the bright-home look of the founder's
## reference video (docs/research/video-references-20261020.md).
const MATERIALS := {
	"tile": {"dry": "res://assets/materials/tile_floor.tres", "wet": "res://assets/materials/tile_floor_wet.tres"},
	"carpet": {"dry": "res://assets/materials/carpet.tres", "wet": "res://assets/materials/carpet_wet.tres"},
	"wall": {"dry": "res://assets/materials/plaster_wall.tres", "wet": "res://assets/materials/plaster_wall_wet.tres"},
	"yard": {"dry": "res://assets/materials/concrete_floor.tres", "wet": "res://assets/materials/concrete_floor.tres"},
	## Demo slice item 2b part 2: the ceiling and the gable ends are painted like the walls; the roof is galvanised iron.
	"ceiling": {"dry": "res://assets/materials/plaster_wall.tres", "wet": "res://assets/materials/plaster_wall.tres"},
	"gable": {"dry": "res://assets/materials/plaster_wall.tres", "wet": "res://assets/materials/plaster_wall.tres"},
	"roof": {"dry": "res://assets/materials/roof.tres", "wet": "res://assets/materials/roof.tres"},
	"lawn": {"dry": "res://assets/materials/lawn.tres", "wet": "res://assets/materials/lawn.tres"},
}
## A window insert (kind "window") takes a material per surface, by the surface's name in window_2.glb.
const WINDOW_ROLES := {"frame": "res://assets/materials/trim.tres", "glass": "res://assets/materials/window_glass.tres"}
## The camera cutaway: these kinds are hidden in every view except ROOFED_VIEWS, so the overhead views see into the rooms.
## The zone labels are the other way round: they belong to the overhead inspection views, and at eye height a label drawn
## over the walls would cover the room.
const CUTAWAY_KINDS := ["ceiling", "gable", "roof"]
const ROOFED_VIEWS := ["exterior", "lounge-eye"]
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
	["wall_window_2.glb", 1, 8, 0, "wall", ""], ["wall_door_2.glb", 3, 8, 0, "wall", ""], ["wall_window_2.glb", 5, 8, 0, "wall", ""],
	["wall_2.glb", 0, 1, 90, "wall", ""], ["wall_2.glb", 0, 3, 90, "wall", ""], ["wall_2.glb", 0, 5, 90, "wall", ""], ["wall_2.glb", 0, 7, 90, "wall", ""],
	["wall_window_2.glb", 6, 1, 90, "wall", ""], ["wall_2.glb", 6, 3, 90, "wall", ""], ["wall_2.glb", 6, 5, 90, "wall", ""], ["wall_window_2.glb", 6, 7, 90, "wall", ""],
	["corner_post.glb", 0, 0, 0, "wall", ""], ["corner_post.glb", 6, 0, 0, "wall", ""], ["corner_post.glb", 0, 2, 0, "wall", ""],
	["corner_post.glb", 6, 2, 0, "wall", ""], ["corner_post.glb", 0, 8, 0, "wall", ""], ["corner_post.glb", 6, 8, 0, "wall", ""],
	## Demo slice item 2b part 2. Windows on the sun side (the afternoon sun comes from +x, +z): two in the south lounge
	## wall, one in the east lounge wall, one in the east laundry wall, each in a wall_window_2 above.
	["window_2.glb", 1, 8, 0, "window", ""], ["window_2.glb", 5, 8, 0, "window", ""],
	["window_2.glb", 6, 1, 90, "window", ""], ["window_2.glb", 6, 7, 90, "window", ""],
	## A ceiling over every room cell, a gable roof along z with its ridge over x 3, and the two gable ends.
	["ceiling_2x2.glb", 1, 1, 0, "ceiling", ""], ["ceiling_2x2.glb", 3, 1, 0, "ceiling", ""], ["ceiling_2x2.glb", 5, 1, 0, "ceiling", ""],
	["ceiling_2x2.glb", 1, 3, 0, "ceiling", ""], ["ceiling_2x2.glb", 3, 3, 0, "ceiling", ""], ["ceiling_2x2.glb", 5, 3, 0, "ceiling", ""],
	["ceiling_2x2.glb", 1, 5, 0, "ceiling", ""], ["ceiling_2x2.glb", 3, 5, 0, "ceiling", ""], ["ceiling_2x2.glb", 5, 5, 0, "ceiling", ""],
	["ceiling_2x2.glb", 1, 7, 0, "ceiling", ""], ["ceiling_2x2.glb", 3, 7, 0, "ceiling", ""], ["ceiling_2x2.glb", 5, 7, 0, "ceiling", ""],
	["roof_gable_2.glb", 3, 1, 0, "roof", ""], ["roof_gable_2.glb", 3, 3, 0, "roof", ""],
	["roof_gable_2.glb", 3, 5, 0, "roof", ""], ["roof_gable_2.glb", 3, 7, 0, "roof", ""],
	["gable_end_6.glb", 3, 0, 0, "gable", ""], ["gable_end_6.glb", 3, 8, 0, "gable", ""],
	## The lawn the site stands on, so the yard slab no longer floats in the sky.
	["ground_200.glb", 3, 4, 0, "lawn", ""],
]
## Equipment props (L2 review round 3, note 8): the washing machine whose hose burst stands in the laundry, and the
## technician's drying equipment waits on the slab along the east wall. [file in RWHomeBase.EQUIPMENT, x, z, rotation].
## Each surface takes the material for its role (RWHomeBase.ROLE_MATERIALS). Props belong to no zone.
const PROPS := [
	["washing_machine.glb", 4.6, 0.45, 0],
	["dehumidifier.glb", 6.8, 4.4, 90], ["air_mover.glb", 6.7, 5.4, 90], ["air_mover.glb", 6.8, 6.2, 70],
]
## Demo slice item 2b: Poly Haven CC0 furniture in the lounge, listed in props-manifest.json. Each model draws its own
## embedded materials and faces +z in its file. The sofa on the west wall faces the TV unit on the east wall; the chair
## sits north of the table facing the cameras. [glTF path under PROPS_DIR, x, z, rotation].
const PROPS_DIR := "res://assets/props/"
const FURNITURE := [
	["Sofa_01/Sofa_01_1k.gltf", 0.45, 4.6, 90],
	["coffee_table_round_01/coffee_table_round_01_1k.gltf", 2.0, 4.6, 0],
	["modern_wooden_cabinet/modern_wooden_cabinet_1k.gltf", 5.66, 4.6, -90],
	["mid_century_lounge_chair/mid_century_lounge_chair_1k.gltf", 2.6, 3.0, 0],
	["side_table_01/side_table_01_1k.gltf", 0.45, 3.5, 90],
]
## Where each zone's label floats (x, height, z).
const ZONE_ANCHORS := {
	"laundry-floor": Vector3(1.5, 2.9, 1.0),
	"lounge-carpet": Vector3(2.0, 0.8, 4.6),
	"lounge-wall": Vector3(4.3, 1.7, 2.3),
}
## Demo slice item 4: hidden damage. These zones look dry until the player uses the moisture meter (use_meter): the pin
## meter goes on the plaster (METER: file, position, turn; pins against the 0.15 m wall's lounge face at z 2.075) and the
## zone then draws its wet look as item 3a sizes it. The zone labels show the service's numbers either way. The reveal is
## display state, like the camera view: the service does not record it.
## Item 5 version 2 (founder 21/10/2026: drying is judged by relative readings against a known dry area, not by days): a
## second meter goes on unaffected plaster of the same kind, the east lounge wall away from the water (DRY_METER; pins
## against that wall's lounge face at x 5.925, above the TV cabinet), and sets the dry standard. The meter on the damaged
## wall reads above the dry standard while the service says the zone is below 100% dried and at it once it is. The
## service sends no reading, so neither meter shows a number.
const HIDDEN_ZONES := ["lounge-wall"]
const METER := ["moisture_meter.glb", Vector3(4.4, 0.6, 2.165), 180]
const DRY_METER := ["moisture_meter.glb", Vector3(5.835, 1.2, 5.0), 90]
const DRY_STANDARD_TEXT := "Dry standard: unaffected wall"
const METER_REVEAL_S := 1.5
## Demo slice item 5: the drying time-lapse. When the service sends a state in which a zone's drying progress is higher
## than on screen (lapse_due), the pieces that were wet keep their wet material while the patch and band shrink to what
## the new numbers give (apply_lapse), under LAPSE_TEXT: drying is done when the damaged wall reads within 10% of the dry
## standard (the S500:2021 10.6.6 drying goal), not after a number of hours. Display only: the labels show the service's
## new numbers at once, and at the end every piece draws what apply_zones draws.
const DRY_LAPSE_S := 4.0
const LAPSE_READ := Vector3(4.6, 3.6, 3.6)
const LAPSE_TEXT := "Time-lapse: drying until the damaged wall\nreads within 10% of the dry standard"
## Camera poses: [position, look-at target, fov]. The claim panel covers the right 36% of the screen, so each target
## sits right of the house and the house is drawn on the left. The wide views look down steeply enough to see the
## washing machine over the laundry wall.
const VIEWS := {
	"claim-wide": [Vector3(5.2, 16.0, 7.6), Vector3(4.6, 0.0, 3.2), 50.0],
	"zone-close": [Vector3(7.8, 4.8, 10.0), Vector3(5.4, 0.9, 3.0), 55.0],
	"decision-card": [Vector3(5.2, 16.0, 7.6), Vector3(4.6, 0.0, 3.2), 50.0],
	"consequence": [Vector3(8.5, 7.5, 11.5), Vector3(5.8, 0.5, 3.5), 50.0],
	## Demo slice item 2b part 2, with the roof on: the house from the street on the sun side, and the lounge at eye
	## height looking at the sunlit windows.
	"exterior": [Vector3(14.0, 2.4, 16.5), Vector3(5.5, 2.0, 5.0), 45.0],
	"lounge-eye": [Vector3(0.9, 1.55, 2.5), Vector3(4.2, 0.9, 7.6), 65.0],
	## Demo slice item 4: the lounge wall behind the laundry at standing height, where the meter goes on the plaster.
	## Item 5 version 2: wide enough for both meters, the damaged wall ahead and the dry standard on the east wall.
	"meter": [Vector3(1.0, 2.2, 7.6), Vector3(5.0, 0.9, 3.6), 62.0],
	## Close-ups of the wet look (item 3a), roof cut away: the standing water on the laundry tiles, and the lounge carpet
	## patch with the wall band behind it.
	"laundry-close": [Vector3(4.9, 9.0, 4.2), Vector3(4.9, 0.0, 0.6), 45.0],
	"lounge-close": [Vector3(6.2, 5.2, 10.0), Vector3(5.6, 0.4, 3.8), 62.0],
}
const VIEW_MOVE_S := 1.0
## Demo slice item 3a: the wet materials draw their wet look only inside a region this scene sizes from the service's
## numbers (wet_extent): on a floor a disc round the material's source_xz (where the water came from), on a wall a band
## from the floor up. The kit walls are 3 m high (tools/build_room_kit.py HEIGHT).
const WALL_HEIGHT := 3.0
## A floor cell is a 2 m kit square; the disc radius is found on a grid of this spacing over the zone's cells.
const CELL := 2.0
const RADIUS_STEP := 0.1
static var _radius_cache := {}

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
## The revision of the state on screen; a choice is sent against it.
var _shown_revision := 0
## The zones on screen and the hidden zones the meter has found (item 4); the reveal resets when the claim leaves.
var _zones: Array = []
var _revealed: Array = []
## Seconds into the damp band's rise after the meter goes on, or -1 when no rise is running.
var _reveal_t := -1.0
## Seconds into the drying time-lapse, or -1 when none is running; the wet looks it starts from and its caption (item 5).
var _lapse_t := -1.0
var _lapse_from := {}
## The camera view on screen, for the cutaway of anything drawn after the camera moved.
var _view := "claim-wide"


func _ready() -> void:
	_world = build_world()
	add_child(_world)
	# The sky and post effects come from the home base's WorldEnvironment (one per tree); the sun is this level's own.
	add_child(RWHomeBase.build_sun())
	_cam = Camera3D.new()
	add_child(_cam)
	_set_pose(VIEWS["claim-wide"])
	apply_cutaway(_world, "claim-wide")
	_hud = RWHud.new()
	add_child(_hud)
	_panel = RWClaimPanel.new()
	add_child(_panel)
	_panel.option_chosen.connect(choose)
	_panel.category_called.connect(call_category)
	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
	_client = RWServiceClient.new(url)
	_client.ordered = true
	add_child(_client)
	_client.state_changed.connect(_show)


## Called by the world when this level is shown or hidden (L2: the level follows the service state).
func set_active(on: bool) -> void:
	visible = on
	_hud.visible = on
	_panel.visible = on
	if on:
		_cam.make_current()


## Whether the service answers (the world reads it): the decision card takes no choice while it does not.
func set_link_ok(ok: bool) -> void:
	_panel.set_link_ok(ok)


## The world hands over the screen's one send gate (UNI-3390); the decision card uses it.
func use_gate(gate: RWSendGate) -> void:
	_panel.use_gate(gate)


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
		if p[4] == "window":
			for mi in RWHomeBase._meshes(piece, []):
				for s in mi.mesh.get_surface_count():
					mi.set_surface_override_material(s, load(WINDOW_ROLES[mi.mesh.surface_get_name(s)]))
		else:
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
	for i in FURNITURE.size():
		var f: Array = FURNITURE[i]
		var furn: Node3D = (load(PROPS_DIR + f[0]) as PackedScene).instantiate()
		furn.name = "furn_%d" % i
		furn.position = Vector3(f[1], 0, f[2])
		furn.rotation_degrees = Vector3(0, f[3], 0)
		furn.set_meta("kind", "furniture")
		furn.set_meta("zone", "")
		furn.set_meta("file", f[0])
		world.add_child(furn)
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
## progress is below 100. A zone the service did not send keeps an empty label and dry pieces. A HIDDEN_ZONES zone is
## drawn wet only once the meter has found it (in revealed), and the meter stands on it while it is (item 4).
static func apply_zones(world: Node3D, zones: Array, revealed: Array = []) -> void:
	var by_id := {}
	for z in zones:
		if typeof(z) == TYPE_DICTIONARY:
			by_id[String(z.get("id", ""))] = z
	for piece in world.get_children():
		if not piece.has_meta("zone") or String(piece.get_meta("zone")) == "":
			continue
		var id := String(piece.get_meta("zone"))
		var zone: Variant = by_id.get(id)
		var wet := typeof(zone) == TYPE_DICTIONARY and int(zone.get("dryingProgressPercent", 100)) < 100 \
			and (not id in HIDDEN_ZONES or id in revealed)
		var path: String = MATERIALS[String(piece.get_meta("kind"))]["wet" if wet else "dry"]
		_paint(piece, path)
		var radius := 0.0
		var height := 0.0
		if wet:
			var mat: ShaderMaterial = load(path)
			var share := wet_extent(zone)
			if int(mat.get_shader_parameter("region")) == 1:
				height = share * WALL_HEIGHT
			else:
				radius = disc_radius(zone_cells(world, String(piece.get_meta("zone"))), mat.get_shader_parameter("source_xz"), share)
		piece.set_meta("wet_path", path if wet else "")
		piece.set_meta("wet_radius", radius)
		piece.set_meta("wet_height", height)
		for mi in RWHomeBase._meshes(piece, []):
			mi.set_instance_shader_parameter("wet_radius", radius)
			mi.set_instance_shader_parameter("wet_height", height)
	for id in ZONE_ANCHORS:
		var label: Label3D = world.get_node_or_null("zone_" + id)
		var zone: Variant = by_id.get(id)
		label.text = zone_text(zone) if typeof(zone) == TYPE_DICTIONARY else ""
	var found: Variant = null
	for id in HIDDEN_ZONES:
		if id in revealed and by_id.has(id):
			found = by_id[id]
	_place_meter(world, found)


## Puts the meter and its screen reading on the hidden zone the meter found, and the dry standard meter on the unaffected
## wall, or takes them all away (null).
static func _place_meter(world: Node3D, zone: Variant) -> void:
	for m: Array in [["meter", "meter_read", METER], ["dry_meter", "dry_read", DRY_METER]]:
		var meter := world.get_node_or_null(m[0]) as Node3D
		var read := world.get_node_or_null(m[1]) as Label3D
		if typeof(zone) != TYPE_DICTIONARY:
			if meter:
				meter.free()
			if read:
				read.free()
			continue
		if meter == null:
			meter = (load(RWHomeBase.EQUIPMENT + m[2][0]) as PackedScene).instantiate()
			meter.name = m[0]
			meter.position = m[2][1]
			meter.rotation_degrees = Vector3(0, m[2][2], 0)
			meter.set_meta("kind", "equipment")
			meter.set_meta("zone", "")
			meter.set_meta("file", m[2][0])
			for mi in RWHomeBase._meshes(meter, []):
				for s in mi.mesh.get_surface_count():
					mi.set_surface_override_material(s, load(RWHomeBase.ROLE_MATERIALS[mi.mesh.surface_get_name(s)]))
			world.add_child(meter)
		if read == null:
			read = Label3D.new()
			read.name = m[1]
			read.font_size = 48
			read.pixel_size = 0.0035
			read.outline_size = 12
			read.billboard = BaseMaterial3D.BILLBOARD_ENABLED
			read.no_depth_test = true
			read.position = m[2][1] + Vector3(0, 0.15, 0)
			world.add_child(read)
		read.text = meter_text(zone) if m[0] == "meter" else DRY_STANDARD_TEXT


## What the meter on the damaged wall shows for a zone the service sent: over or within the 10% drying goal (S500:2021
## 10.6.6), no number (the service sends no reading).
static func meter_text(zone: Dictionary) -> String:
	return "Reading: over 10% above dry standard" if int(zone.get("dryingProgressPercent", 100)) < 100 else "Reading: within 10% of dry standard"


## The camera cutaway for one view: the ceiling, gable ends and roof are drawn only in ROOFED_VIEWS and the zone labels
## only outside them. Nothing else changes.
static func apply_cutaway(world: Node3D, view: String) -> void:
	for piece in world.get_children():
		if piece.has_meta("kind") and String(piece.get_meta("kind")) in CUTAWAY_KINDS:
			(piece as Node3D).visible = view in ROOFED_VIEWS
	for id in ZONE_ANCHORS:
		(world.get_node("zone_" + id) as Node3D).visible = not view in ROOFED_VIEWS
	for read_name in ["meter_read", "dry_read", "lapse_read"]:
		var read := world.get_node_or_null(read_name) as Node3D
		if read:
			read.visible = not view in ROOFED_VIEWS


## Every piece drawn wet now, by piece name: [wet material, patch radius, band height] as apply_zones drew it (item 5).
static func wet_looks(world: Node3D) -> Dictionary:
	var looks := {}
	for piece in world.get_children():
		if String(piece.get_meta("wet_path", "")) != "":
			looks[String(piece.name)] = [String(piece.get_meta("wet_path")), float(piece.get_meta("wet_radius")), float(piece.get_meta("wet_height"))]
	return looks


## Whether a time-lapse is due: some zone the service sent in both states has a higher drying progress in the new one.
static func lapse_due(old_zones: Array, new_zones: Array) -> bool:
	var before := {}
	for z in old_zones:
		if typeof(z) == TYPE_DICTIONARY:
			before[String(z.get("id", ""))] = int(z.get("dryingProgressPercent", 0))
	for z in new_zones:
		if typeof(z) == TYPE_DICTIONARY and int(z.get("dryingProgressPercent", 0)) > int(before.get(String(z.get("id", "")), 100)):
			return true
	return false


## Part k (0..1) of the time-lapse: each piece in from (wet_looks before the new state) keeps its wet material while its
## patch and band move from their size then to the size apply_zones gave the new state (0 where it is now dry).
static func apply_lapse(world: Node3D, from: Dictionary, k: float) -> void:
	for piece in world.get_children():
		var was: Variant = from.get(String(piece.name))
		if was == null:
			continue
		_paint(piece, was[0])
		for mi in RWHomeBase._meshes(piece, []):
			mi.set_instance_shader_parameter("wet_radius", lerpf(was[1], float(piece.get_meta("wet_radius", 0.0)), k))
			mi.set_instance_shader_parameter("wet_height", lerpf(was[2], float(piece.get_meta("wet_height", 0.0)), k))


## Puts the time-lapse caption over the house, or takes it away ("").
static func place_lapse_read(world: Node3D, text: String) -> void:
	var read := world.get_node_or_null("lapse_read") as Label3D
	if text == "":
		if read:
			read.free()
		return
	if read == null:
		read = Label3D.new()
		read.name = "lapse_read"
		read.font_size = 48
		read.pixel_size = 0.005
		read.outline_size = 16
		read.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		read.no_depth_test = true
		read.position = LAPSE_READ
		world.add_child(read)
	read.text = text


## The share of a zone drawn wet, 0..1: the service's wet area, shrunk as its drying progress rises. A display rule,
## not physics: the zone label still shows the service's two numbers.
static func wet_extent(zone: Dictionary) -> float:
	var area := float(zone.get("wetAreaPercent", 0)) / 100.0
	var left := (100.0 - float(zone.get("dryingProgressPercent", 100))) / 100.0
	return clampf(area * left, 0.0, 1.0)


## The (x, z) centre of every floor cell of a zone, from the pieces in the world.
static func zone_cells(world: Node3D, zone_id: String) -> Array:
	var cells := []
	for piece in world.get_children():
		if piece.has_meta("zone") and String(piece.get_meta("zone")) == zone_id and String(piece.get_meta("kind")) != "wall":
			cells.append(Vector2(piece.position.x, piece.position.z))
	return cells


## The disc radius round source whose covered share of the cells' floor is share, by bisection on a RADIUS_STEP grid.
static func disc_radius(cells: Array, source: Vector2, share: float) -> float:
	if share <= 0.0 or cells.is_empty():
		return 0.0
	var key := "%s|%s|%.5f" % [str(cells), str(source), share]
	if _radius_cache.has(key):
		return _radius_cache[key]
	var points := []
	var n := int(CELL / RADIUS_STEP)
	for c: Vector2 in cells:
		for i in n:
			for j in n:
				points.append(source.distance_to(c + Vector2(-CELL / 2 + (i + 0.5) * RADIUS_STEP, -CELL / 2 + (j + 0.5) * RADIUS_STEP)))
	var lo := 0.0
	var hi := 0.0
	for d: float in points:
		hi = maxf(hi, d)
	for k in 30:
		var mid := (lo + hi) / 2.0
		var inside := 0
		for d: float in points:
			if d <= mid:
				inside += 1
		if float(inside) / points.size() < share:
			lo = mid
		else:
			hi = mid
	_radius_cache[key] = hi
	return hi


static func zone_text(zone: Dictionary) -> String:
	return "%s\nwet area %d%% | dried %d%%" % [zone.get("label", ""), int(zone.get("wetAreaPercent", 0)), int(zone.get("dryingProgressPercent", 0))]


static func _paint(piece: Node, path: String) -> void:
	var mat: Material = load(path)
	for mi in RWHomeBase._meshes(piece, []):
		for s in mi.mesh.get_surface_count():
			mi.set_surface_override_material(s, mat)


func refresh() -> Dictionary:
	return await _client.refresh()


## A person chose an option on the decision card (SP-01): the service gets a decide-claim command against the revision
## on screen and decides what happens; a stale revision is refused there, never merged here.
## A choice the service does not take is said on the card (release review of 044fa91, P1-FAILED-CLAIM-DECISION-SILENT).
func choose(option_id: String) -> Dictionary:
	var token := _panel.request_token()
	if token == 0:
		return RWSendGate.NOT_SENT
	var r: Dictionary = await _client.send(decision_command(option_id, _shown_revision))
	_panel.show_send_result(token, r)
	return r


## The command a choice sends. The id names the revision and option, so a repeated click is one the service can refuse.
static func decision_command(option_id: String, revision: int) -> Dictionary:
	return RWTypes.decide_claim("ui-decide-%d-%s" % [revision, option_id], revision, option_id)


## B1: a person called the water's Category on a built job. The service judges the call; the card shows its verdict.
func call_category(category: int) -> Dictionary:
	var token := _panel.request_token()
	if token == 0:
		return RWSendGate.NOT_SENT
	var r: Dictionary = await _client.send(RWTypes.call_category("ui-call-%d-%d" % [_shown_revision, category], _shown_revision, category))
	_panel.show_send_result(token, r)
	return r


func _show(state: Dictionary) -> void:
	var revision := int(state.get("revision", 0))
	_panel.revision_shown(revision)
	_shown_revision = revision
	_hud.show_state(state)
	var claim: Variant = state.get("claim")
	_panel.show_claim(claim if typeof(claim) == TYPE_DICTIONARY else {})
	if typeof(claim) != TYPE_DICTIONARY or claim.get("stage") == RWTypes.CLAIMSTAGE_COMPLETE:
		_revealed = []
	var old := _zones
	var before := wet_looks(_world)
	_zones = claim.get("zones", []) if typeof(claim) == TYPE_DICTIONARY else []
	if lapse_due(old, _zones) and not before.is_empty():
		_lapse_from = before
		_lapse_t = 0.0
	_redraw()


## The player puts the moisture meter on the hidden damage (demo slice item 4): the camera moves to the wall, the meter
## goes on the plaster and the damp band rises to the height the service's numbers give. Sends nothing to the service.
func use_meter() -> void:
	_revealed = HIDDEN_ZONES.duplicate()
	_reveal_t = 0.0
	_redraw()
	await show_view("meter")


func _redraw() -> void:
	apply_zones(_world, _zones, _revealed)
	_lapse()
	apply_cutaway(_world, _view)
	_rise()


## While the time-lapse runs, the wet looks shrink and the caption shows; otherwise the caption is taken away.
func _lapse() -> void:
	if _lapse_t < 0.0:
		place_lapse_read(_world, "")
		return
	apply_lapse(_world, _lapse_from, smoothstep(0.0, 1.0, _lapse_t / DRY_LAPSE_S))
	place_lapse_read(_world, LAPSE_TEXT)


## While the damp band rises, each hidden zone piece draws that part of its full height.
func _rise() -> void:
	if _reveal_t < 0.0:
		return
	var k := smoothstep(0.0, 1.0, _reveal_t / METER_REVEAL_S)
	for piece in _world.get_children():
		if piece.has_meta("zone") and String(piece.get_meta("zone")) in HIDDEN_ZONES:
			for mi in RWHomeBase._meshes(piece, []):
				mi.set_instance_shader_parameter("wet_height", float(piece.get_meta("wet_height", 0.0)) * k)


## Exactly what is on screen: HUD values, the claim panel and the zone labels, read back from the controls and labels.
func displayed_state() -> Dictionary:
	var shown := _hud.displayed()
	shown["claim"] = _panel.displayed()
	var labels := {}
	for id in ZONE_ANCHORS:
		labels[id] = _world.get_node_or_null("zone_" + id)
	shown["zone_labels"] = RWScreenRead.labels3d_shown(labels, _cam)
	return shown


## A zone label's outline on screen as this level's camera draws it, or null (RWScreenRead.label3d_outline).
func _outline(label: Label3D) -> Variant:
	return RWScreenRead.label3d_outline(label, _cam)


func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
	if not VIEWS.has(view):
		push_error("unknown camera view: " + view)
		return
	_from = [_cam.position, get_meta("look_target", Vector3.ZERO), _cam.fov]
	_to = VIEWS[view]
	_view = view
	apply_cutaway(_world, view)
	_t = 0.0
	_dur = maxf(seconds, 0.001)
	_moving = true
	await camera_arrived


func camera_ready() -> void:
	if _moving:
		await camera_arrived


func _process(delta: float) -> void:
	if _reveal_t >= 0.0:
		_reveal_t = minf(_reveal_t + delta, METER_REVEAL_S)
		_rise()
		if _reveal_t >= METER_REVEAL_S:
			_reveal_t = -1.0
	if _lapse_t >= 0.0:
		_lapse_t = minf(_lapse_t + delta, DRY_LAPSE_S)
		if _lapse_t >= DRY_LAPSE_S:
			_lapse_t = -1.0
			_redraw()
		else:
			_lapse()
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
