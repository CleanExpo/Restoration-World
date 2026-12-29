class_name RWHouseViewer
extends Node3D
## The see-through house on its own screen: look round it, lift layers off, pull it apart or cut it open. Moves the
## camera and the drawing only. It has no service client, sends nothing and shows no reading: a number appears only in a
## layer's note, with the source it came from.
## Drag to look round, wheel or pinch to move closer, right drag or two fingers to slide.

## What each layer is, for the note under the list: [what it does and why it matters to a restorer, source or ""].
const NOTES := {
	"tiles": ["Concrete tiles. Each course laps the one below. In this house a slipped tile lets water onto the foil, not straight into the room. Many older roofs have no foil.", ""],
	"sarking": ["Foil under the tile battens. In this house it carries leaks down to the gutter, so a ceiling stain can sit well away from the hole.", ""],
	"trusses": ["Factory-made pine trusses. They hold up the tiles and the ceiling.", ""],
	"eaves": ["Eave lining, fascia and gutter. An overflowing gutter can run back over the eave and into the wall.", ""],
	"ceiling_batts": ["Glasswool between the trusses. Wet batts sag, hold water on the ceiling board and lose their insulating value.", ""],
	"ceiling": ["Plasterboard on steel channels. Water pools on top of it before it shows below.", ""],
	"brick": ["One skin of brick, 110 mm thick. It keeps the weather off but does not hold the roof up. Rain does soak through it.", "House library, type T1"],
	"windows": ["Aluminium windows in timber reveals. Flashing under each sill, run at least 150 mm past the opening each side, should send water back outside.", "ABCB Housing Provisions 2022, 5.7.4"],
	"ties": ["The gap behind the brick, 25 to 75 mm clear by the code. Flashing at the bottom turns water out through weepholes no more than 1.2 m apart. Blocked weepholes keep the wall wet.", "ABCB Housing Provisions 2022, 5.7.2 and 5.7.5"],
	"wrap": ["Wall wrap over the frame. It laps over the flashings, so water that crosses the gap runs down it and back out. This one lets water vapour through; some foil wraps do not, and a frame behind those dries slower.", ""],
	"wall_batts": ["Glasswool between the studs. It hides a wet frame and slows its drying.", ""],
	"frame": ["The pine frame that holds the roof up, studs usually 450 to 600 mm apart. The bottom plate sits on the slab, so it gets wet first and dries last.", "YourHome, Lightweight framing"],
	"services": ["Hot and cold pipes, the hot water unit, drains, traps and power cables. Most inside water losses start here.", ""],
	"lining": ["Plasterboard, wall tiles, skirtings and architraves. Plasterboard wicks water up from the floor behind the skirting.", ""],
	"fitout": ["Cabinets and furniture. Kickboards hide water under cabinets.", ""],
	"floor": ["Carpet, vinyl, tile and timber-look boards. Each one dries differently over the same slab. The bathroom floor is drawn flat here; a real one falls to its waste.", ""],
	"slab": ["A concrete raft: 85 mm of concrete over foam pods, stiffened by ribs. It gives up moisture slowly.", "Draftsperson.net, notes on waffle pod slabs"],
	"ground": ["The garden and soil round the slab. Soil or paving piled above the flashing lets water in behind the brick.", ""],
}
## The question each layer puts to the person on the job. Questions only: the game's rules service holds the answers.
const ASKS := {
	"tiles": "Is a tile slipped or cracked uphill of the stain, not just above it?",
	"sarking": "Where did the foil carry the water before it dripped?",
	"trusses": "Is the timber only wet on the surface, or right through?",
	"eaves": "Did the water come in at the gutter line and not through the roof?",
	"ceiling_batts": "Can the board below carry the weight of wet batts while you work under it?",
	"ceiling": "Is water still sitting on top of the board? Is it safe to stand under?",
	"brick": "Is this outside water or inside water? They call for different repairs.",
	"windows": "Is the sill wet from the glass side or from behind the lining?",
	"ties": "Are the weepholes clear, and is garden soil piled above them?",
	"wrap": "Which side of the wrap is wet?",
	"wall_batts": "Can the batts dry where they are, or does the wall have to be opened?",
	"frame": "What does the bottom plate read, and what does a dry stud in the same house read?",
	"services": "Is the water off, and is the power safe, before a wall is opened?",
	"lining": "How far up has the board drawn the water, and does it go behind the tiles?",
	"fitout": "What is under the cabinets, and can you see it without taking them out?",
	"floor": "Is the slab wet under the covering, or only the covering?",
	"slab": "Is the slab dry enough to cover again, and how was that measured?",
	"ground": "Does the ground fall away from the house or towards it?",
}
## name: [camera, target, field of view, exposure, layers to hide, cut (normal, distance) or null]
const VIEWS := {
	"Street": [Vector3(14.6, 1.5, 21.6), Vector3(5.9, 1.45, 7.0), 40.0, 1.0, [], null],
	"Living room": [Vector3(11.35, 1.55, 3.75), Vector3(6.6, 1.0, 9.4), 68.0, 1.4, [], null],
	"Kitchen": [Vector3(6.0, 1.55, 6.6), Vector3(11.0, 0.95, 1.6), 62.0, 1.4, [], null],
	"Laundry": [Vector3(0.75, 1.6, 3.4), Vector3(3.05, 0.72, 4.35), 70.0, 1.4, [], null],
	"Roof off": [Vector3(14.2, 11.0, 18.6), Vector3(6.2, 0.2, 4.9), 40.0, 1.0, ["tiles", "sarking", "trusses", "eaves", "ceiling_batts", "ceiling", "services"], null],
	"Pulled apart": [Vector3(12.5, 8.2, 29.0), Vector3(6.0, 2.9, 5.0), 42.0, 1.0, [], null, 1.0],
	"Cut through": [Vector3(8.3, 2.3, 16.2), Vector3(6.1, 1.35, 5.0), 47.0, 1.0, [], [Vector3(0, 0, 1), 5.3]],
	"Inside the wall": [Vector3(0.9, 1.5, 11.8), Vector3(0.12, 1.0, 8.0), 44.0, 1.0, [], [Vector3(0, 0, 1), 9.4]],
}

var house: RWSeeThroughHouse
var _cam: Camera3D
var _ui: CanvasLayer
var _note: Label
var _ticks := {}
var _apart: HSlider
var _cut: HSlider
var _cut_way: OptionButton
var _target := Vector3.ZERO
var _yaw := 0.0
var _pitch := 0.0
var _dist := 10.0
var _touches := {}


func _ready() -> void:
	add_child(RWSeeThroughHouse.build_environment())
	add_child(RWSeeThroughHouse.build_sun())
	house = RWSeeThroughHouse.new()
	add_child(house)
	_cam = Camera3D.new()
	_cam.near = 0.05
	_cam.far = 200.0
	_cam.attributes = CameraAttributesPractical.new()
	add_child(_cam)
	_cam.make_current()
	RWRenderProfile.apply_viewport(get_viewport(), RWRenderProfile.MOBILE)
	_build_ui()
	show_view("Street")
	# The first pictures are drawn without the baked light; a cover hides them.
	var cover := ColorRect.new()
	cover.color = Color(0.05, 0.06, 0.07)
	cover.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_ui.add_child(cover)
	var wait := _text(cover, "Opening the house")
	wait.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	wait.autowrap_mode = TextServer.AUTOWRAP_OFF
	await house.lit
	cover.queue_free()


func show_view(view: String) -> void:
	var v: Array = VIEWS[view]
	_cam.fov = v[2]
	(_cam.attributes as CameraAttributesPractical).exposure_multiplier = v[3]
	for l: Array in RWSeeThroughHouse.LAYERS:
		_set_layer(l[0], not l[0] in v[4])
	var apart: float = v[6] if v.size() > 6 else 0.0
	_apart.set_value_no_signal(apart)
	house.pull_apart(apart)
	if v[5] == null:
		_cut_way.select(0)
		house.cut(Vector3.ZERO)
	else:
		_cut_way.select(1)
		_cut.set_value_no_signal(inverse_lerp(10.2, -0.2, v[5][1]))
		house.cut(v[5][0], v[5][1])
	_look(v[0], v[1])


func _look(from: Vector3, to: Vector3) -> void:
	_target = to
	var d := from - to
	_dist = d.length()
	_yaw = atan2(d.x, d.z)
	_pitch = asin(d.y / _dist)
	_place()


func _place() -> void:
	_cam.position = _target + Vector3(sin(_yaw) * cos(_pitch), sin(_pitch), cos(_yaw) * cos(_pitch)) * _dist
	_cam.look_at(_target)


func _set_layer(id: String, on: bool) -> void:
	house.show_layer(id, on)
	(_ticks[id] as CheckBox).set_pressed_no_signal(on)


func _apply_cut() -> void:
	match _cut_way.selected:
		0:
			house.cut(Vector3.ZERO)
		1:
			house.cut(Vector3(0, 0, 1), lerpf(10.2, -0.2, _cut.value))
		2:
			house.cut(Vector3(1, 0, 0), lerpf(12.2, -0.2, _cut.value))
		3:
			house.cut(Vector3.UP, lerpf(4.8, -0.4, _cut.value))


func _show_note(id: String) -> void:
	var n: Array = NOTES[id]
	_note.text = n[0] + "\n\nAsk on the job: " + ASKS[id] + ("" if n[1] == "" else "\n\nSource: %s" % n[1])


func _build_ui() -> void:
	_ui = CanvasLayer.new()
	add_child(_ui)
	var panel := PanelContainer.new()
	panel.theme = preload("res://assets/theme/hud_theme.tres")
	panel.set_anchors_and_offsets_preset(Control.PRESET_LEFT_WIDE)
	panel.offset_right = 430
	_ui.add_child(panel)
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	panel.add_child(scroll)
	var box := VBoxContainer.new()
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(box)
	_text(box, "See inside the house")
	var views := HFlowContainer.new()
	box.add_child(views)
	for v: String in VIEWS:
		var b := Button.new()
		b.text = v
		b.pressed.connect(show_view.bind(v))
		views.add_child(b)
	_text(box, "Pull apart")
	_apart = _slider(box, func(x: float) -> void: house.pull_apart(x))
	_text(box, "Cut open")
	_cut_way = OptionButton.new()
	for t in ["No cut", "From the street", "From the side", "From above"]:
		_cut_way.add_item(t)
	_cut_way.item_selected.connect(func(_i: int) -> void: _apply_cut())
	box.add_child(_cut_way)
	_cut = _slider(box, func(_x: float) -> void: _apply_cut())
	_text(box, "Layers, outside to inside")
	for l: Array in RWSeeThroughHouse.LAYERS:
		var c := CheckBox.new()
		c.text = l[1]
		c.button_pressed = true
		c.toggled.connect(func(on: bool) -> void:
			house.show_layer(l[0], on)
			_show_note(l[0]))
		c.mouse_entered.connect(_show_note.bind(l[0]))
		box.add_child(c)
		_ticks[l[0]] = c
	_note = _text(box, "Point at a layer to see what it does.")
	_note.custom_minimum_size.y = 260


func _text(box: Control, t: String) -> Label:
	var l := Label.new()
	l.text = t
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	box.add_child(l)
	return l


func _slider(box: Control, f: Callable) -> HSlider:
	var s := HSlider.new()
	s.max_value = 1.0
	s.step = 0.002
	s.custom_minimum_size.y = 36
	s.value_changed.connect(f)
	box.add_child(s)
	return s


func _unhandled_input(e: InputEvent) -> void:
	if e is InputEventMouseMotion and (e.button_mask & MOUSE_BUTTON_MASK_LEFT):
		_turn(e.relative)
	elif e is InputEventMouseMotion and (e.button_mask & MOUSE_BUTTON_MASK_RIGHT):
		_slide(e.relative)
	elif e is InputEventMouseButton and e.pressed and e.button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN]:
		_dist = clampf(_dist * (0.9 if e.button_index == MOUSE_BUTTON_WHEEL_UP else 1.1), 0.4, 40.0)
		_place()
	elif e is InputEventScreenTouch:
		if e.pressed:
			_touches[e.index] = e.position
		else:
			_touches.erase(e.index)
	elif e is InputEventScreenDrag and _touches.size() == 2:
		var other: Vector2 = _touches[_touches.keys().filter(func(k: int) -> bool: return k != e.index)[0]]
		var was := (_touches[e.index] as Vector2).distance_to(other)
		_touches[e.index] = e.position
		_dist = clampf(_dist * was / maxf(1.0, e.position.distance_to(other)), 0.4, 40.0)
		_slide(e.relative * 0.5)


func _turn(by: Vector2) -> void:
	_yaw -= by.x * 0.005
	_pitch = clampf(_pitch + by.y * 0.005, -0.4, 1.5)
	_place()


func _slide(by: Vector2) -> void:
	_target += (_cam.basis.x * -by.x + _cam.basis.y * by.y) * _dist * 0.0012
	_place()
