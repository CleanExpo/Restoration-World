class_name RWPlayControls
extends CanvasLayer
## Demo slice item 6a: the controls a person plays with. Each one only asks; the world sends the service's own command and
## the service decides. Which control shows follows the state the service returned (show_state); nothing is computed here.
##   - "Start your business" form while the service holds no business: create-business with the form's name and address;
##   - "Take the job" on the home base while the service holds no claim: enter-claim (the service keeps a completed
##     claim and refuses a second one, so after Finish no job is offered: gate review of 9b16d8c);
##   - "Finish the job and return to base" while the claim is decided: complete-claim;
##   - "Next view" (or the V key) steps the level on screen through its camera views;
##   - "Use the meter" (or the M key) while the claim site is on screen puts the moisture meter on the hidden damage
##     (demo slice item 4). Like Next view it moves the camera and sends no command.
##   - B1 "Build a job" while the service holds no claim or a completed one: the two choices the service offers
##     (homeBase.jobBuilder) and "Take this job", which sends enter-claim with that setup;
##   - B1 a debrief of the last job on the home base once it is complete: the service's title, Category verdict, plan,
##     consequence and learning outcome, as sent.
## The message line belongs to the screen's send gate (UNI-3390): it says what became of the last command the play bar
## or the job board sent, the service's code and reason for a refusal, or that it got no answer or an error status. The
## gate clears it when a new command goes out or a newer revision is shown. While any command is out, every command
## button here is unavailable. The bar sits at the bottom centre, between the HUD and the claim card, so the message
## can grow without covering either (gate review of a7d9d27, P1-REFUSAL-COVERS-DECISION-OUTCOME).

signal create_requested(business_name: String, address: Dictionary)
signal enter_requested
signal complete_requested
signal next_view_requested
signal meter_requested
signal job_requested(water_source: String, time_before_arrival: String)

const THEME := preload("res://assets/theme/hud_theme.tres")
## The fictional business the form starts with, as the level runs use; a person may change any field.
const DEFAULTS := {"name": "Fictional Restorers Pty Ltd", "line1": "12 Fictional Road", "suburb": "Fortitude Valley",
	"region": "QLD", "postcode": "4006"}
const JOB_TEXT := "Take the job: burst washing machine hose"
const FINISH_TEXT := "Finish the job and return to base"
const MISMATCH := "Version mismatch: the service sends schema version %s and this game reads version %d. Update the game."

var form: PanelContainer
var bar: PanelContainer
var fields := {}
var country: OptionButton
var start_button: Button
var job_button: Button
var finish_button: Button
var view_button: Button
var meter_button: Button
var view_label: Label
var message: Label
## B1 entry panel: one picker per job-builder choice, filled from the service's lists.
var builder: VBoxContainer
var source_pick: OptionButton
var time_pick: OptionButton
var build_button: Button
## Said instead of the pickers when the service sent no usable job builder.
var builder_note: Label
## The builder lists the pickers were filled from; refilled only when the service sends different lists.
var _builder_source := ""
## B1 debrief of the last completed job.
var debrief: PanelContainer
var debrief_lines := {}
## The screen's one send gate (the world gives it: use_gate); its own until then.
var _gate: RWSendGate
## The version-mismatch line, "" while the versions agree. It comes before any command's outcome.
var _mismatch := ""


func _init() -> void:
	layer = 11
	form = PanelContainer.new()
	form.theme = THEME
	form.set_anchors_preset(Control.PRESET_CENTER)
	form.custom_minimum_size = Vector2(620, 0)
	form.position = Vector2(-310, -230)
	add_child(form)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 8)
	form.add_child(column)
	var title := Label.new()
	title.text = "Start your business"
	column.add_child(title)
	var note := Label.new()
	note.text = "Australian or New Zealand address. The service checks it. (simulation)"
	column.add_child(note)
	var grid := GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 12)
	column.add_child(grid)
	for key in ["name", "line1", "suburb", "region", "postcode"]:
		var l := Label.new()
		l.text = {"name": "Business name", "line1": "Street", "suburb": "Suburb", "region": "State or region", "postcode": "Postcode"}[key]
		grid.add_child(l)
		var e := LineEdit.new()
		e.text = DEFAULTS[key]
		e.custom_minimum_size.x = 380
		grid.add_child(e)
		fields[key] = e
	var cl := Label.new()
	cl.text = "Country"
	grid.add_child(cl)
	country = OptionButton.new()
	for c in RWTypes.COUNTRY_ALL:
		country.add_item(c)
	grid.add_child(country)
	start_button = Button.new()
	start_button.text = "Open for business"
	start_button.pressed.connect(_on_start)
	column.add_child(start_button)

	bar = PanelContainer.new()
	bar.theme = THEME
	bar.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	bar.grow_horizontal = Control.GROW_DIRECTION_BOTH
	bar.grow_vertical = Control.GROW_DIRECTION_BEGIN
	bar.offset_bottom = -16
	add_child(bar)
	var row := VBoxContainer.new()
	bar.add_child(row)
	message = Label.new()
	message.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	message.custom_minimum_size.x = 420
	message.visible = false
	row.add_child(message)
	builder = VBoxContainer.new()
	row.add_child(builder)
	var heading := Label.new()
	heading.text = "Build a job:"
	builder.add_child(heading)
	# Stacked, not side by side: the bar must stay narrow enough to clear the business panel (ui audit).
	source_pick = OptionButton.new()
	time_pick = OptionButton.new()
	builder.add_child(source_pick)
	builder.add_child(time_pick)
	build_button = Button.new()
	build_button.text = "Take this job"
	build_button.pressed.connect(func() -> void:
		if _begin():
			job_requested.emit(String(source_pick.get_item_metadata(source_pick.selected)),
				String(time_pick.get_item_metadata(time_pick.selected))))
	builder.add_child(build_button)
	builder_note = Label.new()
	builder_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	builder_note.custom_minimum_size.x = 420
	builder_note.text = "The service sent no job builder, so no job can be built."
	builder.add_child(builder_note)
	job_button = Button.new()
	job_button.text = JOB_TEXT
	job_button.pressed.connect(func() -> void:
		if _begin():
			enter_requested.emit())
	row.add_child(job_button)
	finish_button = Button.new()
	finish_button.text = FINISH_TEXT
	finish_button.pressed.connect(func() -> void:
		if _begin():
			complete_requested.emit())
	row.add_child(finish_button)
	var views := HBoxContainer.new()
	views.add_theme_constant_override("separation", 12)
	row.add_child(views)
	view_button = Button.new()
	view_button.text = "Next view (V)"
	view_button.pressed.connect(func() -> void: next_view_requested.emit())
	views.add_child(view_button)
	# On its own line like the job buttons: beside Next view the bar grew over the HUD (ui audit, item 4).
	meter_button = Button.new()
	meter_button.text = "Use the meter (M)"
	meter_button.pressed.connect(func() -> void: meter_requested.emit())
	row.add_child(meter_button)
	row.move_child(meter_button, views.get_index())
	view_label = Label.new()
	views.add_child(view_label)

	# Above the business and build panels, growing up, as wide as the space left of the A1 job board so it stays short: at
	# the top right it covered the Vehicle area label, and at 690 px wide the four-warm-days debrief grew tall enough to
	# cover the Dispatch and Drying storage labels (B1 runs, home-after).
	debrief = PanelContainer.new()
	debrief.theme = THEME
	debrief.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	debrief.grow_horizontal = Control.GROW_DIRECTION_END
	debrief.grow_vertical = Control.GROW_DIRECTION_BEGIN
	debrief.offset_left = 16
	debrief.offset_bottom = -244
	add_child(debrief)
	var lines := VBoxContainer.new()
	lines.custom_minimum_size.x = 1210
	lines.add_theme_constant_override("separation", 6)
	debrief.add_child(lines)
	for key in ["heading", "title", "call", "plan", "consequence", "learning"]:
		var l := Label.new()
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.custom_minimum_size.x = 1194
		lines.add_child(l)
		debrief_lines[key] = l
	debrief_lines.heading.text = "Debrief: your last job (simulation)"
	use_gate(RWSendGate.new())
	show_state({}, "")


## The world hands over the screen's one send gate, shared with the job board and the claim card.
func use_gate(gate: RWSendGate) -> void:
	if _gate != null:
		_gate.changed.disconnect(_apply_gate)
	_gate = gate
	_gate.changed.connect(_apply_gate)
	_apply_gate()


## The buttons that send a command. Next view and Use the meter move the camera and send nothing.
func command_buttons() -> Array[Button]:
	return [start_button, build_button, job_button, finish_button]


## A command button was pressed: starts the screen's one request, or does nothing while one is out.
func _begin() -> bool:
	if _gate.is_out():
		return false
	_gate.begin(RWSendGate.SCREEN)
	return true


## Drawn from the gate each time it changes: the command buttons and the message line.
func _apply_gate() -> void:
	for b in command_buttons():
		b.disabled = _gate.is_out()
	var said := _gate.outcome(RWSendGate.SCREEN)
	if _mismatch != "":
		message.text = _mismatch
	elif said.is_empty():
		message.text = ""
	elif said.refused:
		message.text = "The service refused this: %s%s" % [said.code if said.code != "" else "refused",
			" (%s)" % said.reason if said.reason != "" else ""]
	else:
		message.text = "This did not go through (%s). Try again when the service answers." % (
			"no answer from the service" if said.status == 0 else "HTTP %d" % said.status)
	message.visible = message.text != ""


func _on_start() -> void:
	if not _begin():
		return
	create_requested.emit(fields.name.text.strip_edges(), {"line1": fields.line1.text.strip_edges(),
		"suburb": fields.suburb.text.strip_edges(), "region": fields.region.text.strip_edges(),
		"postcode": fields.postcode.text.strip_edges(), "country": country.get_item_text(country.selected)})


## Shows the controls the service state allows and names the camera view on screen.
func show_state(state: Dictionary, view: String) -> void:
	var has_business := typeof(state.get("business")) == TYPE_DICTIONARY
	var claim: Variant = state.get("claim")
	var claim_stage := String(claim.get("stage", "")) if typeof(claim) == TYPE_DICTIONARY else ""
	form.visible = not state.is_empty() and not has_business
	# A1: the service refuses an L2 claim while a library job is on site, so neither way into one is offered then.
	var job: Variant = state.get("job")
	var on_job: bool = typeof(job) == TYPE_DICTIONARY and job.get("stage") == RWTypes.JOBSTAGE_ON_SITE
	job_button.visible = has_business and typeof(claim) != TYPE_DICTIONARY and not on_job
	finish_button.visible = claim_stage == RWTypes.CLAIMSTAGE_DECIDED
	meter_button.visible = claim_stage != "" and claim_stage != RWTypes.CLAIMSTAGE_COMPLETE
	view_label.text = "View: " + view if view != "" else ""
	var home: Variant = state.get("homeBase")
	_show_builder(home.get("jobBuilder") if typeof(home) == TYPE_DICTIONARY else null)
	builder.visible = has_business and (claim_stage == "" or claim_stage == RWTypes.CLAIMSTAGE_COMPLETE) and not on_job
	_show_debrief(claim if claim_stage == RWTypes.CLAIMSTAGE_COMPLETE else {})
	# Every state from the service carries schemaVersion (RWTypes.is_world_state checks the keys before a state gets here).
	_mismatch = MISMATCH % [str(state.get("schemaVersion")), RWTypes.SCHEMA_VERSION] \
			if state.has("schemaVersion") and int(state.schemaVersion) != RWTypes.SCHEMA_VERSION else ""
	_apply_gate()


## Fills the pickers from the service's job builder. Missing or empty lists hide the pickers and say so.
func _show_builder(job_builder: Variant) -> void:
	var sources: Array = job_builder.get("waterSources", []) if typeof(job_builder) == TYPE_DICTIONARY else []
	var times: Array = job_builder.get("timesBeforeArrival", []) if typeof(job_builder) == TYPE_DICTIONARY else []
	var usable := not sources.is_empty() and not times.is_empty()
	for c in [source_pick, time_pick, build_button]:
		(c as Control).visible = usable
	builder_note.visible = not usable
	if var_to_str([sources, times]) == _builder_source:
		return
	_builder_source = var_to_str([sources, times])
	for pair in [[source_pick, sources], [time_pick, times]]:
		var pick: OptionButton = pair[0]
		pick.clear()
		for item in pair[1]:
			if typeof(item) == TYPE_DICTIONARY:
				pick.add_item(String(item.get("label", "")))
				pick.set_item_metadata(pick.item_count - 1, String(item.get("id", "")))


## The debrief of a completed claim, every line as the service sent it. An empty dictionary hides it.
func _show_debrief(claim: Variant) -> void:
	debrief.visible = typeof(claim) == TYPE_DICTIONARY and not (claim as Dictionary).is_empty()
	if not debrief.visible:
		return
	var chosen := "-"
	for option in claim.get("options", []):
		if typeof(option) == TYPE_DICTIONARY and option.get("id") == claim.get("chosenOptionId"):
			chosen = String(option.get("label", "-"))
	var judged: Variant = claim.get("categoryCall")
	debrief_lines.title.text = "Job: " + String(claim.get("title", "-"))
	debrief_lines.call.text = "Your Category call: " + String(judged.get("why", "-")) if typeof(judged) == TYPE_DICTIONARY else ""
	debrief_lines.call.visible = debrief_lines.call.text != ""
	debrief_lines.plan.text = "Your plan: " + chosen
	debrief_lines.consequence.text = "What happened: " + String(claim.get("consequence", "-"))
	debrief_lines.learning.text = "Learning outcome: " + String(claim.get("learningOutcome", "-"))


func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and (event as InputEventKey).keycode == KEY_V:
		next_view_requested.emit()
	elif event is InputEventKey and event.pressed and not event.echo and (event as InputEventKey).keycode == KEY_M \
			and meter_button.visible:
		meter_requested.emit()
