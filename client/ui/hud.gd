class_name RWHud
extends CanvasLayer
## L1 HUD (UNI-2953): six-item top nav and four-stat header. BRIEF: Reputation, Business Credits, Capability and
## Industry Contribution are four separate simulation values, never combined; since SP-50a-2a-2a-1 the last two come from
## the person record (STAT_SOURCES). The HUD shows only values the service
## holds; anything the service has not provided is shown as NONE. displayed() returns exactly what is on screen so a
## checker can compare it with the service state (L1 RUL-1).

const NAV: Array[String] = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
## What each nav item opens today (SP-01, gap G2): what the menu is for and which level of LEVEL_MANIFEST v0.5 brings it.
## L1, L2 and L3 are built.
const NAV_INFO := {
	"Home Base": "Your business and its home base: office, dispatch, equipment bay, drying storage and the van.\nBuilt (L1). You come back here when a claim is complete.",
	"Missions": "Claims to attend.\nBuilt: one claim, the burst washing machine hose (L2).\nComing: claim management (L5) and twelve loss scenarios (L17).",
	"Training": "Learning for you and your team.\nComing: team development and the trainer role (L9), NRPG onboarding modules (L18 and L19).",
	"Business": "Running the business.\nBuilt: your people, their roles and hiring (L3), at the home base office.\nComing: baseline and first resource decision (L4), growth and finances (L14).",
	"Community": "The industry around you.\nComing: events and the Demo Day hall (L16). Community records (L24) wait on a founder decision.",
	"Opportunities": "Work and partners beyond your own jobs.\nNot planned yet in the level manifest.",
}
const STATS := {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
## Which record each stat is read from (DR-004): the business owns Reputation and Business Credits, the person owns
## Capability and Industry Contribution. Kept on one line so tools/run_level.py can read it from this file.
const STAT_SOURCES := {"reputation": "business", "businessCredits": "business", "capability": "person", "industryContribution": "person"}
const NONE := "-"
const THEME := preload("res://assets/theme/hud_theme.tres")

var _nav_buttons: Array[Button] = []
var _stat_labels := {}
## Value labels of the service panel, by field; displayed() reads their text, never a cache (review L1 round 1, finding 4).
var _values := {}
const FIELDS := {"business_name": "Business", "address": "Address", "currency": "Currency", "time_zone": "Time zone", "job_status": "Job status"}
## The revision of the last state drawn. Not on screen (SP-02: a player has no use for it); displayed() reports it so a
## level run still proves which service state the HUD drew.
var _drawn_revision := NONE
## The panel a nav button opens; hidden until a button is pressed.
var _menu: PanelContainer
var _menu_title: Label
var _menu_text: Label
## L3: the Business tab (people, roles, vacancy), on the home base HUD only; null on the other levels' HUDs.
var business: RWBusinessPanel


func _init(with_business := false) -> void:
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
		b.pressed.connect(open_menu.bind(item))
		nav.add_child(b)
		_nav_buttons.append(b)
	_menu = PanelContainer.new()
	_menu.theme = THEME
	_menu.position = Vector2(16, 104)
	_menu.custom_minimum_size.x = 560
	_menu.visible = false
	add_child(_menu)
	var menu_column := VBoxContainer.new()
	_menu.add_child(menu_column)
	_menu_title = Label.new()
	menu_column.add_child(_menu_title)
	_menu_text = Label.new()
	_menu_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_menu_text.custom_minimum_size.x = 528
	menu_column.add_child(_menu_text)
	if with_business:
		business = RWBusinessPanel.new()
		business.visible = false
		menu_column.add_child(business.root)
	var close := Button.new()
	close.text = "Close"
	close.pressed.connect(close_menu)
	menu_column.add_child(close)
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
	# As tall as its rows, growing up from the bottom edge, so a row fewer leaves no gap under the last line.
	bottom.grow_vertical = Control.GROW_DIRECTION_BEGIN
	bottom.offset_top = -16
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


## Opens the information panel for one nav item. Pressing the open item again closes it.
func open_menu(item: String) -> void:
	if _menu.visible and _menu_title.text == item:
		close_menu()
		return
	show_menu(item)


## Opens the information panel for one nav item, or keeps it open; never closes it.
func show_menu(item: String) -> void:
	_menu_title.text = item
	_menu_text.text = NAV_INFO[item]
	if business != null:
		business.visible = item == "Business"
	_menu.visible = true


func close_menu() -> void:
	_menu.visible = false


## The nav item whose panel is open, or "" when none is.
func open_menu_item() -> String:
	return _menu_title.text if _menu.visible else ""


## Renders the state the service returned. Nothing here is computed; missing values are shown as NONE. A stat is read
## from its STAT_SOURCES record whenever that record and its stats are dictionaries, with or without a business (D43),
## and shown only when it is a number. A null or wrongly typed record or value shows NONE and never raises.
func show_state(state: Dictionary) -> void:
	var business: Variant = state.get("business")
	var has := typeof(business) == TYPE_DICTIONARY
	for key in STATS:
		var text: String = NONE
		var source: Variant = state.get(STAT_SOURCES[key])
		if typeof(source) == TYPE_DICTIONARY and typeof(source.get("stats")) == TYPE_DICTIONARY and source.stats.has(key):
			var value: Variant = source.stats[key]
			if typeof(value) == TYPE_INT or typeof(value) == TYPE_FLOAT:
				text = str(int(value))
		_stat_labels[key].text = "%s: %s" % [STATS[key], text]
	var address := NONE
	if has and typeof(business.get("address")) == TYPE_DICTIONARY:
		var a: Dictionary = business.address
		address = "%s, %s %s %s, %s" % [a.get("line1", ""), a.get("suburb", ""), a.get("region", ""), a.get("postcode", ""), a.get("country", "")]
	_values.business_name.text = String(business.get("name", NONE)) if has else NONE
	_values.address.text = address
	_values.currency.text = String(business.get("currency", NONE)) if has else NONE
	_values.time_zone.text = String(business.get("timeZone", NONE)) if has else NONE
	_values.job_status.text = RWPlainStatus.of(state)
	_drawn_revision = str(int(state.get("revision", 0))) if state.has("revision") else NONE
	if self.business != null:  # the member panel; the local `business` above is the state's business record
		self.business.show_state(state)


## Exactly what the HUD shows right now, read back from the controls' text (not from the state that was given to
## show_state), plus the one thing it does not show: the revision it last drew.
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
	if business != null and business.is_visible_in_tree():
		shown["business"] = business.displayed()
	for field in FIELDS:
		shown[field] = _values[field].text
	shown["revision"] = _drawn_revision
	return shown
