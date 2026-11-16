class_name RWBusinessPanel
extends RefCounted
## L3 Business tab (docs/checks/L3-exact-checks.md), shown inside the HUD's Business panel at the home base. It shows the
## people the service holds (name and roles), the vacancy and its candidates, who the screen is acting as, and only the
## actions GET /permissions returned for that identity. The client holds no permission rule and no person data: every
## name, role, candidate and action on it comes from the service. Two controls send commands, through the screen's one
## send gate: Post a vacancy (one button per staff role) and Hire (one button per candidate of the open vacancy), each
## shown only while the service permits it. A refused reply shows its code and reason until the acting identity or the
## revision changes. displayed() reads it all back from the controls.
## A permissions answer holds only for the identity and the revision it was asked for: the tab shows no actions and no
## send control while the answer on hand is for another revision, or after forget_permissions() (the world calls it
## before it changes identity), so a stale answer can never send as someone else (gate review of 55e9877, P1).
## Not a Control itself: it owns `root`, a plain VBoxContainer the HUD shows. A scripted Control counts as painting the
## whole screen to the label read-back (RWScreenRead.draws_itself), which would hide every area label behind it.

signal post_requested(role: String)
signal hire_requested(vacancy_id: String, candidate_id: String)

const ROLE_LABELS := {"owner": "Owner", "senior-technician": "Senior technician", "administrator": "Administrator"}
const ACTION_LABELS := {"add-person": "Add a person", "change-roles": "Change roles", "post-vacancy": "Post a vacancy",
	"hire-candidate": "Hire", "read-people": "See the people list", "read-record-any": "Read any employment record",
	"read-record-own": "Read your own employment record"}

## The tab's controls, all unscripted; the HUD adds this to its Business panel.
var root := VBoxContainer.new()
var _acting: Label
var _actions: Label
var _people: VBoxContainer
var _vacancy: Label
var _candidates: VBoxContainer
var _post: HBoxContainer
var _notice: Label
## Send controls by key ("post:<role>", "hire:<candidate id>"), rebuilt with the state.
var _buttons := {}
var _state := {}
## The last GET /permissions answer for the acting identity: {"personId", "roles", "actions"}, or {} before one arrives.
var _perms := {}
## The revision _perms was asked at; actions show only while it is the revision on screen.
var _perms_rev := -2
## The identity the notice belongs to: a different identity's answer clears it.
var _notice_actor: Variant = null
var _revision := -1
var _gate: RWSendGate


func _init() -> void:
	root.add_theme_constant_override("separation", 6)
	_acting = Label.new()
	root.add_child(_acting)
	_actions = Label.new()
	_actions.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_actions.custom_minimum_size.x = 528
	root.add_child(_actions)
	var people_title := Label.new()
	people_title.text = "People"
	root.add_child(people_title)
	_people = VBoxContainer.new()
	root.add_child(_people)
	_vacancy = Label.new()
	root.add_child(_vacancy)
	_candidates = VBoxContainer.new()
	root.add_child(_candidates)
	_post = HBoxContainer.new()
	_post.add_theme_constant_override("separation", 8)
	root.add_child(_post)
	_notice = Label.new()
	_notice.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_notice.custom_minimum_size.x = 528
	_notice.add_theme_color_override("font_color", Color(1.0, 0.55, 0.45))
	root.add_child(_notice)
	_render()


## Whether the tab is shown.
var visible: bool:
	get:
		return root.visible
	set(on):
		root.visible = on


func is_visible_in_tree() -> bool:
	return root.is_visible_in_tree()


## The world hands over the screen's one send gate: while a command is out, no control here takes another.
func use_gate(gate: RWSendGate) -> void:
	if _gate != null:
		_gate.changed.disconnect(_apply_gate)
	_gate = gate
	_gate.changed.connect(_apply_gate)
	_apply_gate()


func show_state(state: Dictionary) -> void:
	var rev := int(state.get("revision", -1))
	if rev != _revision:
		_notice.text = ""
		_revision = rev
	_state = state
	_render()


## The service's answer to GET /permissions for the acting identity, asked at `revision`. An answer for a revision that
## is no longer on screen changes nothing. A new identity clears the notice.
func show_permissions(perms: Dictionary, revision: int) -> void:
	if revision != _revision:
		return
	if perms.get("actor") != _notice_actor:
		_notice.text = ""
	_notice_actor = perms.get("actor")
	_perms = perms
	_perms_rev = revision
	_render()


## Drops the permissions on hand: no actions and no send control until the next answer. The notice stays; the next
## answer clears it if it is for another identity.
func forget_permissions() -> void:
	_perms = {}
	_perms_rev = -2
	_render()


## Shows the service's reply to a command: a refusal shows its code and reason; an accepted command shows nothing (the
## new state is the answer).
func show_reply(response: Dictionary) -> void:
	var body: Variant = response.get("body")
	var code := String(body.get("code", "")) if typeof(body) == TYPE_DICTIONARY else ""
	if code == "" and int(response.get("status", 0)) >= 200 and int(response.get("status", 0)) < 300:
		_notice.text = ""
	elif code != "":
		var reason := String(body.get("reason", ""))
		_notice.text = "Refused: %s%s" % [code, " (%s)" % reason if reason != "" else ""]
	else:
		_notice.text = "Not sent: no answer from the service" if int(response.get("status", 0)) == 0 else "Not done: HTTP %d" % int(response.status)


## Presses the send control named by key, as a person would; false when no such control is shown and enabled.
func press(key: String) -> bool:
	var b: Button = _buttons.get(key)
	if b == null or not b.is_visible_in_tree() or b.disabled:
		return false
	b.pressed.emit()
	return true


## The permissions answer for the revision on screen, or {} when the answer on hand is for another revision.
func _current() -> Dictionary:
	return _perms if _perms_rev == _revision else {}


func _allowed(action: String) -> bool:
	var perms := _current()
	return typeof(perms.get("actions")) == TYPE_ARRAY and (perms.actions as Array).has(action)


static func _roles(roles: Variant) -> String:
	var out: PackedStringArray = []
	if typeof(roles) == TYPE_ARRAY:
		for r in roles:
			out.append(ROLE_LABELS.get(String(r), String(r)))
	return ", ".join(out)


func _people_list() -> Array:
	var business: Variant = _state.get("business")
	if typeof(business) == TYPE_DICTIONARY and typeof(business.get("people")) == TYPE_ARRAY:
		return business.people
	return []


func _name_of(person_id: Variant) -> String:
	for p in _people_list():
		if typeof(p) == TYPE_DICTIONARY and p.get("id") == person_id:
			return String(p.get("name", ""))
	return ""


func _render() -> void:
	for box: Container in [_people, _candidates, _post]:
		for c in box.get_children():
			box.remove_child(c)
			c.queue_free()
	_buttons.clear()
	var perms := _current()
	if perms.is_empty():
		_acting.text = "Acting as: -"
		_actions.text = "You may: -"
	else:
		var name := _name_of(perms.get("personId"))
		_acting.text = "Acting as: %s (%s)" % [name if name != "" else String(perms.get("actor", "-")), _roles(perms.get("roles"))]
		var labels: PackedStringArray = []
		for a in perms.get("actions", []):
			labels.append(ACTION_LABELS.get(String(a), String(a)))
		_actions.text = "You may: " + (", ".join(labels) if not labels.is_empty() else "-")
	for p in _people_list():
		if typeof(p) != TYPE_DICTIONARY:
			continue
		var row := Label.new()
		row.text = "%s: %s" % [String(p.get("name", "")), _roles(p.get("roles"))]
		_people.add_child(row)
	var business: Variant = _state.get("business")
	var vacancy: Variant = business.get("vacancy") if typeof(business) == TYPE_DICTIONARY else null
	var open: bool = typeof(vacancy) == TYPE_DICTIONARY and vacancy.get("status") == RWTypes.VACANCYSTATUS_OPEN
	_vacancy.text = "" if typeof(vacancy) != TYPE_DICTIONARY else "Vacancy: %s (%s)" % [ROLE_LABELS.get(String(vacancy.get("role", "")), String(vacancy.get("role", ""))), String(vacancy.get("status", ""))]
	if open:
		for c in vacancy.get("candidates", []):
			if typeof(c) != TYPE_DICTIONARY:
				continue
			var row := HBoxContainer.new()
			row.add_theme_constant_override("separation", 8)
			var text := Label.new()
			text.text = "%s: %s" % [String(c.get("name", "")), String(c.get("summary", ""))]
			row.add_child(text)
			if _allowed(RWTypes.L3ACTION_HIRE_CANDIDATE):
				var hire := Button.new()
				hire.text = "Hire"
				hire.pressed.connect(func() -> void: hire_requested.emit(String(vacancy.get("id", "")), String(c.get("id", ""))))
				row.add_child(hire)
				_buttons["hire:" + String(c.get("id", ""))] = hire
			_candidates.add_child(row)
	if _allowed(RWTypes.L3ACTION_POST_VACANCY) and not open:
		for role in RWTypes.STAFFROLE_ALL:
			var post := Button.new()
			post.text = "Post a vacancy: " + ROLE_LABELS[role]
			post.pressed.connect(func() -> void: post_requested.emit(role))
			_post.add_child(post)
			_buttons["post:" + role] = post
	_apply_gate()


func _apply_gate() -> void:
	for b: Button in _buttons.values():
		b.disabled = _gate != null and _gate.is_out()


## Exactly what the tab shows, read back from the controls.
func displayed() -> Dictionary:
	var people: Array = []
	for row in _people.get_children():
		if not row.is_queued_for_deletion() and row is Label and (row as Label).visible:
			var parts := (row as Label).text.split(": ", true, 1)
			people.append({"name": parts[0], "roles": parts[1] if parts.size() > 1 else ""})
	var candidates: Array = []
	for row in _candidates.get_children():
		if row.is_queued_for_deletion() or not (row as Control).visible:
			continue
		var c := {"name": "", "summary": "", "hire": false}
		for child in row.get_children():
			if child is Label:
				var parts := (child as Label).text.split(": ", true, 1)
				c["name"] = parts[0]
				c["summary"] = parts[1] if parts.size() > 1 else ""
			elif child is Button and (child as Button).visible and (child as Button).text == "Hire":
				c["hire"] = true
		candidates.append(c)
	var post: Array = []
	for b in _post.get_children():
		if not b.is_queued_for_deletion() and b is Button and (b as Button).visible:
			post.append((b as Button).text)
	var actions: Array = []
	var line := _actions.text.trim_prefix("You may: ")
	if line != "-":
		for a in line.split(", "):
			actions.append(a)
	return {"acting_as": _acting.text, "actions": actions, "people": people, "vacancy": _vacancy.text,
		"candidates": candidates, "post": post, "notice": _notice.text}
