class_name RWHud
extends CanvasLayer
## L1 HUD (UNI-2953): six-item top nav and four-stat header. BRIEF: Reputation, Business Credits, Capability and
## Industry Contribution are four separate simulation values, never combined. The HUD shows only values the service
## holds; anything the service has not provided is shown as NONE. displayed() returns exactly what is on screen so a
## checker can compare it with the service state (L1 RUL-1).

const NAV: Array[String] = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
const STATS := {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
const NONE := "-"
const THEME := preload("res://assets/theme/hud_theme.tres")

var _nav_buttons: Array[Button] = []
var _stat_labels := {}
## Value labels of the service panel, by field; displayed() reads their text, never a cache (review L1 round 1, finding 4).
var _values := {}
const FIELDS := {"business_name": "Business", "address": "Address", "currency": "Currency", "time_zone": "Time zone", "stage": "Stage", "revision": "Revision"}


func _init() -> void:
	layer = 10
	var top := PanelContainer.new()
	top.theme = THEME
	top.set_anchors_preset(Control.PRESET_TOP_WIDE)
	top.offset_bottom = 96
	add_child(top)
	var column := VBoxContainer.new()
	top.add_child(column)
	var nav := HBoxContainer.new()
	nav.add_theme_constant_override("separation", 8)
	column.add_child(nav)
	for item in NAV:
		var b := Button.new()
		b.text = item
		b.focus_mode = Control.FOCUS_NONE
		nav.add_child(b)
		_nav_buttons.append(b)
	var stats := HBoxContainer.new()
	stats.add_theme_constant_override("separation", 24)
	column.add_child(stats)
	for key in STATS:
		var l := Label.new()
		stats.add_child(l)
		_stat_labels[key] = l
	var tag := Label.new()
	tag.text = "(simulation)"
	stats.add_child(tag)
	var bottom := PanelContainer.new()
	bottom.theme = THEME
	bottom.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	bottom.offset_left = 16
	bottom.offset_top = -236
	bottom.offset_bottom = -16
	bottom.offset_right = 720
	add_child(bottom)
	var grid := GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 12)
	bottom.add_child(grid)
	for field in FIELDS:
		var key := Label.new()
		key.text = FIELDS[field] + ":"
		grid.add_child(key)
		var value := Label.new()
		grid.add_child(value)
		_values[field] = value
	var note := Label.new()
	note.text = "(simulation; source: service)"
	grid.add_child(note)
	show_state({})


## Renders the state the service returned. Nothing here is computed; missing values are shown as NONE.
func show_state(state: Dictionary) -> void:
	var business: Variant = state.get("business")
	var has := typeof(business) == TYPE_DICTIONARY
	for key in STATS:
		var text: String = NONE
		if has and typeof(business.get("stats")) == TYPE_DICTIONARY and business.stats.has(key):
			text = str(int(business.stats[key]))
		_stat_labels[key].text = "%s: %s" % [STATS[key], text]
	var address := NONE
	if has and typeof(business.get("address")) == TYPE_DICTIONARY:
		var a: Dictionary = business.address
		address = "%s, %s %s %s, %s" % [a.get("line1", ""), a.get("suburb", ""), a.get("region", ""), a.get("postcode", ""), a.get("country", "")]
	_values.business_name.text = String(business.get("name", NONE)) if has else NONE
	_values.address.text = address
	_values.currency.text = String(business.get("currency", NONE)) if has else NONE
	_values.time_zone.text = String(business.get("timeZone", NONE)) if has else NONE
	_values.stage.text = String(state.get("stage", NONE))
	_values.revision.text = str(int(state.get("revision", 0))) if state.has("revision") else NONE


## Exactly what the HUD shows right now, read back from the controls' text (not from the state that was given to show_state).
func displayed() -> Dictionary:
	var nav: Array = []
	for b in _nav_buttons:
		nav.append(b.text)
	var stats := {}
	for key in STATS:
		var text: String = _stat_labels[key].text
		var prefix: String = STATS[key] + ": "
		stats[STATS[key]] = text.substr(prefix.length()) if text.begins_with(prefix) else text
	var shown := {"nav": nav, "stats": stats}
	for field in FIELDS:
		shown[field] = _values[field].text
	return shown
