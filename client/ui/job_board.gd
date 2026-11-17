class_name RWJobBoard
extends CanvasLayer
## A1 job board: the service's scenario library (homeBase.library) on the home base. The player picks a family, a
## scenario and a house the service says suits it, and starts the job. The job card then shows the service's briefing,
## asks for the safety stops, then the water call where the job has water, then each of the job's decisions (A3), and
## shows each verdict and the debrief as the service sends them. Nothing is judged here: the board lists what the service sent and sends ids back.

signal start_requested(scenario_id: String, house_type: String)
signal stops_called(stops: Array)
signal water_called(category: int, water_class: Variant)
signal decision_called(decision_id: String, option_id: String)
## UNI-3411: an investigation step and the cause call. Ids only; the service judges both.
signal step_called(step_id: String, option_id: String)
signal cause_called(cause_id: String)
signal finish_requested

const THEME := preload("res://assets/theme/hud_theme.tres")
const RIGHT := Color(0.55, 0.9, 0.55)
const WRONG := Color(1.0, 0.55, 0.45)
const INDICATIVE := "Values are indicative until checked against a named source."
## The panel's top edge: under the home base's Vehicle area label, or under the HUD's top bar while a job is on site.
const TOP := 330.0
const TOP_ON_SITE := 112.0
## UNI-3411: the panel's width, and its width while an investigation is on site, so a label at its cap (80 characters)
## takes one line (M1, every text at its cap, ran past the bottom of a 1080 screen at 640).
const WIDTH := 640.0
const WIDTH_INVESTIGATING := 800.0

var panel: PanelContainer
## The board: family, scenario and house pickers.
var board: VBoxContainer
var family_pick: OptionButton
var scenario_list: ItemList
var house_pick: OptionButton
var house_rule: Label
var house_info: Label
var start_button: Button
## The job card.
var card: VBoxContainer
var card_title: Label
var briefing: Label
var stops_prompt: Label
var stop_boxes := {}
var stops_button: Button
var stops_verdict: Label
var water_row: HBoxContainer
var category_pick: OptionButton
var class_pick: OptionButton
var water_button: Button
var water_verdict: Label
## A3: one prompt per decision, its option buttons until it is called, then the service's verdict and source.
var decisions_box: VBoxContainer
var decision_buttons: Array[Button] = []
## UNI-3411: the investigation as the service sends it: the possible causes, each step it shows, then the cause call.
var investigation_box: VBoxContainer
var step_buttons: Array[Button] = []
var cause_buttons: Array[Button] = []
var finish_button: Button
var debrief: Label
var back_button: Button

var _library: Dictionary = {}
var _job: Variant = null
## The completed job the person has closed; the board shows again until the next job starts.
var _closed := ""
## The screen's one send gate (the world gives it: use_gate); its own until then. While a command is out, from this
## board or from any other widget on the screen, the board takes no command (UNI-3390).
var _gate: RWSendGate


func _init() -> void:
	layer = 11
	panel = PanelContainer.new()
	panel.theme = THEME
	# Right column, under the home base's Vehicle area label: at the top left it covered the Office and Dispatch labels
	# (A1 level run), so the play debrief moved to the left column to make room.
	panel.position = Vector2(1920 - 16 - 640, TOP)
	panel.custom_minimum_size = Vector2(640, 0)
	panel.size = Vector2(640, 0)
	# A3c: a panel only ever grows, so it kept the board's height and the stops grid's width under a shorter card (C1 ran
	# from y 112 to 970 with its lower half empty). It follows its content instead, each time the minimum changes, since a
	# wrapped label settles its height a layout pass later (a single reset left the last line outside the panel).
	panel.minimum_size_changed.connect(func() -> void: panel.reset_size.call_deferred())
	add_child(panel)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 6)
	panel.add_child(column)
	board = VBoxContainer.new()
	board.add_theme_constant_override("separation", 6)
	column.add_child(board)
	board.add_child(_label("Job board: choose a scenario and a house"))
	family_pick = OptionButton.new()
	family_pick.item_selected.connect(func(_i: int) -> void: _fill_scenarios())
	board.add_child(family_pick)
	scenario_list = ItemList.new()
	scenario_list.custom_minimum_size = Vector2(620, 200)
	scenario_list.item_selected.connect(func(_i: int) -> void: _fill_houses())
	board.add_child(scenario_list)
	house_pick = OptionButton.new()
	house_pick.item_selected.connect(func(_i: int) -> void: _show_house())
	board.add_child(house_pick)
	house_rule = _label("", true)
	board.add_child(house_rule)
	house_info = _label("", true)
	board.add_child(house_info)
	start_button = Button.new()
	start_button.text = "Start this job"
	start_button.pressed.connect(_on_start)
	board.add_child(start_button)
	board.add_child(_label(INDICATIVE, true))
	card = VBoxContainer.new()
	card.add_theme_constant_override("separation", 6)
	column.add_child(card)
	card_title = _label("", true)
	card.add_child(card_title)
	briefing = _label("", true)
	card.add_child(briefing)
	stops_prompt = _label("Before you go in, tick every safety stop this job needs:", true)
	card.add_child(stops_prompt)
	var grid := GridContainer.new()
	grid.columns = 2
	grid.name = "stops"
	card.add_child(grid)
	stops_button = Button.new()
	stops_button.text = "Call the stops"
	stops_button.pressed.connect(_on_stops)
	card.add_child(stops_button)
	stops_verdict = _label("", true)
	card.add_child(stops_verdict)
	water_row = HBoxContainer.new()
	card.add_child(water_row)
	category_pick = OptionButton.new()
	water_row.add_child(category_pick)
	class_pick = OptionButton.new()
	water_row.add_child(class_pick)
	water_button = Button.new()
	water_button.text = "Call the water"
	water_button.pressed.connect(_on_water)
	water_row.add_child(water_button)
	for c in RWTypes.WATERCATEGORY_ALL:
		category_pick.add_item("Category %d" % c)
		category_pick.set_item_metadata(category_pick.item_count - 1, c)
	for c in RWTypes.WATERCLASS_ALL:
		class_pick.add_item("Class %d" % c)
		class_pick.set_item_metadata(class_pick.item_count - 1, c)
	water_verdict = _label("", true)
	card.add_child(water_verdict)
	investigation_box = VBoxContainer.new()
	investigation_box.add_theme_constant_override("separation", 4)
	card.add_child(investigation_box)
	decisions_box = VBoxContainer.new()
	decisions_box.add_theme_constant_override("separation", 4)
	card.add_child(decisions_box)
	finish_button = Button.new()
	finish_button.text = "Finish the job"
	finish_button.pressed.connect(_on_finish)
	card.add_child(finish_button)
	debrief = _label("", true)
	card.add_child(debrief)
	back_button = Button.new()
	back_button.text = "Back to the job board"
	back_button.pressed.connect(_on_back)
	card.add_child(back_button)
	card.add_child(_label(INDICATIVE, true))
	panel.visible = false
	use_gate(RWSendGate.new())


func _label(text: String, wrap := false) -> Label:
	var l := Label.new()
	l.text = text
	if wrap:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.custom_minimum_size.x = 620
	return l


## Shows the board while the person has a business, the service sent a library, and no L2 claim is in play; shows the
## job card while a library job is on site, and after it is complete until the person goes back to the board.
func show_state(state: Dictionary) -> void:
	var home: Variant = state.get("homeBase")
	var library: Variant = home.get("library") if typeof(home) == TYPE_DICTIONARY else null
	var claim: Variant = state.get("claim")
	var claim_active: bool = typeof(claim) == TYPE_DICTIONARY and claim.get("stage") != RWTypes.CLAIMSTAGE_COMPLETE
	panel.visible = state.get("business") != null and typeof(library) == TYPE_DICTIONARY and not claim_active
	if not panel.visible:
		return
	if var_to_str(library) != var_to_str(_library):
		_library = library
		_fill_library()
	if var_to_str(state.get("job")) != var_to_str(_job):
		_gate.clear()
	_job = state.get("job")
	var on_site: bool = typeof(_job) == TYPE_DICTIONARY and _job.get("stage") == RWTypes.JOBSTAGE_ON_SITE
	if on_site:
		_closed = ""
	var shown: bool = typeof(_job) == TYPE_DICTIONARY and (on_site or _key(_job) != _closed)
	# A3c: on site the world shows the job site, not the home base's area labels, so the card starts under the HUD's top
	# bar like the L2 claim panel; WM5 with every call wrong ran 18 px past the screen bottom from y 330.
	panel.position.y = TOP_ON_SITE if on_site else TOP
	var width := WIDTH_INVESTIGATING if on_site and typeof(_job.get("investigation")) == TYPE_DICTIONARY else WIDTH
	if panel.custom_minimum_size.x != width:
		panel.custom_minimum_size.x = width
		panel.position.x = 1920 - 16 - width
		panel.reset_size.call_deferred()
	board.visible = not shown
	card.visible = shown
	if shown:
		_show_job(_job)
	_apply_sent()


## Hands the answer to request `token` to the gate, which owns what it means: a failed send lets the person try
## again, a successful one waits for the new state, and an answer to an older request changes nothing (review of
## 83e2f21: an older failed reply unlocked a newer request).
func show_send_result(token: int, r: Dictionary) -> void:
	_gate.end(token, r)


## The token of the request that is out on the screen, or 0.
func sent_token() -> int:
	return _gate.active()


## The world hands over the screen's one send gate, shared with the play bar and the claim card.
func use_gate(gate: RWSendGate) -> void:
	if _gate != null:
		_gate.changed.disconnect(_apply_sent)
	_gate = gate
	_gate.changed.connect(_apply_sent)
	_apply_sent()


## The buttons that send a command, as they are now (the decision buttons change with the job).
func command_buttons() -> Array[Button]:
	var out: Array[Button] = [start_button, stops_button, water_button, finish_button]
	out.append_array(step_buttons)
	out.append_array(cause_buttons)
	out.append_array(decision_buttons)
	return out


func _key(job: Dictionary) -> String:
	return "%s-%s" % [job.get("scenarioId"), job.get("houseType")]


func _fill_library() -> void:
	family_pick.clear()
	for f in _library.get("families", []):
		family_pick.add_item(String(f.get("label", "")))
		family_pick.set_item_metadata(family_pick.item_count - 1, String(f.get("id", "")))
	var grid: GridContainer = card.get_node("stops")
	for c in grid.get_children():
		c.free()
	stop_boxes.clear()
	for s in _library.get("stops", []):
		var box := CheckBox.new()
		box.text = String(s.get("label", ""))
		# A3c: half the row each, wrapping a long label ("Blood work: hepatitis B vaccination" made the grid 641 px wide
		# and pushed the panel 9 px off the screen).
		box.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		box.custom_minimum_size.x = 308
		grid.add_child(box)
		stop_boxes[String(s.get("id", ""))] = box
	_fill_scenarios()


func _fill_scenarios() -> void:
	scenario_list.clear()
	var family := String(family_pick.get_item_metadata(family_pick.selected)) if family_pick.selected >= 0 else ""
	for x in _library.get("scenarios", []):
		if x.get("family") == family:
			scenario_list.add_item("%s  %s" % [x.get("id"), x.get("title")])
			scenario_list.set_item_metadata(scenario_list.item_count - 1, String(x.get("id")))
	if scenario_list.item_count > 0:
		scenario_list.select(0)
	_fill_houses()


func _scenario() -> Dictionary:
	var selected := scenario_list.get_selected_items()
	if selected.is_empty():
		return {}
	var id := String(scenario_list.get_item_metadata(selected[0]))
	for x in _library.get("scenarios", []):
		if x.get("id") == id:
			return x
	return {}


func _house(id: String) -> Dictionary:
	for h in _library.get("houses", []):
		if h.get("id") == id:
			return h
	return {}


func _fill_houses() -> void:
	house_pick.clear()
	var x := _scenario()
	for id in x.get("houses", []):
		house_pick.add_item("%s  %s" % [id, _house(String(id)).get("name", "")])
		house_pick.set_item_metadata(house_pick.item_count - 1, String(id))
	var rule: Variant = x.get("houseRule")
	house_rule.text = String(rule) if rule != null else "Every house style suits this job."
	_show_house()


func _show_house() -> void:
	var h := _house(String(house_pick.get_item_metadata(house_pick.selected))) if house_pick.selected >= 0 else {}
	house_info.text = "" if h.is_empty() else "Built %s. Storeys: %s. Floor: %s. Walls: %s. Roof: %s." % [
		h.get("era"), h.get("storeys"), h.get("floor"), h.get("walls"), h.get("roof")]
	start_button.disabled = h.is_empty() or _gate.is_out()


func _show_job(job: Dictionary) -> void:
	var on_site: bool = job.get("stage") == RWTypes.JOBSTAGE_ON_SITE
	var stops: Variant = job.get("stopsCall")
	var water: Variant = job.get("waterCall")
	var needs_water: bool = job.get("needsWaterCall", false)
	card_title.text = "Job: %s (%s on %s)" % [job.get("title"), job.get("scenarioId"), job.get("houseType")]
	briefing.text = "\n".join(PackedStringArray(job.get("briefing", [])))
	# Kept short enough to sit above the business panel: the briefing goes once the job is done, and the tick boxes once
	# the verdict names what was missed.
	briefing.visible = on_site
	stops_prompt.visible = stops == null
	(card.get_node("stops") as Control).visible = stops == null
	stops_button.visible = stops == null
	stops_verdict.visible = stops != null
	if stops != null:
		for id in stop_boxes:
			(stop_boxes[id] as CheckBox).set_pressed_no_signal(stops.get("called", []).has(id))
		stops_verdict.text = "Safety stops: " + String(stops.get("why", ""))
		stops_verdict.add_theme_color_override("font_color", RIGHT if stops.get("correct") else WRONG)
	water_row.visible = on_site and stops != null and needs_water and water == null
	class_pick.visible = job.get("callsClass", false)
	water_verdict.visible = water != null
	if water != null:
		water_verdict.text = "Water call: " + String(water.get("why", ""))
		water_verdict.add_theme_color_override("font_color", RIGHT if water.get("correct") else WRONG)
	var decisions: Array = job.get("decisions", [])
	var inv: Variant = job.get("investigation")
	var calls_done := _calls_done(job)
	_show_investigation(inv, on_site)
	_show_decisions(decisions, on_site and calls_done)
	decisions_box.visible = calls_done and not decisions.is_empty()
	# A3: the decisions take the briefing's place, so the card still ends above the bottom of the screen (W7 ran 166 px
	# past it with the briefing kept). UNI-3411: so do the investigation steps, once the service shows one.
	var investigating: bool = typeof(inv) == TYPE_DICTIONARY and not (inv.get("steps", []) as Array).is_empty()
	briefing.visible = on_site and not decisions_box.visible and not investigating
	var open := decisions.filter(func(x: Variant) -> bool: return x.get("call") == null).size()
	finish_button.visible = on_site and calls_done and open == 0
	debrief.visible = not on_site
	back_button.visible = not on_site
	if not on_site:
		var right := (1 if stops != null and stops.get("correct") else 0) + (1 if water != null and water.get("correct") else 0)
		for x in decisions:
			right += 1 if x.get("call") != null and x.get("call").get("correct") else 0
		debrief.text = "Debrief: %d of %d calls right. What the full job decides: %s." % [right,
			(2 if needs_water else 1) + decisions.size(), job.get("keyDecisions", "-")]
		# UNI-3411: the investigation has its own line; the cause call is not counted in N of M.
		if typeof(inv) == TYPE_DICTIONARY and inv.get("causeCall") != null:
			debrief.text += "\nInvestigation%s: %d points. Cause: %s." % [" (SIMULATED)" if inv.get("simulated", false) else "",
				int(inv.get("score", 0)), "right" if inv.get("causeCall").get("correct") else "wrong"]
	if on_site:
		_focus_first.call_deferred()


## UNI-3411: the one rule in the client for what may be called next, from what the service sent: the stops are called,
## the water call is made where the job has one, and the job has no investigation or its cause is called. The decision
## buttons, the Finish button and the briefing all follow it. No other copy of the order is kept here.
func _calls_done(job: Dictionary) -> bool:
	var inv: Variant = job.get("investigation")
	return job.get("stopsCall") != null and (not job.get("needsWaterCall", false) or job.get("waterCall") != null) \
		and (typeof(inv) != TYPE_DICTIONARY or inv.get("causeCall") != null)


## UNI-3411: rebuilt from the job each time, on site only. The possible causes (a ruled-out one says so in words), each
## step the service shows (an earlier call in one line; the finding, reason and source for the latest call only), then
## once every shown step is called one button per cause in place of the list. After the cause call: the score and the
## verdict only. All of it comes from the service; nothing is judged here.
func _show_investigation(inv: Variant, on_site: bool) -> void:
	for c in investigation_box.get_children():
		investigation_box.remove_child(c)
		c.queue_free()
	step_buttons.clear()
	cause_buttons.clear()
	# On site only: the debrief carries the investigation's own line, and a finished card starts lower (TOP), where an
	# existing card already ends near the screen bottom.
	investigation_box.visible = on_site and typeof(inv) == TYPE_DICTIONARY
	if not investigation_box.visible:
		return
	if inv.get("simulated", false):
		investigation_box.add_child(_label("SIMULATED: a test investigation, not training content.", true))
	var cause: Variant = inv.get("causeCall")
	# Once the cause is called the steps fold into the score and the verdict, which names what was not ruled out: the
	# decisions and the debrief need the room (M1, every text at its cap, ran past the bottom of a 1080 screen).
	if cause != null:
		investigation_box.add_child(_label("Investigation: %d points." % int(inv.get("score", 0)), true))
		var verdict := _label("Cause: %s" % cause.get("why", ""), true)
		verdict.add_theme_color_override("font_color", RIGHT if cause.get("correct") else WRONG)
		investigation_box.add_child(verdict)
		return
	var open: Array = inv.get("open", [])
	var causes: Array = []
	for c in inv.get("causes", []):
		causes.append({"id": c.get("id"), "label": "%s%s" % [c.get("label", ""), "" if open.has(c.get("id")) else " (ruled out)"]})
	var steps: Array = inv.get("steps", [])
	var latest: Variant = null
	var all_called := not steps.is_empty()
	for st in steps:
		if st.get("call") != null:
			latest = st
		else:
			all_called = false
	# Once every step is called the cause buttons are the list, each saying whether it was ruled out.
	if not all_called:
		var lines := PackedStringArray(["Possible causes:"])
		for c in causes:
			lines.append("- " + String(c.label))
		investigation_box.add_child(_label("\n".join(lines), true))
	for st in steps:
		var made: Variant = st.get("call")
		if made == null:
			investigation_box.add_child(_label(String(st.get("prompt", "")), true))
			_option_row(st.get("options", []), func(o: Dictionary) -> void: _on_step(String(st.get("id", "")), String(o.get("id", ""))), step_buttons)
			continue
		var chosen := ""
		for o in st.get("options", []):
			if o.get("id") == made.get("optionId"):
				chosen = String(o.get("label", ""))
		# An earlier call is one line, the choice and its points; the latest call also shows its finding, reason and source.
		var points := int(made.get("points", 0))
		var text := "%s (%+d points)" % [chosen, points]
		if st == latest:
			text = "%s: %s (%+d points)\n%s Source: %s" % [chosen, made.get("finding", ""), points, made.get("why", ""), made.get("source", "")]
		var line := _label(text, true)
		line.add_theme_color_override("font_color", WRONG if made.get("unsafe") or points < 0 else RIGHT)
		investigation_box.add_child(line)
	if all_called:
		investigation_box.add_child(_label("Which cause does the evidence point to?", true))
		_option_row(causes, func(c: Dictionary) -> void: _on_cause(String(c.get("id", ""))), cause_buttons)


## A row of buttons, one per item's label; a label longer than the row wraps inside a full-row button (as A3c).
func _option_row(items: Array, on_press: Callable, into: Array[Button]) -> void:
	var row := HFlowContainer.new()
	row.custom_minimum_size.x = WIDTH_INVESTIGATING - 20
	investigation_box.add_child(row)
	for item in items:
		var b := Button.new()
		b.text = String(item.get("label", ""))
		var it: Dictionary = item
		b.pressed.connect(func() -> void: on_press.call(it))
		row.add_child(b)
		if b.get_combined_minimum_size().x > row.custom_minimum_size.x:
			b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			b.custom_minimum_size.x = row.custom_minimum_size.x
		into.append(b)


## After a rebuild, keyboard focus moves to the first enabled button the card shows, so a keyboard player keeps going.
func _focus_first() -> void:
	if not panel.visible or not card.visible:
		return
	for b in step_buttons + cause_buttons + decision_buttons + [finish_button]:
		if b.is_visible_in_tree() and not b.disabled:
			b.grab_focus()
			return


## Rebuilt from the job each time: a prompt per decision, then its options as buttons while it is open and the person
## may call it, or the service's verdict once it is called.
func _show_decisions(decisions: Array, can_call: bool) -> void:
	for c in decisions_box.get_children():
		decisions_box.remove_child(c)
		c.queue_free()
	decision_buttons.clear()
	for x in decisions:
		decisions_box.add_child(_label(String(x.get("prompt", "")), true))
		var made: Variant = x.get("call")
		if made == null:
			if not can_call:
				continue
			var row := HFlowContainer.new()
			row.custom_minimum_size.x = 620
			decisions_box.add_child(row)
			for o in x.get("options", []):
				var b := Button.new()
				b.text = String(o.get("label", ""))
				var ids := [String(x.get("id", "")), String(o.get("id", ""))]
				b.pressed.connect(func() -> void: _on_decision(ids[0], ids[1]))
				row.add_child(b)
				# A3c: a label longer than the row (C1's carpet option is 111 characters) wraps inside a full-row button.
				if b.get_combined_minimum_size().x > row.custom_minimum_size.x:
					b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
					b.custom_minimum_size.x = row.custom_minimum_size.x
				decision_buttons.append(b)
			continue
		var verdict := _label("%s Source: %s" % [made.get("why", ""), made.get("source", "")], true)
		verdict.add_theme_color_override("font_color", RIGHT if made.get("correct") else WRONG)
		decisions_box.add_child(verdict)


func _apply_sent() -> void:
	var stops_open: bool = typeof(_job) == TYPE_DICTIONARY and _job.get("stopsCall") == null
	for id in stop_boxes:
		(stop_boxes[id] as CheckBox).disabled = _gate.is_out() or not stops_open
	stops_button.disabled = _gate.is_out()
	water_button.disabled = _gate.is_out()
	for b in decision_buttons + step_buttons + cause_buttons:
		b.disabled = _gate.is_out()
	finish_button.disabled = _gate.is_out()
	start_button.disabled = _gate.is_out() or house_pick.selected < 0


func _on_start() -> void:
	if _gate.is_out() or house_pick.selected < 0:
		return
	var x := _scenario()
	if x.is_empty():
		return
	_gate.begin(RWSendGate.SCREEN)
	start_requested.emit(String(x.get("id")), String(house_pick.get_item_metadata(house_pick.selected)))


func _on_stops() -> void:
	if _gate.is_out():
		return
	var called: Array = []
	for id in stop_boxes:
		if (stop_boxes[id] as CheckBox).button_pressed:
			called.append(id)
	_gate.begin(RWSendGate.SCREEN)
	stops_called.emit(called)


func _on_water() -> void:
	if _gate.is_out():
		return
	_gate.begin(RWSendGate.SCREEN)
	var water_class: Variant = int(class_pick.get_item_metadata(class_pick.selected)) if class_pick.visible else null
	water_called.emit(int(category_pick.get_item_metadata(category_pick.selected)), water_class)


func _on_decision(decision_id: String, option_id: String) -> void:
	if _gate.is_out():
		return
	_gate.begin(RWSendGate.SCREEN)
	decision_called.emit(decision_id, option_id)


func _on_step(step_id: String, option_id: String) -> void:
	if _gate.is_out():
		return
	_gate.begin(RWSendGate.SCREEN)
	step_called.emit(step_id, option_id)


func _on_cause(cause_id: String) -> void:
	if _gate.is_out():
		return
	_gate.begin(RWSendGate.SCREEN)
	cause_called.emit(cause_id)


func _on_finish() -> void:
	if _gate.is_out():
		return
	_gate.begin(RWSendGate.SCREEN)
	finish_requested.emit()


## Client view state only: closing a finished job's card shows the board again. Nothing is sent.
func _on_back() -> void:
	if typeof(_job) == TYPE_DICTIONARY:
		_closed = _key(_job)
	board.visible = true
	card.visible = false


## The texts on screen, for the tests and the level runs: "" for anything hidden.
func displayed() -> Dictionary:
	var out := {}
	for key in ["card_title", "briefing", "stops_verdict", "water_verdict", "debrief", "house_rule", "house_info"]:
		var l: Label = get(key)
		out[key] = l.text if l.is_visible_in_tree() else ""
	var lines := PackedStringArray()
	if decisions_box.is_visible_in_tree():
		for c in decisions_box.get_children():
			if c is Label:
				lines.append((c as Label).text)
	out["decisions"] = "\n".join(lines)
	var inv_lines := PackedStringArray()
	if investigation_box.is_visible_in_tree():
		for c in investigation_box.get_children():
			if c is Label:
				inv_lines.append((c as Label).text)
	out["investigation"] = "\n".join(inv_lines)
	out["holds_content"] = holds_content()
	return out


## A3c: the panel encloses its content and lies on the screen (a level run once showed the card's last line below it).
func holds_content() -> bool:
	if not panel.visible:
		return true
	var box := panel.get_global_rect()
	return box.encloses((panel.get_child(0) as Control).get_global_rect()) and get_viewport().get_visible_rect().encloses(box)
