class_name RWSeeThroughHouse
extends Node3D
## The see-through house: a slab-on-ground brick veneer project home (house type T1) with every construction layer as
## its own part. The game can hide a layer, pull the layers apart, or cut the whole house on a plane.
## Drawing only: nothing here is a reading or a result, and the parts carry no job state. Sizes and their sources:
## docs/see-through-house/CONSTRUCTION.md.
## Axes: x along the street, +z towards the street, y up; the front left corner of the brickwork is (0, 0, 10) and y 0 is
## the top of the slab.

const DIR := "res://assets/see_through_house/"
const FILES := ["house_core.glb", "house_shell.glb", "site.glb"]
const SIZE := Vector3(12, 4.6, 10)

## The layers a player can lift, outside to inside: id, name, the parts it holds (the first word of the part's name),
## how far it moves when pulled apart: up (y metres) and out (metres away from the wall it is on).
const LAYERS := [
	["tiles", "Roof tiles", ["tiles"], 4.6, 0.0],
	["sarking", "Tile battens and foil sarking", ["battens", "sarking"], 3.7, 0.0],
	["trusses", "Roof trusses", ["trusses"], 2.6, 0.0],
	["eaves", "Eaves, fascia and gutter", ["eaves"], 3.2, 0.0],
	["ceiling_batts", "Ceiling insulation", ["ceilbatts"], 1.7, 0.0],
	["ceiling", "Ceiling board, channels and cornice", ["ceiling", "furring", "cornice", "lights", "fans"], 0.9, 0.0],
	["brick", "Brick skin", ["brick"], 0.0, 2.6],
	["windows", "Windows and outside doors", ["windows", "glass", "doors"], 0.0, 3.4],
	["ties", "Cavity: brick ties and flashing", ["ties", "flashing"], 0.0, 1.9],
	["wrap", "Wall wrap", ["wrap"], 0.0, 1.4],
	["wall_batts", "Wall insulation", ["batts"], 0.0, 0.8],
	["frame", "Timber wall frame", ["frame"], 0.0, 0.0],
	["services", "Pipes and wiring", ["plumbing", "electrical"], 0.0, 0.0],
	["lining", "Plasterboard, tiles and trim", ["lining", "walltile", "waterproofing", "joinery"], 0.0, 0.0],
	["fitout", "Kitchen, bathroom, laundry and furniture", ["fitout", "furniture", "greenery"], 0.0, 0.0],
	["floor", "Floor coverings", ["floor"], 0.0, 0.0],
	["slab", "Concrete slab", ["slab", "pods", "steel", "membrane"], 0.0, 0.0],
	["ground", "Garden and ground", ["ground", "soil", "paving", "fence", "plants", "street", "neighbours"], 0.0, 0.0],
]
const OUT := {"S": Vector3(0, 0, 1), "N": Vector3(0, 0, -1), "W": Vector3(-1, 0, 0), "E": Vector3(1, 0, 0)}

## The parts whose bounced light is baked (tools/see_through_house/bake_light.py): what you see when the house is whole.
## Hidden layers take their light from the bake's probes, because in the finished house no light reaches them.
const BAKED := ["brick", "eaves", "windows", "doors", "lining", "walltile", "joinery", "cornice", "ceiling", "floor", "fitout",
	"furniture", "ground", "paving", "neighbours", "street"]
## Indoor parts that borrow a material made for elsewhere: [part, material]: the one to use.
const INDOOR := {["greenery", "leaves"]: "leaves_in", ["electrical", "white_plastic"]: "fitting", ["lights", "white_plastic"]: "fitting"}
## Which reflections a part takes, so that no mesh meets more than the eight a phone allows: outdoor parts take none, the
## roof space takes its own, everything else takes the rooms'.
const OUTDOORS := ["ground", "soil", "paving", "fence", "plants", "street", "neighbours", "brick", "eaves", "tiles", "ties", "flashing", "wrap", "pods", "steel", "membrane"]
const ROOF_SPACE := ["battens", "sarking", "trusses", "ceilbatts"]
const LAYER_ROOMS := 1
const LAYER_OUT := 2
const LAYER_ROOF := 4
const LIGHT_DATA := "res://assets/see_through_house/light/house_light.lmbake"

## Each room and the roof space: [low corner, high corner]. Shiny things in a room reflect that room, not the sky.
const ROOMS := {
	"living": [Vector3(5.17, 0, 3.05), Vector3(11.75, 2.41, 9.75)], "kitchen": [Vector3(8.21, 0, 0.25), Vector3(11.75, 2.41, 3.05)],
	"hall": [Vector3(3.96, 0, 1.85), Vector3(5.06, 2.41, 9.75)], "bed1": [Vector3(0.25, 0, 6.55), Vector3(3.85, 2.41, 9.75)],
	"bath": [Vector3(0.25, 0, 4.54), Vector3(3.85, 2.41, 6.44)], "laundry": [Vector3(0.25, 0, 3.05), Vector3(3.85, 2.41, 4.43)],
	"bed2": [Vector3(0.25, 0, 0.25), Vector3(3.85, 2.41, 2.94)], "study": [Vector3(5.17, 0, 0.25), Vector3(8.10, 2.41, 2.94)],
	"roof": [Vector3(0.2, 2.46, 0.2), Vector3(11.8, 4.7, 9.8)],
}

## The house is drawn with its final light.
signal lit

## layer id: Array of MeshInstance3D.
var parts := {}
var _apart := 0.0
var _caps: RWHouseCaps
var _cap_nodes := {}
var _cut_normal := Vector3.ZERO
var _cut_distance := 0.0
var _stale := false


func _init() -> void:
	name = "SeeThroughHouse"
	var by_word := {}
	for l: Array in LAYERS:
		parts[l[0]] = []
		for w: String in l[2]:
			by_word[w] = l
	for f: String in FILES:
		var scene: Node3D = (load(DIR + f) as PackedScene).instantiate()
		for mi: MeshInstance3D in scene.find_children("*", "MeshInstance3D", true, false):
			var bits := String(mi.name).split("-")
			if not by_word.has(bits[0]):
				push_error("see-through house: part %s belongs to no layer" % mi.name)
				continue
			var l: Array = by_word[bits[0]]
			mi.owner = null
			mi.get_parent().remove_child(mi)
			add_child(mi)
			mi.position.z += SIZE.z
			mi.set_meta("layer", l[0])
			mi.set_meta("home", mi.position)
			var side: Vector3 = OUT.get(bits[1].substr(0, 1), Vector3.ZERO) if bits.size() > 1 and bits[1].length() == 1 else Vector3.ZERO
			mi.set_meta("move", side * float(l[4]) + Vector3.UP * float(l[3]))
			for s in mi.mesh.get_surface_count():
				var made_of: String = mi.mesh.surface_get_name(s) if mi.mesh.surface_get_name(s) != "" else mi.mesh.surface_get_material(s).resource_name
				mi.set_surface_override_material(s, RWHouseMaterials.material(INDOOR.get([bits[0], made_of], made_of)))
			mi.gi_mode = GeometryInstance3D.GI_MODE_STATIC if bits[0] in BAKED else GeometryInstance3D.GI_MODE_DYNAMIC
			mi.layers = LAYER_OUT if bits[0] in OUTDOORS else LAYER_ROOF if bits[0] in ROOF_SPACE else LAYER_ROOMS
			mi.set_meta("reflections", mi.layers)
			if bits[0] == "glass":
				mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			parts[l[0]].append(mi)
		scene.free()


## The baked light and the rooms' reflections go in once the parts have been drawn. The first frame that holds baked light
## makes the engine build a second set of shaders; if the parts' own shaders are still being built the two can wait on each
## other for ever (Godot 4.7.2, seen with four worker threads). `lit` tells the screen it can lift its cover.
func _ready() -> void:
	for i in 3:
		await get_tree().process_frame
	add_light()
	_caps = RWHouseCaps.new()
	# Each room's reflections take several frames to draw, one room after another.
	for i in (3 if DisplayServer.get_name() == "headless" else 8 * ROOMS.size()):
		await get_tree().process_frame
	lit.emit()


func add_light() -> void:
	if has_node("LightmapGI"):
		return
	if ResourceLoader.exists(LIGHT_DATA):
		var lm := LightmapGI.new()
		lm.name = "LightmapGI"
		lm.light_data = load(LIGHT_DATA)
		add_child(lm)
	for r: String in ROOMS:
		var box := AABB(ROOMS[r][0], ROOMS[r][1] - ROOMS[r][0]).grow(0.03)
		var probe := ReflectionProbe.new()
		probe.name = "Reflections_" + r
		probe.position = box.get_center()
		probe.size = box.size
		probe.origin_offset = Vector3(0, 0.25, 0) if r != "roof" else Vector3.ZERO
		probe.box_projection = true
		probe.interior = true
		probe.ambient_mode = ReflectionProbe.AMBIENT_DISABLED
		probe.enable_shadows = true
		probe.max_distance = 30.0
		probe.blend_distance = 0.02
		probe.reflection_mask = LAYER_ROOF if r == "roof" else LAYER_ROOMS
		add_child(probe)


## The afternoon sun: about 45 degrees up, off the street corner, warm against the blue sky.
static func build_sun() -> DirectionalLight3D:
	var sun := DirectionalLight3D.new()
	sun.name = "Sun"
	sun.rotation_degrees = Vector3(-42, 38, 0)
	sun.light_color = Color(1.0, 0.94, 0.85)
	sun.light_energy = 2.7
	sun.light_angular_distance = 0.5
	sun.shadow_enabled = true
	sun.shadow_bias = 0.03
	sun.shadow_normal_bias = 1.0
	sun.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS
	sun.directional_shadow_split_1 = 0.3
	sun.directional_shadow_max_distance = 34.0
	sun.shadow_blur = 1.6
	sun.light_bake_mode = Light3D.BAKE_DYNAMIC
	return sun


## The ceiling lights and pendants, for the bake only (tools/see_through_house/bake_light.py): they are on, as in any
## photograph of a home, and cost nothing while the game runs.
const LAMPS: Array[Vector2] = [Vector2(6.7, 8.5), Vector2(10.2, 8.5), Vector2(6.7, 6.4), Vector2(10.2, 6.4), Vector2(6.7, 4.4),
	Vector2(10.2, 4.4), Vector2(9.2, 2.4), Vector2(10.8, 2.4), Vector2(9.2, 1.0), Vector2(10.8, 1.0), Vector2(4.5, 8.4), Vector2(4.5, 5.6),
	Vector2(4.5, 2.8), Vector2(2.0, 8.2), Vector2(0.9, 5.5), Vector2(3.0, 5.5), Vector2(3.0, 3.7), Vector2(1.2, 3.7), Vector2(2.0, 1.6), Vector2(6.6, 1.6)]


static func build_lamps() -> Array[Node3D]:
	var out: Array[Node3D] = []
	for at in LAMPS:
		var l := SpotLight3D.new()
		l.position = Vector3(at.x, 2.39, at.y)
		l.rotation_degrees.x = -90.0
		l.spot_angle = 68.0
		l.spot_angle_attenuation = 0.6
		l.spot_range = 5.0
		l.spot_attenuation = 1.0
		l.light_color = Color(1.0, 0.98, 0.95)
		l.light_energy = 1.5
		l.light_size = 0.05
		l.shadow_enabled = true
		l.light_bake_mode = Light3D.BAKE_STATIC
		out.append(l)
	return out


static func build_environment() -> WorldEnvironment:
	var we := WorldEnvironment.new()
	we.name = "Environment"
	we.environment = load(DIR + "house_env.tres")
	return we


func show_layer(id: String, on: bool) -> void:
	var back := on and not layer_shown(id)
	for mi: MeshInstance3D in parts[id]:
		mi.visible = on
	if _cap_nodes.has(id):
		_cap_nodes[id].visible = on
	if back and _cut_normal != Vector3.ZERO and not _stale:
		# Hidden layers are left out of the cut faces, so one that comes back needs its own. Several at once: one redraw.
		_stale = true
		_redraw_caps.call_deferred()
	_fill()


func layer_shown(id: String) -> bool:
	return not parts[id].is_empty() and (parts[id][0] as MeshInstance3D).visible


## Shows only these layers.
func only(ids: Array) -> void:
	for id: String in parts:
		show_layer(id, id in ids)


## 0 = built, 1 = fully pulled apart.
func pull_apart(t: float) -> void:
	_apart = clampf(t, 0.0, 1.0)
	for id: String in parts:
		for mi: MeshInstance3D in parts[id]:
			var at := (mi.get_meta("home") as Vector3) + (mi.get_meta("move") as Vector3) * _apart
			if mi.position != at:
				mi.position = at
	_fill()
	_drop_cut_away()
	if _cut_normal != Vector3.ZERO:
		_draw_caps()


## Cuts the house on a plane: nothing further than `distance` along `normal` is drawn. A zero normal stops cutting.
func cut(normal: Vector3, distance: float = 0.0) -> void:
	_cut_normal = normal.normalized() if normal != Vector3.ZERO else normal
	_cut_distance = distance
	RWHouseMaterials.cut(_cut_normal, distance)
	_drop_cut_away()
	if _cut_normal != Vector3.ZERO:
		_draw_caps()
	_fill()
	for id: String in _cap_nodes:
		_cap_nodes[id].visible = _cut_normal != Vector3.ZERO and layer_shown(id)


func _fill() -> void:
	var opened := _apart > 0.0 or _cut_normal != Vector3.ZERO or parts.keys().any(func(id: String) -> bool: return not layer_shown(id))
	RWHouseMaterials.open_up(0.16 if opened else 0.0)


## A part wholly past the cut shows nothing, so it is not sent to be drawn at all. `visible` stays as the layer ticks say.
func _drop_cut_away() -> void:
	for id: String in parts:
		for mi: MeshInstance3D in parts[id]:
			var layer: int = mi.get_meta("reflections")
			if _cut_normal != Vector3.ZERO:
				var box := mi.transform * mi.get_aabb()
				if _cut_normal.dot(box.get_center()) - _cut_normal.abs().dot(box.size) * 0.5 > _cut_distance:
					layer = 0
			if mi.layers != layer:
				mi.layers = layer


func _redraw_caps() -> void:
	if _stale and _cut_normal != Vector3.ZERO:
		_draw_caps()


## Draws the inside of every solid the cut passes through.
func _draw_caps() -> void:
	_stale = false
	if _caps == null:
		_caps = RWHouseCaps.new()
	var moved := {}
	for id: String in parts:
		if not layer_shown(id):
			continue
		for mi: MeshInstance3D in parts[id]:
			moved[String(mi.name)] = [id, mi.position - (mi.get_meta("home") as Vector3)]
	var meshes := _caps.build(_cut_normal, _cut_distance, moved)
	for id: String in parts:
		if not _cap_nodes.has(id):
			var node := MeshInstance3D.new()
			node.name = "Cut_" + id
			node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			node.gi_mode = GeometryInstance3D.GI_MODE_DISABLED
			node.visible = layer_shown(id)
			add_child(node)
			_cap_nodes[id] = node
		_cap_nodes[id].mesh = meshes.get(id)
