class_name RWHomeBase
extends Node3D
## L1 home base (UNI-2953). Builds the owner's home base from the audited room kit and materials, shows the state
## the service holds (and nothing else), and plays the owner camera: a wide shot that tilts and zooms to the building.
## Rules live in the service; this scene renders. The scene audit (harness/scene_audit.gd) walks build_world().

const KIT := "res://assets/kit/"
const EQUIPMENT := "res://assets/equipment/"
## Demo slice item 7a: the claim house's look (items 2a and 2b) on the home base: white plaster walls, ceiling and gable
## ends, a galvanised iron roof and a lawn.
const MATERIALS := {
	"floor": "res://assets/materials/concrete_floor.tres",
	"wall": "res://assets/materials/plaster_wall.tres",
	"equipment": "res://assets/materials/equipment_paint.tres",
	"ceiling": "res://assets/materials/plaster_wall.tres",
	"gable": "res://assets/materials/plaster_wall.tres",
	"roof": "res://assets/materials/roof.tres",
	"lawn": "res://assets/materials/lawn.tres",
}
## R6: an equipment surface takes the material for its role. tools/build_equipment.py names each surface after its role.
const ROLE_MATERIALS := {
	"paint": "res://assets/materials/equipment_paint.tres",
	"white_paint": "res://assets/materials/van_paint.tres",
	"trim": "res://assets/materials/trim.tres",
	"glass": "res://assets/materials/glass.tres",
}
## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here. A window insert takes
## a material per surface, by the surface's name in window_2.glb (RWClaimSite.WINDOW_ROLES).
const KIND := {
	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "ceiling", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
	"wall_window_2.glb": "wall", "window_2.glb": "window", "roof_gable_2.glb": "roof", "gable_end_6.glb": "gable", "ground_200.glb": "lawn",
	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
}
## The camera cutaway, as on the claim site: these kinds are hidden in every view except ROOFED_VIEWS, so the overhead
## views see into the rooms; the area labels are hidden in ROOFED_VIEWS.
const CUTAWAY_KINDS := ["ceiling", "gable", "roof"]
const ROOFED_VIEWS := ["exterior", "office-eye", "bay-eye"]
## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
## vehicle area an open slab east of the bay (x 8..16; R5 made it 8 m so a 5.9 m van fits clear of the bay wall).
const AREAS := {
	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [15, 1], [9, 3], [11, 3], [13, 3], [15, 3]], "anchor": [11, 2]},
}
## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
## Item 7a: windows in the dispatch and drying-storage front walls and the bay's east wall (the sun side), and two in the
## office's west wall; each wall_window_2 holds a window_2 at the same place (WINDOWS).
const WALLS := [
	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
	["wall_door_2.glb", 1, 6, 0], ["wall_window_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_window_2.glb", 7, 6, 0],
	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
	["wall_window_2.glb", 0, 1, 90], ["wall_window_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
	["wall_door_2.glb", 8, 1, 90], ["wall_window_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
]
const WINDOWS := [
	["window_2.glb", 3, 6, 0], ["window_2.glb", 7, 6, 0], ["window_2.glb", 0, 1, 90], ["window_2.glb", 0, 3, 90], ["window_2.glb", 8, 3, 90],
]
## A ceiling over every room cell, a gable roof with its ridge along x over z 3 (the kit roof spans 6 m, the building's
## depth), its two gable ends on the east and west walls, and the lawn the site stands on.
const ROOF := [
	["ceiling_2x2.glb", 1, 1, 0], ["ceiling_2x2.glb", 3, 1, 0], ["ceiling_2x2.glb", 5, 1, 0], ["ceiling_2x2.glb", 7, 1, 0],
	["ceiling_2x2.glb", 1, 3, 0], ["ceiling_2x2.glb", 3, 3, 0], ["ceiling_2x2.glb", 5, 3, 0], ["ceiling_2x2.glb", 7, 3, 0],
	["ceiling_2x2.glb", 1, 5, 0], ["ceiling_2x2.glb", 3, 5, 0], ["ceiling_2x2.glb", 5, 5, 0], ["ceiling_2x2.glb", 7, 5, 0],
	["roof_gable_2.glb", 1, 3, 90], ["roof_gable_2.glb", 3, 3, 90], ["roof_gable_2.glb", 5, 3, 90], ["roof_gable_2.glb", 7, 3, 90],
	["gable_end_6.glb", 0, 3, 90], ["gable_end_6.glb", 8, 3, 90],
	["ground_200.glb", 9, 4, 0],
]
## Item 7a: Poly Haven CC0 furniture listed in props-manifest.json (RWClaimSite.PROPS_DIR). Each model faces +z in its
## file. The office has a cabinet on the north wall, a lounge chair turned to the room, a round table and a side table
## between the west windows; dispatch has a waiting sofa on its north wall. [glTF path, x, z, rotation].
const FURNITURE := [
	["modern_wooden_cabinet/modern_wooden_cabinet_1k.gltf", 2.6, 0.35, 0],
	["mid_century_lounge_chair/mid_century_lounge_chair_1k.gltf", 1.0, 1.3, 45],
	["coffee_table_round_01/coffee_table_round_01_1k.gltf", 2.0, 2.3, 0],
	["side_table_01/side_table_01_1k.gltf", 0.4, 2.0, 90],
	["Sofa_01/Sofa_01_1k.gltf", 3.0, 4.5, 0],
]
const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
const EQUIPMENT_PLACES := [
	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
	["van.glb", 11.6, 1.6, 90],
]
## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
## Cells x -1..19, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
static func apron_cells() -> Array:
	var taken := {}
	for id in AREAS:
		for cell in AREAS[id]["floors"]:
			taken[Vector2i(cell[0], cell[1])] = true
	var out: Array = []
	for x in range(-1, 20, 2):
		for z in range(-1, 10, 2):
			if not taken.has(Vector2i(x, z)):
				out.append([x, z])
	return out
## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
const VIEWS := {
	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
	## R4 photo mode: one view per remaining area, and close-ups from standing eye height inside two rooms (walls are 3 m).
	"dispatch": [Vector3(2.0, 8.0, 9.5), Vector3(2.0, 0.0, 5.0), 50.0],
	"drying-storage": [Vector3(6.0, 8.0, 9.5), Vector3(6.0, 0.0, 5.0), 50.0],
	"vehicle-area": [Vector3(11.0, 9.0, 8.5), Vector3(11.0, 0.0, 2.0), 50.0],
	"equipment-close": [Vector3(6.0, 1.9, 3.75), Vector3(6.0, 0.0, 1.7), 60.0],
	"storage-close": [Vector3(7.7, 1.6, 5.5), Vector3(5.1, 0.6, 5.1), 60.0],
	## Item 7a, with the roof on: the building and van from the street on the sun side, the office at eye height, and the
	## equipment bay at eye height looking at the sunlit east window.
	"exterior": [Vector3(15.5, 2.3, 15.0), Vector3(6.8, 1.8, 3.0), 45.0],
	"office-eye": [Vector3(3.6, 1.55, 3.6), Vector3(0.6, 0.9, 0.8), 65.0],
	"bay-eye": [Vector3(4.6, 1.6, 3.7), Vector3(7.6, 0.9, 0.9), 65.0],
}
## Wall height in metres (the kit's walls).
const WALL_HEIGHT := 3.0


## The rooms of the building, read from the plan above: every area all of whose floor cells have a ceiling in ROOF (the
## vehicle area is an open slab, so it is not one), with the room's box: its 2 m floor cells, from the floor to the top of
## the walls. A render profile with reflection probes places one per room, on exactly this box (RWRenderProfile).
static func roofed_rooms() -> Dictionary:
	var ceiling := {}
	for piece in ROOF:
		if piece[0] == "ceiling_2x2.glb":
			ceiling[Vector2i(piece[1], piece[2])] = true
	var out := {}
	for id in AREAS:
		var roofed := true
		var lo := Vector2(INF, INF)
		var hi := Vector2(-INF, -INF)
		for cell in AREAS[id]["floors"]:
			if not ceiling.has(Vector2i(cell[0], cell[1])):
				roofed = false
			lo = Vector2(minf(lo.x, cell[0] - 1.0), minf(lo.y, cell[1] - 1.0))
			hi = Vector2(maxf(hi.x, cell[0] + 1.0), maxf(hi.y, cell[1] + 1.0))
		if roofed:
			out[id] = AABB(Vector3(lo.x, 0.0, lo.y), Vector3(hi.x - lo.x, WALL_HEIGHT, hi.y - lo.y))
	return out
## The mobile profile's baked light (RWRenderProfile baked_light "lightmap"): the static geometry saved with its LightmapGI
## bake. harness/lightmap_scene.gd writes it from build_world(); tools/bake_home_base_lightmap.py has the Godot editor bake
## it (docs/PLAN.md). Its sun, sky and room ceiling lights are there only for the bake, each named with BAKE_PREFIX: the
## running scene removes them and adds its own sun and sky (build_sun, build_environment); the ceiling lights live on only
## in the lightmap.
const LIGHTMAP_SCENE := "res://levels/l1_home_base/lightmap/home_base_lightmap.tscn"
const BAKE_PREFIX := "Bake"
const TILT_ZOOM_S := 3.0
const VIEW_MOVE_S := 1.0
const REFRESH_S := 1.0

signal camera_arrived

var _client: RWServiceClient
var _hud: RWHud
var _cam: Camera3D
var _labels := {}
var _from: Array = []
var _to: Array = []
var _t := 0.0
var _dur := 0.0
var _moving := false


func _ready() -> void:
	apply_render_profile(RWRenderProfile.active(), get_viewport())
	add_child(build_sun())
	_cam = Camera3D.new()
	_cam.name = "Camera"  # a fixed name, so the state dump (RWRenderState.state_dump) is the same on every run
	add_child(_cam)
	_cam.make_current()
	_set_pose(VIEWS["wide-start"])
	apply_cutaway(get_node("World"), "wide-start")
	_hud = RWHud.new(true)  # L3: the Business tab is played at the home base office
	add_child(_hud)
	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
	_client = RWServiceClient.new(url)
	_client.ordered = true
	add_child(_client)
	_client.state_changed.connect(_show)
	var timer := Timer.new()
	timer.wait_time = REFRESH_S
	timer.autostart = true
	timer.timeout.connect(func() -> void: _client.refresh())
	add_child(timer)
	await refresh()
	await show_view("wide", TILT_ZOOM_S)


## Called by the world when this level is shown or hidden (L2: the level follows the service state).
func set_active(on: bool) -> void:
	visible = on
	_hud.visible = on
	if on:
		_cam.make_current()


## Everything a render profile (RWRenderProfile) changes on the home base, in one place: attaches the world (the saved,
## baked one where the profile's baked light is "lightmap", otherwise build_world()), its environment and its reflection
## probes, and sets its 3D MSAA on the viewport. _ready calls this with the running renderer's profile. What
## it attached is compared with the profile by RWRenderProfile.live_findings: the look audit (harness/look_audit.gd)
## calls this for every profile, and harness/profile_live_check.gd checks what _ready attached under each renderer.
func apply_render_profile(profile: String, viewport: Viewport) -> void:
	add_child(build_baked_world() if RWRenderProfile.PROFILES[profile]["baked_light"] == "lightmap" else build_world())
	add_child(build_environment(profile))
	for probe in build_reflection_probes(profile):
		add_child(probe)
	RWRenderProfile.apply_viewport(viewport, profile)


## The sky, ambient light, tone map and post effects (R1 lighting pass) of a render profile (RWRenderProfile), by default
## the one for the running renderer. The look audit (harness/look_audit.gd) checks each profile.
static func build_environment(profile: String = RWRenderProfile.active()) -> WorldEnvironment:
	var env := WorldEnvironment.new()
	env.name = "Environment"
	env.environment = load(RWRenderProfile.PROFILES[profile]["environment"])
	return env


## One interior, box-projected reflection probe per room (roofed_rooms), on the room's box, in a profile that places
## probes (mobile: its lightmap carries no reflections); none in the desktop profile, whose look SDFGI carries. Updated once:
## the rooms do not move.
static func build_reflection_probes(profile: String = RWRenderProfile.active()) -> Array[ReflectionProbe]:
	var out: Array[ReflectionProbe] = []
	if not RWRenderProfile.PROFILES[profile]["reflection_probes"]:
		return out
	var rooms := roofed_rooms()
	for room in rooms:
		var box: AABB = rooms[room]
		var probe := ReflectionProbe.new()
		probe.name = "Probe_" + String(room)
		probe.position = box.get_center()
		probe.size = box.size
		probe.interior = true
		probe.box_projection = true
		probe.update_mode = ReflectionProbe.UPDATE_ONCE
		out.append(probe)
	return out


## Mid-afternoon Queensland sun (demo slice item 1): warmer and lower than before, so shadows run longer across the
## yard; soft-edged shadows (angular distance), shadows out to the vehicle area. The HDRI sky lights the rest.
static func build_sun() -> DirectionalLight3D:
	var sun := DirectionalLight3D.new()
	sun.name = "Sun"
	sun.rotation_degrees = Vector3(-40, 35, 0)
	sun.light_color = Color(1.0, 0.9, 0.78)
	sun.light_energy = 1.5
	sun.light_angular_distance = 0.5
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 60.0
	return sun


## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
func build_world() -> Node3D:
	var world := Node3D.new()
	world.name = "World"
	for id in AREAS:
		world.add_child(_area_anchor(id))
		for cell in AREAS[id]["floors"]:
			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
		world.add_child(_area_label(id))
	for cell in apron_cells():
		world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
	for w in WALLS:
		world.add_child(_place(w[0], w[1], w[2], w[3]))
	for p in POSTS:
		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
	for e in EQUIPMENT_PLACES:
		world.add_child(_place(e[0], e[1], e[2], e[3]))
	for w in WINDOWS + ROOF:
		world.add_child(_place(w[0], w[1], w[2], w[3]))
	for i in FURNITURE.size():
		var f: Array = FURNITURE[i]
		# Furniture draws its own embedded glTF materials (as on the claim site).
		var furn: Node3D = (load(RWClaimSite.PROPS_DIR + f[0]) as PackedScene).instantiate()
		furn.name = "furn_%d" % i
		furn.position = Vector3(f[1], 0, f[2])
		furn.rotation_degrees = Vector3(0, f[3], 0)
		furn.set_meta("kind", "furniture")
		world.add_child(furn)
	return world


## The world for the mobile profile's baked light: the saved, baked geometry (LIGHTMAP_SCENE) without its bake-only sun,
## sky and ceiling lights, plus the area anchors and labels build_world() places. If the saved scene does not load, it reports an error
## and returns build_world(), which holds no LightmapGI, so RWRenderProfile.live_findings fails the profile.
func build_baked_world() -> Node3D:
	var packed: PackedScene = load(LIGHTMAP_SCENE) if ResourceLoader.exists(LIGHTMAP_SCENE) else null
	if packed == null:
		push_error("cannot load the baked home base %s; using the world built in code, without baked light" % LIGHTMAP_SCENE)
		return build_world()
	var world: Node3D = packed.instantiate()
	for node in world.get_children():
		if String(node.name).begins_with(BAKE_PREFIX):
			world.remove_child(node)
			node.free()
	for id in AREAS:
		world.add_child(_area_anchor(id))
		world.add_child(_area_label(id))
	return world


static func _area_anchor(id: String) -> Node3D:
	var area := Node3D.new()
	area.name = "area_" + id  # ":" is not allowed in a node name
	var anchor: Array = AREAS[id]["anchor"]
	area.position = Vector3(anchor[0], 0, anchor[1])
	return area


static func _area_label(id: String) -> Label3D:
	var anchor: Array = AREAS[id]["anchor"]
	var label := Label3D.new()
	label.name = "label_" + id
	label.text = ""
	label.font_size = 64
	label.pixel_size = 0.005
	label.outline_size = 12
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	label.position = Vector3(anchor[0], 2.9 if id == "vehicle-area" else 3.4, anchor[1])  # above the van roof (2.28 m)
	return label


## The camera cutaway for one view: the ceiling, gable ends and roof are drawn only in ROOFED_VIEWS and the area labels
## only outside them. Nothing else changes.
static func apply_cutaway(world: Node3D, view: String) -> void:
	for node in world.get_children():
		if node.has_meta("kind") and String(node.get_meta("kind")) in CUTAWAY_KINDS:
			(node as Node3D).visible = view in ROOFED_VIEWS
		elif node is Label3D:
			(node as Node3D).visible = not view in ROOFED_VIEWS


## One kit or equipment piece at (x, z) on the floor. A kit surface takes the audited material for its kind; an
## equipment surface takes the audited material for its role (R6), a window surface the material for its name.
func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
	piece.position = Vector3(x, 0, z)
	piece.rotation_degrees = Vector3(0, rot_deg, 0)
	piece.set_meta("kind", KIND[file])
	var is_equipment: bool = KIND[file] == "equipment"
	for mi in _meshes(piece, []):
		for i in mi.mesh.get_surface_count():
			if KIND[file] == "window":
				mi.set_surface_override_material(i, load(RWClaimSite.WINDOW_ROLES[mi.mesh.surface_get_name(i)]))
			elif is_equipment:
				var role: String = mi.mesh.surface_get_name(i)
				var path: String = ROLE_MATERIALS.get(role, "")
				if path == "":
					push_error("%s surface %d has unknown role '%s'; surface skipped" % [file, i, role])
					continue
				mi.set_surface_override_material(i, load(path))
			else:
				mi.set_surface_override_material(i, load(MATERIALS[KIND[file]]))
	return piece


static func _meshes(node: Node, out: Array) -> Array:
	if node is MeshInstance3D:
		out.append(node)
	for child in node.get_children():
		_meshes(child, out)
	return out


## Reads the service and renders what it returned.
func refresh() -> Dictionary:
	return await _client.refresh()


func _show(state: Dictionary) -> void:
	_hud.show_state(state)
	var areas: Array = []
	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
		areas = state.homeBase.get("areas", [])
	for id in AREAS:
		var text := ""
		for a in areas:
			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
				text = String(a.get("label", ""))
		var label: Label3D = get_node_or_null("World/label_" + id)
		if label != null:
			label.text = text


## L3: the Business tab of this level's HUD.
func business_panel() -> RWBusinessPanel:
	return _hud.business


## Opens a HUD nav panel (scripted runs open the Business tab).
func show_menu(item: String) -> void:
	_hud.show_menu(item)


## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
func displayed_state() -> Dictionary:
	var shown := _hud.displayed()
	var labels := {}
	for id in AREAS:
		labels[id] = get_node_or_null("World/label_" + id)
	# The same read-back as the L2 zone labels: a hidden, off-screen, covered or unreadable label reads as "" (gate review
	# of 80ad87d, P1-L1-HIDDEN-LABEL: a hidden label still read as shown).
	shown["area_labels"] = RWScreenRead.labels3d_shown(labels, _cam)
	return shown


## Moves the owner camera to a named view over `seconds`, then returns.
func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
	if not VIEWS.has(view):
		push_error("unknown camera view: " + view)
		return
	_from = [_cam.position, _target(), _cam.fov]
	_to = VIEWS[view]
	apply_cutaway(get_node("World"), view)
	_t = 0.0
	_dur = maxf(seconds, 0.001)
	_moving = true
	await camera_arrived


## Returns once the opening tilt-and-zoom (or any camera move) has finished.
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


func _target() -> Vector3:
	return get_meta("look_target", Vector3.ZERO)
