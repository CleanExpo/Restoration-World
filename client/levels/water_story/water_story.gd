class_name RWWaterStory
extends Node3D
## Water from a burst hose under the kitchen sink, drawn over the see-through house: the spray, the sheet of water on the
## floor, and the soak that carries on inside boards, timber, insulation and slab after the floor is mopped.
## ILLUSTRATIVE. Nothing here comes from the rules service and nothing here is a reading. The water map is made by
## tools/water_story/make_hose_map.py and every rate is chosen to look right. Draws no number.
##
## It is told which house to draw on (setup) and reads only that house's parts, layers and cut. It changes none of them, and
## takes everything it added away again when it is freed.

const DIR := "res://assets/water_story/"
const MAP := "res://assets/water_story/hose_map.tres"
## The tap goes off and the water has settled at these points of the story. The same two numbers stand in
## water_story.gdshaderinc.
const TAP_OFF := 0.40
const SETTLED := 0.56
## The floor is mopped between these two points.
const MOP := Vector2(0.62, 0.74)
## A map value above this is a place the water never reaches.
const DRY := 3.5
## What the wet floor mirrors: the see-through house's own parts by the first word of their name, so the frame, the
## roof and the insulation behind the board are not drawn twice. Marked with a drawing layer nothing else uses.
const MIRRORED := ["lining", "walltile", "joinery", "ceiling", "cornice", "lights", "windows", "glass", "doors", "eaves", "fitout", "furniture", "greenery", "fence", "neighbours", "plants"]
const MIRROR_LAYER := 1 << 10
## How long the view has to be still, in seconds, before the mirror is drawn.
const REST := 0.08
const SPLIT := Vector3(9.87, 0.345, 0.392)

## Layers that soak: how high it climbs and how deep it sinks by the end, how dark, how soft an edge, how strong a tide
## line, and the highest point of a part that is worth drawing. Metres, for drawing only.
const SOAKS := {
	"lining": [0.36, 0.0, 0.21, 0.08, 0.12, 0.7],
	"frame": [0.20, 0.0, 0.60, 0.08, 0.0, 0.5],
	"wall_batts": [0.15, 0.0, 0.5, 0.06, 0.0, 0.5],
	"fitout": [0.15, 0.0, 0.22, 0.05, 0.0, 0.3],
	"floor": [0.05, 0.02, 0.45, 0.02, 0.0, 0.05],
	"slab": [0.01, 0.022, 0.5, 0.012, 0.0, 0.05],
}
## Parts of a layer that are left alone.
const SKIP := ["furniture-dining", "furniture-stools", "furniture-study", "fitout-bath", "fitout-laundry", "fitout-washer", "fitout-robe", "pods-all", "steel-mesh", "membrane-under", "slab-ribs"]

var story := 0.0
var trace := 0.0
var _house: Node3D
var _map: Image
var _materials: Array[ShaderMaterial] = []
var _film: ShaderMaterial
var _pool: ShaderMaterial
var _run: ShaderMaterial
var _seen := []
var _fresh := 0.0
var _spray: ShaderMaterial
var _soaks: Array[MeshInstance3D] = []
var _caps := {}
var _cut := Vector4.INF
var _mirror: SubViewport
var _mirror_eye: Camera3D
var _mirrored: Array[VisualInstance3D] = []


## Kitchen surfaces that soak; steel, stone and glass do not.
const SOFT := ["cabinet_paint", "cabinet_dark"]


## Parts that show no wet to the eye, only to the trace: hard boards hide the water below them, and the washable paint in the
## kitchen and living room shows no line, which is why a restorer tests. The flat paint in the study does show one.
const HIDDEN := ["floor-living", "lining-E_living1", "lining-N_living2", "lining-N_living4", "lining-W_living3", "joinery-skirt_living", "joinery-arch_living", "joinery-revealE"]


## Lays the water over a see-through house that is already in the tree.
func setup(house: Node3D) -> void:
	name = "WaterStory"
	_house = house
	_map = (load(MAP) as Texture2D).get_image()
	for id: String in SOAKS:
		var made := _soak(id, false)
		var under := _soak(id, false)   # hard boards hide the water below them: only the trace shows it
		under.set_shader_parameter("darken", 0.0)
		under.set_shader_parameter("tide", 0.0)
		for mi: MeshInstance3D in house.parts[id]:
			if not String(mi.name) in SKIP:
				_add_soak(mi, under if String(mi.name) in HIDDEN else made, float(SOAKS[id][5]))
		_caps[id] = _soak(id, true)
	_film = _material("film.gdshader")
	_sheet(Rect2(8.21, 0.25, 3.54, 2.80), 0.0088, _film)
	_sheet(Rect2(5.17, 3.05, 6.58, 3.2), 0.0088, _film)
	# The pool on the cupboard base stands higher than the floor, so it cannot use the floor's mirror. It runs out under the
	# doors and down the front of the kickboard.
	_pool = _material("film.gdshader")
	_pool.set_shader_parameter("ripple", 0.09)
	_pool.set_shader_parameter("dark", 0.86)
	_sheet(Rect2(9.566, 0.27, 0.868, 0.54), 0.1172, _pool)
	_run = _material("run.gdshader")
	var front := QuadMesh.new()
	front.size = Vector2(0.86, 0.112)
	var fall := _instance(front, _run)
	fall.position = Vector3(10.0, 0.06, 0.789)
	add_child(fall)
	_spray = _material("spray.gdshader")
	_drops()
	_hoses()
	process_priority = 100   # after the camera has moved
	_build_mirror()
	set_time(0.0)


func _notification(what: int) -> void:
	if what != NOTIFICATION_PREDELETE:
		return
	for mi in _soaks:
		if is_instance_valid(mi):
			mi.free()
	_soaks.clear()
	for mi in _mirrored:
		if is_instance_valid(mi):
			mi.layers &= ~MIRROR_LAYER
	for id: String in _caps:
		var cap := _cap(id)
		if cap != null and cap.material_overlay == _caps[id]:
			cap.material_overlay = null


## 0 = the hose lets go, 1 = long after the floor was mopped.
func set_time(t: float) -> void:
	story = clampf(t, 0.0, 1.0)
	var clock := story / TAP_OFF if story < TAP_OFF else minf(1.0 + 2.0 * (story - TAP_OFF) / (SETTLED - TAP_OFF), 3.0)
	for m in _materials:
		m.set_shader_parameter("story", story)
		m.set_shader_parameter("clock", clock)
	var flow := 1.0 - smoothstep(TAP_OFF - 0.02, TAP_OFF, story) if story > 0.0 else 0.0
	_spray.set_shader_parameter("flow", flow)
	for m: ShaderMaterial in [_film, _pool]:
		m.set_shader_parameter("stir", maxf(flow, 1.0 - smoothstep(TAP_OFF, SETTLED, story)))
		m.set_shader_parameter("mopped", smoothstep(MOP.x, MOP.y, story))
	_run.set_shader_parameter("flow", 1.0 - smoothstep(TAP_OFF, SETTLED, story) if story > 0.01 else 0.0)
	get_node("Spray").visible = flow > 0.0


## 0 = as the eye sees it, 1 = the water picked out in blue wherever it is.
func set_trace(amount: float) -> void:
	trace = clampf(amount, 0.0, 1.0)
	for m in _materials:
		m.set_shader_parameter("trace", trace)


## A phone draws a smaller mirror.
func set_quality(high: bool) -> void:
	_mirror.set_meta("sharp", 0.8 if high else 0.6)


## A second, smaller picture of the room from as far under the floor as the eye is above it. The wet floor shows it upside
## down, which is what a mirror is. Drawn once each time the view comes to rest, not every frame: nothing it shows moves.
## While the view is moving the floor falls back to the room's ready-made reflection.
func _build_mirror() -> void:
	_mirror = SubViewport.new()
	_mirror.name = "Mirror"
	_mirror.use_hdr_2d = true
	_mirror.msaa_3d = Viewport.MSAA_2X
	_mirror.render_target_update_mode = SubViewport.UPDATE_DISABLED
	add_child(_mirror)
	_mirror_eye = Camera3D.new()
	_mirror_eye.cull_mask = MIRROR_LAYER
	_mirror_eye.attributes = CameraAttributesPractical.new()
	var env: Environment = get_viewport().find_world_3d().environment if is_inside_tree() else null
	if env != null:   # plain light, so the picture is not graded twice
		env = env.duplicate()
		env.tonemap_mode = Environment.TONE_MAPPER_LINEAR
		env.ssao_enabled = false
		env.ssil_enabled = false
		env.glow_enabled = false
		_mirror_eye.environment = env
	_mirror.add_child(_mirror_eye)
	_mirror_eye.make_current()
	_film.set_shader_parameter("mirror", _mirror.get_texture())
	for id: String in _house.parts:
		for mi: MeshInstance3D in _house.parts[id]:
			if String(mi.name).get_slice("-", 0) in MIRRORED:
				_mirrored.append(mi)
	# The baked daylight, the lamps and the room reflections light only the pictures whose layers they share.
	for n in _house.find_children("*", "VisualInstance3D", true, false):
		if n is LightmapGI or n is ReflectionProbe or n is Light3D:
			_mirrored.append(n)
	for n in _house.get_parent().find_children("*", "DirectionalLight3D", true, false):
		_mirrored.append(n)
	set_quality(true)


func _aim_mirror(delta: float) -> void:
	var eye := get_viewport().get_camera_3d()
	var on: bool = story > 0.0 and story < MOP.y and eye != null and eye.global_position.y > 0.0
	if not on:
		_seen = []
		return
	var now := [eye.global_transform, eye.projection, eye.size, eye.frustum_offset, get_viewport().get_visible_rect().size, _cut, _house._apart, _house.parts.keys().map(_house.layer_shown)]
	if now != _seen:
		_seen = now
		_fresh = -REST
		_film.set_shader_parameter("mirror_on", 0.0)
		return
	var before := _fresh
	_fresh += delta
	if before < 0.0 and _fresh >= 0.0:
		_draw_mirror(eye)
	elif before < 1.0 and _fresh >= 1.0:   # once more, when the lamps and room reflections have caught up
		_mirror.render_target_update_mode = SubViewport.UPDATE_ONCE
	if _fresh >= 0.0:
		_film.set_shader_parameter("mirror_on", smoothstep(0.02, 0.25, _fresh))


func _draw_mirror(eye: Camera3D) -> void:
	for mi in _mirrored:
		if mi.layers != 0 and mi.layers & MIRROR_LAYER == 0:   # the house sets a part's layers again when it is cut
			mi.layers |= MIRROR_LAYER
	var full := get_viewport().get_visible_rect().size
	var want := Vector2i(full * minf(_mirror.get_meta("sharp"), 1280.0 / maxf(full.x, full.y))).maxi(16)
	if _mirror.size != want:
		_mirror.size = want
	var b := eye.global_basis
	var flip := Vector3(1, -1, 1)
	_mirror_eye.global_transform = Transform3D(Basis(b.x * flip, -b.y * flip, b.z * flip), eye.global_position * flip)
	_mirror_eye.projection = eye.projection
	_mirror_eye.near = eye.near
	_mirror_eye.far = eye.far
	_mirror_eye.keep_aspect = eye.keep_aspect
	_mirror_eye.fov = eye.fov
	_mirror_eye.size = eye.size
	_mirror_eye.frustum_offset = eye.frustum_offset * Vector2(1, -1)
	_mirror.render_target_update_mode = SubViewport.UPDATE_ONCE


## True where the water ever gets to, on the floor under this point.
func reached(at: Vector3) -> bool:
	return _arrival_at(at) < DRY


## True where the water never comes within half a metre of the floor under this point.
func clear_of(at: Vector3) -> bool:
	for far: float in [0.0, 0.1, 0.2, 0.3, 0.4, 0.5]:
		for i in 16:
			if reached(at + Vector3(far, 0, 0).rotated(Vector3.UP, TAU * i / 16.0)):
				return false
	return true


## True where a surface at this point has water in it at this point of the story: the same sum as soak.gdshader does for the
## damp line, so what a marker is told is what the picture shows.
func wet_at(at: Vector3, layer: String, when: float) -> bool:
	var a := _arrival_at(at)
	var age := when - (a * TAP_OFF if a < 1.0 else lerpf(TAP_OFF, SETTLED, (a - 1.0) * 0.5) if a < 3.0 else 2.0 + a)
	if age <= 0.0 or layer == "floor":
		return age > 0.0
	var along := at.x + at.z
	var uneven := _grain(Vector2(along * 2.6, 1.0)) * 0.6 + _grain(Vector2(along * 7.0, 4.0)) * 0.28 + _grain(Vector2(along * 40.0, at.y * 40.0)) * 0.12
	return at.y < float(SOAKS[layer][0]) * sqrt(clampf(age / 0.8, 0.0, 1.0)) * (0.65 + 0.7 * uneven)


## The map read the way the graphics card reads it: blended between the four nearest cells.
func _arrival_at(at: Vector3) -> float:
	var p := Vector2(at.x / 12.0 * _map.get_width(), at.z / 10.0 * _map.get_height()) - Vector2(0.5, 0.5)
	var i := Vector2i(p.floor())
	var f := p - p.floor()
	return lerpf(lerpf(_arrival(i.x, i.y), _arrival(i.x + 1, i.y), f.x), lerpf(_arrival(i.x, i.y + 1), _arrival(i.x + 1, i.y + 1), f.x), f.y)


static func _hash(p: Vector2) -> float:
	var q := Vector3(fposmod(p.x * 0.1031, 1.0), fposmod(p.y * 0.1031, 1.0), fposmod(p.x * 0.1031, 1.0))
	q += Vector3.ONE * q.dot(Vector3(q.y, q.z, q.x) + Vector3.ONE * 33.33)
	return fposmod((q.x + q.y) * q.z, 1.0)


static func _grain(p: Vector2) -> float:
	var i := p.floor()
	var f := p - i
	f = f * f * (Vector2(3, 3) - 2.0 * f)
	return lerpf(lerpf(_hash(i), _hash(i + Vector2(1, 0)), f.x), lerpf(_hash(i + Vector2(0, 1)), _hash(i + Vector2(1, 1)), f.x), f.y)


## Cabinet board takes up water, and so does the kickboard under it, which shares its black paint with the metal handles.
static func soft(paint: String, at: Vector3) -> bool:
	var fridge := at.x < 8.91 and at.z < 1.5
	return paint in SOFT or (paint == "black_metal" and at.y < 0.101 and not fridge)


## How many triangles the water adds: meshes once each, as the house's own audit counts them.
func triangles() -> int:
	var n := 0
	for mi: MeshInstance3D in _soaks + find_children("*", "MeshInstance3D", true, false):
		for s in mi.mesh.get_surface_count():
			var a := mi.mesh.surface_get_arrays(s)
			n += (a[Mesh.ARRAY_INDEX].size() if a[Mesh.ARRAY_INDEX] else a[Mesh.ARRAY_VERTEX].size()) / 3
	return n + (get_node("Spray") as MultiMeshInstance3D).multimesh.instance_count * 2


## The house can be cut, or cut somewhere else, at any time: the water follows it.
func _process(delta: float) -> void:
	if _house == null:
		return
	if is_inside_tree():
		_aim_mirror(delta)
	var n: Vector3 = _house._cut_normal
	var now := Vector4(n.x, n.y, n.z, _house._cut_distance)
	if now != _cut:
		_cut = now
		for m in _materials:
			m.set_shader_parameter("cut_plane", now)
	for id: String in _caps:
		var cap := _cap(id)
		if cap != null:
			# Cut faces that were pulled away from their place would be looked up in the wrong place.
			cap.material_overlay = _caps[id] if _house._apart == 0.0 else null


func _cap(id: String) -> MeshInstance3D:
	return _house.get_node_or_null("Cut_" + id) if is_instance_valid(_house) else null


func _material(file: String) -> ShaderMaterial:
	var m := ShaderMaterial.new()
	m.shader = load(DIR + file)
	m.set_shader_parameter("water_map", load(MAP))
	_materials.append(m)
	return m


func _soak(id: String, in_place: bool) -> ShaderMaterial:
	var s: Array = SOAKS[id]
	var m := _material("soak.gdshader")
	for i in 5:
		m.set_shader_parameter(["climb", "sink", "darken", "soft", "tide"][i], s[i])
	m.set_shader_parameter("in_place", in_place)
	return m


func _arrival(ix: int, iz: int) -> float:
	return _map.get_pixel(clampi(ix, 0, _map.get_width() - 1), clampi(iz, 0, _map.get_height() - 1)).r


## A copy of only those triangles of a part that the water can reach, hung on the part so it moves and hides with it.
func _add_soak(mi: MeshInstance3D, made: ShaderMaterial, top: float) -> void:
	var home: Vector3 = mi.get_meta("home")
	assert(home.is_equal_approx(Vector3(0, 0, 10)))
	var points := PackedVector3Array()
	var normals := PackedVector3Array()
	var k := Vector2(_map.get_width() / 12.0, _map.get_height() / 10.0)
	for s in mi.mesh.get_surface_count():
		var paint: String = mi.get_surface_override_material(s).resource_name if String(mi.name) == "fitout-kitchen" else ""
		var a := mi.mesh.surface_get_arrays(s)
		var v: PackedVector3Array = a[Mesh.ARRAY_VERTEX]
		var nn: PackedVector3Array = a[Mesh.ARRAY_NORMAL]
		var index: PackedInt32Array = a[Mesh.ARRAY_INDEX]
		for t in range(0, index.size(), 3):
			var box := AABB(v[index[t]], Vector3.ZERO).expand(v[index[t + 1]]).expand(v[index[t + 2]])
			if paint != "" and not soft(paint, box.end + home):
				continue
			if box.position.y > top or not _wet_box(box, home, k):
				continue
			for c in 3:
				points.append(v[index[t + c]])
				normals.append(nn[index[t + c]])
	if points.is_empty():
		return
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = points
	arrays[Mesh.ARRAY_NORMAL] = normals
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	var soak := _instance(mesh, made)
	soak.name = "Soak"
	mi.add_child(soak)
	_soaks.append(soak)


func _wet_box(box: AABB, home: Vector3, k: Vector2) -> bool:
	var lo := box.position + home
	var hi := box.end + home
	for iz in range(int(lo.z * k.y), int(hi.z * k.y) + 1):
		for ix in range(int(lo.x * k.x), int(hi.x * k.x) + 1):
			if _arrival(ix, iz) < DRY:
				return true
	return false


func _instance(mesh: Mesh, made: Material) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = made
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.gi_mode = GeometryInstance3D.GI_MODE_DISABLED
	return mi


## A flat piece of the sheet of water; the shader draws only what is wet.
func _sheet(area: Rect2, y: float, made: ShaderMaterial) -> void:
	var q := PlaneMesh.new()
	q.size = area.size
	var mi := _instance(q, made)
	mi.position = Vector3(area.get_center().x, y, area.get_center().y)
	add_child(mi)


func _drops() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 27
	var q := QuadMesh.new()
	q.size = Vector2(1, 1)
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_custom_data = true
	mm.mesh = q
	mm.instance_count = 420
	for i in mm.instance_count:
		mm.set_instance_transform(i, Transform3D(Basis.IDENTITY, Vector3.ZERO))
		mm.set_instance_custom_data(i, Color(rng.randf(), rng.randf(), rng.randf(), rng.randf()))
	var mi := MultiMeshInstance3D.new()
	mi.name = "Spray"
	mi.multimesh = mm
	mi.position = SPLIT
	mi.material_override = _spray
	mi.custom_aabb = AABB(Vector3(-1, -0.6, -0.4), Vector3(2, 1.2, 1.4))
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(mi)


## The two braided hoses from the taps in the wall up to the mixer. The cold one has split at the bottom of its bend.
func _hoses() -> void:
	_valves()
	var braid := _material("hose.gdshader")
	for way: Array in [
			[Vector3(9.95, 0.52, 0.335), Vector3(9.945, 0.47, 0.36), Vector3(9.92, 0.385, 0.385), Vector3(9.865, 0.34, 0.385), Vector3(9.80, 0.38, 0.38), Vector3(9.79, 0.52, 0.365), Vector3(9.87, 0.72, 0.34), Vector3(9.98, 0.87, 0.32)],
			[Vector3(10.01, 0.68, 0.335), Vector3(10.02, 0.65, 0.355), Vector3(10.05, 0.61, 0.37), Vector3(10.09, 0.60, 0.37), Vector3(10.12, 0.64, 0.365), Vector3(10.10, 0.73, 0.35), Vector3(10.03, 0.87, 0.32)]]:
		var c := Curve3D.new()
		for i in way.size():
			var pull: Vector3 = (way[mini(i + 1, way.size() - 1)] - way[maxi(i - 1, 0)]) / 6.0
			c.add_point(way[i], -pull, pull)
		add_child(_instance(_tube(c, 0.0075, 16, 6), braid))


## The small shut-off valve each hose hangs from, with its nut and lever, and the nut at the mixer end.
func _valves() -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for at: Vector3 in [Vector3(9.95, 0.52, 0.0), Vector3(10.01, 0.68, 0.0)]:
		var rod := CylinderMesh.new()
		rod.top_radius = 0.010
		rod.bottom_radius = 0.010
		rod.height = 0.075
		rod.radial_segments = 8
		rod.rings = 0
		st.append_from(rod, 0, Transform3D(Basis(Vector3.RIGHT, PI / 2), Vector3(at.x, at.y, 0.30)))
		var nut := CylinderMesh.new()
		nut.top_radius = 0.0135
		nut.bottom_radius = 0.0135
		nut.height = 0.016
		nut.radial_segments = 6
		nut.rings = 0
		st.append_from(nut, 0, Transform3D(Basis.IDENTITY, Vector3(at.x, at.y - 0.012, 0.337)))
		st.append_from(nut, 0, Transform3D(Basis.IDENTITY, Vector3(9.98 if at.x < 10.0 else 10.03, 0.862, 0.32)))
		var lever := BoxMesh.new()
		lever.size = Vector3(0.016, 0.075, 0.014)
		var handle := _material("hose.gdshader")
		handle.set_shader_parameter("braid", 0.0)
		handle.set_shader_parameter("paint", Color(0.03, 0.16, 0.70) if at.x < 10.0 else Color(0.75, 0.04, 0.03))
		var grip := _instance(lever, handle)
		grip.position = Vector3(at.x, at.y + 0.040, 0.316)
		add_child(grip)
	# The pipe in the wall ends higher than the cold valve: a short drop inside the wall joins them.
	var drop := CylinderMesh.new()
	drop.top_radius = 0.010
	drop.bottom_radius = 0.010
	drop.height = 0.11
	drop.radial_segments = 8
	drop.rings = 0
	st.append_from(drop, 0, Transform3D(Basis.IDENTITY, Vector3(9.95, 0.57, 0.255)))
	drop.height = 0.07
	st.append_from(drop, 0, Transform3D(Basis(Vector3.RIGHT, PI / 2), Vector3(9.95, 0.62, 0.222)))
	# The hot pipe ends level with its valve, further back in the wall.
	drop.height = 0.08
	st.append_from(drop, 0, Transform3D(Basis(Vector3.RIGHT, PI / 2), Vector3(10.01, 0.68, 0.227)))
	var metal := _material("hose.gdshader")
	metal.set_shader_parameter("braid", 0.0)
	add_child(_instance(st.commit(), metal))


static func _tube(c: Curve3D, r: float, steps: int, sides: int) -> ArrayMesh:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var length := c.get_baked_length()
	for i in steps + 1:
		var f := c.sample_baked_with_rotation(length * i / steps, true)
		for j in sides + 1:
			var out := f.basis.x * cos(TAU * j / sides) + f.basis.y * sin(TAU * j / sides)
			st.set_normal(out)
			st.set_uv(Vector2(float(j) / sides, length * i / steps))
			st.add_vertex(f.origin + out * r)
	for i in steps:
		for j in sides:
			var a := i * (sides + 1) + j
			for k: int in [a, a + sides + 1, a + 1, a + 1, a + sides + 1, a + sides + 2]:
				st.add_index(k)
	return st.commit()
