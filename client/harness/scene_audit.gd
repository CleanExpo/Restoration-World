extends SceneTree
## Scene audit for the L1 home base (UNI-2953). Run:
##   <godot console exe> --headless --path client --script res://harness/scene_audit.gd [-- --control]
## Walks the geometry RWHomeBase.build_world() produces (no service, no scene tree needed) and checks every mesh:
##   - it comes from an audited kit or equipment .glb (a primitive or any other mesh is a placeholder and fails, ACC-1b);
##   - it has geometry (a .glb whose binary chunk was lost has none; review A2 note 4);
##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else;
##   - kit pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2 note 3);
##   - the five area anchors and their labels exist;
##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
##     Phase 5 inventory totals deferred to L1.
## `--control` plants single defects and fails unless each raises its own named finding.
## Exit 0 = pass, 1 = a check failed, 2 = could not run.

const SCENE := "res://levels/l1_home_base/home_base.tscn"
const BUDGET := 150000
const UV_TOL := 0.002

var fails: Array[String] = []


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _init() -> void:
	if not ResourceLoader.exists(SCENE):
		printerr("scene missing: ", SCENE)
		quit(2)
		return
	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
	var world := scene.build_world()
	var triangles := audit(world, "home base")
	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
	world.free()
	if "--control" in OS.get_cmdline_user_args():
		_controls(scene)
	scene.free()
	if fails.is_empty():
		print("SCENE AUDIT: PASS")
		quit(0)
	else:
		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)


## Audits one built world. Returns the on-screen triangle total.
func audit(world: Node, label: String) -> int:
	var total := 0
	var meshes: Array = RWHomeBase._meshes(world, [])
	if meshes.is_empty():
		_fail("%s: no meshes" % label)
	for mi: MeshInstance3D in meshes:
		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
		if mi.mesh == null:
			_fail("%s: no mesh" % where)
			continue
		var src := String(mi.mesh.resource_path).get_slice("::", 0)
		var file := src.get_file()
		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
			continue
		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
		if mi.mesh.get_surface_count() == 0:
			_fail("%s: %s has no geometry" % [where, file])
			continue
		for s in mi.mesh.get_surface_count():
			var mat := mi.get_surface_override_material(s)
			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
			elif mat.resource_path != want:
				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
			var arrays := mi.mesh.surface_get_arrays(s)
			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
			if verts.is_empty():
				_fail("%s: %s surface %d has no vertices" % [where, file, s])
				continue
			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
			if src.begins_with(RWHomeBase.KIT):
				_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
	for id in RWTypes.AREAID_ALL:
		if world.find_child("area_" + id, true, false) == null:
			_fail("%s: area %s missing" % [label, id])
		if world.find_child("label_" + id, true, false) == null:
			_fail("%s: label for area %s missing" % [label, id])
	if total >= BUDGET:
		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
	return total


## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
func _check_uv(arrays: Array, where: String) -> void:
	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	if uvs.size() != verts.size():
		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
		return
	var n := idx.size() if not idx.is_empty() else verts.size()
	for t in range(0, n - 2, 3):
		for e in 3:
			var a := idx[t + e] if not idx.is_empty() else t + e
			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
			var metres := verts[a].distance_to(verts[b])
			var uv := uvs[a].distance_to(uvs[b])
			if absf(metres - uv) > UV_TOL:
				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
				return


func _control(label: String, world: Node, needle: String) -> void:
	var before := fails.size()
	audit(world, "<control: %s>" % label)
	var found := false
	for i in range(before, fails.size()):
		if fails[i].contains(needle):
			found = true
	fails.resize(before)
	world.free()
	if found:
		print("control %s: caught" % label)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])


func _first(world: Node, file: String) -> MeshInstance3D:
	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
			return mi
	return null


func _controls(scene: RWHomeBase) -> void:
	var w := scene.build_world()
	var before := fails.size()
	audit(w, "<control: untouched world>")
	if fails.size() != before:
		_fail("control baseline: the untouched world produced findings")
	w.free()

	w = scene.build_world()
	var cube := MeshInstance3D.new()
	cube.mesh = BoxMesh.new()
	w.add_child(cube)
	_control("placeholder cube", w, "not from the audited kit")

	w = scene.build_world()
	var floor := _first(w, "floor_2x2.glb")
	floor.set_surface_override_material(0, load(RWHomeBase.MATERIALS["wall"]))
	_control("floor with the wall material", w, "wrong material")

	w = scene.build_world()
	_first(w, "wall_2.glb").set_surface_override_material(0, StandardMaterial3D.new())
	_control("unaudited material on a wall", w, "not an audited material")

	w = scene.build_world()
	_first(w, "corner_post.glb").set_surface_override_material(0, null)
	_control("no material on a post", w, "not an audited material")

	w = scene.build_world()
	w.find_child("area_office", true, false).free()
	_control("office anchor removed", w, "area office missing")

	w = scene.build_world()
	var post := _first(w, "corner_post.glb")
	var empty := ArrayMesh.new()
	empty.take_over_path(post.mesh.resource_path)
	post.mesh = empty
	_control("kit mesh with no geometry", w, "has no geometry")

	# UV scale regression inside a kit mesh (review A2 note 3): the same arrays with UVs at half scale.
	w = scene.build_world()
	var arrays := _first(w, "wall_2.glb").mesh.surface_get_arrays(0)
	var scaled := PackedVector2Array()
	for uv in arrays[Mesh.ARRAY_TEX_UV]:
		scaled.append(uv * 0.5)
	arrays[Mesh.ARRAY_TEX_UV] = scaled
	var before2 := fails.size()
	_check_uv(arrays, "<control: UVs at half scale>")
	var hit := false
	for i in range(before2, fails.size()):
		if fails[i].contains("not in metres"):
			hit = true
	fails.resize(before2)
	w.free()
	if hit:
		print("control UVs at half scale: caught")
	else:
		_fail("control not caught: UVs at half scale")
