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
var _past := PackedFloat32Array()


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


## {layer id: ArrayMesh} for a cut on (normal, distance). moved: {part name: [layer id, how far the part has moved]};
## a part left out is not cut.
func build(normal: Vector3, distance: float, moved: Dictionary) -> Dictionary:
	var u := normal.cross(Vector3.UP if absf(normal.y) < 0.6 else Vector3.BACK).normalized()
	var v := normal.cross(u)
	var tools := {}
	# Each part once, not each of its solids: the layer, the shift, and how far along the normal the plane is for that part.
	var part_of := []
	var past_part := PackedFloat32Array()
	for n: String in _solids.part_names:
		var part: Variant = moved.get(n)
		part_of.append(part)
		past_part.append(distance - normal.dot(part[1]) if part != null else INF)
	var size_along := normal.abs() * 0.5
	for s in _boxes.size():
		var h := s * 8
		var name_at := _solids.heads[h]
		var d := past_part[name_at]
		var box := _boxes[s]
		var mid := normal.dot(box.position + box.size * 0.5)
		if absf(d - mid) >= size_along.dot(box.size):
			continue
		var shapes := _shapes(h, normal, d, u, v)
		if shapes.is_empty():
			continue
		var part: Array = part_of[name_at]
		if not tools.has(part[0]):
			tools[part[0]] = [PackedVector3Array(), PackedColorArray(), PackedVector2Array()]
		var out: Array = tools[part[0]]
		var look: Array = RWHouseMaterials.cap(_solids.material_names[_solids.heads[h + 1]])
		var base := normal * (d + float(look[2])) + (part[1] as Vector3)
		for shape: PackedVector2Array in shapes:
			var verts := PackedVector3Array()
			if _solids.heads[h + 6] == 1:
				# A shape with no hollows is a fan from its first corner.
				var hub := base + u * shape[0].x + v * shape[0].y
				var last := base + u * shape[1].x + v * shape[1].y
				for i in range(2, shape.size()):
					var next := base + u * shape[i].x + v * shape[i].y
					verts.append(hub)
					verts.append(last)
					verts.append(next)
					last = next
			else:
				for i in Geometry2D.triangulate_polygon(shape):
					verts.append(base + u * shape[i].x + v * shape[i].y)
			var tint := PackedColorArray()
			tint.resize(verts.size())
			tint.fill(look[0])
			var kind := PackedVector2Array()
			kind.resize(verts.size())
			kind.fill(Vector2(look[1], 0))
			out[0].append_array(verts)
			out[1].append_array(tint)
			out[2].append_array(kind)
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
	# How far each point is past the plane, once per point: a solid has about five triangle corners for each point.
	var count := _solids.heads[h + 3]
	if _past.size() < count:
		_past.resize(count)
	for k in count:
		_past[k] = normal.dot(_points[first + k]) - d
	for t in range(c0, c0 + _solids.heads[h + 5], 3):
		var i0 := _corners[t]
		var i1 := _corners[t + 1]
		var i2 := _corners[t + 2]
		var up0 := _past[i0] > 0.0
		var up1 := _past[i1] > 0.0
		var up2 := _past[i2] > 0.0
		if up0 == up1 and up1 == up2:
			continue
		# One corner is alone on its side. The outline runs from the edge that comes down through the plane to the edge
		# that goes up, so both triangles that share an edge walk it the same way round.
		var one := i0
		var after := i1
		var before := i2
		var alone_up := up0
		if up0 == up2:
			one = i1
			after = i2
			before = i0
			alone_up = up1
		elif up0 == up1:
			one = i2
			after = i0
			before = i1
			alone_up = up2
		var a := _cross(first, one, after, u, v) if alone_up else _cross(first, before, one, u, v)
		var b := _cross(first, before, one, u, v) if alone_up else _cross(first, one, after, u, v)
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


## Where the edge between two points of a solid goes through the plane.
func _cross(first: int, i: int, k: int, u: Vector3, v: Vector3) -> Vector2:
	# Always from the low end, so the two triangles that share an edge give the same point.
	var lo := k if _past[i] > 0.0 else i
	var hi := i if _past[i] > 0.0 else k
	var at := _points[first + lo].lerp(_points[first + hi], _past[lo] / (_past[lo] - _past[hi]))
	return Vector2(u.dot(at), v.dot(at))
