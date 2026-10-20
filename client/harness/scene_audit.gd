extends SceneTree
## Scene audit for the L1 home base (UNI-2953). Run:
##   <godot console exe> --headless --path client --script res://harness/scene_audit.gd [-- --control]
## Walks the geometry RWHomeBase.build_world() produces (no service, no scene tree needed) and checks every mesh:
##   - it comes from an audited kit or equipment .glb (a primitive or any other mesh is a placeholder and fails, ACC-1b), and its
##     geometry is byte-identical to a surface of that file loaded from disk, so a mesh that merely carries an audited resource
##     path is still a placeholder (review L1 round 1, finding 3);
##   - nothing else renders in its place: no material_override or material_overlay on the instance (round 1, finding 2);
##   - nothing else renders at all: any VisualInstance3D in the world other than a MeshInstance3D or a Label3D (CSG shapes,
##     MultiMesh instances, particles, sprites, decals) fails, because the audit cannot read its geometry or material and
##     the triangle count would miss it (review L1 round 3, finding 1);
##   - the instance is not scaled, so metre UVs stay metres on screen (round 1, note 12);
##   - it has geometry (a .glb whose binary chunk was lost has none; review A2 note 4);
##   - every kit surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), and every
##     equipment surface the material for its role, read from the surface name in the .glb on disk (ROLE_MATERIALS, R6);
##     every material home_base.gd maps a kind or role to, and every material a surface carries, must be in the material
##     audit's own inventory (MATERIALS and UNTEXTURED in material_audit.gd; R6 review round 2, finding 1);
##     nothing else, and the attached material equals the file parsed from disk property by property, so a material that
##     merely took over the audited path (take_over_path) is refused (review L1 round 2, finding 1);
##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
##     note 3; equipment since R2);
##   - equipment is at real size: each placed equipment mesh, as Godot loaded it, is within the tolerance of the real
##     class size in assets/equipment/real-dimensions.json on every axis (R2; a second reader beside check_kit.py);
##   - the five area anchors and their labels exist;
##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
##     Phase 5 inventory totals deferred to L1;
##   - demo slice item 7a: a window's frame and glass take RWClaimSite.WINDOW_ROLES by surface name; furniture is a glTF
##     listed in props-manifest.json (CC0, every listed file's sha256 equals the file on disk), its geometry equals the
##     file, and it draws only its own glTF material, whose textures are listed files (no metre-UV or real-size rule);
##   - the camera cutaway in every view hides the ceiling, gable ends and roof outside ROOFED_VIEWS, the area labels
##     inside them, and nothing else.
## `--control` plants single defects and fails unless each raises its own named finding.
## Exit 0 = pass, 1 = a check failed, 2 = could not run.

const SCENE := "res://levels/l1_home_base/home_base.tscn"
const BUDGET := 150000
const UV_TOL := 0.002
const REAL := "res://assets/equipment/real-dimensions.json"
## The material audit's own inventory, independent of home_base.gd, so a mapping cannot name the material it is then
## checked against (R6 review round 2, finding 1).
const MaterialAudit := preload("res://harness/material_audit.gd")

var fails: Array[String] = []
## file name -> {sha256 of a surface's arrays: that surface's name (its role, R6)}, loaded from the audited .glb files
## themselves (the reference).
var _reference := {}
## Real class sizes of the equipment (R2), read once from REAL.
var _real := {}
## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
var _disk := {}
const PROPS_MANIFEST := "res://assets/props/props-manifest.json"
## Every file props-manifest.json lists, as a res:// path: the only textures a furniture material may sample.
var _listed := {}
## The full res:// path of every listed glTF home_base.gd places: a furniture mesh is accepted only from one of these
## (release review of 9770a9f, P1-UNLISTED-GLTF-BASENAME-BYPASS: a listed basename under an unlisted folder passed).
var _furniture_paths := {}
## Where the item 7a pieces must stand, written here and not read from home_base.gd, so a piece deleted from its lists
## is missed (release review of 9770a9f, P1-L1-ROOF-COMPLETENESS and P1-L1-WINDOW-COMPLETENESS). [file, x, z, rotation].
const REQUIRED_PIECES := [
	["wall_window_2.glb", 3, 6, 0], ["wall_window_2.glb", 7, 6, 0], ["wall_window_2.glb", 0, 1, 90], ["wall_window_2.glb", 0, 3, 90], ["wall_window_2.glb", 8, 3, 90],
	["window_2.glb", 3, 6, 0], ["window_2.glb", 7, 6, 0], ["window_2.glb", 0, 1, 90], ["window_2.glb", 0, 3, 90], ["window_2.glb", 8, 3, 90],
	["roof_gable_2.glb", 1, 3, 90], ["roof_gable_2.glb", 3, 3, 90], ["roof_gable_2.glb", 5, 3, 90], ["roof_gable_2.glb", 7, 3, 90],
	["gable_end_6.glb", 0, 3, 90], ["gable_end_6.glb", 8, 3, 90],
	["ceiling_2x2.glb", 1, 1, 0], ["ceiling_2x2.glb", 3, 1, 0], ["ceiling_2x2.glb", 5, 1, 0], ["ceiling_2x2.glb", 7, 1, 0],
	["ceiling_2x2.glb", 1, 3, 0], ["ceiling_2x2.glb", 3, 3, 0], ["ceiling_2x2.glb", 5, 3, 0], ["ceiling_2x2.glb", 7, 3, 0],
	["ceiling_2x2.glb", 1, 5, 0], ["ceiling_2x2.glb", 3, 5, 0], ["ceiling_2x2.glb", 5, 5, 0], ["ceiling_2x2.glb", 7, 5, 0],
	["ground_200.glb", 9, 4, 0],
]
## The approved furniture, by its full path under the props folder, where it stands and its turn, written here and not
## read from home_base.gd FURNITURE (release review of 899a09d, P1-L1-FURNITURE-COMPLETENESS: the sofa could go).
const REQUIRED_FURNITURE := [
	["modern_wooden_cabinet/modern_wooden_cabinet_1k.gltf", 2.6, 0.35, 0],
	["mid_century_lounge_chair/mid_century_lounge_chair_1k.gltf", 1.0, 1.3, 45],
	["coffee_table_round_01/coffee_table_round_01_1k.gltf", 2.0, 2.3, 0],
	["side_table_01/side_table_01_1k.gltf", 0.4, 2.0, 90],
	["Sofa_01/Sofa_01_1k.gltf", 3.0, 4.5, 0],
]
## The kit files the camera cutaway takes away, by the file a piece draws and not by the kind the level writes on it, so
## a roof sheet labelled as a wall is still a roof (release review of 899a09d, P1-L1-ROOF-CUTAWAY-METADATA). The claim
## audit uses this list too.
const CUTAWAY_FILES := {"ceiling_2x2.glb": "ceiling", "gable_end_6.glb": "gable", "roof_gable_2.glb": "roof"}


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _init() -> void:
	if not ResourceLoader.exists(SCENE):
		printerr("scene missing: ", SCENE)
		quit(2)
		return
	var manifest: Variant = JSON.parse_string(FileAccess.get_file_as_string(PROPS_MANIFEST))
	if typeof(manifest) != TYPE_DICTIONARY or typeof(manifest.get("models")) != TYPE_ARRAY:
		printerr("props manifest missing or malformed: ", PROPS_MANIFEST)
		quit(2)
		return
	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
	_check_manifest(manifest, RWHomeBase.FURNITURE, "props-manifest.json")
	_load_reference()
	_check_mappings(RWHomeBase.MATERIALS, RWHomeBase.ROLE_MATERIALS, "home_base.gd")
	var world := scene.build_world()
	var triangles := audit(world, "home base")
	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
	world.free()
	for view in RWHomeBase.ROOFED_VIEWS:
		if not RWHomeBase.VIEWS.has(view):
			_fail("home_base.gd: roofed view %s is not a camera view" % view)
	for view in RWHomeBase.VIEWS:
		var cut := scene.build_world()
		RWHomeBase.apply_cutaway(cut, view)
		check_cutaway(cut, view, "cutaway")
		cut.free()
	print("SCENE AUDIT: cutaway checked in %d camera views" % RWHomeBase.VIEWS.size())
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
	for node: Node in _visuals(world, []):
		if not (node is MeshInstance3D or node is Label3D):
			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.get_path() if node.is_inside_tree() else node.name, node.get_class()])
	for mi: MeshInstance3D in meshes:
		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
		if mi.mesh == null:
			_fail("%s: no mesh" % where)
			continue
		if mi.material_override != null or mi.material_overlay != null:
			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
		var scale := _world_basis(mi, world).get_scale()
		if not scale.is_equal_approx(Vector3.ONE):
			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
		var src := String(mi.mesh.resource_path).get_slice("::", 0)
		var file := src.get_file()
		if _furniture_paths.has(src):
			total += _audit_furniture(mi, file, where)
			continue
		# The full path of an audited file, not a folder prefix and a basename (release review of dad8532,
		# P1-L1-UNLISTED-KIT-PATH: res://assets/kit/unlisted/roof_gable_2.glb passed).
		if not (RWHomeBase.KIND.has(file) and src == (RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT) + file):
			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
			continue
		if RWHomeBase.KIND[file] == "equipment":
			_check_size(mi.mesh, file, where)
		if mi.mesh.get_surface_count() == 0:
			_fail("%s: %s has no geometry" % [where, file])
			continue
		for s in mi.mesh.get_surface_count():
			var mat := mi.get_surface_override_material(s)
			var h := _arrays_hash(mi.mesh, s)
			var want := _want(file, h)
			if mat == null or not _audited().has(mat.resource_path):
				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
			elif want != "" and mat.resource_path != want:
				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
			elif mat.next_pass != null:
				_fail("%s: %s surface %d material %s has a next_pass; extra render passes are not audited" % [where, file, s, mat.resource_path])
			elif not _same_material(mat, _from_disk(mat.resource_path)):
				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, mat.resource_path])
			var arrays := mi.mesh.surface_get_arrays(s)
			if not (_reference.get(file, {}) as Dictionary).has(h):
				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
			if verts.is_empty():
				_fail("%s: %s surface %d has no vertices" % [where, file, s])
				continue
			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
	_check_yard(meshes, label)
	_check_required(world, label)
	for id in RWTypes.AREAID_ALL:
		if world.find_child("area_" + id, true, false) == null:
			_fail("%s: area %s missing" % [label, id])
		if world.find_child("label_" + id, true, false) == null:
			_fail("%s: label for area %s missing" % [label, id])
	if total >= BUDGET:
		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
	return total


## R5, on the built scene (review R5 rounds 1 and 2): only meshes that are visible through every parent count as drawn.
## Every vehicle-area floor cell is drawn; a van is drawn and its drawn outline (mesh bounds through every parent
## transform) lies inside the vehicle area's floor; at least APRON_MIN distinct cells outside the five areas carry a
## drawn floor slab (slabs stacked on one cell count once).
const APRON_MIN := 40
## Cull mask of every camera the client makes: no client code changes cull_mask, so it is Godot's default (all 20 layers).
## The controls check that a new Camera3D still has this mask.
const CAMERA_MASK := 0xFFFFF


func _check_yard(meshes: Array, label: String) -> void:
	var lo := Vector2(INF, INF)
	var hi := Vector2(-INF, -INF)
	var taken := {}
	for id in RWHomeBase.AREAS:
		for cell in RWHomeBase.AREAS[id]["floors"]:
			taken[Vector2i(cell[0], cell[1])] = true
			if id == "vehicle-area":
				lo = Vector2(minf(lo.x, cell[0] - 1), minf(lo.y, cell[1] - 1))
				hi = Vector2(maxf(hi.x, cell[0] + 1), maxf(hi.y, cell[1] + 1))
	var vans := 0
	var apron := {}
	var vehicle_drawn := {}
	for mi: MeshInstance3D in meshes:
		if mi.mesh == null or not _drawn(mi):
			continue
		var file := String(mi.mesh.resource_path).get_slice("::", 0).get_file()
		var box := _world_xform(mi) * mi.mesh.get_aabb()
		if file == "van.glb":
			vans += 1
			if box.position.x < lo.x - 0.001 or box.position.z < lo.y - 0.001 or box.end.x > hi.x + 0.001 or box.end.z > hi.y + 0.001:
				_fail("%s: van drawn at x %.3f..%.3f, z %.3f..%.3f is not inside the vehicle area x %.1f..%.1f, z %.1f..%.1f" % [
					label, box.position.x, box.end.x, box.position.z, box.end.z, lo.x, hi.x, lo.y, hi.y])
		elif file == "floor_2x2.glb":
			var c := box.get_center()
			var cell := Vector2i(roundi(c.x), roundi(c.z))
			if not taken.has(cell):
				apron[cell] = true
			else:
				vehicle_drawn[cell] = true
	for cell in RWHomeBase.AREAS["vehicle-area"]["floors"]:
		if not vehicle_drawn.has(Vector2i(cell[0], cell[1])):
			_fail("%s: vehicle area floor cell %s is not drawn" % [label, cell])
	if vans == 0:
		_fail("%s: no van is drawn" % label)
	if apron.size() < APRON_MIN:
		_fail("%s: apron has %d drawn cells outside the areas, need %d" % [label, apron.size(), APRON_MIN])


## Drawn means visible through every Node3D up to the root (Godot does not render a hidden node or its children), and on
## at least one render layer the cameras show (review R5 round 3: a mesh with layers 0 renders through no camera).
static func _drawn(node: Node) -> bool:
	if node is VisualInstance3D and ((node as VisualInstance3D).layers & CAMERA_MASK) == 0:
		return false
	var n := node
	while n != null:
		if n is Node3D and not (n as Node3D).visible:
			return false
		n = n.get_parent()
	return true


## The node's full transform up to the root (the World root is not in a scene tree, so the parents are walked by hand).
static func _world_xform(node: Node3D) -> Transform3D:
	var t := node.transform
	var p := node.get_parent()
	while p != null:
		if p is Node3D:
			t = (p as Node3D).transform * t
		p = p.get_parent()
	return t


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


## Real size: the mesh's bounding box, as Godot loaded it, against the recorded real class size on every axis.
func _check_size(mesh: Mesh, file: String, where: String) -> void:
	if _real.is_empty():
		var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(REAL))
		if typeof(parsed) != TYPE_DICTIONARY:
			_fail("%s: cannot read %s" % [where, REAL])
			return
		_real = parsed
	var want: Variant = (_real.get("pieces", {}) as Dictionary).get(file)
	if typeof(want) != TYPE_DICTIONARY:
		_fail("%s: no real size recorded for %s" % [where, file])
		return
	var size := mesh.get_aabb().size
	var tol: float = _real.get("tolerance", 0.1)
	for i in 3:
		var ref: float = want["size_m"][i]
		if absf(size[i] - ref) > tol * ref:
			_fail("%s: %s %s size %.3f m is not within %d%% of the real %.3f m" % [where, file, "xyz"[i], size[i], int(tol * 100), ref])


## Loads every audited .glb from disk and records the hash of each surface's arrays.
func _load_reference() -> void:
	for file in RWHomeBase.KIND:
		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
		var hashes := {}
		var piece: Node = (load(dir + file) as PackedScene).instantiate()
		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
			for s in mi.mesh.get_surface_count():
				hashes[_arrays_hash(mi.mesh, s)] = mi.mesh.surface_get_name(s)
		piece.free()
		_reference[file] = hashes
	for f in RWHomeBase.FURNITURE:
		var hashes := {}
		var furn: Node = (load(RWClaimSite.PROPS_DIR + f[0]) as PackedScene).instantiate()
		for mi: MeshInstance3D in RWHomeBase._meshes(furn, []):
			for s in mi.mesh.get_surface_count():
				hashes[_arrays_hash(mi.mesh, s)] = mi.mesh.surface_get_name(s)
		furn.free()
		_reference[String(f[0]).get_file()] = hashes


## The material a surface must carry: a kit piece takes its kind's material; an equipment surface takes the material for
## the role its geometry has in the file on disk (R6), a window surface the material for its name (item 7a). "" means the
## geometry is not in the file (the geometry check fails). A role home_base.gd does not map returns a name no material
## has, so the surface fails as the wrong material (R6 review round 1, note 2).
func _want(file: String, h: String) -> String:
	if not RWHomeBase.KIND[file] in ["equipment", "window"]:
		return RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
	var role: String = (_reference.get(file, {}) as Dictionary).get(h, "")
	if role == "":
		return ""
	if RWHomeBase.KIND[file] == "window":
		return RWClaimSite.WINDOW_ROLES.get(role, "<no material for window surface %s>" % role)
	return RWHomeBase.ROLE_MATERIALS.get(role, "<no material for role %s>" % role)


## A furniture mesh (item 7a): geometry equal to its listed glTF on disk, and only its own glTF material, whose textures are
## files props-manifest.json lists. Returns its triangles.
func _audit_furniture(mi: MeshInstance3D, file: String, where: String) -> int:
	var total := 0
	if mi.mesh.get_surface_count() == 0:
		_fail("%s: %s has no geometry" % [where, file])
	for s in mi.mesh.get_surface_count():
		if not (_reference[file] as Dictionary).has(_arrays_hash(mi.mesh, s)):
			_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
		if mi.get_surface_override_material(s) != null:
			_fail("%s: %s surface %d has an override material; furniture draws its own glTF material" % [where, file, s])
		var mat := mi.mesh.surface_get_material(s) as BaseMaterial3D
		if mat == null:
			_fail("%s: %s surface %d has no material of its own" % [where, file, s])
		else:
			if mat.next_pass != null:
				_fail("%s: %s surface %d material has a next_pass; extra render passes are not audited" % [where, file, s])
			for p in mat.get_property_list():
				var tex: Variant = mat.get(p["name"])
				if tex is Texture2D and not _listed.has((tex as Texture2D).resource_path):
					_fail("%s: %s surface %d samples %s, which props-manifest.json does not list" % [where, file, s, (tex as Texture2D).resource_path])
		var arrays := mi.mesh.surface_get_arrays(s)
		var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
		total += (idx.size() if not idx.is_empty() else verts.size()) / 3
	return total


## The props manifest against the files on disk (as the claim audit): every model is CC0, every listed file is there with
## the sha256 the manifest records, and every furniture glTF home_base.gd places is a listed model.
func _check_manifest(manifest: Dictionary, furniture: Array, label: String) -> void:
	var models := {}
	for m in manifest.get("models", []):
		models[String(m.get("gltf", ""))] = true
		if String(m.get("licence", "")) != "CC0 1.0":
			_fail("%s: %s licence is %s, not CC0 1.0" % [label, m.get("asset", "?"), m.get("licence", "<none>")])
		for f in m.get("files", []):
			var path: String = RWClaimSite.PROPS_DIR + String(f.get("file", ""))
			_listed[path] = true
			if not FileAccess.file_exists(path):
				_fail("%s: %s is listed but not on disk" % [label, path])
			elif FileAccess.get_sha256(path) != String(f.get("sha256", "")):
				_fail("%s: %s sha256 %s differs from the manifest" % [label, path, FileAccess.get_sha256(path)])
	for f in furniture:
		if not models.has(String(f[0])):
			_fail("%s: furniture %s is not listed in props-manifest.json" % [label, f[0]])
		else:
			_furniture_paths[RWClaimSite.PROPS_DIR + String(f[0])] = true


## Every piece in REQUIRED_PIECES stands in the built world: a direct child of the World root whose meshes come from
## that file, at that place and turn. Counted per place, so one remaining roof sheet does not stand for four.
func _check_required(world: Node, label: String) -> void:
	var placed := {}
	for piece in world.get_children():
		if not piece is Node3D:
			continue
		var meshes: Array = RWHomeBase._meshes(piece, [])
		if meshes.is_empty() or (meshes[0] as MeshInstance3D).mesh == null:
			continue
		var src := String((meshes[0] as MeshInstance3D).mesh.resource_path).get_slice("::", 0)
		var p := piece as Node3D
		# To the centimetre, not the metre (release review of 0aa6ab3, P1-L1-WINDOW-POSITION-ROUNDED: x 3.49 passed for 3).
		placed["%s@%.2f,%.2f,%d" % [src, p.position.x, p.position.z, roundi(p.rotation_degrees.y)]] = true
	for r in REQUIRED_PIECES:
		var key := "%s@%.2f,%.2f,%d" % [RWHomeBase.KIT + r[0], float(r[1]), float(r[2]), r[3]]
		if not placed.has(key):
			_fail("%s: required piece %s at x %d, z %d, turned %d is missing" % [label, r[0], r[1], r[2], r[3]])
	for f in REQUIRED_FURNITURE:
		var key := "%s@%.2f,%.2f,%d" % [RWClaimSite.PROPS_DIR + f[0], f[1], f[2], f[3]]
		if not placed.has(key):
			_fail("%s: required furniture %s at x %.2f, z %.2f, turned %d is missing" % [label, f[0], f[1], f[2], f[3]])


## The camera cutaway for one view (item 7a): the ceiling, gable ends and roof are hidden exactly in the views outside
## ROOFED_VIEWS, the area labels exactly in ROOFED_VIEWS, and nothing else is hidden. Each cutaway kind must be present.
## A piece is a cutaway piece by the file it draws (CUTAWAY_FILES), not by its kind metadata.
func check_cutaway(world: Node3D, view: String, label: String) -> void:
	var roofed := view in RWHomeBase.ROOFED_VIEWS
	var seen := {}
	for node in world.get_children():
		var shown := (node as Node3D).visible
		var want := true
		var cut_kind := cutaway_kind(node)
		if cut_kind == MIXED:
			_fail("%s: %s mixes cutaway and other meshes; the cutaway cannot show one and hide the other" % [label, node.name])
			continue
		if cut_kind != "":
			want = roofed
			seen[cut_kind] = true
		elif node is Label3D:
			want = not roofed
		if shown != want:
			_fail("%s: %s is %s in view %s; the cutaway %s it" % [label, node.name, "shown" if shown else "hidden", view,
				"shows" if want else "hides"])
	for kind in RWHomeBase.CUTAWAY_KINDS:
		if not seen.has(kind):
			_fail("%s: no %s piece in view %s" % [label, kind, view])


## The cutaway kind of a piece by the kit file of every mesh under it, "" for a piece the cutaway leaves alone, or MIXED
## when its meshes disagree (release review of dad8532, P1-L1-CUTAWAY-FIRST-MESH-BYPASS: a roof mesh second in a wall
## piece stayed shown).
const MIXED := "mixed"
static func cutaway_kind(node: Node) -> String:
	var kinds := {}
	for mi: MeshInstance3D in RWHomeBase._meshes(node, []):
		var src := String(mi.mesh.resource_path).get_slice("::", 0) if mi.mesh else ""
		kinds[CUTAWAY_FILES.get(src.get_file(), "")] = true
	if kinds.size() > 1:
		return MIXED
	return kinds.keys()[0] if kinds.size() == 1 else ""


## The materials the material audit checks (material_audit.gd MATERIALS and UNTEXTURED).
static func _audited() -> Array:
	return MaterialAudit.MATERIALS.keys() + MaterialAudit.UNTEXTURED


## Every material home_base.gd maps a kind or a role to must be one the material audit checks (R6 review round 2,
## finding 1).
func _check_mappings(kinds: Dictionary, roles: Dictionary, label: String) -> void:
	for k in kinds:
		if not _audited().has(kinds[k]):
			_fail("%s: kind %s maps to %s, which the material audit does not check" % [label, k, kinds[k]])
	for r in roles:
		if not _audited().has(roles[r]):
			_fail("%s: role %s maps to %s, which the material audit does not check" % [label, r, roles[r]])
	for r in RWClaimSite.WINDOW_ROLES:
		if not _audited().has(RWClaimSite.WINDOW_ROLES[r]):
			_fail("claim_site.gd: window surface %s maps to %s, which the material audit does not check" % [r, RWClaimSite.WINDOW_ROLES[r]])


## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
## (review L1 round 3, note 6).
static func _arrays_hash(mesh: Mesh, s: int) -> String:
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(var_to_bytes([mesh.surface_get_primitive_type(s), mesh.surface_get_arrays(s)]))
	return ctx.finish().hex_encode()


## Every node that draws, whatever its class.
static func _visuals(node: Node, out: Array) -> Array:
	if node is VisualInstance3D:
		out.append(node)
	for child in node.get_children():
		_visuals(child, out)
	return out


## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
func _from_disk(path: String) -> Material:
	if not _disk.has(path):
		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
	return _disk[path]


## Same class and every stored property equal (resources compared by their path).
static func _same_material(a: Material, b: Material) -> bool:
	if a == null or b == null or a.get_class() != b.get_class():
		return false
	for prop in b.get_property_list():
		var name: String = prop.name
		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
			continue
		if _comparable(a.get(name)) != _comparable(b.get(name)):
			return false
	return true


static func _comparable(v: Variant) -> Variant:
	if v is Resource:
		return (v as Resource).resource_path
	return v


## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
## scene tree, so this walks the parents by hand.
static func _world_basis(node: Node3D, _world: Node) -> Basis:
	var basis := node.transform.basis
	var p := node.get_parent()
	while p != null:
		if p is Node3D:
			basis = (p as Node3D).transform.basis * basis
		p = p.get_parent()
	return basis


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


func _cutaway_control(label: String, world: Node3D, view: String, needle: String) -> void:
	var before := fails.size()
	check_cutaway(world, view, "<control: %s>" % label)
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


## The index of the surface whose name in the .glb is `role` (R6). A missing role is itself a finding.
func _surface_with_role(mi: MeshInstance3D, file: String, role: String) -> int:
	for s in mi.mesh.get_surface_count():
		if mi.mesh.surface_get_name(s) == role:
			return s
	_fail("control setup: %s has no surface named %s" % [file, role])
	return 0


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

	# Renderers that are not MeshInstance3D escaped the mesh walk entirely (round 3, finding 1).
	w = scene.build_world()
	w.add_child(CSGBox3D.new())
	_control("CSG box in the world", w, "cannot check")

	w = scene.build_world()
	var mmi := MultiMeshInstance3D.new()
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.mesh = BoxMesh.new()
	mm.instance_count = 1
	mmi.multimesh = mm
	w.add_child(mmi)
	_control("MultiMesh of boxes in the world", w, "cannot check")

	# The audited floor arrays drawn as lines instead of triangles (round 3, note 6).
	w = scene.build_world()
	var lines := MeshInstance3D.new()
	var lm := ArrayMesh.new()
	lm.add_surface_from_arrays(Mesh.PRIMITIVE_LINES, _first(w, "floor_2x2.glb").mesh.surface_get_arrays(0))
	lm.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::lines")
	lines.mesh = lm
	lines.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
	w.add_child(lines)
	_control("audited floor arrays drawn as lines", w, "does not match the audited file")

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
	_first(w, "floor_2x2.glb").material_override = StandardMaterial3D.new()
	_control("material_override on a floor", w, "material_override")

	# A procedural mesh with the floor material and an unused resource path under the audited file (round 1, finding 3).
	w = scene.build_world()
	var forged := MeshInstance3D.new()
	var am := ArrayMesh.new()
	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, BoxMesh.new().get_mesh_arrays())
	am.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::forged")
	forged.mesh = am
	forged.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
	w.add_child(forged)
	_control("procedural mesh carrying an audited path", w, "does not match the audited file")

	w = scene.build_world()
	_first(w, "floor_2x2.glb").scale = Vector3(2, 2, 2)
	_control("kit instance scaled by two", w, "is scaled")

	w = scene.build_world()
	w.scale = Vector3(2, 2, 2)
	_control("World root scaled by two", w, "is scaled")

	# A ShaderMaterial that takes over the audited floor path (round 2, finding 1). take_over_path replaces the
	# cached material, so the cache entry is reloaded from disk right after, before the next control builds a world.
	w = scene.build_world()
	var real_floor: Material = load(RWHomeBase.MATERIALS["floor"])
	var forged_mat := ShaderMaterial.new()
	forged_mat.take_over_path(RWHomeBase.MATERIALS["floor"])
	_first(w, "floor_2x2.glb").set_surface_override_material(0, forged_mat)
	_control("ShaderMaterial that took over the audited floor path", w, "does not equal the audited material on disk")
	# Give the path back to the original object, so later worlds load the real floor (round 4, note 6), and prove it.
	real_floor.take_over_path(RWHomeBase.MATERIALS["floor"])
	w = scene.build_world()
	var clean_from := fails.size()
	audit(w, "<control aftermath: untouched world after the path takeover>")
	w.free()
	if fails.size() != clean_from:
		_fail("control aftermath: the path takeover leaked into later worlds")

	# An extra pass on the role material the scene draws (R6 review round 1, finding 1); cleared again before the next
	# world, and the aftermath proves it.
	var trim: Material = load(RWHomeBase.ROLE_MATERIALS["trim"])
	trim.next_pass = ShaderMaterial.new()
	_control("ShaderMaterial in the trim next_pass", scene.build_world(), "has a next_pass")
	trim.next_pass = null
	w = scene.build_world()
	clean_from = fails.size()
	audit(w, "<control aftermath: untouched world after the next_pass control>")
	w.free()
	if fails.size() != clean_from:
		_fail("control aftermath: the next_pass control leaked into later worlds")

	w = scene.build_world()
	w.find_child("area_office", true, false).free()
	_control("office anchor removed", w, "area office missing")

	w = scene.build_world()
	var post := _first(w, "corner_post.glb")
	var post_real: Mesh = post.mesh
	var post_path: String = post.mesh.resource_path
	var empty := ArrayMesh.new()
	empty.take_over_path(post_path)
	post.mesh = empty
	_control("kit mesh with no geometry", w, "has no geometry")
	post_real.take_over_path(post_path)  # give the path back (review R2 round 2, note 8)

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

	# R2: equipment carries metre UVs too. A dehumidifier mesh with half-scale UVs, under the audited path, must be
	# refused by the audit itself; the real mesh gets its path back afterwards so nothing leaks into later controls.
	w = scene.build_world()
	var dh := _first(w, "dehumidifier.glb")
	var dh_path: String = dh.mesh.resource_path
	var dh_real: Mesh = dh.mesh
	var fake := ArrayMesh.new()
	for s in dh_real.get_surface_count():
		var a := dh_real.surface_get_arrays(s)
		var half := PackedVector2Array()
		for uv in a[Mesh.ARRAY_TEX_UV]:
			half.append(uv * 0.5)
		a[Mesh.ARRAY_TEX_UV] = half
		fake.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
	fake.take_over_path(dh_path)
	dh.mesh = fake
	for s in fake.get_surface_count():
		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
	_control("equipment UVs at half scale", w, "not in metres")
	dh_real.take_over_path(dh_path)

	# R2 round 1: a dehumidifier at half size with half-size UVs keeps metre UVs, so only the real-size check can see it.
	w = scene.build_world()
	dh = _first(w, "dehumidifier.glb")
	dh_real = dh.mesh
	var small := ArrayMesh.new()
	for s in dh_real.get_surface_count():
		var a := dh_real.surface_get_arrays(s)
		var verts := PackedVector3Array()
		for v in a[Mesh.ARRAY_VERTEX]:
			verts.append(v * 0.5)
		var uvs := PackedVector2Array()
		for uv in a[Mesh.ARRAY_TEX_UV]:
			uvs.append(uv * 0.5)
		a[Mesh.ARRAY_VERTEX] = verts
		a[Mesh.ARRAY_TEX_UV] = uvs
		small.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
	small.take_over_path(dh_path)
	dh.mesh = small
	for s in small.get_surface_count():
		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
	_control("equipment at half size with metre UVs", w, "is not within")
	dh_real.take_over_path(dh_path)

	# R6: each equipment surface takes the material for its role; an audited material on the wrong role is refused.
	w = scene.build_world()
	var dh_body := _first(w, "dehumidifier.glb")
	dh_body.set_surface_override_material(_surface_with_role(dh_body, "dehumidifier.glb", "trim"), load(RWHomeBase.ROLE_MATERIALS["paint"]))
	_control("dehumidifier trim painted with body paint", w, "has the wrong material")

	w = scene.build_world()
	var van_body := _first(w, "van.glb")
	van_body.set_surface_override_material(_surface_with_role(van_body, "van.glb", "glass"), load(RWHomeBase.ROLE_MATERIALS["trim"]))
	_control("van glass painted as trim", w, "has the wrong material")

	# A role the file names but home_base.gd does not map must not leave the surface free to take any audited material
	# (R6 review round 1, note 2). The reference entry is renamed in memory and put back after the control.
	w = scene.build_world()
	var van_glass := _first(w, "van.glb")
	var glass_hash := _arrays_hash(van_glass.mesh, _surface_with_role(van_glass, "van.glb", "glass"))
	_reference["van.glb"][glass_hash] = "chrome"
	_control("van glass under a role home_base.gd does not map", w, "no material for role chrome")
	_reference["van.glb"][glass_hash] = "glass"

	# A role mapped to a material outside the material audit's inventory (R6 review round 2, finding 1, the reviewer's
	# case): white_paint mapped to a ShaderMaterial outside assets/materials.
	var roles := RWHomeBase.ROLE_MATERIALS.duplicate()
	roles["white_paint"] = "res://harness/white_paint_shader.tres"
	var before_map := fails.size()
	_check_mappings(RWHomeBase.MATERIALS, roles, "<control: white_paint mapped to an unaudited ShaderMaterial>")
	var map_found := false
	for i in range(before_map, fails.size()):
		if fails[i].contains("role white_paint maps to res://harness/white_paint_shader.tres"):
			map_found = true
	fails.resize(before_map)
	if map_found:
		print("control white_paint mapped to an unaudited ShaderMaterial: caught")
	else:
		_fail("control not caught: white_paint mapped to an unaudited ShaderMaterial")

	# R5 round 1, finding 1: the van and the apron must be drawn, and the van must stay inside the vehicle area.
	w = scene.build_world()
	var van := _first(w, "van.glb")
	van.get_parent().remove_child(van)
	van.free()
	_control("van not drawn", w, "no van is drawn")

	w = scene.build_world()
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and (c.x < -0.5 or c.x > 16.5 or c.z > 6.5 or c.z < -0.5):
			mi.get_parent().remove_child(mi)
			mi.free()
	_control("apron not drawn", w, "apron has")

	w = scene.build_world()
	(_first(w, "van.glb").get_parent() as Node3D).position.x += 1.6
	_control("van front past the vehicle area", w, "is not inside the vehicle area")

	# R5 round 2, finding 1: a hidden mesh, or a mesh under a hidden parent, is not drawn.
	w = scene.build_world()
	_first(w, "van.glb").visible = false
	_control("van mesh hidden", w, "no van is drawn")

	w = scene.build_world()
	(_first(w, "van.glb").get_parent() as Node3D).visible = false
	_control("van parent hidden", w, "no van is drawn")

	w = scene.build_world()
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and (c.x < -0.5 or c.x > 16.5 or c.z > 6.5 or c.z < -0.5):
			(mi.get_parent() as Node3D).visible = false
	_control("apron hidden", w, "apron has")

	# R5 round 3, finding 1: a mesh on no render layer the cameras show is not drawn.
	var cam := Camera3D.new()
	if cam.cull_mask != CAMERA_MASK:
		_fail("control: Camera3D default cull_mask is %d, scene audit assumes %d" % [cam.cull_mask, CAMERA_MASK])
	cam.free()

	w = scene.build_world()
	_first(w, "van.glb").layers = 0
	_control("van on no render layer", w, "no van is drawn")

	w = scene.build_world()
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and (c.x < -0.5 or c.x > 16.5 or c.z > 6.5 or c.z < -0.5):
			mi.layers = 0
	_control("apron on no render layer", w, "apron has")

	# R5 round 2, note 5: slabs stacked on one cell count once; the vehicle-area floor itself must be drawn.
	w = scene.build_world()
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and (c.x < -0.5 or c.x > 16.5 or c.z > 6.5 or c.z < -0.5):
			(mi.get_parent() as Node3D).position = Vector3(-1, 0, -1)
	_control("apron stacked on one cell", w, "apron has")

	w = scene.build_world()
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and c.x > 8.5 and c.x < 15.5 and c.z > 0.5 and c.z < 3.5:
			mi.get_parent().remove_child(mi)
			mi.free()
	_control("vehicle area floor removed", w, "vehicle area floor cell")

	# Item 7a: windows, furniture and the cutaway.
	w = scene.build_world()
	var win := _first(w, "window_2.glb")
	win.set_surface_override_material(_surface_with_role(win, "window_2.glb", "glass"), load(RWClaimSite.WINDOW_ROLES["frame"]))
	_control("window glass painted as the frame", w, "has the wrong material")
	w = scene.build_world()
	var furn := RWHomeBase._meshes(w.get_node("furn_0"), [])[0] as MeshInstance3D
	furn.set_surface_override_material(0, load(RWHomeBase.MATERIALS["wall"]))
	_control("furniture with an override material", w, "furniture draws its own glTF material")
	var manifest: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(PROPS_MANIFEST))
	var before_listed := fails.size()
	_check_manifest(manifest, RWHomeBase.FURNITURE + [["unlisted_chair/unlisted_chair_1k.gltf", 1.0, 1.0, 0]], "<control: unlisted furniture>")
	var listed_found := false
	for i in range(before_listed, fails.size()):
		if fails[i].contains("unlisted_chair/unlisted_chair_1k.gltf is not listed"):
			listed_found = true
	fails.resize(before_listed)
	if listed_found:
		print("control unlisted furniture: caught")
	else:
		_fail("control not caught: unlisted furniture")
	w = scene.build_world()
	RWHomeBase.apply_cutaway(w, "wide")
	for node in w.get_children():
		if String(node.get_meta("kind", "")) == "roof":
			(node as Node3D).visible = true
			break
	_cutaway_control("roof shown in the overhead wide view", w, "wide", "is shown in view wide")
	w = scene.build_world()
	RWHomeBase.apply_cutaway(w, "exterior")
	(w.get_node("label_office") as Node3D).visible = true
	_cutaway_control("area label shown in the roofed exterior view", w, "exterior", "label_office is shown in view exterior")
	w = scene.build_world()
	for node in w.get_children():
		if String(node.get_meta("kind", "")) == "roof":
			w.remove_child(node)
			node.free()
	RWHomeBase.apply_cutaway(w, "exterior")
	_cutaway_control("roof removed", w, "exterior", "no roof piece")

	# Release review of 9770a9f: a partly deleted roof or window set, and a listed basename under an unlisted folder.
	w = scene.build_world()
	var sheets := 0
	for node in w.get_children():
		if String(node.get_meta("kind", "")) == "roof" and sheets < 3:
			w.remove_child(node)
			node.free()
			sheets += 1
	_control("three of four roof sheets removed", w, "required piece roof_gable_2.glb")
	w = scene.build_world()
	var panes := 0
	for node in w.get_children():
		if String(node.get_meta("kind", "")) == "window" and panes < 4:
			w.remove_child(node)
			node.free()
			panes += 1
	_control("four of five windows removed", w, "required piece window_2.glb")
	w = scene.build_world()
	var cabinet := RWHomeBase._meshes(w.get_node("furn_0"), [])[0] as MeshInstance3D
	var copy := MeshInstance3D.new()
	var moved := cabinet.mesh.duplicate() as Mesh
	moved.take_over_path(RWClaimSite.PROPS_DIR + "unlisted/modern_wooden_cabinet_1k.gltf::ArrayMesh_1")
	copy.mesh = moved
	w.add_child(copy)
	_control("listed furniture basename under an unlisted folder", w, "is not from the audited kit")

	# Release review of 899a09d: the sofa gone from the world, and a roof sheet that says it is a wall.
	w = scene.build_world()
	var sofa := w.get_node("furn_4")
	w.remove_child(sofa)
	sofa.free()
	_control("sofa removed", w, "required furniture Sofa_01/Sofa_01_1k.gltf")
	w = scene.build_world()
	for node in w.get_children():
		if cutaway_kind(node) == "roof":
			node.set_meta("kind", "wall")
			break
	RWHomeBase.apply_cutaway(w, "wide")
	_cutaway_control("roof sheet labelled as a wall", w, "wide", "is shown in view wide")

	# Release review of dad8532: a roof mesh second inside a wall piece, and a roof mesh from an unlisted kit subfolder.
	w = scene.build_world()
	var wall_piece := _first(w, "wall_2.glb").get_parent()
	wall_piece.add_child(_first(w, "roof_gable_2.glb").duplicate())
	RWHomeBase.apply_cutaway(w, "wide")
	_cutaway_control("roof mesh second inside a wall piece", w, "wide", "mixes cutaway and other meshes")
	w = scene.build_world()
	var roof_mi := _first(w, "roof_gable_2.glb")
	var roof_copy := roof_mi.duplicate() as MeshInstance3D
	var roof_moved := roof_mi.mesh.duplicate() as Mesh
	roof_moved.take_over_path(RWHomeBase.KIT + "unlisted/roof_gable_2.glb::ArrayMesh_0")
	roof_copy.mesh = roof_moved
	roof_mi.get_parent().add_child(roof_copy)
	_control("roof mesh from an unlisted kit subfolder", w, "is not from the audited kit")

	# Release review of 0aa6ab3: a window 0.49 m off its wall opening.
	w = scene.build_world()
	var win_piece: Node = _first(w, "window_2.glb")
	while win_piece.get_parent() != w:
		win_piece = win_piece.get_parent()
	(win_piece as Node3D).position.x += 0.49
	_control("window 0.49 m off its opening", w, "required piece window_2.glb")

	# After every control: an untouched world must be clean again, so no control leaked into the next (R2 round 2, note 8).
	w = scene.build_world()
	var before_end := fails.size()
	audit(w, "<control aftermath: untouched world after all controls>")
	w.free()
	if fails.size() != before_end:
		_fail("control aftermath: a control leaked into later worlds")
	else:
		print("control aftermath after all controls: clean")
