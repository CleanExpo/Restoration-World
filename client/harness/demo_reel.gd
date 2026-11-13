extends SceneTree
## Demo slice item 8: the 60 s Burst Hose reel. Engine footage drawn by the game's own claim-site code (build_world,
## apply_zones, apply_cutaway, wet_looks, apply_lapse, place_lapse_read) with the service's numbers from
## l2_zone_values.json and the claim site's own time-lapse caption (RWClaimSite.LAPSE_TEXT), under a scripted camera.
## Run by tools/make_reel.py under Movie Maker at a fixed frame rate, so every frame moves the reel on by 1 / FPS s. No
## hose spray and no technician: neither is built yet. For make_reel.py to check, it prints "SHOT <n> <name>" as each
## shot starts and "LAPSE_READ <caption>" once, and after each shot it stops (quit 1) if a node that shot needs is gone.
const FPS := 30
const VALUES := "res://harness/l2_zone_values.json"
const OPTION := "dry-in-place"
const TITLE := "Restoration World"
const SUBTITLE := "Level 2: The Burst Hose"
const NOTE := "Engine footage. Every value on screen comes from the game's service."
## [name, seconds, from pose, to pose, look]. A pose is [position, look-at target, fov]. look: what the house shows -
## card (a title card over black), on-site (the claim as it arrives; the lounge wall looks dry), meter (the meter goes on
## the wall and the damp band rises), lapse (the drying time-lapse to OPTION's state), dried (OPTION's state).
const SHOTS := [
	["title", 3.0, null, null, "card"],
	["exterior crane down", 6.0, [Vector3(14.0, 8.0, 16.5), Vector3(5.5, 1.0, 5.0), 45.0], [Vector3(14.0, 2.4, 16.5), Vector3(5.5, 2.0, 5.0), 45.0], "on-site"],
	["lounge push-in", 5.0, [Vector3(0.7, 1.6, 2.3), Vector3(4.2, 0.9, 7.6), 72.0], [Vector3(1.1, 1.55, 3.0), Vector3(4.2, 0.9, 7.6), 60.0], "on-site"],
	["laundry dolly", 6.0, [Vector3(1.4, 4.8, 0.5), Vector3(2.8, 0.0, 1.3), 62.0], [Vector3(3.8, 4.8, 0.5), Vector3(5.0, 0.0, 1.3), 62.0], "on-site"],
	["lounge track", 6.0, [Vector3(1.0, 8.0, 9.5), Vector3(1.5, 0.0, 4.5), 50.0], [Vector3(5.0, 8.0, 9.5), Vector3(5.0, 0.0, 4.5), 50.0], "on-site"],
	["equipment pass", 6.0, [Vector3(9.5, 2.2, 3.5), Vector3(6.75, 0.4, 5.3), 50.0], [Vector3(8.6, 2.2, 8.2), Vector3(6.75, 0.4, 5.3), 50.0], "on-site"],
	["meter reading", 7.0, [Vector3(6.2, 1.6, 5.6), Vector3(4.6, 0.8, 2.1), 55.0], [Vector3(5.6, 1.5, 4.6), Vector3(4.6, 0.8, 2.1), 55.0], "meter"],
	["drying time-lapse", 10.0, [Vector3(5.2, 16.0, 7.6), Vector3(4.6, 0.0, 3.2), 50.0], [Vector3(5.2, 16.0, 7.6), Vector3(4.6, 0.0, 3.2), 50.0], "lapse"],
	["restored lounge", 6.0, [Vector3(1.1, 1.55, 3.0), Vector3(4.2, 0.9, 7.6), 60.0], [Vector3(0.9, 1.55, 2.5), Vector3(4.2, 0.9, 7.6), 65.0], "dried"],
	["pull back", 3.0, [Vector3(5.2, 16.0, 7.6), Vector3(4.6, 0.0, 3.2), 50.0], [Vector3(5.2, 34.0, 12.0), Vector3(4.6, 0.0, 3.2), 50.0], "dried"],
	["end", 2.0, null, null, "card"],
]
## The time-lapse shot holds still this long before and after the time-lapse itself.
const LAPSE_HOLD_S := 1.0
const RISE_START_S := 1.0
## When the reel prints the caption on screen: the middle of the time-lapse itself. c_escape() puts LAPSE_TEXT's newline on
## one line, as the string literal in claim_site.gd spells it; make_reel.py compares the two.
const LAPSE_READ_AT_S := LAPSE_HOLD_S + RWClaimSite.DRY_LAPSE_S / 2.0
## The nodes a look must leave in the world at the end of its shot.
const MUST_HAVE := {
	"meter": ["meter", "meter_read", "dry_meter", "dry_read"],
	"lapse": ["meter", "meter_read", "dry_meter", "dry_read"],
	"dried": ["meter", "meter_read", "dry_meter", "dry_read"],
}

var _world: Node3D
var _cam: Camera3D
var _card: CanvasLayer
var _zones := {}


func _initialize() -> void:
	_run()


func _run() -> void:
	var v: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(VALUES))
	_zones["on-site"] = _zones_for(v, v.onSite)
	_zones["dried"] = _zones_for(v, v.after[OPTION])
	root.add_child(RWHomeBase.build_environment())
	root.add_child(RWHomeBase.build_sun())
	_world = RWClaimSite.build_world()
	root.add_child(_world)
	_cam = Camera3D.new()
	root.add_child(_cam)
	_cam.make_current()
	_card = _build_card()
	root.add_child(_card)
	for i in SHOTS.size():
		var shot: Array = SHOTS[i]
		print("SHOT %d %s" % [i + 1, shot[0]])
		await _film(shot)
		var missing := _missing(shot[4])
		if not missing.is_empty():
			printerr("REEL STOPPED after shot %d %s: missing %s" % [i + 1, shot[0], ", ".join(missing)])
			quit(1)
			return
	quit(0)


static func _zones_for(v: Dictionary, progress: Array) -> Array:
	var zones := []
	for i in v.zones.size():
		var z: Dictionary = v.zones[i]
		zones.append({"id": z.id, "label": z.label, "wetAreaPercent": int(z.wetAreaPercent), "dryingProgressPercent": int(progress[i])})
	return zones


func _film(shot: Array) -> void:
	var look: String = shot[4]
	var seconds: float = shot[1]
	_card.visible = look == "card"
	var looks := {}
	if look == "on-site":
		RWClaimSite.apply_zones(_world, _zones["on-site"], [])
	elif look in ["meter", "lapse"]:
		RWClaimSite.apply_zones(_world, _zones["on-site"], RWClaimSite.HIDDEN_ZONES)
		looks = RWClaimSite.wet_looks(_world)
		if look == "lapse":
			RWClaimSite.apply_zones(_world, _zones["dried"], RWClaimSite.HIDDEN_ZONES)
	elif look == "dried":
		RWClaimSite.apply_zones(_world, _zones["dried"], RWClaimSite.HIDDEN_ZONES)
	var view := "exterior" if shot[0] in ["exterior crane down", "lounge push-in", "restored lounge"] else "claim-wide"
	RWClaimSite.apply_cutaway(_world, view)
	var frames := roundi(seconds * FPS)
	for f in frames:
		var t := float(f) / FPS
		if shot[2] != null:
			var k := smoothstep(0.0, 1.0, t / seconds)
			_cam.look_at_from_position(shot[2][0].lerp(shot[3][0], k), shot[2][1].lerp(shot[3][1], k))
			_cam.fov = lerpf(shot[2][2], shot[3][2], k)
		if look == "meter":
			_rise(looks, clampf((t - RISE_START_S) / RWClaimSite.METER_REVEAL_S, 0.0, 1.0))
		elif look == "lapse":
			_lapse(looks, (t - LAPSE_HOLD_S) / RWClaimSite.DRY_LAPSE_S)
			if f == roundi(LAPSE_READ_AT_S * FPS):
				var read := _world.get_node_or_null("lapse_read") as Label3D
				print("LAPSE_READ " + (read.text.c_escape() if read else "<no caption>"))
		await process_frame


## What a look's shot was meant to leave and did not: MUST_HAVE nodes missing from the world, and the card if a card
## shot ended with it hidden.
func _missing(look: String) -> Array:
	var missing := []
	for node_name: String in MUST_HAVE.get(look, []):
		if _world.get_node_or_null(node_name) == null:
			missing.append(node_name)
	if look == "card" and not _card.visible:
		missing.append("card")
	return missing


## The damp band rising after the meter goes on, as the claim site draws it (_rise there).
func _rise(looks: Dictionary, k: float) -> void:
	for piece in _world.get_children():
		if looks.has(String(piece.name)) and String(piece.get_meta("zone")) in RWClaimSite.HIDDEN_ZONES:
			for mi in RWHomeBase._meshes(piece, []):
				mi.set_instance_shader_parameter("wet_height", float(piece.get_meta("wet_height")) * smoothstep(0.0, 1.0, k))


## The drying time-lapse, as the claim site plays it (_lapse there): before it the on-site look, during it the shrink
## under the caption, after it OPTION's state.
func _lapse(looks: Dictionary, part: float) -> void:
	if part < 0.0:
		RWClaimSite.apply_lapse(_world, looks, 0.0)
	elif part < 1.0:
		RWClaimSite.apply_lapse(_world, looks, smoothstep(0.0, 1.0, part))
		RWClaimSite.place_lapse_read(_world, RWClaimSite.LAPSE_TEXT)
	elif _world.get_node_or_null("lapse_read") != null:
		RWClaimSite.apply_zones(_world, _zones["dried"], RWClaimSite.HIDDEN_ZONES)
		RWClaimSite.place_lapse_read(_world, "")


func _build_card() -> CanvasLayer:
	var layer := CanvasLayer.new()
	layer.layer = 20
	var back := ColorRect.new()
	back.color = Color.BLACK
	back.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(back)
	var box := VBoxContainer.new()
	box.set_anchors_preset(Control.PRESET_FULL_RECT)
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	layer.add_child(box)
	for line: Array in [[TITLE, 96], [SUBTITLE, 48], [NOTE, 28]]:
		var l := Label.new()
		l.text = line[0]
		l.add_theme_font_size_override("font_size", line[1])
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		box.add_child(l)
	return layer
