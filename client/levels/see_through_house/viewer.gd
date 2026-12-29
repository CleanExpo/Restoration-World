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
	"ceiling": ["Plasterboard on steel channels. Water can pool on top of it before anything shows below.", ""],
	"brick": ["One skin of brick. It keeps the weather off but does not hold the roof up. Rain can soak through it.", ""],
	"windows": ["Aluminium windows in timber reveals. Flashing under each sill, run at least 150 mm past the opening each side, should send water back outside.", "ABCB Housing Provisions 2022, 5.7.4"],
	"ties": ["The gap behind the brick, 25 to 75 mm clear by the code. Flashing at the bottom turns water out through weepholes no more than 1.2 m apart. Blocked weepholes can keep the wall wet.", "ABCB Housing Provisions 2022, 5.7.2 and 5.7.5"],
	"wrap": ["Wall wrap over the frame. It laps over the flashings, so water that crosses the gap runs down it and back out. This one lets water vapour through; some foil wraps do not, and a frame behind those dries slower.", ""],
	"wall_batts": ["Glasswool between the studs. It hides a wet frame and slows its drying.", ""],
	"frame": ["The pine frame that holds the roof up, studs usually 450 to 600 mm apart. The bottom plate sits on the slab, so floor water reaches it early, and it can be slow to dry.", "YourHome, Lightweight framing"],
	"services": ["Hot and cold pipes, the hot water unit, drains, traps and power cables. Many inside leaks start at pipes, joints and drains. Water from a toilet, a drain or a flood can carry sewage: keep people away, and wear protection before touching anything it wet.", ""],
	"lining": ["Plasterboard, wall tiles, skirtings and architraves. Plasterboard wicks water up from the floor behind the skirting.", ""],
	"fitout": ["Cabinets and furniture. Kickboards hide water under cabinets.", ""],
	"floor": ["Carpet, vinyl, tile and timber-look boards. Each one dries differently over the same slab. The bathroom floor is drawn flat here; a real one falls to its waste.", ""],
	"slab": ["A concrete raft: 85 mm of concrete over foam pods, stiffened by ribs. It can give up moisture slowly.", "For the 85 mm: Draftsperson.net, notes on waffle pod slabs"],
	"ground": ["The garden and soil round the slab. Soil or paving piled above the flashing lets water in behind the brick.", ""],
}
## The question each layer puts to the person on the job. Questions only: the game's rules service holds the answers.
const ASKS := {
	"tiles": "Is a tile slipped or cracked uphill of the stain, not just above it? Look from the ground or the roof space. Do not climb on a wet roof.",
	"sarking": "Where did the foil carry the water before it dripped?",
	"trusses": "Is the timber only wet on the surface, or right through?",
	"eaves": "Did the water come in at the gutter line and not through the roof?",
	"ceiling_batts": "Are the batts wet? If so, keep everyone out from under them until a competent person has made the ceiling safe.",
	"ceiling": "Is the board sagging, stained or damp? If so, stay out from under it and get it made safe first.",
	"brick": "Is this outside water or inside water? They call for different repairs.",
	"windows": "Is the sill wet from the glass side or from behind the lining?",
	"ties": "Are the weepholes clear, and is garden soil piled above them?",
	"wrap": "Which side of the wrap is wet?",
	"wall_batts": "Can the batts dry where they are, or does the wall have to be opened?",
	"frame": "What does the bottom plate read, and what does a dry stud in the same house read?",
	"services": "Is the water off? Has an electrician isolated the power and tested that it is dead? Do not touch wet switches, lights or the switchboard. Solar panels stay live in daylight.",
	"lining": "How far up has the board drawn the water, and does it go behind the tiles?",
	"fitout": "What is under the cabinets, and can you see it without taking them out?",
	"floor": "Is the slab wet under the covering, or only the covering?",
	"slab": "Is the slab dry enough to cover again, and how was that measured?",
	"ground": "Does the ground fall away from the house or towards it?",
}
## What tips the choice between drying a layer where it is, opening it up and taking it out. General trade teaching written
## here, with no figures; a restorer has still to check it (docs/see-through-house/CONSTRUCTION.md).
const CHOICES := {
	"tiles": "Stop the rain getting in first; a roofer may fit a temporary cover. Drying will not hold while it still leaks.",
	"sarking": "Dry in place if it is sound. Torn or sagging foil needs a roofer, or the next leak lands on the ceiling.",
	"trusses": "Dry in place once air can reach them. Get a builder or engineer to look if a truss is split or sagging, or a joint has let go.",
	"eaves": "Open the lining if water sat in it. Clear and fix the gutter before you dry the wall below.@",
	"ceiling_batts": "Soaked batts usually come out, but only once the ceiling is safe and the power is off. Batts wet with dirty water always go.",
	"ceiling": "Dry in place only if it is flat and firm, the water was clean and nothing wet sits on top. If it sags, stay out and get it made safe.@",
	"brick": "Usually dries in place. Find out what the water reached behind it.",
	"windows": "Dry the reveals if they are still sound. Take off the lining if water came in behind it, and fix the flashing first.@",
	"ties": "Clear blocked weepholes, so the wall can drain. Clearing the gap itself is a bricklayer's job.",
	"wrap": "Leave it if it is whole. If the wall is opened from inside, check it for tears before closing up.",
	"wall_batts": "Wet batts in a closed wall point to opening it: they hide water against the frame.",
	"frame": "Usually dried in place, with the wall opened far enough for air to reach it. Take out only what has rotted or lost its strength.",
	"services": "Stop the water first. Removing water can start once it is safe. Repair and test the pipe before anything is closed up.",
	"lining": "Dry in place if the water was clean, it was found early and nothing wet is trapped behind. Open it if something is. Take it out if it is swollen, mouldy or was wet with dirty water. A slow leak behind tiles was not found early: find the leak, check the waterproofing, and expect to open it. Leave mould alone until your supervisor has seen it.@",
	"fitout": "Solid timber and stone often dry. Swollen particleboard does not come back. The kickboard comes off before anyone decides.@",
	"floor": "Clean water found early may let carpet dry in place. Boards and vinyl can hide water underneath: check before you decide. Take the covering out if the water was dirty.@",
	"slab": "Nearly always stays. Clean it first if the water was dirty. A floor laid back too soon traps water under it.",
	"ground": "Fix the drainage and lower the soil first, or the wall gets wet again.",
}
const ASBESTOS := " Built or renovated before 1990? Stop, and have it checked for asbestos first."
const ASBESTOS_SOURCE := "Asbestos and Silica Safety and Eradication Agency, asbestossafety.gov.au"
const START := """[b]Before you choose, ask four things[/b]
1. Is it safe: power, ceiling, asbestos?
2. Where did the water come from, and has it stopped?
3. How dirty is it? Sewage and floodwater are dirty. Clean water gets dirtier as it sits or runs through a building. Not sure? Treat it as dirty and ask. No fans until you know.
4. What is wet that you cannot see?

Then work out what you would do with each layer: dry it, open it or take it out. [b]Tell your supervisor before you open or remove anything.[/b]

Tap a layer's name to read about it."""

## Practice jobs: name: [the view, what is known, the layers to read in order]. Questions only; nothing is marked or sent.
const JOBS := {
	"Burst hose": ["Kitchen", "The hose under the kitchen sink burst this morning. The tap is now off. The floor is wet out to the dining table.",
		["services", "fitout", "floor", "lining", "wall_batts", "frame", "slab"]],
	"Leaking shower": ["Shower", "The hall skirting beside the bathroom has swelled. Nobody can say when it started.",
		["services", "lining", "floor", "frame", "slab"]],
	"Storm leak": ["Roof space", "Rain came in overnight. There is a brown stain on the front bedroom ceiling, away from any wall.",
		["tiles", "sarking", "ceiling_batts", "ceiling", "services", "trusses"]],
}

## name: [camera, target, field of view, exposure, layers to hide, cut (normal, distance) or null]
const VIEWS := {
	"Street": [Vector3(14.6, 1.5, 21.6), Vector3(5.9, 1.45, 7.0), 40.0, 1.0, [], null],
	"Living room": [Vector3(11.35, 1.55, 3.75), Vector3(6.6, 1.0, 9.4), 68.0, 1.7, [], null],
	"Kitchen": [Vector3(6.0, 1.55, 6.6), Vector3(11.0, 0.95, 1.6), 62.0, 1.7, [], null],
	"Laundry": [Vector3(0.75, 1.6, 3.4), Vector3(3.05, 0.72, 4.35), 70.0, 1.4, [], null],
	"Shower": [Vector3(3.55, 1.6, 4.85), Vector3(0.9, 0.95, 5.95), 72.0, 1.4, [], null],
	"Bedroom ceiling": [Vector3(3.5, 1.2, 9.4), Vector3(1.5, 2.1, 7.4), 72.0, 2.0, [], null],
	"Roof space": [Vector3(9.6, 5.6, 13.4), Vector3(4.6, 2.7, 6.4), 46.0, 1.0, ["tiles", "sarking"], null],
	"Roof off": [Vector3(14.2, 11.0, 18.6), Vector3(6.2, 0.2, 4.9), 40.0, 1.0, ["tiles", "sarking", "trusses", "eaves", "ceiling_batts", "ceiling", "services"], null],
	"Pulled apart": [Vector3(12.5, 8.2, 29.0), Vector3(6.0, 2.9, 5.0), 42.0, 1.0, [], null, 1.0],
	"Cut through": [Vector3(8.3, 2.3, 15.6), Vector3(6.1, 2.05, 5.0), 47.0, 1.0, [], [Vector3(0, 0, 1), 5.3]],
	"Inside the wall": [Vector3(0.9, 1.5, 11.8), Vector3(0.12, 1.0, 8.0), 44.0, 1.0, [], [Vector3(0, 0, 1), 9.3]],
}

## The cover is off and the house can be used.
signal opened

var house: RWSeeThroughHouse
var _cam: Camera3D
var _ui: CanvasLayer
var _page: Control
var _body: Control
var _card: PanelContainer
var _note: RichTextLabel
var _ticks := {}
var _names := {}
var _apart: HSlider
var _cut: HSlider
var _cut_way: OptionButton
var _target := Vector3.ZERO
var _yaw := 0.0
var _pitch := 0.0
var _dist := 10.0
var _touches := {}
var _waiting := {}
var _small := false
var _scale := 1.0


func _ready() -> void:
	# A cover goes up first: loading the house and drawing its first light and reflections takes a moment.
	_ui = CanvasLayer.new()
	add_child(_ui)
	var cover := ColorRect.new()
	cover.color = Color(0.05, 0.06, 0.07)
	cover.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_ui.add_child(cover)
	var wait := _text(cover, "Opening the house")
	wait.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	wait.autowrap_mode = TextServer.AUTOWRAP_OFF
	for i in 2:
		await get_tree().process_frame
	add_child(RWSeeThroughHouse.build_environment())
	add_child(RWSeeThroughHouse.build_sun())
	house = RWSeeThroughHouse.new()
	_cam = Camera3D.new()
	_cam.near = 0.05
	_cam.far = 200.0
	_cam.attributes = CameraAttributesPractical.new()
	add_child(_cam)
	_cam.make_current()
	RWRenderProfile.apply_viewport(get_viewport(), RWRenderProfile.MOBILE)
	if _phone():
		get_viewport().scaling_3d_scale = 0.7
	add_child(house)
	_build_ui()
	_ui.move_child(cover, -1)
	show_view("Street")
	await house.lit
	cover.queue_free()
	opened.emit()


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


func _apply_apart() -> void:
	house.pull_apart(_apart.value)


## A slider being dragged redraws the cut faces ten times a second, not every frame. The last position always counts.
func _soon(f: Callable) -> void:
	if _waiting.has(f):
		return
	_waiting[f] = true
	await get_tree().create_timer(0.1).timeout
	_waiting.erase(f)
	f.call()


func _show_note(id: String) -> void:
	var n: Array = NOTES[id]
	var choice: String = CHOICES[id]
	var sources := [n[1]] if n[1] != "" else []
	if choice.ends_with("@"):
		choice = choice.trim_suffix("@") + ASBESTOS
		sources.append(ASBESTOS_SOURCE)
	_say("[b]%s[/b]\n\n[b]Ask on the job[/b]\n%s\n\n[b]Dry it, open it or take it out?[/b]\n%s\n\n[b]What it is[/b]\n%s\n\n[i]General teaching. The assessment on the job decides.%s[/i]" % [
		_name(id), ASKS[id], choice, n[0], "" if sources.is_empty() else " Sources: " + "; ".join(sources) + "."])


func _say(t: String) -> void:
	_note.text = t
	_card.show()
	if _small:
		_body.hide()
	_fit()


func _name(id: String) -> String:
	return RWSeeThroughHouse.LAYERS.filter(func(l: Array) -> bool: return l[0] == id)[0][1]


## Marks the layers of a practice job, in the order to read them. "" goes back to the plain list.
func show_job(job: String) -> void:
	var steps: Array = JOBS[job][2] if job != "" else []
	for id: String in _names:
		var at := steps.find(id)
		(_names[id] as Button).text = _name(id) if at < 0 else "%d. %s" % [at + 1, _name(id)]
		(_names[id] as Button).modulate.a = 1.0 if at >= 0 or steps.is_empty() else 0.45
	if job == "":
		_say(START)
		return
	show_view(JOBS[job][0])
	_say("[b]%s[/b]\n%s\n\nRead the numbered layers in order. At each one, work out what you would do and why. Then tap Start here again: did you ask all four?" % [job, JOBS[job][1]])


func _build_ui() -> void:
	_page = Control.new()
	_page.theme = preload("res://assets/theme/hud_theme.tres")
	_page.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ui.add_child(_page)
	var panel := PanelContainer.new()
	panel.name = "Menu"
	_page.add_child(panel)
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	panel.add_child(scroll)
	var box := VBoxContainer.new()
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(box)
	var top := HBoxContainer.new()
	box.add_child(top)
	_button(top, "Menu", func() -> void:
		_body.visible = not _body.visible
		if _body.visible and _small:
			_card.hide()
		_fit())
	_button(top, "Start here", show_job.bind(""))
	_body = VBoxContainer.new()
	box.add_child(_body)
	_text(_body, "Practice jobs")
	var jobs := HFlowContainer.new()
	_body.add_child(jobs)
	for j: String in JOBS:
		_button(jobs, j, show_job.bind(j))
	_text(_body, "Look at")
	var views := HFlowContainer.new()
	_body.add_child(views)
	for v: String in VIEWS:
		_button(views, v, show_view.bind(v))
	_text(_body, "Pull apart")
	_apart = _slider(_body, func(_x: float) -> void: _soon(_apply_apart))
	_text(_body, "Cut open")
	_cut_way = OptionButton.new()
	_cut_way.custom_minimum_size.y = TOUCH
	for t in ["No cut", "From the street", "From the side", "From above"]:
		_cut_way.add_item(t)
	_cut_way.item_selected.connect(func(_i: int) -> void: _apply_cut())
	_body.add_child(_cut_way)
	_cut = _slider(_body, func(_x: float) -> void: _soon(_apply_cut))
	_text(_body, "Layers, outside to inside. Tick to show, tap the name to read.")
	for l: Array in RWSeeThroughHouse.LAYERS:
		var row := HBoxContainer.new()
		_body.add_child(row)
		var c := CheckBox.new()
		c.button_pressed = true
		c.custom_minimum_size = Vector2(TOUCH, TOUCH)
		c.tooltip_text = "Show " + l[1]
		c.mouse_filter = Control.MOUSE_FILTER_PASS
		c.toggled.connect(func(on: bool) -> void: house.show_layer(l[0], on))
		row.add_child(c)
		_ticks[l[0]] = c
		var b := _button(row, l[1], _show_note.bind(l[0]))
		b.flat = true
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		_names[l[0]] = b
	_card = PanelContainer.new()
	_card.name = "Note"
	_page.add_child(_card)
	var inside := VBoxContainer.new()
	_card.add_child(inside)
	_note = RichTextLabel.new()
	_note.bbcode_enabled = true
	_note.size_flags_vertical = Control.SIZE_EXPAND_FILL
	inside.add_child(_note)
	_button(inside, "Close", _card.hide)
	get_viewport().size_changed.connect(_fit)
	_say(START)
	if _small:   # start with the house in sight
		_card.hide()


const TOUCH := 44.0

func _phone() -> bool:
	return OS.has_feature("mobile") or "--phone" in OS.get_cmdline_user_args()


## Lays the menu and the note out for the screen. On a phone everything is drawn at the screen's own scale and kept clear of
## the notch. On a small screen only the menu or the note is open at a time, and never over more than half the house.
func _fit() -> void:
	var px := Vector2(get_viewport().get_visible_rect().size)
	var clear := Rect2(Vector2.ZERO, px)
	_scale = 1.0
	if OS.has_feature("mobile"):
		_scale = maxf(1.0, DisplayServer.screen_get_scale())
		clear = clear.intersection(Rect2(DisplayServer.get_display_safe_area()))
	elif _phone():
		_scale = maxf(1.0, minf(px.x, px.y) / 400.0)
	_page.position = clear.position
	_page.scale = Vector2.ONE * _scale
	var s := clear.size / _scale
	_page.size = s
	_small = minf(s.x, s.y) < 600.0
	if _small and _body.visible and _card.visible:
		_body.hide()
	var menu: Control = _page.get_node("Menu")
	var tall := s.y > s.x
	menu.position = Vector2.ZERO
	menu.size = Vector2((s.x if tall else minf(400.0, s.x * 0.48)) if _body.visible else 240.0, (s.y * (0.5 if tall else 1.0)) if _body.visible else TOUCH + 20.0)
	_card.size = Vector2(s.x if tall else minf(460.0, s.x * 0.48), minf(s.y * (0.45 if tall else 1.0 if _small else 0.8), 600.0))
	_card.position = s - _card.size


func _button(box: Control, t: String, f: Callable) -> Button:
	var b := Button.new()
	b.text = t
	b.custom_minimum_size.y = TOUCH
	b.pressed.connect(f)
	b.mouse_filter = Control.MOUSE_FILTER_PASS   # so a finger can scroll the list from a button
	box.add_child(b)
	return b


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
	s.custom_minimum_size.y = TOUCH
	s.value_changed.connect(f)
	box.add_child(s)
	return s


func _unhandled_input(e: InputEvent) -> void:
	if house == null:
		return
	if e is InputEventMouseMotion and (e.button_mask & MOUSE_BUTTON_MASK_LEFT):
		if _touches.size() < 2:   # the first finger of a pinch also arrives as a mouse
			_turn(e.relative / _scale)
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
	elif e is InputEventScreenDrag:
		if _touches.size() == 2 and _touches.has(e.index):
			var other: Vector2 = _touches[_touches.keys().filter(func(k: int) -> bool: return k != e.index)[0]]
			_dist = clampf(_dist * (_touches[e.index] as Vector2).distance_to(other) / maxf(1.0, e.position.distance_to(other)), 0.4, 40.0)
			_slide(e.relative * 0.5 / _scale)
		_touches[e.index] = e.position


func _turn(by: Vector2) -> void:
	_yaw -= by.x * 0.005
	_pitch = clampf(_pitch + by.y * 0.005, -0.4, 1.5)
	_place()


func _slide(by: Vector2) -> void:
	_target += (_cam.basis.x * -by.x + _cam.basis.y * by.y) * _dist * 0.0012
	_place()
