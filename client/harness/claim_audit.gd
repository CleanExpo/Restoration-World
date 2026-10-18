extends SceneTree
## Claim-site audit for L2 (docs/checks/L2-exact-checks.md). Run:
##   <godot console exe> --headless --path client --script res://harness/claim_audit.gd [-- --control]
## Builds RWClaimSite.build_world(), draws each zone state the service can send with RWClaimSite.apply_zones() (no
## service, no scene tree needed), and checks the result the way the scene audit checks the home base:
##   - nothing draws except MeshInstance3D and Label3D;
##   - every mesh is from an audited kit .glb, its geometry hash matches a surface of that file loaded from disk, and the
##     piece carries the file claim_site.gd declares for it;
##   - no material_override or material_overlay, no scale, metre UVs, triangles under the 150,000 budget;
##   - every surface carries the material claim_site.gd declares for the piece's kind, wet while the service says the
##     piece's zone is below 100% dried and dry otherwise (the audit works out wet or dry from the zones it sent, not from
##     the scene); that material is in the material audit's inventory, has no next_pass, and equals the file on disk;
##   - one zone label per service zone id (RWTypes.ZONEID_ALL), showing exactly the values of the zone it was sent.
## `--control` plants single defects and fails unless each raises its own named finding.
## Exit 0 = pass, 1 = a check failed, 2 = could not run.

const BUDGET := 150000
const UV_TOL := 0.002
const SceneAudit := preload("res://harness/scene_audit.gd")
## Zone values the service holds (scenario.ts newClaim and OUTCOMES): wet area per zone, and the drying progress after
## each outcome. Written here, not read from claim_site.gd, so the scene cannot set its own answer.
const WET_AREA := {"laundry-floor": 100, "lounge-carpet": 45, "lounge-wall": 30}
const LABELS := {"laundry-floor": "Laundry floor tiles", "lounge-carpet": "Lounge carpet by the doorway", "lounge-wall": "Lounge wall behind the laundry"}
const STATES := {
	"on-site": [0, 0, 0],
	"dry-in-place": [100, 100, 100],
	"lift-and-dry": [100, 100, 100],
	"replace-flooring": [100, 100, 40],
	"power-on-shortcut": [0, 0, 0],
}

var fails: Array[String] = []
## file name -> {sha256 of a surface's arrays: true}, from the audited .glb files on disk.
var _reference := {}
var _disk := {}


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _init() -> void:
	for file in _files():
		if not ResourceLoader.exists(RWClaimSite.KIT + file):
			printerr("kit file missing: ", file)
			quit(2)
			return
	_load_reference()
	_check_mappings()
	var triangles := 0
	for state in STATES:
		var zones := zones_for(STATES[state])
		var world := RWClaimSite.build_world()
		RWClaimSite.apply_zones(world, zones)
		triangles = audit(world, zones, "claim site, " + state)
		world.free()
	var bare := RWClaimSite.build_world()
	RWClaimSite.apply_zones(bare, [])
	audit(bare, [], "claim site, no claim")
	bare.free()
	print("CLAIM AUDIT: %d zone states, %d triangles on screen (budget %d)" % [STATES.size() + 1, triangles, BUDGET])
	if "--control" in OS.get_cmdline_user_args():
		_controls()
	if fails.is_empty():
		print("CLAIM AUDIT: PASS")
		quit(0)
	else:
		print("CLAIM AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)


## The zones the service sends for one drying-progress row, in RWTypes.ZONEID_ALL order.
static func zones_for(progress: Array) -> Array:
	var zones := []
	for i in RWTypes.ZONEID_ALL.size():
		var id: String = RWTypes.ZONEID_ALL[i]
		zones.append({"id": id, "label": LABELS[id], "wetAreaPercent": WET_AREA[id], "dryingProgressPercent": progress[i]})
	return zones


## Audits one drawn world against the zones it was sent. Returns the on-screen triangle total.
func audit(world: Node3D, zones: Array, label: String) -> int:
	var progress := {}
	for z in zones:
		progress[z["id"]] = int(z["dryingProgressPercent"])
	for node: Node in SceneAudit._visuals(world, []):
		if not (node is MeshInstance3D or node is Label3D):
			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.name, node.get_class()])
	var total := 0
	var meshes: Array = RWHomeBase._meshes(world, [])
	if meshes.is_empty():
		_fail("%s: no meshes" % label)
	for mi: MeshInstance3D in meshes:
		var where := "%s: %s" % [label, _piece(mi).name if _piece(mi) else mi.name]
		if mi.mesh == null:
			_fail("%s: no mesh" % where)
			continue
		if mi.material_override != null or mi.material_overlay != null:
			_fail("%s: material_override or material_overlay is set; only the audited surface materials may render" % where)
		var scale := SceneAudit._world_basis(mi, world).get_scale()
		if not scale.is_equal_approx(Vector3.ONE):
			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
		var src := String(mi.mesh.resource_path).get_slice("::", 0)
		var file := src.get_file()
		var declared := _declared(mi)
		if not (src.begins_with(RWClaimSite.KIT) and _reference.has(file)):
			_fail("%s: mesh %s is not from the audited kit files (placeholder?)" % [where, mi.mesh.resource_path])
			continue
		if declared.is_empty():
			_fail("%s: mesh %s is not part of a piece claim_site.gd declares" % [where, file])
			continue
		if file != declared["file"]:
			_fail("%s: carries %s, claim_site.gd declares %s" % [where, file, declared["file"]])
		var zone: String = declared["zone"]
		var wet: bool = zone != "" and progress.has(zone) and progress[zone] < 100
		var want: String = RWClaimSite.MATERIALS[declared["kind"]]["wet" if wet else "dry"]
		if mi.mesh.get_surface_count() == 0:
			_fail("%s: %s has no geometry" % [where, file])
			continue
		for s in mi.mesh.get_surface_count():
			var mat := mi.get_surface_override_material(s)
			if mat == null or not SceneAudit._audited().has(mat.resource_path):
				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
			elif mat.resource_path != want:
				_fail("%s: %s surface %d has %s, zone %s is %s so it must be %s" % [where, file, s, mat.resource_path, zone, "wet" if wet else "dry", want])
			elif mat.next_pass != null:
				_fail("%s: %s surface %d material has a next_pass; extra render passes are not audited" % [where, file, s])
			elif not SceneAudit._same_material(mat, _from_disk(mat.resource_path)):
				_fail("%s: %s surface %d material does not equal the audited material on disk at %s" % [where, file, s, mat.resource_path])
			if not (_reference[file] as Dictionary).has(SceneAudit._arrays_hash(mi.mesh, s)):
				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
			var arrays := mi.mesh.surface_get_arrays(s)
			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
	var by_id := {}
	for z in zones:
		by_id[z["id"]] = z
	for id in RWTypes.ZONEID_ALL:
		var lbl := world.get_node_or_null("zone_" + id) as Label3D
		if lbl == null:
			_fail("%s: label for zone %s missing" % [label, id])
			continue
		var text := ""
		if by_id.has(id):
			var z: Dictionary = by_id[id]
			text = "%s\nwet area %d%% | dried %d%%" % [z["label"], z["wetAreaPercent"], z["dryingProgressPercent"]]
		if lbl.text != text:
			_fail("%s: label for zone %s shows %s, the service sent %s" % [label, id, JSON.stringify(lbl.text), JSON.stringify(text)])
	if total >= BUDGET:
		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
	return total


## The piece node a mesh belongs to: the direct child of the World root it sits under.
static func _piece(mi: Node) -> Node:
	var n := mi
	while n.get_parent() != null and n.get_parent().get_parent() != null:
		n = n.get_parent()
	return n if n.get_parent() != null else null


## What claim_site.gd declares for the piece a mesh sits under, by the piece's name: piece_<i> is PIECES[i], yard_* is
## a yard slab. {} if the mesh is under no declared piece.
static func _declared(mi: Node) -> Dictionary:
	var piece := _piece(mi)
	if piece == null:
		return {}
	var pname := String(piece.name)
	if pname.begins_with("yard_"):
		return {"file": "floor_2x2.glb", "kind": "yard", "zone": ""}
	if pname.begins_with("piece_") and pname.trim_prefix("piece_").is_valid_int():
		var i := pname.trim_prefix("piece_").to_int()
		if i >= 0 and i < RWClaimSite.PIECES.size():
			var p: Array = RWClaimSite.PIECES[i]
			return {"file": p[0], "kind": p[4], "zone": p[5]}
	return {}


static func _files() -> Array:
	var out := []
	for p in RWClaimSite.PIECES:
		if not out.has(p[0]):
			out.append(p[0])
	return out


func _load_reference() -> void:
	for file in _files():
		var hashes := {}
		var piece: Node = (load(RWClaimSite.KIT + file) as PackedScene).instantiate()
		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
			for s in mi.mesh.get_surface_count():
				hashes[SceneAudit._arrays_hash(mi.mesh, s)] = true
		piece.free()
		_reference[file] = hashes


## Every material claim_site.gd maps a kind to must be one the material audit checks.
func _check_mappings() -> void:
	for kind in RWClaimSite.MATERIALS:
		for look in RWClaimSite.MATERIALS[kind]:
			var path: String = RWClaimSite.MATERIALS[kind][look]
			if not SceneAudit._audited().has(path):
				_fail("claim_site.gd: kind %s %s maps to %s, which the material audit does not check" % [kind, look, path])


func _from_disk(path: String) -> Material:
	if not _disk.has(path):
		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
	return _disk[path]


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
			if absf(verts[a].distance_to(verts[b]) - uvs[a].distance_to(uvs[b])) > UV_TOL:
				_fail("%s: UV edge length differs from the metre length (UVs not in metres)" % where)
				return


func _control(label: String, world: Node3D, zones: Array, needle: String) -> void:
	var before := fails.size()
	audit(world, zones, "<control: %s>" % label)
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


func _drawn(progress: Array) -> Array:
	var zones := zones_for(progress)
	var w := RWClaimSite.build_world()
	RWClaimSite.apply_zones(w, zones)
	return [w, zones]


func _zone_piece(w: Node3D, zone: String) -> MeshInstance3D:
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		if _declared(mi).get("zone", "") == zone:
			return mi
	return null


func _controls() -> void:
	var d := _drawn(STATES["on-site"])
	var before := fails.size()
	audit(d[0], d[1], "<control: untouched world>")
	if fails.size() != before:
		_fail("control baseline: the untouched world produced findings")
	d[0].free()

	d = _drawn(STATES["on-site"])
	var cube := MeshInstance3D.new()
	cube.mesh = BoxMesh.new()
	d[0].add_child(cube)
	_control("primitive mesh in the world", d[0], d[1], "not from the audited kit")

	d = _drawn(STATES["on-site"])
	_zone_piece(d[0], "laundry-floor").set_surface_override_material(0, StandardMaterial3D.new())
	_control("unaudited material on the laundry floor", d[0], d[1], "not an audited material")

	# The service says the lounge wall is 100% dried (dry-in-place); the scene draws it wet.
	d = _drawn(STATES["dry-in-place"])
	_zone_piece(d[0], "lounge-wall").set_surface_override_material(0, load(RWClaimSite.MATERIALS["wall"]["wet"]))
	_control("dry zone drawn wet", d[0], d[1], "zone lounge-wall is dry")

	# The service says the lounge wall is 40% dried (replace-flooring); the scene draws it dry.
	d = _drawn(STATES["replace-flooring"])
	_zone_piece(d[0], "lounge-wall").set_surface_override_material(0, load(RWClaimSite.MATERIALS["wall"]["dry"]))
	_control("wet zone drawn dry", d[0], d[1], "zone lounge-wall is wet")

	d = _drawn(STATES["on-site"])
	d[0].get_node("zone_lounge-carpet").free()
	_control("lounge carpet zone label removed", d[0], d[1], "label for zone lounge-carpet missing")

	d = _drawn(STATES["on-site"])
	(d[0].get_node("zone_laundry-floor") as Label3D).text = "Laundry floor tiles\nwet area 100% | dried 100%"
	_control("zone label showing a value the service did not send", d[0], d[1], "label for zone laundry-floor shows")

	d = _drawn(STATES["on-site"])
	d[0].add_child(CSGBox3D.new())
	_control("CSG box in the world", d[0], d[1], "cannot check")

	d = _drawn(STATES["on-site"])
	before = fails.size()
	audit(d[0], d[1], "<control aftermath: untouched world after all controls>")
	d[0].free()
	if fails.size() != before:
		_fail("control aftermath: a control leaked into later worlds")
	else:
		print("control aftermath after all controls: clean")
