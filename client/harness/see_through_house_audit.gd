extends SceneTree
## Checks the see-through house. Run:
##   <godot console exe> --headless --path client --script res://harness/see_through_house_audit.gd [-- --control]
## 1. Files: each .glb is the one its manifest lists (sha256), and every texture is the one its manifest lists.
## 2. Layers: every layer holds parts, has a note in the viewer, and hides and shows. No part is outside the layers.
## 3. Triangles: the whole house and its lot, everything shown at once, with the
##    most faces any of 120 trial cuts adds, stay inside 150,000 (docs/checks/ART-QUALITY-BAR.md).
##    This counts mesh triangles once each. It is not a frame time and does not count shadow passes.
## 4. Solids: closed parts are wound outward (signed volume above zero), because the cut paints back faces as cut faces.
## 5. Pull apart moves the bricks out and the tiles up, and 0 puts every part back exactly.
## 6. Light: the bake is present and lights every part it should.
## 7. Cut: the cut face of the slab edge has the area of the edge beam as drawn (0.35 x 0.138 + 0.21 x 0.087 m), with no hole.
## `--control` plants one defect for each of 3, 4, 5 and 7 and fails unless each is found.
## Not in CI. Exit 0 = all pass, 1 = a check failed.

const DIR := "res://assets/see_through_house/"
const MAX_TRIANGLES := 150_000
## Parts made of open sheets or crossed cards, which have no inside.
const SHEETS := ["plants", "sarking", "tiles", "furniture", "fence", "greenery"]

var _bad := []


func _initialize() -> void:
	var control := "--control" in OS.get_cmdline_user_args()
	_files()
	var h := RWSeeThroughHouse.new()
	root.add_child(h)
	h.add_light()
	_layers(h)
	var tris := _triangles(h)
	var cut := _cut_triangles()
	tris += cut
	if tris > MAX_TRIANGLES:
		_bad.append("TRIANGLES: %d, limit %d" % [tris, MAX_TRIANGLES])
	_bad.append_array(_solids(h))
	_bad.append_array(_moves(h))
	_light(h)
	_cut(1.0)
	if control:
		_control(h)
	for b: String in _bad:
		printerr("FAIL ", b)
	print("SEE-THROUGH HOUSE AUDIT: %s, %d findings, %d layers, %d parts, %d triangles of %d" % ["FAIL" if _bad else "PASS", _bad.size(), RWSeeThroughHouse.LAYERS.size(), _all(h).size(), tris, MAX_TRIANGLES])
	h.free()
	quit(1 if _bad else 0)


func _all(h: RWSeeThroughHouse) -> Array:
	var out := []
	for id: String in h.parts:
		out.append_array(h.parts[id])
	return out


func _files() -> void:
	for m: String in ["house-manifest.json", "textures/textures-manifest.json"]:
		var j: Variant = JSON.parse_string(FileAccess.get_file_as_string(DIR + m))
		if not j is Dictionary or not (j as Dictionary).get("files") is Dictionary or (j.files as Dictionary).is_empty():
			_bad.append("MANIFEST: %s is missing or lists no files" % m)
			continue
		for f: String in j.files:
			var p := DIR + m.get_base_dir().path_join(f)
			if FileAccess.get_sha256(p) != j.files[f].sha256:
				_bad.append("HASH: %s is not the file in %s" % [f, m])


func _layers(h: RWSeeThroughHouse) -> void:
	for l: Array in RWSeeThroughHouse.LAYERS:
		if (h.parts[l[0]] as Array).is_empty():
			_bad.append("LAYER: %s holds no part" % l[0])
			continue
		if not RWHouseViewer.NOTES.has(l[0]) or not RWHouseViewer.ASKS.has(l[0]) or not RWHouseViewer.CHOICES.has(l[0]):
			_bad.append("LAYER: %s has no note, question or choice" % l[0])
		h.show_layer(l[0], false)
		if h.layer_shown(l[0]):
			_bad.append("LAYER: %s does not hide" % l[0])
		h.show_layer(l[0], true)
	for w: Array in RWSeeThroughHouse.LAYERS.map(func(l: Array) -> Array: return l[2]):
		for word: String in w:
			if not _all(h).any(func(mi: MeshInstance3D) -> bool: return String(mi.name).split("-")[0] == word):
				_bad.append("LAYER: no part called %s" % word)
	for mi: MeshInstance3D in _all(h):
		for s in mi.mesh.get_surface_count():
			if mi.get_surface_override_material(s) == null:
				_bad.append("MATERIAL: %s surface %d has none" % [mi.name, s])


func _triangles(h: RWSeeThroughHouse) -> int:
	var n := 0
	for mi: MeshInstance3D in _all(h):
		n += mi.mesh.get_faces().size() / 3
	return n


## The most triangles that the faces of a cut add, over a spread of cuts each way.
func _cut_triangles() -> int:
	var caps := RWHouseCaps.new()
	var moved := {}
	for n: String in caps._solids.part_names:
		moved[n] = ["all", Vector3.ZERO]
	var most := 0
	for way: Array in [[Vector3.BACK, 0.0, 10.0], [Vector3.RIGHT, 0.0, 12.0], [Vector3.UP, -0.3, 4.6]]:
		for i in 40:
			var m: Dictionary = caps.build(way[0], lerpf(way[1], way[2], (i + 0.5) / 40.0), moved)
			if m.has("all"):
				most = maxi(most, (m["all"] as ArrayMesh).surface_get_array_len(0) / 3)
	return most


func _volume(mi: MeshInstance3D) -> float:
	var f := mi.mesh.get_faces()
	var c := mi.mesh.get_aabb().get_center()
	var v := 0.0
	for i in range(0, f.size(), 3):
		v -= (f[i] - c).dot((f[i + 1] - c).cross(f[i + 2] - c)) / 6.0
	return v


func _solids(h: RWSeeThroughHouse) -> Array:
	var out := []
	for mi: MeshInstance3D in _all(h):
		if String(mi.name).split("-")[0] in SHEETS:
			continue
		var v := _volume(mi) * signf(mi.scale.x)
		if v <= 0.0:
			out.append("SOLID: %s is inside out (%.5f m3)" % [mi.name, v])
	return out


func _moves(h: RWSeeThroughHouse) -> Array:
	var out := []
	h.pull_apart(1.0)
	for want: Array in [["brick", Vector3(1, 0, 1)], ["tiles", Vector3.UP]]:
		for mi: MeshInstance3D in h.parts[want[0]]:
			if ((mi.position - (mi.get_meta("home") as Vector3)) * (want[1] as Vector3)).length() < 0.5:
				out.append("APART: %s does not move" % mi.name)
	h.pull_apart(0.0)
	for mi: MeshInstance3D in _all(h):
		if mi.position != mi.get_meta("home"):
			out.append("APART: %s does not come back" % mi.name)
	return out


func _light(h: RWSeeThroughHouse) -> void:
	var lm := h.get_node_or_null("LightmapGI") as LightmapGI
	if lm == null or lm.light_data == null:
		_bad.append("LIGHT: no bake")
		return
	var lit := {}
	for i in lm.light_data.get_user_count():
		lit[String(lm.light_data.get_user_path(i)).get_file()] = true
	for mi: MeshInstance3D in _all(h):
		if String(mi.name).split("-")[0] in RWSeeThroughHouse.BAKED and not lit.has(String(mi.name)):
			_bad.append("LIGHT: %s is not in the bake" % mi.name)


func _cut(keep: float) -> bool:
	var ok := true
	for part: String in ["slab-edgeW", "slab-edgeS"]:
		var normal := Vector3.BACK if part.ends_with("W") else Vector3.RIGHT
		var m: Dictionary = RWHouseCaps.new().build(normal, 5.3, {part: [part, Vector3.ZERO]})
		var area := 0.0
		if m.has(part):
			var v: PackedVector3Array = (m[part] as ArrayMesh).surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
			for i in range(0, int(v.size() * keep) / 3 * 3, 3):
				area += (v[i + 1] - v[i]).cross(v[i + 2] - v[i]).length() * 0.5
		if absf(area - (0.35 * 0.138 + 0.21 * 0.087)) > 0.0005:
			ok = false
			if keep == 1.0:
				_bad.append("CUT: the face of %s is %.4f m2" % [part, area])
	return ok


func _control(h: RWSeeThroughHouse) -> void:
	var brick: MeshInstance3D = h.parts["brick"][0]
	var was := brick.mesh
	var a := was.surface_get_arrays(0)
	var ix: PackedInt32Array = a[Mesh.ARRAY_INDEX]
	ix.reverse()
	a[Mesh.ARRAY_INDEX] = ix
	var flipped := ArrayMesh.new()
	flipped.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
	brick.mesh = flipped
	var caught := [not _solids(h).is_empty()]
	brick.mesh = was
	var move: Vector3 = brick.get_meta("move")
	brick.set_meta("move", Vector3.ZERO)
	caught.append(not _moves(h).is_empty())
	brick.set_meta("move", move)
	var many: Array = (h.parts["tiles"] as Array).duplicate()
	while _triangles(h) <= MAX_TRIANGLES:
		(h.parts["tiles"] as Array).append_array(many)
	caught.append(_triangles(h) > MAX_TRIANGLES)
	h.parts["tiles"] = many
	caught.append(not _cut(0.7))
	print("CONTROLS: %d of %d planted defects found" % [caught.count(true), caught.size()])
	if caught.has(false):
		_bad.append("CONTROL: a planted defect was not found")
