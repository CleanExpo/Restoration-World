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
const SPLIT := Vector3(9.915, 0.455, 0.36)

## Layers that soak: how high it climbs and how deep it sinks by the end, how dark, how soft an edge, how strong a tide
## line, and the highest point of a part that is worth drawing. Metres, for drawing only.
const SOAKS := {
	"lining": [0.36, 0.0, 0.16, 0.10, 0.07, 0.7],
	"frame": [0.20, 0.0, 0.60, 0.08, 0.0, 0.5],
	"wall_batts": [0.15, 0.0, 0.5, 0.06, 0.0, 0.5],
	"fitout": [0.15, 0.0, 0.22, 0.05, 0.0, 0.3],
	"floor": [0.02, 0.02, 0.45, 0.02, 0.0, 0.05],
	"slab": [0.01, 0.075, 0.5, 0.03, 0.0, 0.05],
}
## Parts of a layer that are left alone.
const SKIP := ["furniture-dining", "furniture-stools", "furniture-study", "fitout-bath", "fitout-laundry", "fitout-washer", "fitout-robe", "pods-all", "steel-mesh", "membrane-under", "slab-ribs"]

var story := 0.0
var trace := 0.0
var _house: Node3D
var _map: Image
var _materials: Array[ShaderMaterial] = []
var _film: ShaderMaterial
var _spray: ShaderMaterial
var _soaks: Array[MeshInstance3D] = []
var _caps := {}
var _cut := Vector4.INF


## Kitchen surfaces that soak; steel, stone and glass do not.
const SOFT := ["cabinet_paint", "cabinet_dark"]


## Lays the water over a see-through house that is already in the tree.
func setup(house: Node3D) -> void:
	name = "WaterStory"
	_house = house
	_map = (load(MAP) as Texture2D).get_image()
	for id: String in SOAKS:
		var made := _soak(id, false)
		var under := _soak(id, false)   # hard boards hide the water below them: only the trace shows it
		under.set_shader_parameter("darken", 0.0)
		for mi: MeshInstance3D in house.parts[id]:
			if not String(mi.name) in SKIP:
				_add_soak(mi, under if String(mi.name) == "floor-living" else made, float(SOAKS[id][5]))
		_caps[id] = _soak(id, true)
	_film = _material("film.gdshader")
	_sheet(Rect2(8.21, 0.25, 3.54, 2.80), 0.0088)
	_sheet(Rect2(5.17, 3.05, 6.58, 3.2), 0.0088)
	_sheet(Rect2(9.566, 0.27, 0.868, 0.54), 0.1172)
	_spray = _material("spray.gdshader")
	_drops()
	_hoses()
	set_time(0.0)


func _notification(what: int) -> void:
	if what != NOTIFICATION_PREDELETE:
		return
	for mi in _soaks:
		if is_instance_valid(mi):
			mi.free()
	_soaks.clear()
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
	_film.set_shader_parameter("stir", maxf(flow, 1.0 - smoothstep(TAP_OFF, SETTLED, story)))
	_film.set_shader_parameter("mopped", smoothstep(MOP.x, MOP.y, story))
	get_node("Spray").visible = flow > 0.0


## 0 = as the eye sees it, 1 = the water picked out in blue wherever it is.
func set_trace(amount: float) -> void:
	trace = clampf(amount, 0.0, 1.0)
	for m in _materials:
		m.set_shader_parameter("trace", trace)


## A computer looks along each reflection in the wet floor; a phone takes the room's ready-made reflection.
func set_quality(high: bool) -> void:
	_film.set_shader_parameter("look_steps", 44 if high else 0)


## True where the water ever gets to, on the floor under this point.
func reached(at: Vector3) -> bool:
	return _arrival(int(at.x / 12.0 * _map.get_width()), int(at.z / 10.0 * _map.get_height())) < DRY


## How many triangles the water adds: meshes once each, as the house's own audit counts them.
func triangles() -> int:
	var n := 0
	for mi: MeshInstance3D in _soaks + find_children("*", "MeshInstance3D", true, false):
		for s in mi.mesh.get_surface_count():
			var a := mi.mesh.surface_get_arrays(s)
			n += (a[Mesh.ARRAY_INDEX].size() if a[Mesh.ARRAY_INDEX] else a[Mesh.ARRAY_VERTEX].size()) / 3
	return n + (get_node("Spray") as MultiMeshInstance3D).multimesh.instance_count * 2


## The house can be cut, or cut somewhere else, at any time: the water follows it.
func _process(_delta: float) -> void:
	if _house == null:
		return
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
		if String(mi.name) == "fitout-kitchen" and not mi.get_surface_override_material(s).resource_name in SOFT:
			continue
		var a := mi.mesh.surface_get_arrays(s)
		var v: PackedVector3Array = a[Mesh.ARRAY_VERTEX]
		var nn: PackedVector3Array = a[Mesh.ARRAY_NORMAL]
		var index: PackedInt32Array = a[Mesh.ARRAY_INDEX]
		for t in range(0, index.size(), 3):
			var box := AABB(v[index[t]], Vector3.ZERO).expand(v[index[t + 1]]).expand(v[index[t + 2]])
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
func _sheet(area: Rect2, y: float) -> void:
	var q := PlaneMesh.new()
	q.size = area.size
	var mi := _instance(q, _film)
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
	mm.instance_count = 260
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
	var braid := _material("hose.gdshader")
	for way: Array in [
			[Vector3(9.95, 0.62, 0.275), Vector3(9.945, 0.60, 0.32), Vector3(9.925, 0.50, 0.345), Vector3(9.905, 0.45, 0.345), Vector3(9.89, 0.50, 0.345), Vector3(9.93, 0.70, 0.325), Vector3(9.99, 0.87, 0.32)],
			[Vector3(10.01, 0.68, 0.275), Vector3(10.015, 0.66, 0.32), Vector3(10.05, 0.56, 0.34), Vector3(10.08, 0.52, 0.34), Vector3(10.10, 0.57, 0.34), Vector3(10.06, 0.74, 0.325), Vector3(10.01, 0.87, 0.32)]]:
		var c := Curve3D.new()
		for i in way.size():
			var pull: Vector3 = (way[mini(i + 1, way.size() - 1)] - way[maxi(i - 1, 0)]) / 6.0
			c.add_point(way[i], -pull, pull)
		add_child(_instance(_tube(c, 0.0075, 16, 6), braid))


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
