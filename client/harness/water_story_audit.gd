extends SceneTree
## Checks the water story. Run:
##   <godot console exe> --headless --path client --script res://harness/water_story_audit.gd [-- --control]
## 1. Map: hose_map.tres holds the values hose_map.json lists (sha256), the tap goes off before the water settles, and the
##    water reaches the kitchen, the dining table and the study but not the front of the house.
## 2. Words: the screen carries the word Illustrative and no stage shows a figure (a digit) to the player.
## 3. House (needs the see-through house, client/levels/see_through_house; says SKIPPED without it): every water sheet
##    follows the cut, the water adds no more than 4,000 triangles and with the house and its heaviest trial cut stays
##    inside 150,000 (docs/BRIEF.md), and it takes itself away without a trace. Markers: what one is told is what the
##    picture shows, kickboards count as cabinet and the fridge, handles and oven do not, and only a dry spot of the same
##    material, well away from the water, counts as a comparison.
##    Triangles are counted once each. This is not a frame time and does not count the soak over cut faces a second time.
## 4. Taps: a point of the screen turned into a ray and back again is the same point, with the picture shifted.
## `--control` plants one defect for each of 1 to 4 and fails unless each is found.
## Not in CI. Exit 0 = all pass, 1 = a check failed.

const DIR := "res://assets/water_story/"
const HOUSE := "res://levels/see_through_house/see_through_house.gd"
const OWN_LIMIT := 4_000
const LIMIT := 150_000

var _bad := []
var _note := ""


func _initialize() -> void:
	_run.call_deferred()   # the camera check needs a window that is already in the tree


func _run() -> void:
	var control := "--control" in OS.get_cmdline_user_args()
	var map := (load(DIR + "hose_map.tres") as Texture2D).get_image()
	_bad.append_array(_map(map))
	_bad.append_array(_words(RWWaterViewer.STAGES, RWWaterViewer.LABEL))
	_bad.append_array(_words([], RWWaterViewer.LABEL_SMALL))
	_bad.append_array(_taps(false))
	if ResourceLoader.exists(HOUSE):
		_bad.append_array(_house(false))
	else:
		_note = ", house checks SKIPPED (no see-through house here)"
	if control:
		var spoilt: Image = map.duplicate()
		spoilt.set_pixel(5, 5, Color(0, 0, 0))
		_expect("a changed map", _map(spoilt))
		var stages := RWWaterViewer.STAGES.duplicate(true)
		stages[1][11] = "The water is 3 mm deep."
		_expect("a figure in a stage", _words(stages, RWWaterViewer.LABEL))
		_expect("a missing label", _words(RWWaterViewer.STAGES, "Water"))
		_expect("a tap read without the picture's shift", _taps(true))
		if ResourceLoader.exists(HOUSE):
			var found := _house(true)
			_expect("water left behind and too heavy", found.filter(func(f: String) -> bool: return not f.begins_with("MARKERS")))
			_expect("a dry spot beside the water taken as a comparison", found.filter(func(f: String) -> bool: return f.begins_with("MARKERS: a dry")))
	for b: String in _bad:
		printerr("FAIL ", b)
	print("WATER STORY AUDIT: %s, %d findings%s" % ["FAIL" if _bad else "PASS", _bad.size(), _note])
	quit(1 if _bad else 0)


func _expect(what: String, found: Array) -> void:
	if found.is_empty():
		_bad.append("CONTROL: %s was not found" % what)


func _map(map: Image) -> Array:
	var bad := []
	var info: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(DIR + "hose_map.json"))
	var h := HashingContext.new()
	h.start(HashingContext.HASH_SHA256)
	h.update(map.get_data())
	if h.finish().hex_encode() != info.sha256_of_values:
		bad.append("MAP: the values are not the ones hose_map.json lists")
	var at := func(x: float, z: float) -> float: return map.get_pixel(int(x / info.cell_m), int(z / info.cell_m)).r
	for wet: Array in [["kitchen", 10.0, 1.2], ["dining table", 9.8, 3.9], ["study", 7.9, 1.0], ["wall between kitchen and study", 8.16, 1.2]]:
		if at.call(wet[1], wet[2]) > info.settled:
			bad.append("MAP: the water never reaches the %s" % wet[0])
	for dry: Array in [["front window", 8.4, 9.0], ["front bedroom", 2.0, 8.0], ["laundry", 2.0, 3.8]]:
		if at.call(dry[1], dry[2]) <= info.settled:
			bad.append("MAP: the water reaches the %s" % dry[0])
	return bad


func _words(stages: Array, label: String) -> Array:
	var bad := []
	if not label.contains("Illustrative"):
		bad.append("WORDS: the screen does not say Illustrative")
	var digit := RegEx.create_from_string("\\d")
	for s: Array in stages:
		for t: String in [s[0], s[11], s[12], s[13]]:
			if digit.search(t):
				bad.append("WORDS: a figure with no source: " + t)
	return bad


## A marker has to land under the finger although the picture is shifted to clear the card.
func _taps(spoil: bool) -> Array:
	var bad := []
	var cam := Camera3D.new()
	root.add_child(cam)
	cam.position = Vector3(7.6, 1.45, 6.2)
	cam.rotation = Vector3(-0.3, -0.4, 0.0)
	for shift: Vector2 in [Vector2(0.018, 0.0), Vector2(0.0, -0.012)]:
		cam.set_frustum(0.05, shift, 0.05, 200.0)
		for part: Vector2 in [Vector2(0.1, 0.2), Vector2(0.5, 0.5), Vector2(0.4, 0.9)]:
			var at := part * root.get_visible_rect().size
			var way := cam.project_ray_normal(at) if spoil else RWWaterViewer.ray(cam, at)
			if cam.unproject_position(cam.position + way * 4.0).distance_to(at) > 1.0:
				bad.append("TAPS: a tap at %s lands somewhere else" % at)
	cam.free()
	return bad


func _markers(house: Node3D, water: RWWaterStory, spoil: bool) -> Array:
	var bad := []
	for kick: Vector3 in [Vector3(11.0, 0.1, 0.77), Vector3(11.4, 0.1, 2.6), Vector3(9.6, 0.1, 2.4)]:   # back run, side run, island
		if not RWWaterStory.soft("black_metal", kick):
			bad.append("MARKERS: the kickboard at %s is not counted as cabinet" % kick)
	for metal: Vector3 in [Vector3(8.6, 0.05, 0.9), Vector3(11.0, 0.7, 0.77), Vector3(11.4, 0.105, 2.0)]:   # fridge, handle, oven
		if RWWaterStory.soft("black_metal", metal):
			bad.append("MARKERS: the steel at %s is counted as cabinet" % metal)
	# The same three wet places each time, then one dry marker: only the last is a fair comparison.
	var edge := 3.2
	while water.reached(Vector3(7.0, 0.008, edge)):
		edge += 0.01
	var near := edge   # the first point with no water within 0.45 m of it is still too close
	while range(720).any(func(i: int) -> bool: return water.reached(Vector3(7.0, 0.008, near) + Vector3(0.45 * (i % 10 + 1) / 10.0, 0, 0).rotated(Vector3.UP, TAU * (i / 10) / 72.0))):
		near += 0.01
	for dry: Array in [[Vector3(7.0, 0.008, near), "oak_floor", false], [Vector3(2.0, 0.008, 8.0), "carpet", false], [Vector3(7.0, 0.008, 9.5), "oak_floor", true]]:
		var screen := RWWaterViewer.new()
		screen.viewer = (load(RWWaterViewer.HOUSE_VIEWER) as GDScript).new()
		screen.viewer.house = house
		screen.water = water
		for wet: Array in [[Vector3(8.7, 0.008, 2.4), "floor", "oak_floor"], [Vector3(7.5, 0.12, 0.25), "lining", "paint"], [Vector3(7.0, 0.008, edge - 0.12), "floor", "oak_floor"]]:
			screen.mark(wet[0], wet[1], wet[2])
			if not screen.found(screen._markers[-1]):
				bad.append("MARKERS: the water at %s is not found" % wet[0])
		screen.mark(dry[0], "floor", dry[1])
		if screen._result().contains("every place that matters") != (dry[2] or spoil):
			bad.append("MARKERS: a dry %s spot at %s is judged wrongly as a comparison" % [dry[1], dry[0]])
		screen.viewer.free()
		screen.free()
	# The picture the learner is asked to tap shows wet boards and boards that are a fair comparison.
	var s: Array = RWWaterViewer.STAGES[RWWaterViewer.TEST]
	var asked := RWWaterViewer.new()
	asked.viewer = (load(RWWaterViewer.HOUSE_VIEWER) as GDScript).new()
	asked.viewer.house = house
	var cam := Camera3D.new()
	root.add_child(cam)
	asked.viewer._cam = cam
	cam.set_frustum(2.0 * 0.05 * tan(deg_to_rad(s[6]) / 2.0), Vector2.ZERO, 0.05, 200.0)
	cam.look_at_from_position(s[4], s[5])
	var seen := {}
	for i in 400:
		var hit := asked.pick(Vector2(i % 20 + 0.5, i / 20 + 0.5) / 20.0 * root.get_visible_rect().size)
		if hit.get("soaks", false):
			seen[hit.made_of + (" wet" if water.wet_at(hit.at, hit.layer, s[2]) else " clear" if water.clear_of(hit.at) else " near")] = true
	for need: String in ["oak_floor wet", "oak_floor clear", "paint near"]:
		if not seen.has(need):
			bad.append("MARKERS: the marker stage opens without any %s in the picture" % need)
	cam.free()
	asked.viewer.free()
	asked.free()
	return bad


func _house(spoil: bool) -> Array:
	var bad := []
	var house: Node3D = (load(HOUSE) as GDScript).new()
	root.add_child(house)
	house._caps = load("res://levels/see_through_house/house_caps.gd").new()
	var before := house.find_children("*", "", true, false).size()
	var water := RWWaterStory.new()
	root.add_child(water)
	water.setup(house)
	house.cut(Vector3(0, 0, 1), 1.25)
	water._process(0.0)
	for m in water._materials:
		if m.get_shader_parameter("cut_plane") != Vector4(0, 0, 1, 1.25):
			bad.append("HOUSE: part of the water ignores the cut")
			break
	# The study's back wall in the marker stage: the damp line stands between these two heights.
	if not water.wet_at(Vector3(7.5, 0.12, 0.25), "lining", 0.86) or water.wet_at(Vector3(7.5, 0.4 if not spoil else 0.05, 0.25), "lining", 0.86):
		bad.append("HOUSE: a marker is told something other than the damp line shows")
	# The water's edge, where the map has to be read as the picture reads it: dry beside the sliding door, wet in the study.
	if water.wet_at(Vector3(11.75, 0.18, 5.9), "lining", 0.86) or not water.wet_at(Vector3(6.25, 0.09, 0.25), "lining", 0.86):
		bad.append("HOUSE: a marker at the water's edge is told something other than the picture shows")
	bad.append_array(_markers(house, water, spoil))
	house.cut(Vector3.ZERO)
	var own := water.triangles() * (100 if spoil else 1)
	var all := own
	for id: String in house.parts:
		for mi: MeshInstance3D in house.parts[id]:
			for s in mi.mesh.get_surface_count():
				all += mi.mesh.surface_get_array_index_len(s) / 3
	var worst := 0
	for way: Array in [[Vector3.BACK, 10.0], [Vector3.RIGHT, 12.0], [Vector3.UP, 4.6]]:
		for i in 10:
			house.cut(way[0], way[1] * (i + 0.5) / 10.0)
			var faces := 0
			for id: String in house.parts:
				var cap: MeshInstance3D = house.get_node_or_null("Cut_" + id)
				if cap != null and cap.mesh != null:
					for s in cap.mesh.get_surface_count():
						faces += cap.mesh.surface_get_array_len(s) / 3
			worst = maxi(worst, faces)
	all += worst
	if not spoil:
		_note = ", water adds %d triangles, %d with the house and a trial cut, of %d" % [own, all, LIMIT]
	if own > OWN_LIMIT or all > LIMIT:
		bad.append("TRIANGLES: water %d of %d, all %d of %d" % [own, OWN_LIMIT, all, LIMIT])
	house.cut(Vector3.ZERO)
	var twice := 0
	for m: VisualInstance3D in water._mirrored:
		m.layers |= RWWaterStory.MIRROR_LAYER
		if m is MeshInstance3D:
			for s in (m as MeshInstance3D).mesh.get_surface_count():
				twice += (m as MeshInstance3D).mesh.surface_get_array_index_len(s) / 3
	if not spoil:
		_note += "; the mirror in the wet floor draws %d of them a second time, for two frames each time the view comes to rest" % twice
	root.remove_child(water)
	water.free()
	if house.find_children("*", "", true, false).size() != before + house.find_children("Cut_*", "MeshInstance3D", true, false).size():
		bad.append("HOUSE: something of the water's was left on the house")
	for m: VisualInstance3D in house.find_children("*", "VisualInstance3D", true, false):
		if m.layers & RWWaterStory.MIRROR_LAYER:
			bad.append("HOUSE: the mirror's mark was left on " + String(m.name))
	for c in house.find_children("Cut_*", "MeshInstance3D", true, false):
		if (c as MeshInstance3D).material_overlay != null:
			bad.append("HOUSE: a cut face still carries the water")
	house.free()
	return bad
