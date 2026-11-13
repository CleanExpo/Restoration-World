extends SceneTree
## House audit for A2 (founder, 21/10/2026: ten Australian house styles). Run:
##   <godot console exe> --headless --path client --script res://harness/house_audit.gd [-- --control]
## Builds every house the service's library lists (the A1 fixture, harness/a1_library_job.json, written from the service
## by tools/check_l2_values.py) with RWHouseBuilder and checks each against its model numbers:
##   - footprint: the floors cover widthM by depthM;
##   - storeys: one floor level per storey, each resting on the ceiling below;
##   - floor height: the ground floor's top is at floorHeightM;
##   - stumps: present only on a raised floor, each reaching from the ground to the floor;
##   - stairs: present only on a raised floor, standing on the ground, reaching the floor, no riser over RISER_MAX_M;
##   - roof form: gable walls only on a gable roof, a flat slab only on a flat roof;
##   - roof pitch: every pitched roof face slopes at roofPitchDeg; the ridge stands half the shorter side at the pitch
##     above the walls; the roof rests on the walls;
##   - verandah, party walls and parapet only where the model says, and a parapet stands above the roof;
##   - wall finish: brick and weatherboard walls carry their audited textured material, fibro its sheet joints;
##   - roof finish: tile, slate and iron roofs (and verandah roofs) carry their audited textured material.
## It does not judge the look; the per-type frames carry that. `--control` plants one defect per check and fails unless
## each raises its own named finding. Exit 0 = pass, 1 = a check failed, 2 = could not run.

const FIXTURE := "res://harness/a1_library_job.json"
const TOL := 0.01
const SLOPE_TOL_DEG := 0.5
const MODEL_KEYS := ["widthM", "depthM", "floorHeightM", "storeys", "wallFinish", "roofForm", "roofPitchDeg", "roofFinish",
	"verandah", "attached", "parapet"]
## The audited material (material_audit.gd) each textured finish must be drawn in, listed here and not read from the
## builder, so a builder that maps a finish to the wrong file or to a flat colour is caught.
const WALL_FILES := {"brick": "res://assets/materials/brick_wall.tres",
	"weatherboard": "res://assets/materials/weatherboard_wall.tres"}
const ROOF_FILES := {"iron": "res://assets/materials/roof.tres", "tile": "res://assets/materials/roof_tile.tres",
	"slate": "res://assets/materials/roof_slate.tres"}

var fails: Array[String] = []


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _init() -> void:
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(FIXTURE))
	if not (data is Dictionary and data.get("library") is Dictionary and data.library.get("houses") is Array):
		printerr("cannot read the library houses from ", FIXTURE)
		quit(2)
		return
	var houses: Array = data.library.houses
	if houses.size() != 10:
		_fail("the library lists %d houses, expected 10" % houses.size())
	for h in houses:
		var model: Variant = h.get("model")
		if not model is Dictionary or not MODEL_KEYS.all(func(k: String) -> bool: return (model as Dictionary).has(k)):
			_fail("%s: no complete model block" % h.get("id"))
			continue
		var built := RWHouseBuilder.build(model)
		audit(built, model, String(h.id))
		built.free()
	if "--control" in OS.get_cmdline_user_args():
		_controls(houses)
	if fails.is_empty():
		print("HOUSE AUDIT: PASS (%d houses)" % houses.size())
		quit(0)
	else:
		print("HOUSE AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)


## The box a mesh fills, in the house's own space.
static func box_of(mi: MeshInstance3D, house: Node3D) -> AABB:
	var xf := Transform3D.IDENTITY
	var n: Node = mi
	while n != house:
		xf = (n as Node3D).transform * xf
		n = n.get_parent()
	return xf * mi.get_aabb()


## The boxes of every mesh in the house's direct children of `kind` (and storey `s`, unless s is null).
static func boxes(house: Node3D, kind: String, s: Variant = null) -> Array[AABB]:
	var out: Array[AABB] = []
	for c in house.get_children():
		if c.get_meta("kind", "") == kind and (s == null or c.get_meta("storey", -2) == s):
			for mi in RWHomeBase._meshes(c, []):
				out.append(box_of(mi, house))
	return out


static func union(list: Array[AABB]) -> AABB:
	var u := list[0]
	for b in list:
		u = u.merge(b)
	return u


func audit(house: Node3D, m: Dictionary, label: String) -> void:
	var base := float(m.floorHeightM)
	var storeys := int(m.storeys)
	var floors := boxes(house, "floor")
	if floors.is_empty():
		_fail("%s: no floors" % label)
		return
	var plan := union(floors)
	if absf(plan.size.x - float(m.widthM)) > TOL or absf(plan.size.z - float(m.depthM)) > TOL:
		_fail("%s: footprint %.2f by %.2f m, model says %s by %s" % [label, plan.size.x, plan.size.z, m.widthM, m.depthM])
	var levels: Array = []
	for c in house.get_children():
		if c.get_meta("kind", "") == "floor" and not c.get_meta("storey") in levels:
			levels.append(c.get_meta("storey"))
	levels.sort()
	if levels != range(storeys):
		_fail("%s: storeys built %s, model says %d" % [label, levels, storeys])
	var ground_floor := union(boxes(house, "floor", 0)) if 0 in levels else plan
	if absf(ground_floor.end.y - base) > TOL:
		_fail("%s: floor top at %.2f m, model says %.2f" % [label, ground_floor.end.y, base])
	for s in range(1, levels.size()):
		var below := boxes(house, "ceiling", levels[s - 1])
		var here := boxes(house, "floor", levels[s])
		if below.is_empty() or here.is_empty() or absf(union(here).position.y - union(below).end.y) > TOL:
			_fail("%s: storey %d does not rest on the ceiling below" % [label, levels[s]])
	var stumps := boxes(house, "stump")
	if base > 0.0 and stumps.is_empty():
		_fail("%s: raised floor at %.2f m with no stumps" % [label, base])
	if base <= 0.0 and not stumps.is_empty():
		_fail("%s: stumps on a slab on ground" % label)
	for b in stumps:
		if absf(b.position.y) > TOL or absf(b.end.y - ground_floor.position.y) > TOL:
			_fail("%s: a stump does not reach from the ground (%.2f) to the floor (%.2f)" % [label, b.position.y, b.end.y])
			break
	var steps := boxes(house, "stairs")
	if base > 0.0 and steps.is_empty():
		_fail("%s: raised floor at %.2f m with no stairs" % [label, base])
	if base <= 0.0 and not steps.is_empty():
		_fail("%s: stairs on a slab on ground" % label)
	if not steps.is_empty():
		var tops: Array = [0.0]
		for b in steps:
			tops.append(b.end.y)
			if absf(b.position.y) > TOL:
				_fail("%s: a stair does not stand on the ground" % label)
				break
		tops.sort()
		if absf(tops[-1] - base) > TOL:
			_fail("%s: the stairs reach %.2f m, the floor is at %.2f" % [label, tops[-1], base])
		for i in range(1, tops.size()):
			if tops[i] - tops[i - 1] > RWHouseBuilder.RISER_MAX_M + 0.001:
				_fail("%s: a stair riser of %.3f m is over %.2f" % [label, tops[i] - tops[i - 1], RWHouseBuilder.RISER_MAX_M])
				break
	_audit_roof(house, m, label)
	_audit_finish(house, m, label)
	_audit_roof_finish(house, m, label)
	var verandah := not boxes(house, "verandah_deck").is_empty()
	if verandah != bool(m.verandah):
		_fail("%s: verandah %s, model says %s" % [label, verandah, m.verandah])
	var party := boxes(house, "party_wall").size()
	if (party == 2) != bool(m.attached) or party not in [0, 2]:
		_fail("%s: %d party walls, model says attached %s" % [label, party, m.attached])
	var parapets := boxes(house, "parapet")
	if parapets.is_empty() == bool(m.parapet):
		_fail("%s: %d parapet pieces, model says parapet %s" % [label, parapets.size(), m.parapet])
	elif not parapets.is_empty():
		var roof_top := -INF
		for b in boxes(house, "roof"):
			roof_top = maxf(roof_top, b.end.y)
		if union(parapets).end.y <= roof_top:
			_fail("%s: the parapet does not stand above the roof" % label)


func _audit_roof(house: Node3D, m: Dictionary, label: String) -> void:
	var form := String(m.roofForm)
	var pitch := float(m.roofPitchDeg)
	var walls := boxes(house, "wall", int(m.storeys) - 1)
	var ceilings := boxes(house, "ceiling", int(m.storeys) - 1)
	if walls.is_empty() or ceilings.is_empty():
		_fail("%s: no top storey to put the roof on" % label)
		return
	var wall_top := union(ceilings).end.y
	var gables := boxes(house, "gable").size()
	if (form == "gable") != (gables == 2):
		_fail("%s: %d gable walls on a %s roof (roof form)" % [label, gables, form])
	var low := INF
	var high := -INF
	var sloped := 0
	for c in house.get_children():
		if c.get_meta("kind", "") != "roof":
			continue
		var mi := c as MeshInstance3D
		var b := box_of(mi, house)
		low = minf(low, b.position.y)
		high = maxf(high, b.end.y)
		if mi.mesh is BoxMesh:
			if form != "flat":
				_fail("%s: a flat roof slab on a %s roof (roof form)" % [label, form])
			continue
		sloped += 1
		var n: Vector3 = (mi.mesh as ArrayMesh).surface_get_arrays(0)[Mesh.ARRAY_NORMAL][0]
		var slope := rad_to_deg(acos(clampf(absf(n.y), 0.0, 1.0)))
		if absf(slope - pitch) > SLOPE_TOL_DEG:
			_fail("%s: roof slope %.1f degrees, model says %.1f" % [label, slope, pitch])
	if low == INF:
		_fail("%s: no roof" % label)
		return
	if form == "flat" and sloped > 0:
		_fail("%s: sloped faces on a flat roof (roof form)" % label)
	if low > wall_top + TOL:
		_fail("%s: roof floats %.2f m above the walls" % [label, low - wall_top])
	var expected := 0.0 if form == "flat" else minf(float(m.widthM), float(m.depthM)) / 2.0 * tan(deg_to_rad(pitch))
	var ridge := high - wall_top if form != "flat" else 0.0
	if absf(ridge - expected) > 0.02:
		_fail("%s: ridge %.2f m above the walls, expected %.2f" % [label, ridge, expected])


## The walls are drawn in the model's finish: brick and weatherboard in their audited material, fibro with sheet joints
## varying along the wall, concrete plain.
func _audit_finish(house: Node3D, m: Dictionary, label: String) -> void:
	var finish := String(m.wallFinish)
	for c in house.get_children():
		if c.get_meta("kind", "") != "wall":
			continue
		var mat := RWHomeBase._meshes(c, [])[0].get_surface_override_material(0) as BaseMaterial3D
		if WALL_FILES.has(finish):
			if mat == null or mat.resource_path != WALL_FILES[finish]:
				_fail("%s: walls drawn as %s, model says wall finish %s in %s" % [label, _named(mat), finish, WALL_FILES[finish]])
			return
		if mat == null or mat.resource_name != "finish_" + finish:
			_fail("%s: walls drawn as %s, model says wall finish %s" % [label, _named(mat), finish])
			return
		var tex := mat.albedo_texture
		var want: String = "along" if finish == "fibro" else "plain"
		var got := "plain" if tex == null else ("up" if tex.get_height() > tex.get_width() else "along")
		if got != want or (tex != null and not mat.uv1_world_triplanar):
			_fail("%s: %s walls patterned %s, expected %s (wall finish)" % [label, finish, got, want])
		return
	_fail("%s: no walls (wall finish)" % label)


## Every roof face and verandah roof is drawn in the model's roof finish: tile, slate and iron in their audited material.
func _audit_roof_finish(house: Node3D, m: Dictionary, label: String) -> void:
	var finish := String(m.roofFinish)
	for c in house.get_children():
		if not c.get_meta("kind", "") in ["roof", "verandah_roof"]:
			continue
		var mat := (c as MeshInstance3D).material_override as BaseMaterial3D
		var ok: bool = mat != null and (mat.resource_path == ROOF_FILES[finish] if ROOF_FILES.has(finish)
			else mat.resource_name == "roof_" + finish)
		if not ok:
			_fail("%s: %s drawn as %s, model says roof finish %s" % [label, c.get_meta("kind"), _named(mat), finish])
			return


static func _named(mat: Material) -> String:
	if mat == null:
		return "nothing"
	return mat.resource_path if mat.resource_path != "" else mat.resource_name


func _controls(houses: Array) -> void:
	var by_id := {}
	for h in houses:
		if h.get("model") is Dictionary:
			by_id[h.id] = h.model
	for id in ["T1", "T3", "T4", "T6", "T7", "T8", "T9"]:
		if not by_id.has(id):
			_fail("control: %s has no model to plant defects in" % id)
			return
	var cases := [
		["slab house on stumps", "T1", {}, func(h: Node3D) -> void:
			var b := BoxMesh.new()
			b.size = Vector3(0.2, 0.3, 0.2)
			var mi := MeshInstance3D.new()
			mi.mesh = b
			mi.position = Vector3(2, 0.15, 2)
			mi.set_meta("kind", "stump")
			h.add_child(mi), "stumps on a slab"],
		["raised house with its stumps removed", "T3", {}, func(h: Node3D) -> void: _drop(h, "stump"), "no stumps"],
		["raised floor built on the ground", "T3", {"floorHeightM": 0.0}, Callable(), "floor top"],
		["a storey missing", "T6", {}, func(h: Node3D) -> void:
			for c in h.get_children():
				if c.get_meta("storey", -2) == 1:
					h.remove_child(c)
					c.free(), "storeys built"],
		["footprint too narrow", "T1", {"widthM": 10}, Callable(), "footprint"],
		["roof at the wrong pitch", "T3", {"roofPitchDeg": 20}, Callable(), "roof slope"],
		["hip roof on a gable house", "T8", {"roofForm": "hip"}, Callable(), "roof form"],
		["roof lifted off the walls", "T1", {}, func(h: Node3D) -> void:
			for c in h.get_children():
				if c.get_meta("kind", "") == "roof":
					(c as Node3D).position.y += 1.0, "roof floats"],
		["verandah missing", "T3", {"verandah": false}, Callable(), "verandah"],
		["terrace without party walls", "T7", {"attached": false}, Callable(), "party walls"],
		["terrace without its parapet", "T7", {"parapet": false}, Callable(), "parapet pieces"],
		["raised house with its stairs removed", "T3", {}, func(h: Node3D) -> void: _drop(h, "stairs"), "no stairs"],
		["stairs that stop short of the floor", "T3", {}, func(h: Node3D) -> void:
			for c in h.get_children():
				if c.get_meta("kind", "") == "stairs":
					(c as Node3D).scale.y = 0.8
					(c as Node3D).position.y *= 0.8, "the stairs reach"],
		["parapet lower than the roof", "T7", {}, func(h: Node3D) -> void:
			for c in h.get_children():
				if c.get_meta("kind", "") == "parapet":
					(c as Node3D).position.y -= 2.0, "parapet does not stand above"],
		["fibro house clad in weatherboard", "T4", {"wallFinish": "weatherboard"}, Callable(), "wall finish"],
		["weatherboard drawn in a flat colour", "T9", {}, func(h: Node3D) -> void:
			var plain := RWHouseBuilder.colour_material("finish_weatherboard", Color.WHITE)
			for c in h.get_children():
				if c.get_meta("kind", "") == "wall":
					RWHomeBase._meshes(c, [])[0].set_surface_override_material(0, plain), "wall finish"],
		["brick house drawn in the flat brick colour", "T1", {}, func(h: Node3D) -> void:
			var flat := RWHouseBuilder.colour_material("finish_brick", Color(0.42, 0.19, 0.14))
			for c in h.get_children():
				if c.get_meta("kind", "") == "wall":
					RWHomeBase._meshes(c, [])[0].set_surface_override_material(0, flat), "wall finish"],
		["tile roof drawn untextured", "T1", {}, func(h: Node3D) -> void:
			var flat := RWHouseBuilder.colour_material("roof_tile", Color(0.72, 0.38, 0.2))
			for c in h.get_children():
				if c.get_meta("kind", "") == "roof":
					(c as MeshInstance3D).material_override = flat, "roof finish"],
	]
	for c in cases:
		var truth: Dictionary = by_id[c[1]]
		var planted := truth.duplicate()
		planted.merge(c[2], true)
		var house := RWHouseBuilder.build(planted)
		if (c[3] as Callable).is_valid():
			(c[3] as Callable).call(house)
		var from := fails.size()
		audit(house, truth, "<control: %s>" % c[0])
		var found := false
		for i in range(from, fails.size()):
			if fails[i].contains(c[4]):
				found = true
		fails.resize(from)
		house.free()
		if found:
			print("control %s: caught" % c[0])
		else:
			_fail("control not caught: %s (no finding containing '%s')" % [c[0], c[4]])


static func _drop(house: Node3D, kind: String) -> void:
	for c in house.get_children():
		if c.get_meta("kind", "") == kind:
			house.remove_child(c)
			c.free()
