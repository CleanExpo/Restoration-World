extends SceneTree
## UI audit (SP-01, gaps G2 and G3 in docs/STAFF_TRACK_FRAMEWORK.md). Run:
##   <godot console exe> --headless --path client --script res://harness/ui_audit.gd [-- --control]
## Presses every HUD nav button and every decision-card option row through real viewport input, as a person would: a
## mouse click at the control's centre, and keyboard focus plus Enter. Checks:
##   - every nav button has a pressed handler and opens its own information panel, showing RWHud.NAV_INFO for that item;
##   - every option row, while the claim is on site, emits option_chosen with its own option id, by mouse and by keyboard;
##   - after the decision no row can be chosen;
##   - on the claim site, a click on a row sends one decide-claim command with that option id and the revision on screen.
## The live service is not used: the claim site's service client is replaced by a recorder. The click against the live
## service is the live click test (gap G53).
## `--control` plants single defects and fails unless each raises its own named finding.
## Exit 0 = pass, 1 = a check failed.

const OPTIONS := ["dry-in-place", "lift-and-dry", "replace-flooring", "power-on-shortcut"]
const SCREEN := Vector2i(1920, 1080)

var fails: Array[String] = []


## Records the commands the claim site sends instead of sending them.
class Recorder extends RWServiceClient:
	var sent: Array = []

	func send(command: Dictionary, _as_actor: Variant = null) -> Dictionary:
		sent.append(command)
		return {}


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	# A script that does not compile, or a check stopped by a script error, must not read as a pass.
	var broken := _broken_scripts("res://")
	if not broken.is_empty():
		printerr("scripts do not compile: ", broken)
		quit(2)
		return
	root.size = SCREEN
	await _all("")
	if "--control" in OS.get_cmdline_user_args():
		await _controls()
	if fails.is_empty():
		print("UI AUDIT: PASS")
		quit(0)
	else:
		print("UI AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)


## The three checks on the untouched UI; each must run to its end.
func _all(prefix: String) -> void:
	if not await audit_hud(Callable(), prefix + "hud"):
		_fail(prefix + "hud: the check stopped before its end (script error)")
	if not await audit_panel(Callable(), prefix + "claim panel"):
		_fail(prefix + "claim panel: the check stopped before its end (script error)")
	if not await audit_site(Callable(), prefix + "claim site"):
		_fail(prefix + "claim site: the check stopped before its end (script error)")


## Every .gd under dir, outside the addons and the test suites, that does not compile.
func _broken_scripts(dir: String) -> Array[String]:
	var out: Array[String] = []
	for sub in DirAccess.get_directories_at(dir):
		if not (dir == "res://" and sub in ["addons", "tests", ".godot"]):
			out.append_array(_broken_scripts(dir.path_join(sub)))
	for file in DirAccess.get_files_at(dir):
		if file.get_extension().to_lower() == "gd":
			var s := load(dir.path_join(file)) as GDScript
			if s == null or not s.can_instantiate():
				out.append(dir.path_join(file))
	return out


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


## A left click at the control's centre: pointer moves there, button goes down, then up.
func _click(c: Control) -> void:
	var at := c.get_global_rect().get_center()
	var move := InputEventMouseMotion.new()
	move.position = at
	move.global_position = at
	root.push_input(move)
	for down in [true, false]:
		var e := InputEventMouseButton.new()
		e.button_index = MOUSE_BUTTON_LEFT
		e.pressed = down
		e.position = at
		e.global_position = at
		root.push_input(e)
	await process_frame


## Keyboard: the control takes focus (if it can), then Enter goes down and up.
func _enter(c: Control) -> void:
	c.grab_focus()
	await process_frame
	for down in [true, false]:
		var e := InputEventKey.new()
		e.keycode = KEY_ENTER
		e.physical_keycode = KEY_ENTER
		e.pressed = down
		root.push_input(e)
	await process_frame
	var holder := root.gui_get_focus_owner()
	if holder != null:
		holder.release_focus()


## One press by the named means: "click" or "keyboard".
func _press(c: Control, how: String) -> void:
	if how == "click":
		await _click(c)
	else:
		await _enter(c)


func _settle() -> void:
	for i in 3:
		await process_frame


func audit_hud(plant: Callable, label: String) -> bool:
	var hud := RWHud.new()
	root.add_child(hud)
	if plant.is_valid():
		plant.call(hud)
	await _settle()
	for b: Button in hud._nav_buttons:
		var item := b.text
		if b.pressed.get_connections().is_empty():
			_fail("%s: nav button %s has no handler" % [label, item])
		for how in ["click", "keyboard"]:
			hud.close_menu()
			await _press(b, how)
			if hud.open_menu_item() != item:
				_fail("%s: %s on nav button %s opened %s" % [label, how, item, hud.open_menu_item() if hud.open_menu_item() != "" else "nothing"])
			elif hud._menu_text.text != RWHud.NAV_INFO[item]:
				_fail("%s: nav button %s shows text other than its NAV_INFO entry" % [label, item])
	hud.close_menu()
	hud.free()
	return true


static func _claim(stage: String) -> Dictionary:
	var options := []
	for id in OPTIONS:
		options.append({"id": id, "label": "Option " + id, "effects": {"dryingTimeHours": 48, "costAud": 1000, "clientSatisfaction": 1, "reputation": 1}})
	return {"title": "Audit claim", "stage": stage, "options": options}


## plant(panel, stage) runs after each show_claim, so a defect can target the on-site card or the decided card.
func audit_panel(plant: Callable, label: String) -> bool:
	var panel := RWClaimPanel.new()
	root.add_child(panel)
	var got: Array = []
	panel.option_chosen.connect(func(id: String) -> void: got.append(id))
	panel.show_claim(_claim(RWTypes.CLAIMSTAGE_ON_SITE))
	if plant.is_valid():
		plant.call(panel, RWTypes.CLAIMSTAGE_ON_SITE)
	await _settle()
	if panel.option_rows().size() != OPTIONS.size():
		_fail("%s: %d option rows for %d options" % [label, panel.option_rows().size(), OPTIONS.size()])
	for r in panel.option_rows():
		for how in ["click", "keyboard"]:
			got.clear()
			await _press(r.box, how)
			if got != [r.id]:
				_fail("%s: %s on option %s chose %s" % [label, how, r.id, got])
	panel.show_claim(_claim(RWTypes.CLAIMSTAGE_DECIDED))
	if plant.is_valid():
		plant.call(panel, RWTypes.CLAIMSTAGE_DECIDED)
	await _settle()
	for r in panel.option_rows():
		got.clear()
		await _click(r.box)
		await _enter(r.box)
		if not got.is_empty():
			_fail("%s: option %s can be chosen after the decision (chose %s)" % [label, r.id, got])
	panel.free()
	return true


## The claim site with a recorder for a service: a click on a row sends exactly one decide-claim command for that
## option against the revision on screen.
func audit_site(plant: Callable, label: String) -> bool:
	var site: RWClaimSite = (load("res://levels/l2_claim_site/claim_site.tscn") as PackedScene).instantiate()
	root.add_child(site)
	var rec := Recorder.new()
	site._client = rec
	site.add_child(rec)
	site.set_active(true)
	site._show({"revision": 2, "claim": _claim(RWTypes.CLAIMSTAGE_ON_SITE)})
	if plant.is_valid():
		plant.call(site)
	await _settle()
	var row: Dictionary = site._panel.option_rows()[1]
	await _click(row.box)
	await _settle()
	var want := RWTypes.decide_claim("ui-decide-2-%s" % row.id, 2, row.id)
	if rec.sent != [want]:
		_fail("%s: a click on option %s sent %s, expected %s" % [label, row.id, rec.sent, [want]])
	site.free()
	return true


func _control(label: String, needle: String, run: Callable) -> void:
	var before := fails.size()
	await run.call()
	var found := false
	for i in range(before, fails.size()):
		if fails[i].contains(needle):
			found = true
	fails.resize(before)
	if found:
		print("control %s: caught" % label)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])


func _controls() -> void:
	await _control("nav button without a handler", "nav button Training has no handler", func() -> void:
		await audit_hud(func(hud: RWHud) -> void:
			for c in hud._nav_buttons[2].pressed.get_connections():
				hud._nav_buttons[2].pressed.disconnect(c.callable), "<control>"))
	await _control("option row that ignores the mouse", "click on option dry-in-place chose []", func() -> void:
		await audit_panel(func(p: RWClaimPanel, stage: String) -> void:
			if stage == RWTypes.CLAIMSTAGE_ON_SITE:
				p.option_rows()[0].box.mouse_filter = Control.MOUSE_FILTER_IGNORE, "<control>"))
	await _control("option row without keyboard focus", "keyboard on option lift-and-dry chose []", func() -> void:
		await audit_panel(func(p: RWClaimPanel, stage: String) -> void:
			if stage == RWTypes.CLAIMSTAGE_ON_SITE:
				p.option_rows()[1].box.focus_mode = Control.FOCUS_NONE, "<control>"))
	await _control("option row choosable after the decision", "can be chosen after the decision", func() -> void:
		await audit_panel(func(p: RWClaimPanel, stage: String) -> void:
			if stage == RWTypes.CLAIMSTAGE_DECIDED:
				p._choosable = true
				for r in p.option_rows():
					r.box.focus_mode = Control.FOCUS_ALL, "<control>"))
	await _control("claim site that does not send the choice", "a click on option lift-and-dry sent []", func() -> void:
		await audit_site(func(site: RWClaimSite) -> void:
			site._panel.option_chosen.disconnect(site.choose), "<control>"))
	# Aftermath: the untouched UI is clean again after every control.
	var before := fails.size()
	await _all("<aftermath> ")
	if fails.size() != before:
		_fail("control aftermath: a control leaked into later runs")
	else:
		print("control aftermath after all controls: clean")
