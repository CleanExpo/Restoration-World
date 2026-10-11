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

var _stat_labels := {}
var _info: Label
var _shown := {}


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
	bottom.offset_top = -170
	bottom.offset_bottom = -16
	bottom.offset_right = 620
	add_child(bottom)
	_info = Label.new()
	bottom.add_child(_info)
	show_state({})


## Renders the state the service returned. Nothing here is computed; missing values are shown as NONE.
func show_state(state: Dictionary) -> void:
	var business: Variant = state.get("business")
	var has := typeof(business) == TYPE_DICTIONARY
	var stats := {}
	for key in STATS:
		var text: String = NONE
		if has and typeof(business.get("stats")) == TYPE_DICTIONARY and business.stats.has(key):
			text = str(int(business.stats[key]))
		stats[STATS[key]] = text
		_stat_labels[key].text = "%s: %s" % [STATS[key], text]
	var address := NONE
	if has and typeof(business.get("address")) == TYPE_DICTIONARY:
		var a: Dictionary = business.address
		address = "%s, %s %s %s, %s" % [a.get("line1", ""), a.get("suburb", ""), a.get("region", ""), a.get("postcode", ""), a.get("country", "")]
	_shown = {
		"nav": NAV.duplicate(),
		"stats": stats,
		"business_name": String(business.get("name", NONE)) if has else NONE,
		"address": address,
		"currency": String(business.get("currency", NONE)) if has else NONE,
		"time_zone": String(business.get("timeZone", NONE)) if has else NONE,
		"stage": String(state.get("stage", NONE)),
		"revision": str(int(state.get("revision", 0))) if state.has("revision") else NONE,
	}
	_info.text = "Business: %s\nAddress: %s\nCurrency: %s   Time zone: %s\nService: stage %s, revision %s   (simulation; source: service)" % [
		_shown.business_name, _shown.address, _shown.currency, _shown.time_zone, _shown.stage, _shown.revision]


## Exactly what the HUD shows right now.
func displayed() -> Dictionary:
	return _shown.duplicate(true)
