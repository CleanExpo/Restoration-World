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
## A refused command shows the service's code and reason (show_refusal); one that got no answer or an error status says
## so (show_failure). The bar sits at the bottom centre, between the HUD and the claim card, so the message can grow
## without covering either (gate review of a7d9d27, P1-REFUSAL-COVERS-DECISION-OUTCOME).

signal create_requested(business_name: String, address: Dictionary)
signal enter_requested
signal complete_requested
signal next_view_requested
signal meter_requested

const THEME := preload("res://assets/theme/hud_theme.tres")
## The fictional business the form starts with, as the level runs use; a person may change any field.
const DEFAULTS := {"name": "Fictional Restorers Pty Ltd", "line1": "12 Fictional Road", "suburb": "Fortitude Valley",
	"region": "QLD", "postcode": "4006"}
const JOB_TEXT := "Take the job: burst washing machine hose"
const FINISH_TEXT := "Finish the job and return to base"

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
	job_button = Button.new()
	job_button.text = JOB_TEXT
	job_button.pressed.connect(func() -> void: enter_requested.emit())
	row.add_child(job_button)
	finish_button = Button.new()
	finish_button.text = FINISH_TEXT
	finish_button.pressed.connect(func() -> void: complete_requested.emit())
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
	show_state({}, "")


func _on_start() -> void:
	create_requested.emit(fields.name.text.strip_edges(), {"line1": fields.line1.text.strip_edges(),
		"suburb": fields.suburb.text.strip_edges(), "region": fields.region.text.strip_edges(),
		"postcode": fields.postcode.text.strip_edges(), "country": country.get_item_text(country.selected)})


## Shows the controls the service state allows and names the camera view on screen.
func show_state(state: Dictionary, view: String) -> void:
	var has_business := typeof(state.get("business")) == TYPE_DICTIONARY
	var claim: Variant = state.get("claim")
	var claim_stage := String(claim.get("stage", "")) if typeof(claim) == TYPE_DICTIONARY else ""
	form.visible = not state.is_empty() and not has_business
	job_button.visible = has_business and typeof(claim) != TYPE_DICTIONARY
	finish_button.visible = claim_stage == RWTypes.CLAIMSTAGE_DECIDED
	meter_button.visible = claim_stage != "" and claim_stage != RWTypes.CLAIMSTAGE_COMPLETE
	view_label.text = "View: " + view if view != "" else ""


## Shows why the service refused the last command, or clears the message ("" code).
func show_refusal(code: String, reason: String) -> void:
	message.text = "" if code == "" else "The service refused this: %s%s" % [code, " (%s)" % reason if reason != "" else ""]
	message.visible = code != ""


## Shows that a command did not go through and the service gave no refusal: no answer, or an error status.
func show_failure(detail: String) -> void:
	message.text = "This did not go through (%s). Try again when the service answers." % detail
	message.visible = true


func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and (event as InputEventKey).keycode == KEY_V:
		next_view_requested.emit()
	elif event is InputEventKey and event.pressed and not event.echo and (event as InputEventKey).keycode == KEY_M \
			and meter_button.visible:
		meter_requested.emit()
