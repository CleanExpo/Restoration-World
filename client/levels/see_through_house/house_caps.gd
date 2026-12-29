class_name RWHouseCaps
extends RefCounted
## Works out the faces that a cut through the see-through house opens: each closed solid that the plane crosses gives one
## flat shape. Drawing only.

const CAP_SHADER := preload("res://assets/see_through_house/house_cap.gdshader")
const DATA := "res://assets/see_through_house/house_solids.tres"

static var _material: ShaderMaterial

var _solids: RWHouseSolids
var _points: PackedVector3Array
var _corners: PackedInt32Array
var _boxes: Array[AABB] = []


func _init() -> void:
	_solids = load(DATA)
	_points = _solids.points.to_vector3_array()
	_corners = _solids.corners.to_int32_array()
	for i in range(0, _solids.heads.size(), 8):
		var first := _solids.heads[i + 2]
		var box := AABB(_points[first], Vector3.ZERO)
		for k in range(first + 1, first + _solids.heads[i + 3]):
			box = box.expand(_points[k])
		_boxes.append(box)
	if _material == null:
		_material = ShaderMaterial.new()
		_material.shader = CAP_SHADER


## {layer id: ArrayMesh} for a cut on (normal, distance). moved: {part name: [layer id, how far the part has moved]}.
func build(normal: Vector3, distance: float, moved: Dictionary) -> Dictionary:
	var u := normal.cross(Vector3.UP if absf(normal.y) < 0.6 else Vector3.BACK).normalized()
	var v := normal.cross(u)
	var tools := {}
	for s in _boxes.size():
		var h := s * 8
		var part: Variant = moved.get(_solids.part_names[_solids.heads[h]])
		if part == null:
			continue
		var by: Vector3 = part[1]
		var d := distance - normal.dot(by)
		var box := _boxes[s]
		var mid := normal.dot(box.get_center())
		var half := normal.abs().dot(box.size) * 0.5
		if d <= mid - half or d >= mid + half:
			continue
		var shapes := _shapes(h, normal, d, u, v)
		if shapes.is_empty():
			continue
		if not tools.has(part[0]):
			tools[part[0]] = [PackedVector3Array(), PackedColorArray(), PackedVector2Array()]
		var out: Array = tools[part[0]]
		var look: Array = RWHouseMaterials.cap(_solids.material_names[_solids.heads[h + 1]])
		var base := normal * (d + float(look[2])) + by
		for shape: PackedVector2Array in shapes:
			for i in Geometry2D.triangulate_polygon(shape):
				out[0].append(base + u * shape[i].x + v * shape[i].y)
				out[1].append(look[0])
				out[2].append(Vector2(look[1], 0))
	var meshes := {}
	for id: String in tools:
		var a := []
		a.resize(Mesh.ARRAY_MAX)
		var n := PackedVector3Array()
		n.resize(tools[id][0].size())
		n.fill(normal)
		a[Mesh.ARRAY_VERTEX] = tools[id][0]
		a[Mesh.ARRAY_NORMAL] = n
		a[Mesh.ARRAY_COLOR] = tools[id][1]
		a[Mesh.ARRAY_TEX_UV] = tools[id][2]
		var m := ArrayMesh.new()
		m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
		m.surface_set_material(0, _material)
		meshes[id] = m
	return meshes


## The outlines where one solid meets the plane, in the plane's own two directions.
func _shapes(h: int, normal: Vector3, d: float, u: Vector3, v: Vector3) -> Array:
	var first := _solids.heads[h + 2]
	var c0 := _solids.heads[h + 4]
	var starts := {}
	var hull := PackedVector2Array()
	var simple := _solids.heads[h + 6] == 1
	for t in range(c0, c0 + _solids.heads[h + 5], 3):
		var p := [_points[first + _corners[t]], _points[first + _corners[t + 1]], _points[first + _corners[t + 2]]]
		var above := [normal.dot(p[0]) > d, normal.dot(p[1]) > d, normal.dot(p[2]) > d]
		if above[0] == above[1] and above[1] == above[2]:
			continue
		var a := Vector2.ZERO
		var b := Vector2.ZERO
		for e in 3:
			var q: Vector3 = p[e]
			var r: Vector3 = p[(e + 1) % 3]
			if above[e] == above[(e + 1) % 3]:
				continue
			# Always from the low end, so the two triangles that share an edge give the same point.
			var lo := r if above[e] else q
			var hi := q if above[e] else r
			var at := lo.lerp(hi, (d - normal.dot(lo)) / normal.dot(hi - lo))
			if above[e]:
				a = Vector2(u.dot(at), v.dot(at))
			else:
				b = Vector2(u.dot(at), v.dot(at))
		if simple:
			hull.append(a)
			hull.append(b)
		elif a.distance_squared_to(b) > 1e-12:
			var from := a.snappedf(0.00005)
			if not starts.has(from):
				starts[from] = []
			starts[from].append(b)
	if simple:
		hull = Geometry2D.convex_hull(hull)
		if hull.size() > 1:
			hull.remove_at(hull.size() - 1)
		return [hull] if hull.size() > 2 else []
	# Walk the edges into closed outlines. Two pieces of a solid can meet at a point: an outline is taken off the walk as soon
	# as the walk comes back to a point it has passed.
	var out := []
	while not starts.is_empty():
		var keys := [starts.keys()[0]]
		var walk := PackedVector2Array([keys[0]])
		while starts.has(keys[-1]):
			var from: Vector2 = keys[-1]
			var next: Vector2 = starts[from].pop_back()
			if starts[from].is_empty():
				starts.erase(from)
			var key := next.snappedf(0.00005)
			var seen := keys.find(key)
			keys.append(key)
			walk.append(next)
			if seen >= 0:
				if keys.size() - seen > 3:
					out.append(walk.slice(seen + 1))
				keys.resize(seen + 1)
				walk.resize(seen + 1)
	return out
