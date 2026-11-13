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
##   - demo slice item 3a: each wet piece's wet patch is as large as the service says (wetAreaPercent shrunk by the drying
##     progress): a wall's damp band reaches that share of the 3 m wall, a floor's disc covers that share of the zone's
##     floor, measured by this audit on a 5 cm grid, within 3 points;
##   - demo slice item 4: each zone state is drawn twice, before and after the moisture meter is used. A HIDDEN zone is
##     drawn dry until the meter is used and wet as the service says after; the meter stands where claim_site.gd METER
##     puts it only after it is used, and its screen reads WET while the service says the zone is below 100% dried and
##     DRY once it is; the zone labels show the service's numbers either way;
##   - demo slice item 5: from the on-site state to each option's state, before and after the meter, a time-lapse is due
##     exactly when some zone's drying progress rose. Run through claim_site.gd's own wet_looks and apply_lapse, its start
##     draws each piece as the on-site state drew it, half way each changed patch and band lies strictly between its start
##     and end size while a wet piece keeps its wet material, and its end reaches the size the option's state draws; the
##     caption says drying ends when the damaged wall reads the same as the dry standard and names no hours, and no
##     caption is drawn at rest;
##   - item 5 version 2: after the meter is used a dry standard meter stands on an unaffected wall (one of this audit's
##     REQUIRED_PIECES walls that is not a damaged panel) and reads DRY_STANDARD; the damaged wall's meter reads above or
##     at the dry standard as the service says; neither is drawn before the meter is used;
##   - one zone label per service zone id (RWTypes.ZONEID_ALL), showing exactly the values of the zone it was sent;
##   - furniture (demo slice item 2b) is a listed prop: its glTF is in props-manifest.json, every listed file's sha256
##     equals the file on disk, the licence is CC0, its geometry equals the file, it stands where claim_site.gd declares,
##     and it draws only its own glTF material, whose textures are listed files. No metre-UV or real-size rule;
##   - windows, ceiling, roof, gable ends and lawn (demo slice item 2b part 2) are kit pieces like the walls; a window's
##     frame and glass take claim_site.gd WINDOW_ROLES by surface name;
##   - the camera cutaway in every view hides the ceiling, gable ends and roof outside ROOFED_VIEWS, the zone labels inside
##     them, and nothing else.
## `--control` plants single defects and fails unless each raises its own named finding.
## Exit 0 = pass, 1 = a check failed, 2 = could not run.

const BUDGET := 150000
const UV_TOL := 0.002
const SceneAudit := preload("res://harness/scene_audit.gd")
## Zone values the service holds: wet area and label per zone, and the drying progress on arrival and after each option.
## Read from l2_zone_values.json, not from claim_site.gd, so the scene cannot set its own answer; tools/check_l2_values.py
## fails when that file and the service's own reducer disagree (L2 review round 3, note 7).
const VALUES := "res://harness/l2_zone_values.json"
static var WET_AREA := {}
static var LABELS := {}
static var STATES := {}
## Demo slice item 4: the zones that look dry until the meter finds them, written here and not read from claim_site.gd.
const HIDDEN := ["lounge-wall"]
## Demo slice item 5, written here and not read from claim_site.gd: the caption and the meter readings (founder
## 21/10/2026: drying is judged against a dry standard read on unaffected material, not by hours; the goal is within 10%
## of it, S500:2021 10.6.6).
const LAPSE_CAPTION := "Time-lapse: drying until the damaged wall\nreads within 10% of the dry standard"
const ABOVE_DRY := "Reading: over 10% above dry standard"
const AT_DRY := "Reading: within 10% of dry standard"
const DRY_STANDARD := "Dry standard: unaffected wall"
## The damaged wall panels [x, z, turn]: the lounge wall behind the laundry. A dry standard read on them is no standard.
const DAMAGED_WALLS := [[3, 2, 0], [5, 2, 0]]
const LAPSE_TOL := 0.0001

var fails: Array[String] = []
## file name -> {sha256 of a surface's arrays: true}, from the audited .glb files on disk.
var _reference := {}
## Every claim-house piece by file, place and turn, written here and not read from claim_site.gd PIECES, so a piece deleted
## from that list is missed (release review of 0aa6ab3, P1-L2-REQUIRED-PIECES-SELF-DECLARED). [file, x, z, turn].
const REQUIRED_PIECES := [
	["floor_2x2.glb", 1, 1, 0], ["floor_2x2.glb", 3, 1, 0], ["floor_2x2.glb", 5, 1, 0], ["floor_2x2.glb", 1, 3, 0],
	["floor_2x2.glb", 3, 3, 0], ["floor_2x2.glb", 1, 5, 0], ["floor_2x2.glb", 3, 5, 0], ["floor_2x2.glb", 5, 3, 0],
	["floor_2x2.glb", 5, 5, 0], ["floor_2x2.glb", 1, 7, 0], ["floor_2x2.glb", 3, 7, 0], ["floor_2x2.glb", 5, 7, 0],
	["wall_door_2.glb", 1, 2, 0], ["wall_2.glb", 3, 2, 0], ["wall_2.glb", 5, 2, 0], ["wall_2.glb", 1, 0, 0],
	["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_window_2.glb", 1, 8, 0], ["wall_door_2.glb", 3, 8, 0],
	["wall_window_2.glb", 5, 8, 0], ["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
	["wall_2.glb", 0, 7, 90], ["wall_window_2.glb", 6, 1, 90], ["wall_2.glb", 6, 3, 90], ["wall_2.glb", 6, 5, 90],
	["wall_window_2.glb", 6, 7, 90], ["corner_post.glb", 0, 0, 0], ["corner_post.glb", 6, 0, 0], ["corner_post.glb", 0, 2, 0],
	["corner_post.glb", 6, 2, 0], ["corner_post.glb", 0, 8, 0], ["corner_post.glb", 6, 8, 0], ["window_2.glb", 1, 8, 0],
	["window_2.glb", 5, 8, 0], ["window_2.glb", 6, 1, 90], ["window_2.glb", 6, 7, 90], ["ceiling_2x2.glb", 1, 1, 0],
	["ceiling_2x2.glb", 3, 1, 0], ["ceiling_2x2.glb", 5, 1, 0], ["ceiling_2x2.glb", 1, 3, 0], ["ceiling_2x2.glb", 3, 3, 0],
	["ceiling_2x2.glb", 5, 3, 0], ["ceiling_2x2.glb", 1, 5, 0], ["ceiling_2x2.glb", 3, 5, 0], ["ceiling_2x2.glb", 5, 5, 0],
	["ceiling_2x2.glb", 1, 7, 0], ["ceiling_2x2.glb", 3, 7, 0], ["ceiling_2x2.glb", 5, 7, 0], ["roof_gable_2.glb", 3, 1, 0],
	["roof_gable_2.glb", 3, 3, 0], ["roof_gable_2.glb", 3, 5, 0], ["roof_gable_2.glb", 3, 7, 0], ["gable_end_6.glb", 3, 0, 0],
	["gable_end_6.glb", 3, 8, 0], ["ground_200.glb", 3, 4, 0],
]
## The full res:// path of every audited file (_files): a mesh is accepted only from one of these.
var _paths := {}
## A label from a fresh build to compare each zone label with: every stored Label3D property must equal it except the
## two that differ by zone and have their own checks below, the text and the place (round 7, Claude note N1 and Kimi
## note 5: a fixed list of settings let material_override, custom_aabb, shaded or alignment pass).
const LABEL_OWN := ["text", "transform"]
var _fresh_label: Label3D
## file name -> {mesh node path inside the piece: transform from the piece to that mesh}, from the files on disk.
var _inner := {}
var _disk := {}
const PROPS_MANIFEST := "res://assets/props/props-manifest.json"
## Every file props-manifest.json lists, as a res:// path: the only textures a furniture material may sample.
var _listed := {}


## Every .gd under dir, outside the addons and the test suites, that loads without compiling.
func _broken_scripts(dir: String) -> Array[String]:
	var out: Array[String] = []
	for sub in DirAccess.get_directories_at(dir):
		if not (dir == "res://" and sub in ["addons", "tests", ".godot"]):
			out.append_array(_broken_scripts(dir.path_join(sub)))
	for file in DirAccess.get_files_at(dir):
		if file.get_extension().to_lower() == "gd":
			var s := load(dir.path_join(file)) as GDScript
			if s == null or not s.can_instantiate():
				out.append(dir.path_join(file))
	return out


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _init() -> void:
	# A script that does not compile still lets this file run and pass (round 13: a parse error in screen_read.gd
	# printed CLAIM AUDIT: PASS, exit 0), so every game script must compile first.
	var broken := _broken_scripts("res://")
	if not broken.is_empty():
		printerr("scripts do not compile: ", broken)
		quit(2)
		return
	if not _load_values():
		printerr("zone values missing or malformed: ", VALUES)
		quit(2)
		return
	var manifest: Variant = JSON.parse_string(FileAccess.get_file_as_string(PROPS_MANIFEST))
	if typeof(manifest) != TYPE_DICTIONARY or typeof(manifest.get("models")) != TYPE_ARRAY:
		printerr("props manifest missing or malformed: ", PROPS_MANIFEST)
		quit(2)
		return
	for file in _files():
		if not ResourceLoader.exists(file):
			printerr("kit file missing: ", file)
			quit(2)
			return
	_check_manifest(manifest, RWClaimSite.FURNITURE, "props-manifest.json")
	for m in manifest.models:
		for f in m.get("files", []):
			_listed[RWClaimSite.PROPS_DIR + String(f.get("file", ""))] = true
	_load_reference()
	_check_mappings()
	var fresh := RWClaimSite.build_world()
	_fresh_label = (fresh.get_node("zone_" + RWTypes.ZONEID_ALL[0]) as Label3D).duplicate()
	fresh.free()
	var triangles := 0
	for state in STATES:
		var zones := zones_for(STATES[state])
		for revealed in [[], HIDDEN]:
			var world := RWClaimSite.build_world()
			RWClaimSite.apply_zones(world, zones, revealed)
			triangles = audit(world, zones, "claim site, %s, %s the meter" % [state, "after" if revealed else "before"], revealed)
			world.free()
	var bare := RWClaimSite.build_world()
	RWClaimSite.apply_zones(bare, [])
	audit(bare, [], "claim site, no claim")
	bare.free()
	print("CLAIM AUDIT: %d zone states, %d triangles on screen (budget %d)" % [STATES.size() + 1, triangles, BUDGET])
	var lapses := 0
	for option in STATES:
		if option != "on-site":
			for revealed in [[], HIDDEN]:
				check_lapse(option, revealed, "time-lapse to %s, %s the meter" % [option, "after" if revealed else "before"])
				lapses += 1
	print("CLAIM AUDIT: %d drying time-lapses checked" % lapses)
	for view in RWClaimSite.ROOFED_VIEWS:
		if not RWClaimSite.VIEWS.has(view):
			_fail("claim_site.gd: roofed view %s is not a camera view" % view)
	for view in RWClaimSite.VIEWS:
		var cut := RWClaimSite.build_world()
		RWClaimSite.apply_cutaway(cut, view)
		check_cutaway(cut, view, "cutaway")
		cut.free()
	print("CLAIM AUDIT: cutaway checked in %d camera views" % RWClaimSite.VIEWS.size())
	if "--control" in OS.get_cmdline_user_args():
		_controls()
	if fails.is_empty():
		print("CLAIM AUDIT: PASS")
		quit(0)
	else:
		print("CLAIM AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)


## Fills WET_AREA, LABELS and STATES ("on-site" plus one row per option) from the values file. False if it is unusable.
static func _load_values() -> bool:
	var v: Variant = JSON.parse_string(FileAccess.get_file_as_string(VALUES))
	if typeof(v) != TYPE_DICTIONARY or typeof(v.get("zones")) != TYPE_ARRAY or typeof(v.get("after")) != TYPE_DICTIONARY:
		return false
	for z in v.zones:
		WET_AREA[z.id] = int(z.wetAreaPercent)
		LABELS[z.id] = String(z.label)
	STATES["on-site"] = v.onSite.map(func(n: Variant) -> int: return int(n))
	for option in v.after:
		STATES[option] = v.after[option].map(func(n: Variant) -> int: return int(n))
	return WET_AREA.size() == RWTypes.ZONEID_ALL.size()


## The zones the service sends for one drying-progress row, in RWTypes.ZONEID_ALL order.
static func zones_for(progress: Array) -> Array:
	var zones := []
	for i in RWTypes.ZONEID_ALL.size():
		var id: String = RWTypes.ZONEID_ALL[i]
		zones.append({"id": id, "label": LABELS[id], "wetAreaPercent": WET_AREA[id], "dryingProgressPercent": progress[i]})
	return zones


## Audits one drawn world against the zones it was sent. Returns the on-screen triangle total.
## revealed: the HIDDEN zones the player has used the meter on (item 4).
func audit(world: Node3D, zones: Array, label: String, revealed: Array = HIDDEN) -> int:
	var progress := {}
	for z in zones:
		progress[z["id"]] = int(z["dryingProgressPercent"])
	for node: Node in SceneAudit._visuals(world, []):
		if not (node is MeshInstance3D or node is Label3D):
			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.name, node.get_class()])
	var total := 0
	# The world root itself stands at the origin: a shifted root moves every piece at once (round 4, Kimi note 5).
	if not world.transform.is_equal_approx(Transform3D.IDENTITY):
		_fail("%s: the world root is moved %s; pieces are declared from the origin" % [label, world.transform])
	# Every declared piece and prop is there and drawn: a missing or hidden one is a finding (round 4, Claude note 2).
	var declared_names := []
	for i in RWClaimSite.PIECES.size():
		declared_names.append("piece_%d" % i)
	for i in RWClaimSite.PROPS.size():
		declared_names.append("prop_%d" % i)
	for i in RWClaimSite.FURNITURE.size():
		declared_names.append("furn_%d" % i)
	# The yard ring, as build_world lays it (round 5, Kimi note 4: a deleted slab was not missed).
	for cell: Vector2i in RWClaimSite.yard_cells():
		declared_names.append("yard_%d_%d" % [cell.x + 3, cell.y + 3])
	for pname in declared_names:
		var node := world.get_node_or_null(NodePath(pname))
		if node == null:
			_fail("%s: %s declared in claim_site.gd is missing" % [label, pname])
	_check_inventory(world, label)
	for node in SceneAudit._visuals(world, []):
		var n: Node = node
		while n != null and n != world:
			if n is Node3D and not (n as Node3D).visible:
				_fail("%s: %s is hidden; every declared piece and label must be drawn" % [label, String(world.get_path_to(node))])
				break
			n = n.get_parent()
	var meshes: Array = RWHomeBase._meshes(world, [])
	if meshes.is_empty():
		_fail("%s: no meshes" % label)
	for mi: MeshInstance3D in meshes:
		var where := "%s: %s" % [label, _piece(mi).name if _piece(mi) else mi.name]
		if mi.mesh == null:
			_fail("%s: no mesh" % where)
			continue
		# Drawn, not merely visible: opaque, not culled by distance, on the camera's render layer (round 6, Claude F4).
		if mi.transparency != 0.0 or mi.visibility_range_begin != 0.0 or mi.visibility_range_end != 0.0 or mi.layers != 1:
			_fail("%s: mesh is see-through, distance-culled or off render layer 1 (transparency %s, range %s..%s, layers %d)" % [where,
				mi.transparency, mi.visibility_range_begin, mi.visibility_range_end, mi.layers])
		# Drawn as a shadow only, or culled by a bounding box moved off the mesh (round 7, Kimi note 2, Claude note N1).
		if mi.cast_shadow == GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY or mi.custom_aabb != AABB():
			_fail("%s: mesh is drawn as a shadow only or has a custom bounding box (cast_shadow %d, custom_aabb %s)" % [where,
				mi.cast_shadow, mi.custom_aabb])
		if mi.material_override != null or mi.material_overlay != null:
			_fail("%s: material_override or material_overlay is set; only the audited surface materials may render" % where)
		var scale := SceneAudit._world_basis(mi, world).get_scale()
		if not scale.is_equal_approx(Vector3.ONE):
			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
		var src := String(mi.mesh.resource_path).get_slice("::", 0)
		var file := src.get_file()
		var declared := _declared(mi)
		# The full path, not a folder prefix and a basename (release review of 899a09d, P1-L2-UNLISTED-FURNITURE-PATH).
		if not _paths.has(src):
			_fail("%s: mesh %s is not from the audited kit files (placeholder?)" % [where, mi.mesh.resource_path])
			continue
		if declared.is_empty():
			_fail("%s: mesh %s is not part of a piece claim_site.gd declares" % [where, file])
			continue
		if file != declared["file"]:
			_fail("%s: carries %s, claim_site.gd declares %s" % [where, file, declared["file"]])
		# Where the mesh sits inside its piece: as in the file on disk (round 4, Kimi note 5).
		var inner := _inside(mi)
		if not (_inner.get(file, {}) as Dictionary).has(inner[0]):
			_fail("%s: %s has no mesh node %s in the file on disk" % [where, file, inner[0]])
		elif not (inner[1] as Transform3D).is_equal_approx(_inner[file][inner[0]]):
			_fail("%s: %s mesh node %s moved inside the piece: %s, the file has %s" % [where, file, inner[0], inner[1], _inner[file][inner[0]]])
		# Where the piece stands: the position and turn claim_site.gd declares (L2 review round 3, note 6).
		var placed: Transform3D = (_piece(mi) as Node3D).transform
		var want_at := Transform3D(Basis(Vector3.UP, deg_to_rad(declared["turn"])), declared["at"])
		if not placed.is_equal_approx(want_at):
			_fail("%s: placed at %s turned %s, claim_site.gd declares %s turned %d" % [where, placed.origin,
				placed.basis.get_euler() * 180.0 / PI, declared["at"], declared["turn"]])
		var zone: String = declared["zone"]
		var service_wet: bool = zone != "" and progress.has(zone) and progress[zone] < 100
		var wet: bool = service_wet and (not zone in HIDDEN or zone in revealed)
		var state := "wet" if wet else ("not yet found by the meter" if service_wet else "dry")
		var want: String = "" if declared["kind"] in ["equipment", "furniture", "window"] else RWClaimSite.MATERIALS[declared["kind"]]["wet" if wet else "dry"]
		if mi.mesh.get_surface_count() == 0:
			_fail("%s: %s has no geometry" % [where, file])
			continue
		for s in mi.mesh.get_surface_count():
			if declared["kind"] == "furniture":
				_check_own_material(mi, s, file, where)
			else:
				var r: String = (_reference[file] as Dictionary).get(SceneAudit._arrays_hash(mi.mesh, s), "")
				if declared["kind"] == "equipment":
					# A prop surface takes the material for the role its geometry has in the file on disk (as the home base).
					want = RWHomeBase.ROLE_MATERIALS.get(r, "<no material for role %s>" % r)
				elif declared["kind"] == "window":
					# A window surface likewise: frame or glass, by its name in window_2.glb (demo slice item 2b part 2).
					want = RWClaimSite.WINDOW_ROLES.get(r, "<no material for window surface %s>" % r)
				var mat := mi.get_surface_override_material(s)
				if mat == null or not SceneAudit._audited().has(mat.resource_path):
					_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
				elif mat.resource_path != want and declared["kind"] in ["equipment", "window"]:
					_fail("%s: %s surface %d has %s, its role takes %s" % [where, file, s, mat.resource_path, want])
				elif mat.resource_path != want:
					_fail("%s: %s surface %d has %s, zone %s is %s so it must be %s" % [where, file, s, mat.resource_path, zone, state, want])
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
			# Furniture is a scanned model with its own texture layout, so the kit's metre-UV rule does not apply.
			if declared["kind"] != "furniture":
				_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
		if wet and declared["kind"] in ["tile", "carpet", "wall"]:
			_check_wet_region(mi, declared, zone, progress, where)
	var by_id := {}
	for z in zones:
		by_id[z["id"]] = z
	for id in RWTypes.ZONEID_ALL:
		var lbl := world.get_node_or_null("zone_" + id) as Label3D
		if lbl == null:
			_fail("%s: label for zone %s missing" % [label, id])
			continue
		if lbl.offset != Vector2.ZERO:
			_fail("%s: label for zone %s is drawn offset by %s pixels from its anchor" % [label, id, lbl.offset])
		# Every drawing setting build_world gives a zone label, compared with a fresh label (round 6, Claude note F5:
		# a shrunk label, one turned off the camera or one a wall can hide passed). Scale is checked here; place below.
		for p in lbl.get_property_list():
			var prop: String = p["name"]
			if p["usage"] & PROPERTY_USAGE_STORAGE and not LABEL_OWN.has(prop) and lbl.get(prop) != _fresh_label.get(prop):
				_fail("%s: label for zone %s has %s = %s, build_world sets %s" % [label, id, prop, lbl.get(prop), _fresh_label.get(prop)])
		if not lbl.transform.basis.is_equal_approx(Basis.IDENTITY):
			_fail("%s: label for zone %s is scaled or turned (%s); build_world draws it at scale 1" % [label, id, lbl.transform.basis])
		if not lbl.transform.origin.is_equal_approx(RWClaimSite.ZONE_ANCHORS[id]):
			_fail("%s: label for zone %s floats at %s, claim_site.gd anchors it at %s" % [label, id, lbl.transform.origin, RWClaimSite.ZONE_ANCHORS[id]])
		var text := ""
		if by_id.has(id):
			var z: Dictionary = by_id[id]
			text = "%s\nwet area %d%% | dried %d%%" % [z["label"], z["wetAreaPercent"], z["dryingProgressPercent"]]
		if lbl.text != text:
			_fail("%s: label for zone %s shows %s, the service sent %s" % [label, id, JSON.stringify(lbl.text), JSON.stringify(text)])
	_check_meter(world, progress, label, revealed)
	if world.get_node_or_null("lapse_read") != null:
		_fail("%s: the time-lapse caption is drawn while no time-lapse runs" % label)
	if total >= BUDGET:
		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
	return total


## Item 5: the drying time-lapse from the on-site state to one option's state. Its start is the world apply_zones draws
## for the on-site state and its end the world it draws for the option's state, each audited above; the time-lapse runs
## through claim_site.gd's own lapse_due, wet_looks, apply_lapse and lapse_text. plant names a defect (--control).
func check_lapse(option: String, revealed: Array, label: String, plant := "") -> void:
	var from := zones_for(STATES["on-site"])
	var to := zones_for(STATES[option])
	var due := false
	for i in RWTypes.ZONEID_ALL.size():
		due = due or int(STATES[option][i]) > int(STATES["on-site"][i])
	var said := RWClaimSite.lapse_due(from, to) or plant == "shortcut"
	if said != due:
		_fail("%s: time-lapse due is %s, but the service's drying progress %s rise" % [label, said, "did" if due else "did not"])
	if RWClaimSite.lapse_due(to, to):
		_fail("%s: time-lapse due on a repeated state" % label)
	if not due:
		return
	var start := RWClaimSite.build_world()
	RWClaimSite.apply_zones(start, from, revealed)
	var end := RWClaimSite.build_world()
	RWClaimSite.apply_zones(end, to, revealed)
	var live := RWClaimSite.build_world()
	RWClaimSite.apply_zones(live, from, revealed)
	var looks := RWClaimSite.wet_looks(live)
	RWClaimSite.apply_zones(live, to, revealed)
	for k in [0.0, 0.5, 1.0]:
		RWClaimSite.apply_lapse(live, looks, k)
		_plant_lapse(plant, k, live, start)
		_compare_lapse(live, start, end, k, label)
	RWClaimSite.place_lapse_read(live, RWClaimSite.LAPSE_TEXT)
	var read := live.get_node_or_null("lapse_read") as Label3D
	if read and plant == "caption":
		read.text = "Time-lapse: 72 h of drying"
	if read and plant == "no-goal":
		read.text = "Time-lapse: drying until the damaged wall\nreads the same as the dry standard"
	var shown: String = read.text if read else "<nothing>"
	if shown != LAPSE_CAPTION or RegEx.create_from_string("\\d+\\s*(h|hours?|days?)\\b").search(shown) != null:
		_fail("%s: caption reads %s; it must read %s and name no hours" % [label, JSON.stringify(shown), JSON.stringify(LAPSE_CAPTION)])
	RWClaimSite.place_lapse_read(live, "")
	if live.get_node_or_null("lapse_read") != null:
		_fail("%s: the caption stays after the time-lapse" % label)
	for w in [start, end, live]:
		w.free()


## Each zone piece of live at part k of the time-lapse against start and end: a piece wet at the start keeps that wet
## material; patch radius and band height equal the start at 0, lie strictly between start and end half way, equal the end at 1.
func _compare_lapse(live: Node3D, start: Node3D, end: Node3D, k: float, label: String) -> void:
	for mi: MeshInstance3D in RWHomeBase._meshes(live, []):
		var d := _declared(mi)
		if not d.get("kind", "") in ["tile", "carpet", "wall"]:
			continue
		var a := start.get_node(live.get_path_to(mi)) as MeshInstance3D
		var b := end.get_node(live.get_path_to(mi)) as MeshInstance3D
		var where := "%s: %s at %d%%" % [label, _piece(mi).name, roundi(k * 100)]
		var was := a.get_surface_override_material(0).resource_path
		var want: String = was if was == RWClaimSite.MATERIALS[d["kind"]]["wet"] else b.get_surface_override_material(0).resource_path
		for s in mi.mesh.get_surface_count():
			var m := mi.get_surface_override_material(s)
			if m == null or m.resource_path != want:
				_fail("%s: surface %d draws %s, the time-lapse keeps the material %s" % [where, s, m.resource_path if m else "<none>", want])
		for pname in ["wet_radius", "wet_height"]:
			var x := _param(mi, pname)
			var x0 := _param(a, pname)
			var x1 := _param(b, pname)
			if k == 0.0 and absf(x - x0) > LAPSE_TOL:
				_fail("%s: %s is %.3f; the time-lapse starts at the %.3f on screen before" % [where, pname, x, x0])
			elif k == 1.0 and absf(x - x1) > LAPSE_TOL:
				_fail("%s: %s is %.3f; the time-lapse ends at the new state's %.3f" % [where, pname, x, x1])
			elif k == 0.5 and (x <= minf(x0, x1) + LAPSE_TOL or x >= maxf(x0, x1) - LAPSE_TOL) and absf(x0 - x1) > LAPSE_TOL:
				_fail("%s: %s is %.3f half way, not between %.3f and %.3f" % [where, pname, x, x0, x1])
			elif k == 0.5 and absf(x0 - x1) <= LAPSE_TOL and absf(x - x0) > LAPSE_TOL:
				_fail("%s: %s is %.3f half way; it does not change, so it stays %.3f" % [where, pname, x, x0])


static func _param(mi: MeshInstance3D, pname: String) -> float:
	var v: Variant = mi.get_instance_shader_parameter(pname)
	return float(v) if typeof(v) in [TYPE_FLOAT, TYPE_INT] else 0.0


## The --control defects of a time-lapse, planted after apply_lapse at part k.
func _plant_lapse(plant: String, k: float, live: Node3D, start: Node3D) -> void:
	if plant == "new-size" and k == 0.0:
		for mi in _zone_meshes(live, "lounge-carpet"):
			mi.set_instance_shader_parameter("wet_radius", 0.0)
	elif plant == "skip" and k == 0.0:
		_zone_piece(live, "laundry-floor").set_surface_override_material(0, load(RWClaimSite.MATERIALS["tile"]["dry"]))
	elif plant == "stuck" and k == 0.5:
		for mi in _zone_meshes(live, "lounge-carpet"):
			var a := start.get_node(live.get_path_to(mi)) as MeshInstance3D
			mi.set_instance_shader_parameter("wet_radius", _param(a, "wet_radius"))


## Item 4: the meter is on the wall only after it is used on a zone the service sent, and reads what the service says.
## Item 5 version 2: with it, the dry standard meter on an unaffected wall reads DRY_STANDARD.
func _check_meter(world: Node3D, progress: Dictionary, label: String, revealed: Array) -> void:
	var found := ""
	for id in HIDDEN:
		if id in revealed and progress.has(id):
			found = id
	var meter := world.get_node_or_null("meter")
	var read := world.get_node_or_null("meter_read") as Label3D
	var dry := world.get_node_or_null("dry_meter") as Node3D
	var dry_read := world.get_node_or_null("dry_read") as Label3D
	if found == "":
		if meter != null or read != null or dry != null or dry_read != null:
			_fail("%s: the meter is drawn before it is used" % label)
		return
	if meter == null:
		_fail("%s: the meter is used on zone %s but not drawn on the wall" % [label, found])
	var want := ABOVE_DRY if progress[found] < 100 else AT_DRY
	if read == null or read.text != want:
		_fail("%s: meter reads %s, the service says zone %s is %d%% dried so it must read %s" % [label,
			JSON.stringify(read.text if read else "<nothing>"), found, progress[found], JSON.stringify(want)])
	if dry == null or dry_read == null or dry_read.text != DRY_STANDARD:
		_fail("%s: the dry standard meter is missing or reads %s, it must read %s" % [label,
			JSON.stringify(dry_read.text if dry_read else "<nothing>"), JSON.stringify(DRY_STANDARD)])
		return
	var on := _wall_under(dry.position)
	if on.is_empty():
		_fail("%s: the dry standard meter at %s stands on no wall" % [label, dry.position])
	elif on in DAMAGED_WALLS:
		_fail("%s: the dry standard meter stands on the damaged wall panel at x %d, z %d" % [label, on[0], on[1]])


## The REQUIRED_PIECES wall_2 panel [x, z, turn] whose face the point pins against (within 0.2 m of its centre line and
## inside its 2 m length), or [] if none.
static func _wall_under(at: Vector3) -> Array:
	for r: Array in REQUIRED_PIECES:
		if r[0] != "wall_2.glb":
			continue
		var across := absf(at.z - r[2]) if r[3] == 0 else absf(at.x - r[1])
		var along := absf(at.x - r[1]) if r[3] == 0 else absf(at.z - r[2])
		if across <= 0.2 and along <= 1.0:
			return [r[1], r[2], r[3]]
	return []


## A mesh's path and transform inside its piece: [path relative to the piece, transform from piece to mesh].
static func _inside(mi: Node) -> Array:
	var piece := _piece(mi)
	var t := Transform3D.IDENTITY
	var n := mi
	while n != piece and n != null:
		t = (n as Node3D).transform * t if n is Node3D else t
		n = n.get_parent()
	return [String(piece.get_path_to(mi)) if piece != null else String(mi.name), t]


## The piece node a mesh belongs to: the direct child of the World root it sits under.
static func _piece(mi: Node) -> Node:
	var n := mi
	while n.get_parent() != null and n.get_parent().get_parent() != null:
		n = n.get_parent()
	return n if n.get_parent() != null else null


## What claim_site.gd declares for the piece a mesh sits under, by the piece's name: piece_<i> is PIECES[i], yard_* is
## a yard slab. {} if the mesh is under no declared piece.
## Demo slice item 3a: a wet piece draws its wet patch as large as the service says. The share is worked out here from the
## zones sent: wetAreaPercent x (100 - dryingProgressPercent) / 100. A wall's damp band reaches that share of the 3 m kit
## wall (tools/build_room_kit.py HEIGHT); a floor's disc round the source_xz of the audited material on disk covers that
## share of the zone's floor cells, measured here on a SHARE_GRID_M grid, within SHARE_TOL.
const WALL_M := 3.0
const SHARE_GRID_M := 0.05
const SHARE_TOL := 0.03
var _share_cache := {}


func _check_wet_region(mi: MeshInstance3D, declared: Dictionary, zone: String, progress: Dictionary, where: String) -> void:
	var share := float(WET_AREA[zone]) / 100.0 * (100.0 - float(progress[zone])) / 100.0
	var r: Variant = mi.get_instance_shader_parameter("wet_radius")
	var h: Variant = mi.get_instance_shader_parameter("wet_height")
	var radius := float(r) if typeof(r) in [TYPE_FLOAT, TYPE_INT] else 0.0
	var height := float(h) if typeof(h) in [TYPE_FLOAT, TYPE_INT] else 0.0
	if declared["kind"] == "wall":
		if absf(height - share * WALL_M) > 0.01:
			_fail("%s: wet band reaches %.2f m, the service's %d%% wet with %d%% dried is %.2f m of the %.0f m wall" % [where, height,
				WET_AREA[zone], progress[zone], share * WALL_M, WALL_M])
		if radius != 0.0:
			_fail("%s: a wall draws a floor disc of %.2f m" % [where, radius])
		return
	if share > 0.0 and radius <= 0.0:
		_fail("%s: wet piece of zone %s draws no patch; the service says %d%% of it is wet" % [where, zone, roundi(share * 100)])
		return
	var src: Variant = _from_disk(RWClaimSite.MATERIALS[declared["kind"]]["wet"]).get_shader_parameter("source_xz")
	var drawn := _covered_share(zone, src, radius)
	if absf(drawn - share) > SHARE_TOL:
		_fail("%s: wet patch covers %d%% of zone %s, the service says %d%% (%d%% wet, %d%% dried)" % [where, roundi(drawn * 100), zone,
			roundi(share * 100), WET_AREA[zone], progress[zone]])
	if height != 0.0:
		_fail("%s: a floor draws a wall band of %.2f m" % [where, height])


## The share of a zone's floor (its 2 m kit cells in claim_site.gd PIECES) within radius of source, on the audit's own grid.
func _covered_share(zone: String, source: Vector2, radius: float) -> float:
	var key := "%s|%s|%.6f" % [zone, str(source), radius]
	if _share_cache.has(key):
		return _share_cache[key]
	var n := int(2.0 / SHARE_GRID_M)
	var inside := 0
	var all := 0
	for p: Array in RWClaimSite.PIECES:
		if p[5] != zone or p[4] == "wall":
			continue
		for i in n:
			for j in n:
				var at := Vector2(float(p[1]) - 1.0 + (i + 0.5) * SHARE_GRID_M, float(p[2]) - 1.0 + (j + 0.5) * SHARE_GRID_M)
				all += 1
				if at.distance_to(source) <= radius:
					inside += 1
	var share := float(inside) / all if all > 0 else 0.0
	_share_cache[key] = share
	return share


static func _declared(mi: Node) -> Dictionary:
	var piece := _piece(mi)
	if piece == null:
		return {}
	var pname := String(piece.name)
	if pname.begins_with("yard_"):
		# yard_<x + 3>_<z + 3> (claim_site.gd build_world).
		var xz := pname.trim_prefix("yard_").split("_")
		if xz.size() != 2 or not xz[0].is_valid_int() or not xz[1].is_valid_int():
			return {}
		return {"file": "floor_2x2.glb", "kind": "yard", "zone": "", "at": Vector3(xz[0].to_int() - 3, 0, xz[1].to_int() - 3), "turn": 0}
	if pname.begins_with("prop_") and pname.trim_prefix("prop_").is_valid_int():
		var j := pname.trim_prefix("prop_").to_int()
		if j >= 0 and j < RWClaimSite.PROPS.size():
			var q: Array = RWClaimSite.PROPS[j]
			return {"file": q[0], "kind": "equipment", "zone": "", "at": Vector3(q[1], 0, q[2]), "turn": q[3]}
		return {}
	if pname == "meter":
		return {"file": RWClaimSite.METER[0], "kind": "equipment", "zone": "", "at": RWClaimSite.METER[1], "turn": RWClaimSite.METER[2]}
	if pname == "dry_meter":
		return {"file": RWClaimSite.DRY_METER[0], "kind": "equipment", "zone": "", "at": RWClaimSite.DRY_METER[1], "turn": RWClaimSite.DRY_METER[2]}
	if pname.begins_with("furn_") and pname.trim_prefix("furn_").is_valid_int():
		var k := pname.trim_prefix("furn_").to_int()
		if k >= 0 and k < RWClaimSite.FURNITURE.size():
			var f: Array = RWClaimSite.FURNITURE[k]
			return {"file": String(f[0]).get_file(), "kind": "furniture", "zone": "", "at": Vector3(f[1], 0, f[2]), "turn": f[3]}
		return {}
	if pname.begins_with("piece_") and pname.trim_prefix("piece_").is_valid_int():
		var i := pname.trim_prefix("piece_").to_int()
		if i >= 0 and i < RWClaimSite.PIECES.size():
			var p: Array = RWClaimSite.PIECES[i]
			return {"file": p[0], "kind": p[4], "zone": p[5], "at": Vector3(p[1], 0, p[2]), "turn": p[3]}
	return {}


## Every file the claim site loads, with its folder: the kit pieces and the equipment props.
static func _files() -> Array:
	var out := []
	for p in RWClaimSite.PIECES:
		if not out.has(RWClaimSite.KIT + p[0]):
			out.append(RWClaimSite.KIT + p[0])
	for q in RWClaimSite.PROPS:
		if not out.has(RWHomeBase.EQUIPMENT + q[0]):
			out.append(RWHomeBase.EQUIPMENT + q[0])
	for f in RWClaimSite.FURNITURE:
		if not out.has(RWClaimSite.PROPS_DIR + f[0]):
			out.append(RWClaimSite.PROPS_DIR + f[0])
	if not out.has(RWHomeBase.EQUIPMENT + RWClaimSite.METER[0]):
		out.append(RWHomeBase.EQUIPMENT + RWClaimSite.METER[0])
	return out


## The house pieces in the world (piece_*) against REQUIRED_PIECES, as counts per file, place (to the centimetre) and
## turn: a missing piece, an extra one and a moved one are each a finding.
func _check_inventory(world: Node, label: String) -> void:
	var placed := {}
	for piece in world.get_children():
		if not String(piece.name).begins_with("piece_"):
			continue
		var meshes: Array = RWHomeBase._meshes(piece, [])
		var file := String((meshes[0] as MeshInstance3D).mesh.resource_path).get_slice("::", 0).get_file() if not meshes.is_empty() and (meshes[0] as MeshInstance3D).mesh else "<no mesh>"
		var p := piece as Node3D
		var key := "%s at x %.2f, z %.2f, turned %d" % [file, p.position.x, p.position.z, roundi(p.rotation_degrees.y)]
		placed[key] = placed.get(key, 0) + 1
	var want := {}
	for r in REQUIRED_PIECES:
		var key := "%s at x %.2f, z %.2f, turned %d" % [r[0], float(r[1]), float(r[2]), r[3]]
		want[key] = want.get(key, 0) + 1
	for key in want:
		if placed.get(key, 0) != want[key]:
			_fail("%s: required piece %s is drawn %d times, expected %d" % [label, key, placed.get(key, 0), want[key]])
	for key in placed:
		if not want.has(key):
			_fail("%s: piece %s is not in the required inventory" % [label, key])


## The props manifest against the files on disk: every model is CC0, every listed file is there with the sha256 the
## manifest records, and every furniture glTF claim_site.gd places is a listed model.
func _check_manifest(manifest: Dictionary, furniture: Array, label: String) -> void:
	var models := {}
	for m in manifest.get("models", []):
		models[String(m.get("gltf", ""))] = true
		if String(m.get("licence", "")) != "CC0 1.0":
			_fail("%s: %s licence is %s, not CC0 1.0" % [label, m.get("asset", "?"), m.get("licence", "<none>")])
		for f in m.get("files", []):
			var path: String = RWClaimSite.PROPS_DIR + String(f.get("file", ""))
			if not FileAccess.file_exists(path):
				_fail("%s: %s is listed but not on disk" % [label, path])
			elif FileAccess.get_sha256(path) != String(f.get("sha256", "")):
				_fail("%s: %s sha256 %s differs from the manifest" % [label, path, FileAccess.get_sha256(path)])
	for f in furniture:
		if not models.has(String(f[0])):
			_fail("%s: furniture %s is not listed in props-manifest.json" % [label, f[0]])


## A furniture surface draws the material its glTF gives it and nothing else: no override, no extra pass, and every
## texture it samples is a file props-manifest.json lists.
func _check_own_material(mi: MeshInstance3D, s: int, file: String, where: String) -> void:
	if mi.get_surface_override_material(s) != null:
		_fail("%s: %s surface %d has an override material; furniture draws its own glTF material" % [where, file, s])
		return
	var mat := mi.mesh.surface_get_material(s) as BaseMaterial3D
	if mat == null:
		_fail("%s: %s surface %d has no material of its own" % [where, file, s])
		return
	if mat.next_pass != null:
		_fail("%s: %s surface %d material has a next_pass; extra render passes are not audited" % [where, file, s])
	for p in mat.get_property_list():
		var tex: Variant = mat.get(p["name"])
		if tex is Texture2D and not _listed.has((tex as Texture2D).resource_path):
			_fail("%s: %s surface %d samples %s, which props-manifest.json does not list" % [where, file, s, (tex as Texture2D).resource_path])


## file name -> {hash of a surface's arrays: that surface's name in the file (an equipment surface's role)}.
func _load_reference() -> void:
	for path in _files():
		_paths[path] = true
		var file: String = path.get_file()
		var hashes := {}
		var piece: Node = (load(path) as PackedScene).instantiate()
		var inner := {}
		var holder := Node3D.new()
		holder.add_child(piece)
		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
			inner[_inside(mi)[0]] = _inside(mi)[1]
			for s in mi.mesh.get_surface_count():
				hashes[SceneAudit._arrays_hash(mi.mesh, s)] = mi.mesh.surface_get_name(s)
		holder.remove_child(piece)
		holder.free()
		_inner[file] = inner
		piece.free()
		_reference[file] = hashes


## Every material claim_site.gd maps a kind to must be one the material audit checks.
func _check_mappings() -> void:
	for kind in RWClaimSite.MATERIALS:
		for look in RWClaimSite.MATERIALS[kind]:
			var path: String = RWClaimSite.MATERIALS[kind][look]
			if not SceneAudit._audited().has(path):
				_fail("claim_site.gd: kind %s %s maps to %s, which the material audit does not check" % [kind, look, path])
	for r in RWHomeBase.ROLE_MATERIALS:
		if not SceneAudit._audited().has(RWHomeBase.ROLE_MATERIALS[r]):
			_fail("home_base.gd: role %s maps to %s, which the material audit does not check" % [r, RWHomeBase.ROLE_MATERIALS[r]])
	for r in RWClaimSite.WINDOW_ROLES:
		if not SceneAudit._audited().has(RWClaimSite.WINDOW_ROLES[r]):
			_fail("claim_site.gd: window surface %s maps to %s, which the material audit does not check" % [r, RWClaimSite.WINDOW_ROLES[r]])


## The camera cutaway for one view (demo slice item 2b part 2): the ceiling, gable ends and roof are hidden exactly in the
## views outside ROOFED_VIEWS, the zone labels exactly in ROOFED_VIEWS, and nothing else is hidden. The world was built
## by build_world and then cut away for the view. A piece is a cutaway piece by the file it draws, not by its kind
## metadata (release review of 899a09d, P1-L1-ROOF-CUTAWAY-METADATA, the same check on Level 2).
func check_cutaway(world: Node3D, view: String, label: String) -> void:
	var roofed := view in RWClaimSite.ROOFED_VIEWS
	for node in world.get_children():
		var shown := (node as Node3D).visible
		var want := true
		var cut_kind := SceneAudit.cutaway_kind(node)
		if cut_kind == SceneAudit.MIXED:
			_fail("%s: %s mixes cutaway and other meshes; the cutaway cannot show one and hide the other" % [label, node.name])
			continue
		if cut_kind != "":
			want = roofed
		elif node is Label3D:
			want = not roofed
		if shown != want:
			_fail("%s: %s is %s in view %s; the cutaway %s it" % [label, node.name, "shown" if shown else "hidden", view,
				"shows" if want else "hides"])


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


func _control(label: String, world: Node3D, zones: Array, needle: String, revealed: Array = HIDDEN) -> void:
	var before := fails.size()
	audit(world, zones, "<control: %s>" % label, revealed)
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


func _lapse_control(label: String, option: String, plant: String, needle: String) -> void:
	var before := fails.size()
	check_lapse(option, HIDDEN, "<control: %s>" % label, plant)
	var found := false
	for i in range(before, fails.size()):
		if fails[i].contains(needle):
			found = true
	fails.resize(before)
	if found:
		print("control %s: caught" % label)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])


func _manifest_control(label: String, manifest: Dictionary, needle: String) -> void:
	var before := fails.size()
	_check_manifest(manifest, RWClaimSite.FURNITURE, "<control: %s>" % label)
	var found := false
	for i in range(before, fails.size()):
		if fails[i].contains(needle):
			found = true
	fails.resize(before)
	if found:
		print("control %s: caught" % label)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])


## A world drawn for one drying-progress row; by default after the meter, so every zone draws what the service says.
func _drawn(progress: Array, revealed: Array = HIDDEN) -> Array:
	var zones := zones_for(progress)
	var w := RWClaimSite.build_world()
	RWClaimSite.apply_zones(w, zones, revealed)
	return [w, zones]


func _zone_piece(w: Node3D, zone: String) -> MeshInstance3D:
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		if _declared(mi).get("zone", "") == zone:
			return mi
	return null


## Every mesh of a zone's pieces.
func _zone_meshes(w: Node3D, zone: String) -> Array:
	var out := []
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		if _declared(mi).get("zone", "") == zone:
			out.append(mi)
	return out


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

	# Demo slice item 3a: the wet patch drawn larger, higher, missing, or ignoring the drying progress.
	d = _drawn(STATES["on-site"])
	for mi in _zone_meshes(d[0], "lounge-carpet"):
		mi.set_instance_shader_parameter("wet_radius", float(mi.get_instance_shader_parameter("wet_radius")) * sqrt(2.0))
	_control("wet carpet patch twice the service's area", d[0], d[1], "wet patch covers")
	d = _drawn(STATES["on-site"])
	for mi in _zone_meshes(d[0], "lounge-wall"):
		mi.set_instance_shader_parameter("wet_height", WALL_M)
	_control("damp band up the whole wall", d[0], d[1], "wet band reaches")
	d = _drawn(STATES["on-site"])
	for mi in _zone_meshes(d[0], "laundry-floor"):
		mi.set_instance_shader_parameter("wet_radius", 0.0)
	_control("wet laundry floor with no water drawn", d[0], d[1], "draws no patch")
	# replace-flooring leaves the wall 40% dried: a band still at its on-site height ignores the drying progress.
	d = _drawn(STATES["replace-flooring"])
	for mi in _zone_meshes(d[0], "lounge-wall"):
		mi.set_instance_shader_parameter("wet_height", WALL_M * WET_AREA["lounge-wall"] / 100.0)
	_control("damp band that ignores the drying progress", d[0], d[1], "wet band reaches")

	# Demo slice item 4: the hidden wall drawn wet before the meter, left dry after it, a meter on the wall before it is
	# used or missing after, a meter screen that disagrees with the service, and a label held back until the meter.
	d = _drawn(STATES["on-site"], [])
	_zone_piece(d[0], "lounge-wall").set_surface_override_material(0, load(RWClaimSite.MATERIALS["wall"]["wet"]))
	_control("hidden wall drawn wet before the meter", d[0], d[1], "not yet found by the meter", [])
	d = _drawn(STATES["on-site"])
	_zone_piece(d[0], "lounge-wall").set_surface_override_material(0, load(RWClaimSite.MATERIALS["wall"]["dry"]))
	_control("hidden wall left dry after the meter", d[0], d[1], "zone lounge-wall is wet")
	d = _drawn(STATES["on-site"], [])
	RWClaimSite._place_meter(d[0], d[1][RWTypes.ZONEID_ALL.find("lounge-wall")])
	_control("meter on the wall before it is used", d[0], d[1], "drawn before it is used", [])
	d = _drawn(STATES["on-site"])
	d[0].get_node("meter").free()
	_control("meter used but not drawn", d[0], d[1], "not drawn on the wall")
	d = _drawn(STATES["dry-in-place"])
	(d[0].get_node("meter_read") as Label3D).text = ABOVE_DRY
	_control("meter reading above dry standard on a dried wall", d[0], d[1], "meter reads")
	d = _drawn(STATES["on-site"])
	d[0].get_node("dry_meter").free()
	_control("dry standard meter missing after the meter is used", d[0], d[1], "dry standard meter is missing")
	d = _drawn(STATES["on-site"])
	(d[0].get_node("dry_meter") as Node3D).position = Vector3(3.0, 0.6, 2.165)
	_control("dry standard meter on the damaged wall", d[0], d[1], "stands on the damaged wall panel")
	d = _drawn(STATES["on-site"], [])
	(d[0].get_node("zone_lounge-wall") as Label3D).text = ""
	_control("wall label held back until the meter", d[0], d[1], "label for zone lounge-wall shows", [])

	# Demo slice item 5: a time-lapse that starts at the new size, a piece that skips it, one that does not shrink half
	# way, a caption with hours the service did not send, one played for the power-on shortcut, and a caption at rest.
	_lapse_control("time-lapse that starts at the new size", "dry-in-place", "new-size", "the time-lapse starts at")
	_lapse_control("piece that skips the time-lapse", "dry-in-place", "skip", "the time-lapse keeps the material")
	_lapse_control("time-lapse that does not shrink half way", "replace-flooring", "stuck", "half way, not between")
	_lapse_control("caption that names hours", "lift-and-dry", "caption", "caption reads")
	_lapse_control("caption without the 10% drying goal", "lift-and-dry", "no-goal", "caption reads")
	_lapse_control("time-lapse played for the power-on shortcut", "power-on-shortcut", "shortcut", "time-lapse due is true")
	d = _drawn(STATES["on-site"])
	RWClaimSite.place_lapse_read(d[0], "Time-lapse")
	_control("caption drawn with no time-lapse", d[0], d[1], "while no time-lapse runs")

	d = _drawn(STATES["on-site"])
	d[0].get_node("zone_lounge-carpet").free()
	_control("lounge carpet zone label removed", d[0], d[1], "label for zone lounge-carpet missing")

	d = _drawn(STATES["on-site"])
	(d[0].get_node("zone_laundry-floor") as Label3D).text = "Laundry floor tiles\nwet area 100% | dried 100%"
	_control("zone label showing a value the service did not send", d[0], d[1], "label for zone laundry-floor shows")

	# The lounge wall panel moved 1 m into the lounge: right file, kind, zone and material, wrong place.
	d = _drawn(STATES["on-site"])
	(d[0].get_node("piece_13") as Node3D).position.z += 1.0
	_control("lounge wall panel out of place", d[0], d[1], "piece_13: placed at")

	d = _drawn(STATES["on-site"])
	(d[0].get_node("piece_13") as Node3D).rotation_degrees.y = 90.0
	_control("lounge wall panel turned", d[0], d[1], "piece_13: placed at")

	# The washing machine's door glass painted with the trim material: an audited material on the wrong role.
	d = _drawn(STATES["on-site"])
	var wm := RWHomeBase._meshes(d[0].get_node("prop_0"), [])[0] as MeshInstance3D
	for s in wm.mesh.get_surface_count():
		if wm.mesh.surface_get_name(s) == "glass":
			wm.set_surface_override_material(s, load(RWHomeBase.ROLE_MATERIALS["trim"]))
	_control("washing machine glass drawn as trim", d[0], d[1], "its role takes res://assets/materials/glass.tres")

	d = _drawn(STATES["on-site"])
	(d[0].get_node("prop_0") as Node3D).position.x -= 2.0
	_control("washing machine out of place", d[0], d[1], "prop_0: placed at")

	d = _drawn(STATES["on-site"])
	d[0].get_node("piece_13").free()
	_control("lounge wall panel deleted", d[0], d[1], "piece_13 declared in claim_site.gd is missing")

	d = _drawn(STATES["on-site"])
	(d[0].get_node("prop_0") as Node3D).visible = false
	_control("washing machine hidden", d[0], d[1], "prop_0")

	d = _drawn(STATES["on-site"])
	(d[0].get_node("zone_lounge-carpet") as Node3D).position.y += 5.0
	_control("lounge carpet label lifted 5 m", d[0], d[1], "label for zone lounge-carpet floats at")

	d = _drawn(STATES["on-site"])
	(RWHomeBase._meshes(d[0].get_node("piece_13"), [])[0] as MeshInstance3D).transparency = 1.0
	_control("lounge wall panel fully transparent", d[0], d[1], "mesh is see-through")

	d = _drawn(STATES["on-site"])
	(d[0].get_node("zone_lounge-wall") as Label3D).no_depth_test = false
	_control("lounge wall label hidden by walls", d[0], d[1], "label for zone lounge-wall has no_depth_test")

	d = _drawn(STATES["on-site"])
	(d[0].get_node("zone_lounge-wall") as Label3D).scale = Vector3.ONE * 0.1
	_control("lounge wall label shrunk", d[0], d[1], "label for zone lounge-wall is scaled")

	d = _drawn(STATES["on-site"])
	d[0].get_node("yard_0_0").free()
	_control("yard slab deleted", d[0], d[1], "yard_0_0 declared in claim_site.gd is missing")

	d = _drawn(STATES["on-site"])
	(d[0].get_node("zone_lounge-wall") as Label3D).offset = Vector2(2000, 0)
	_control("lounge wall label drawn offset", d[0], d[1], "label for zone lounge-wall is drawn offset")

	# The whole site shifted 2 m by moving the world root; every piece keeps its declared local place.
	d = _drawn(STATES["on-site"])
	(d[0] as Node3D).position.x += 2.0
	_control("world root moved", d[0], d[1], "the world root is moved")

	# The washing machine's mesh moved inside its own instance; the prop node stays where it is declared.
	d = _drawn(STATES["on-site"])
	(RWHomeBase._meshes(d[0].get_node("prop_0"), [])[0] as Node3D).position.y += 0.5
	_control("mesh moved inside the washing machine", d[0], d[1], "moved inside the piece")

	d = _drawn(STATES["on-site"])
	d[0].add_child(CSGBox3D.new())
	_control("CSG box in the world", d[0], d[1], "cannot check")

	# Round 7: settings outside the old fixed list that hide or move a label, and a mesh drawn as a shadow only or culled.
	d = _drawn(STATES["on-site"])
	(d[0].get_node("zone_lounge-wall") as Label3D).material_override = StandardMaterial3D.new()
	_control("lounge wall label drawn with another material", d[0], d[1], "label for zone lounge-wall has material_override")

	d = _drawn(STATES["on-site"])
	(d[0].get_node("zone_lounge-wall") as Label3D).custom_aabb = AABB(Vector3(100, 100, 100), Vector3.ONE)
	_control("lounge wall label culled by its bounding box", d[0], d[1], "label for zone lounge-wall has custom_aabb")

	d = _drawn(STATES["on-site"])
	(d[0].get_node("zone_lounge-wall") as Label3D).horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	_control("lounge wall label drawn off its anchor by alignment", d[0], d[1], "label for zone lounge-wall has horizontal_alignment")

	d = _drawn(STATES["on-site"])
	(RWHomeBase._meshes(d[0].get_node("piece_13"), [])[0] as MeshInstance3D).cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY
	_control("lounge wall panel drawn as a shadow only", d[0], d[1], "piece_13: mesh is drawn as a shadow only")

	d = _drawn(STATES["on-site"])
	(RWHomeBase._meshes(d[0].get_node("piece_13"), [])[0] as MeshInstance3D).custom_aabb = AABB(Vector3(100, 100, 100), Vector3.ONE)
	_control("lounge wall panel culled by its bounding box", d[0], d[1], "piece_13: mesh is drawn as a shadow only or has a custom bounding box")

	# Demo slice item 2b: furniture is a listed prop. Manifest defects are planted in a copy of the manifest.
	var listed: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(PROPS_MANIFEST))
	var unlisted: Dictionary = listed.duplicate(true)
	unlisted.models = unlisted.models.filter(func(m: Dictionary) -> bool: return m.asset != "Sofa_01")
	_manifest_control("sofa not in the manifest", unlisted, "furniture Sofa_01/Sofa_01_1k.gltf is not listed")
	var changed: Dictionary = listed.duplicate(true)
	changed.models[0].files[0].sha256 = "0".repeat(64)
	_manifest_control("prop file whose bytes differ from the manifest", changed, "differs from the manifest")
	var licensed: Dictionary = listed.duplicate(true)
	licensed.models[0].licence = "CC-BY 4.0"
	_manifest_control("prop with a licence that is not CC0", licensed, "not CC0 1.0")

	d = _drawn(STATES["on-site"])
	(RWHomeBase._meshes(d[0].get_node("furn_0"), [])[0] as MeshInstance3D).set_surface_override_material(0, load(RWClaimSite.MATERIALS["wall"]["dry"]))
	_control("sofa drawn with the wall material", d[0], d[1], "furniture draws its own glTF material")

	d = _drawn(STATES["on-site"])
	(d[0].get_node("furn_0") as Node3D).position.x += 1.0
	_control("sofa out of place", d[0], d[1], "furn_0: placed at")

	# Demo slice item 2b part 2: a window's glass painted with the wall material, and three broken cutaways.
	d = _drawn(STATES["on-site"])
	for node in d[0].get_children():
		if node.has_meta("kind") and node.get_meta("kind") == "window":
			var win := RWHomeBase._meshes(node, [])[0] as MeshInstance3D
			for s in win.mesh.get_surface_count():
				if win.mesh.surface_get_name(s) == "glass":
					win.set_surface_override_material(s, load(RWClaimSite.MATERIALS["wall"]["dry"]))
			break
	_control("window glass drawn as wall", d[0], d[1], "its role takes res://assets/materials/window_glass.tres")

	var cut := RWClaimSite.build_world()
	RWClaimSite.apply_cutaway(cut, "claim-wide")
	(cut.get_node("piece_13") as Node3D).visible = false
	_cutaway_control("cutaway hides the lounge wall", cut, "claim-wide", "piece_13 is hidden in view claim-wide")

	cut = RWClaimSite.build_world()
	RWClaimSite.apply_cutaway(cut, "claim-wide")
	for node in cut.get_children():
		if node.has_meta("kind") and node.get_meta("kind") == "roof":
			(node as Node3D).visible = true
	_cutaway_control("roof left on in the overhead view", cut, "claim-wide", "is shown in view claim-wide; the cutaway hides it")

	cut = RWClaimSite.build_world()
	RWClaimSite.apply_cutaway(cut, "lounge-eye")
	(cut.get_node("zone_lounge-carpet") as Node3D).visible = true
	_cutaway_control("zone label drawn at eye height", cut, "lounge-eye", "zone_lounge-carpet is shown in view lounge-eye")

	# Release review of 899a09d: a roof sheet that says it is a wall, and a listed sofa mesh under an unlisted folder.
	cut = RWClaimSite.build_world()
	for node in cut.get_children():
		if SceneAudit.cutaway_kind(node) == "roof":
			node.set_meta("kind", "wall")
			break
	RWClaimSite.apply_cutaway(cut, "claim-wide")
	_cutaway_control("roof sheet labelled as a wall", cut, "claim-wide", "is shown in view claim-wide; the cutaway hides it")

	# Release review of 0aa6ab3: a roof sheet and a window gone from the house.
	for gone in [["roof_gable_2.glb", "required piece roof_gable_2.glb at x 3.00, z 1.00, turned 0 is drawn 0 times"],
			["window_2.glb", "required piece window_2.glb at x 1.00, z 8.00, turned 0 is drawn 0 times"]]:
		d = _drawn(STATES["on-site"])
		for node in d[0].get_children():
			var ms: Array = RWHomeBase._meshes(node, [])
			if String(node.name).begins_with("piece_") and not ms.is_empty() and String((ms[0] as MeshInstance3D).mesh.resource_path).get_slice("::", 0).get_file() == gone[0]:
				d[0].remove_child(node)
				node.free()
				break
		_control("%s removed from the house" % gone[0], d[0], d[1], gone[1])

	# Release review of dad8532: a roof mesh second inside the lounge wall panel.
	cut = RWClaimSite.build_world()
	for node in cut.get_children():
		if SceneAudit.cutaway_kind(node) == "roof":
			cut.get_node("piece_13").add_child(RWHomeBase._meshes(node, [])[0].duplicate())
			break
	RWClaimSite.apply_cutaway(cut, "claim-wide")
	_cutaway_control("roof mesh second inside the lounge wall panel", cut, "claim-wide", "piece_13 mixes cutaway and other meshes")

	d = _drawn(STATES["on-site"])
	var sofa := RWHomeBase._meshes(d[0].get_node("furn_0"), [])[0] as MeshInstance3D
	var copy := sofa.duplicate() as MeshInstance3D
	var moved := sofa.mesh.duplicate() as Mesh
	moved.take_over_path(RWClaimSite.PROPS_DIR + "unlisted/Sofa_01_1k.gltf::ArrayMesh_1")
	copy.mesh = moved
	sofa.get_parent().add_child(copy)
	_control("listed sofa basename under an unlisted folder", d[0], d[1], "is not from the audited kit files")

	d = _drawn(STATES["on-site"])
	before = fails.size()
	audit(d[0], d[1], "<control aftermath: untouched world after all controls>")
	d[0].free()
	if fails.size() != before:
		_fail("control aftermath: a control leaked into later worlds")
	else:
		print("control aftermath after all controls: clean")
