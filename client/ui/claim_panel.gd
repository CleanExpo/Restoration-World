class_name RWClaimPanel
extends CanvasLayer
## L2 claim panel and decision card. Shows the claim the service holds: one row per option the service sent, each with
## its four effects, the simulation-boundary mark and the consequence the service shows before the choice; then the
## chosen option and its consequence. Nothing is computed here except number formatting. displayed() reads every value
## back from the labels on screen (L2 RUL-2a, NEG-2b; the run compares it with the service state).

const THEME := preload("res://assets/theme/hud_theme.tres")
const NONE := "-"
const BOUNDARY := "SIMULATION BOUNDARY: unsafe shortcut"
## Under the heading while the card has options: the hours on each row are the service's estimate, and drying ends when
## the readings reach the drying goal (S500:2021; Burst Hose R2, founder D2 21/10/2026). Said once here because
## "Est. drying: 96 h, ends on readings" on each row needs 806 px and the row has 676 px.
const DRYING_NOTE := "Drying ends on readings; hours are estimates"
## 36% of a 1920 px screen, wide enough for an option's four effects on one row (L2 review round 3, note 8: at 780 px the
## card took 40% of the screen and ran to the bottom edge).
const WIDTH := 700
## Hover and keyboard-focus outline round a choosable option row; drawn outside the row so the card keeps its size.
const ROW_ACCENT := Color(0.42, 0.65, 0.88)

## B1: on a built job the card asks for the water's Category before any plan. The service judges it.
const CALL_PROMPT := "Call the water's Category before you choose a plan:"
const NOTES_PREFIX := "On arrival: "
const CALL_PREFIX := "Your Category call: "

## A person chose an option row (SP-01, gap G3). The claim site sends the service the command; this panel decides nothing.
signal option_chosen(option_id: String)
## B1: a person called the Category (1, 2 or 3). The claim site sends it; the service judges it.
signal category_called(category: int)

var _fields := {}
## True while the claim the service sent is on site and the service answers, so its options can be chosen.
var _choosable := false
var _on_site := false
## False while the service does not answer (the world says so; set_link_ok): the card shows the last state and takes no
## choice (pre-review of 743ad69, F12).
var _link_ok := true
## The first row takes keyboard focus once when the card becomes choosable: Tab order stays inside one CanvasLayer, so
## Tab from the HUD never reached the rows (pre-review of 743ad69, F11).
var _focus_due := false
var _options_box: VBoxContainer
var _heading: Label
var _drying_note: Label
## What became of the last choice or call the card sent; "" unless the service did not take it (release review of
## 044fa91, P1-FAILED-CLAIM-DECISION-SILENT). Drawn from the send gate, which owns it (_apply_gate).
var _notice: Label
var _rows: Array = []
## B1: true while the claim is a built job whose Category is not yet called. The plan rows wait for the call.
var _needs_call := false
## The screen's one send gate (the world gives it: use_gate); its own until then. While a command is out, from this
## card or from any other widget on the screen, the card takes no choice or call; an answer applies only to the request
## that asked for it; a newer state on screen ends the request and clears the notice (Codex reviews of 83e2f21 and
## b211bc0; UNI-3390).
var _gate: RWSendGate
## The claim the card last drew, to tell a newer state from a repeat of the same one.
var _claim_shown := ""
var _call_box: VBoxContainer
## The three Category buttons, built once (Category 1, 2, 3 in order).
var _call_buttons: Array[Button] = []
## The first button takes keyboard focus once when the call becomes due.
var _call_focus_due := false
## The options the rows were built from. The service is read every second; rebuilding unchanged rows each time left
## them unplaced (stacked at the card's corner) whenever a checkpoint read the card right after a refresh.
var _row_source := ""


func _init() -> void:
	layer = 11
	var panel := PanelContainer.new()
	panel.theme = THEME
	# Anchored top right and as tall as its content: no empty panel below the last line.
	panel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	panel.offset_left = -WIDTH - 16
	panel.offset_right = -16
	panel.offset_top = 112
	panel.offset_bottom = 112
	add_child(panel)
	# No scroll container: the whole card must fit on screen. A label pushed below the screen edge reads back as not
	# shown (displayed()), so the run's display check fails instead of passing on text nobody can see.
	var column := VBoxContainer.new()
	column.custom_minimum_size.x = WIDTH - 32
	column.add_theme_constant_override("separation", 4)
	panel.add_child(column)
	_fields.title = _label(column)
	var who := _flow(column)
	for field in ["site", "technician"]:
		_fields[field] = _cell(who)
	var money := _flow(column)
	for field in ["fee", "stage", "evidence"]:
		_fields[field] = _cell(money)
	_fields.notes = _label(column)
	_call_box = VBoxContainer.new()
	column.add_child(_call_box)
	var prompt := _label(_call_box)
	prompt.text = CALL_PROMPT
	var buttons := HBoxContainer.new()
	buttons.add_theme_constant_override("separation", 12)
	_call_box.add_child(buttons)
	for category in RWTypes.WATERCATEGORY_ALL:
		var b := Button.new()
		b.text = "Category %d" % category
		b.pressed.connect(_on_call.bind(category))
		buttons.add_child(b)
		_call_buttons.append(b)
	_fields.call = _label(column)
	_heading = _label(column)
	_drying_note = _label(column)
	_drying_note.text = DRYING_NOTE
	_notice = _label(column)
	_notice.add_theme_color_override("font_color", Color(1.0, 0.55, 0.45))
	_options_box = VBoxContainer.new()
	_options_box.add_theme_constant_override("separation", 8)
	column.add_child(_options_box)
	for field in ["chosen", "consequence", "learning_outcome"]:
		_fields[field] = _label(column)
	use_gate(RWSendGate.new())
	show_claim({})


static func _label(parent: Node) -> Label:
	var l := Label.new()
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size.x = WIDTH - 48
	parent.add_child(l)
	return l


## A row that wraps its cells onto the next line only when they do not fit the card width.
static func _flow(parent: Node) -> HFlowContainer:
	var f := HFlowContainer.new()
	f.add_theme_constant_override("h_separation", 16)
	parent.add_child(f)
	return f


static func _cell(parent: Node) -> Label:
	var l := Label.new()
	parent.add_child(l)
	return l


## Renders the claim the service returned. An empty dictionary (no claim) shows NONE everywhere and no options.
func show_claim(claim: Dictionary) -> void:
	var drawn := var_to_str(claim)
	if drawn != _claim_shown:
		_claim_shown = drawn
		_gate.clear()
	_fields.title.text = String(claim.get("title", NONE))
	_fields.site.text = "Site: " + String(claim.get("site", NONE))
	_fields.technician.text = "Technician: " + String(claim.get("technician", NONE))
	_fields.fee.text = "Claim fee: " + (aud(int(claim.feeAud)) if claim.has("feeAud") else NONE)
	_fields.stage.text = "Claim stage: " + String(claim.get("stage", NONE))
	_fields.evidence.text = "Evidence level: " + String(claim.get("evidenceLevel", NONE))
	var options: Array = claim.get("options", []) if typeof(claim.get("options")) == TYPE_ARRAY else []
	_on_site = claim.get("stage") == RWTypes.CLAIMSTAGE_ON_SITE
	# The card has no room for the notes and the verdict beside a decided plan (B1 run: the learning outcome fell below the
	# screen edge). So the notes show while the call is due, the verdict until a plan is chosen; the debrief repeats both.
	var notes: Array = claim.get("siteNotes", []) if typeof(claim.get("siteNotes")) == TYPE_ARRAY else []
	var judged: Variant = claim.get("categoryCall")
	_fields.notes.text = NOTES_PREFIX + " ".join(PackedStringArray(notes.map(func(n: Variant) -> String: return String(n)))) \
			if not notes.is_empty() and _on_site and typeof(judged) != TYPE_DICTIONARY else ""
	_fields.notes.visible = _fields.notes.text != ""
	_fields.call.text = CALL_PREFIX + String(judged.get("why", NONE)) if typeof(judged) == TYPE_DICTIONARY and _on_site else ""
	_fields.call.visible = _fields.call.text != ""
	if typeof(judged) == TYPE_DICTIONARY:
		var right: bool = judged.get("correct") == true
		_fields.call.add_theme_color_override("font_color", Color(0.55, 0.9, 0.6) if right else Color(1.0, 0.55, 0.45))
	var needs := typeof(claim.get("setup")) == TYPE_DICTIONARY and typeof(judged) != TYPE_DICTIONARY
	_needs_call = needs
	if var_to_str(options) != _row_source:
		_row_source = var_to_str(options)
		for row in _rows:
			row.box.queue_free()
			_options_box.remove_child(row.box)
		_rows.clear()
		for option in options:
			if typeof(option) == TYPE_DICTIONARY:
				_rows.append(_option_row(option))
	_drying_note.visible = not _rows.is_empty()
	_apply_choosable()
	var chosen := NONE
	for option in options:
		if typeof(option) == TYPE_DICTIONARY and option.get("id") == claim.get("chosenOptionId"):
			chosen = String(option.get("label", NONE))
	_fields.chosen.text = "Chosen: " + chosen
	var consequence: Variant = claim.get("consequence")
	_fields.consequence.text = "Consequence: " + (String(consequence) if typeof(consequence) == TYPE_STRING else NONE)
	_fields.learning_outcome.text = "Learning outcome: " + String(claim.get("learningOutcome", NONE))


## Hands the answer to request `token` to the gate, which owns what it means: an answer to an older request, or one
## that arrives after a newer state was drawn, changes nothing. A request the service did not take is over and may be
## made again; one it took stays out until the state the service made of it is on screen.
func show_send_result(token: int, r: Dictionary) -> void:
	_gate.end(token, r)


## Starts a request for the card and returns its token; the sender passes it back with the answer. Every command
## control on the screen is unavailable until it is over, and an earlier notice is cleared.
func begin_send() -> int:
	return _gate.begin(RWSendGate.CARD)


## The world hands over the screen's one send gate, shared with the play bar and the job board.
func use_gate(gate: RWSendGate) -> void:
	if _gate != null:
		_gate.changed.disconnect(_apply_gate)
	_gate = gate
	_gate.changed.connect(_apply_gate)
	_apply_gate()


## Drawn from the gate each time it changes: the notice, and whether the card takes a choice or a call. No answer or a
## server error reads differently from a refusal (the service names its code).
func _apply_gate() -> void:
	var said := _gate.outcome(RWSendGate.CARD)
	if said.is_empty():
		_notice.text = ""
	elif said.status == 0 or said.status >= 500:
		_notice.text = "Your choice did not reach the service (%s). Choose again when it answers." % (
			"no answer" if said.status == 0 else "HTTP %d" % said.status)
	else:
		_notice.text = "The service refused the choice (HTTP %d%s). The card shows its latest state; choose again." % [
			said.status, (", " + said.code) if said.code != "" else ""]
	_apply_choosable()


## Whether a plan can be chosen now: the decision is open and the card has no request out. The plans keep their
## keyboard focus while a request is out, so the focus is where the person left it when the answer comes.
func takes_choice() -> bool:
	return _choosable and not _gate.is_out()


## The token a sender sends with: the request a press just began, or a new one when nothing is out (a sender called
## directly, not from a press). 0 when the request that is out was already sent: nothing more may be sent.
func request_token() -> int:
	return _gate.take(RWSendGate.CARD)


## The token of the request that is out on the screen, or 0.
func sent_token() -> int:
	return _gate.active()


## The screen shows revision `revision` (the claim site says so for every state it draws). The gate decides whether
## that is a newer screen. If it is, an answer to a request made before it no longer applies, its notice no longer
## describes the screen, and the card takes choices and calls again.
func revision_shown(revision: int) -> void:
	_gate.shown(revision)


## Whether the service answers. While it does not, the card keeps the last state and takes no choice.
func set_link_ok(ok: bool) -> void:
	_link_ok = ok
	_apply_choosable()


## Rows are choosable while the claim is on site and the service answers; the heading says which.
func _apply_choosable() -> void:
	var was := _choosable
	_choosable = _on_site and _link_ok and not _needs_call
	var calling := _on_site and _needs_call
	var was_calling := _call_box.visible
	_call_box.visible = calling
	for b in _call_buttons:
		b.disabled = not _link_ok or _gate.is_out()
		b.focus_mode = Control.FOCUS_ALL if calling and not b.disabled else Control.FOCUS_NONE
	# Category 1 takes keyboard focus once when the call becomes due, as the first plan row does after it.
	if calling and not was_calling:
		_call_focus_due = true
	elif not calling:
		_call_focus_due = false
	if _call_focus_due and visible and _call_buttons[0].is_visible_in_tree() and not _call_buttons[0].disabled:
		_call_focus_due = false
		var focused: Control = get_viewport().gui_get_focus_owner() if get_viewport() else null
		if not _call_buttons.has(focused):
			_call_buttons[0].grab_focus()
	if takes_choice():
		_heading.text = "Decision card (simulation): click a plan, or Tab to it and press Enter"
	elif calling and not _gate.is_out():
		_heading.text = "Decision card (simulation): call the Category first"
	elif _on_site:
		_heading.text = "Decision card (simulation): waiting for the service"
	else:
		_heading.text = "Decision card (simulation)"
	for row in _rows:
		row.box.focus_mode = Control.FOCUS_ALL if _choosable else Control.FOCUS_NONE
		row.box.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND if takes_choice() else Control.CURSOR_ARROW
		# The world redraws the card every poll: keep the outline on a focused or hovered row (release review of
		# a54612c, P1-CLAIM-FOCUS-INDICATOR-LOST-ON-POLL).
		_outline(row.box, takes_choice() and (row.box.has_focus() or row.box.get_meta("hovered", false)))
	if _choosable and not was:
		_focus_due = true
	elif not _choosable:
		_focus_due = false
	if _focus_due and visible and not _rows.is_empty() and (_rows[0].box as Control).is_visible_in_tree():
		_focus_due = false
		var focused: Control = get_viewport().gui_get_focus_owner() if get_viewport() else null
		if not _rows.any(func(r: Dictionary) -> bool: return r.box == focused):
			(_rows[0].box as Control).grab_focus()


## One option as a row a person can choose: click it, or give it keyboard focus and press Enter.
func _option_row(option: Dictionary) -> Dictionary:
	var row_panel := PanelContainer.new()
	row_panel.mouse_filter = Control.MOUSE_FILTER_STOP
	_options_box.add_child(row_panel)
	var id := String(option.get("id", ""))
	row_panel.gui_input.connect(_on_row_input.bind(id))
	row_panel.mouse_entered.connect(func() -> void:
		row_panel.set_meta("hovered", true)
		_outline(row_panel, _choosable))
	row_panel.mouse_exited.connect(func() -> void:
		row_panel.set_meta("hovered", false)
		_outline(row_panel, row_panel.has_focus()))
	row_panel.focus_entered.connect(func() -> void: _outline(row_panel, _choosable))
	row_panel.focus_exited.connect(func() -> void: _outline(row_panel, false))
	var box := VBoxContainer.new()
	row_panel.add_child(box)
	var effects: Dictionary = option.get("effects", {}) if typeof(option.get("effects")) == TYPE_DICTIONARY else {}
	var row := {"box": row_panel, "id": id}
	row.label = _label(box)
	row.label.text = String(option.get("label", NONE))
	var line := _flow(box)
	row.drying_time = _cell(line)
	# An estimate: DRYING_NOTE says once that drying ends on readings.
	row.drying_time.text = "Est. drying: " + ("%d h" % int(effects.dryingTimeHours) if effects.has("dryingTimeHours") else NONE)
	row.cost = _cell(line)
	row.cost.text = "Cost: " + (aud(int(effects.costAud)) if effects.has("costAud") else NONE)
	row.client_satisfaction = _cell(line)
	row.client_satisfaction.text = "Client satisfaction: " + (signed(int(effects.clientSatisfaction)) if effects.has("clientSatisfaction") else NONE)
	row.reputation = _cell(line)
	row.reputation.text = "Reputation: " + (signed(int(effects.reputation)) if effects.has("reputation") else NONE)
	row.boundary = _label(box)
	row.boundary.text = BOUNDARY if option.get("simulationBoundary") == true else ""
	row.shown_consequence = _label(box)
	var shown: Variant = option.get("shownConsequence")
	row.shown_consequence.text = String(shown) if typeof(shown) == TYPE_STRING else ""
	# An empty line takes no room on the card.
	row.boundary.visible = row.boundary.text != ""
	row.shown_consequence.visible = row.shown_consequence.text != ""
	# The whole row takes the click, wherever on it the pointer is.
	for c in row_panel.find_children("*", "Control", true, false):
		(c as Control).mouse_filter = Control.MOUSE_FILTER_IGNORE
	return row


## B1: a Category button was pressed. Sends one call while the call is due and the service answers.
func _on_call(category: int) -> void:
	if not (_on_site and _needs_call and _link_ok) or _gate.is_out():
		return
	begin_send()
	category_called.emit(category)


## The three Category buttons, in order (the UI audit and tests press them).
func call_buttons() -> Array[Button]:
	return _call_buttons


## A left click, or Enter or Space with the row focused, chooses the row while the claim is on site.
func _on_row_input(event: InputEvent, id: String) -> void:
	if not takes_choice():
		return
	var click: bool = event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed
	if click or event.is_action_pressed("ui_accept"):
		get_viewport().set_input_as_handled()
		begin_send()
		option_chosen.emit(id)


## The row outline: an accent border outside the row while it is hovered or focused, nothing otherwise.
static func _outline(row_panel: PanelContainer, on: bool) -> void:
	if not on:
		row_panel.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
		return
	var s := StyleBoxFlat.new()
	s.draw_center = false
	s.border_color = ROW_ACCENT
	s.set_border_width_all(2)
	s.set_expand_margin_all(4)
	s.set_corner_radius_all(3)
	row_panel.add_theme_stylebox_override("panel", s)


## The option rows on the card, in order: [{box, id}] (the UI audit presses them).
func option_rows() -> Array:
	return _rows.map(func(r: Dictionary) -> Dictionary: return {"box": r.box, "id": r.id})


## AUD with thousands separators: aud(1850) = "AUD 1,850", aud(-800) = "AUD -800".
static func aud(n: int) -> String:
	var digits := str(absi(n))
	var out := ""
	while digits.length() > 3:
		out = "," + digits.substr(digits.length() - 3) + out
		digits = digits.substr(0, digits.length() - 3)
	return "AUD %s%s%s" % ["-" if n < 0 else "", digits, out]


## "+8", "-12", "0".
static func signed(n: int) -> String:
	return ("+%d" % n) if n > 0 else str(n)


## Exactly what the panel shows right now, read back from the labels' text.
func displayed() -> Dictionary:
	var shown := {}
	for field in _fields:
		shown[field] = _shown(_fields[field])
	var options: Array = []
	for row in _rows:
		var o := {}
		for key in ["label", "drying_time", "cost", "client_satisfaction", "reputation", "boundary", "shown_consequence"]:
			o[key] = _shown(row[key])
		options.append(o)
	shown["options"] = options
	return shown


## A label's text if a viewer can see it: in a running scene the label must be visible and lie wholly inside the screen,
## otherwise it reads back as "" (L2 review of the first filmed run: the unsafe option and the consequence were below the
## screen edge while the old read-back still reported their text). A panel outside a scene tree (unit tests) has no
## screen, so its text is read as is. It must also be opaque, large enough and not under another control
## (RWScreenRead; L2 review round 3, note 3).
static func _shown(l: Label) -> String:
	if l.is_inside_tree():
		if not l.is_visible_in_tree():
			return ""
		if not l.get_tree().root.get_visible_rect().encloses(RWScreenRead.screen_rect(l)) or RWScreenRead.clipped(l):
			return ""
		# Drawn only when it and every parent share a visibility layer the viewport draws (round 7, Kimi note 4; gate review
		# of 80ad87d, P1-CLAIM-PARENT-LAYER).
		if RWScreenRead.culled(l):
			return ""
		# Text cut to the label's box: clipped or trimmed with lines below the box, or one line wider than the box (round
		# 7, Kimi note 3).
		if l.clip_text or l.text_overrun_behavior != TextServer.OVERRUN_NO_TRIMMING:
			if l.get_visible_line_count() < l.get_line_count():
				return ""
			if l.autowrap_mode == TextServer.AUTOWRAP_OFF and _text_width(l) > l.size.x:
				return ""
		# Text partly revealed, or drawn in a see-through colour, is not readable (round 4, Claude note 1).
		if l.visible_characters != -1 or l.visible_ratio < 1.0 or l.max_lines_visible != -1 or l.lines_skipped != 0:
			return ""
		# The font colour comes from label_settings when it is set, else from the theme (round 6, Claude note F2).
		var colour := l.label_settings.font_color if l.label_settings != null else l.get_theme_color("font_color")
		if RWScreenRead.opacity(l) * colour.a < RWScreenRead.MIN_OPACITY:
			return ""
		# The smaller of the two scales: text squeezed flat in either direction is unreadable (round 4, Kimi note 3).
		var scale := l.get_global_transform_with_canvas().get_scale()
		var line_px := l.get_line_height() * minf(absf(scale.x), absf(scale.y))
		if line_px < RWScreenRead.MIN_TEXT_PX:
			return ""
		if RWScreenRead.covered(l):
			return ""
	return l.text


## The width the label's text needs in its own font and size.
static func _text_width(l: Label) -> float:
	var ls := l.label_settings
	var font: Font = ls.font if ls != null and ls.font != null else l.get_theme_font("font")
	var size: int = ls.font_size if ls != null else l.get_theme_font_size("font_size")
	return font.get_multiline_string_size(l.text, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
