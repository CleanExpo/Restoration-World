extends GdUnitTestSuite
## L2 client tests: the claim commands' wire shape, the decision card's read-back, and which level the world shows. The
## client owns no rules; every value below is one the service sent.

const OPTIONS := [
	{"id": "dry-in-place", "label": "Dry in place", "simulationBoundary": false, "shownConsequence": null,
		"effects": {"dryingTimeHours": 72, "costAud": 1850, "clientSatisfaction": 8, "reputation": 6}},
	{"id": "lift-and-dry", "label": "Lift and dry", "simulationBoundary": false, "shownConsequence": null,
		"effects": {"dryingTimeHours": 60, "costAud": 2600, "clientSatisfaction": 5, "reputation": 4}},
	{"id": "replace-flooring", "label": "Replace flooring", "simulationBoundary": false, "shownConsequence": null,
		"effects": {"dryingTimeHours": 48, "costAud": 4300, "clientSatisfaction": 2, "reputation": -4}},
	{"id": "power-on-shortcut", "label": "Power on early", "simulationBoundary": true, "shownConsequence": "An electrician must clear the circuit first.",
		"effects": {"dryingTimeHours": 96, "costAud": 2950, "clientSatisfaction": -12, "reputation": -15}},
]


static func claim(stage: String) -> Dictionary:
	return {"id": "l2-water-loss", "title": "Burst hose", "site": "House (fictional)", "technician": "Fictional Technician",
		"feeAud": 3500, "stage": stage, "evidenceLevel": "simulated", "options": OPTIONS, "chosenOptionId": null,
		"consequence": null, "learningOutcome": "Dry in place first."}


func test_claim_commands_build_exact_wire_shape() -> void:
	assert_dict(RWTypes.enter_claim("e1", 1)).is_equal({"id": "e1", "expectedRevision": 1, "type": "enter-claim"})
	assert_dict(RWTypes.decide_claim("d1", 2, RWTypes.OPTIONID_DRY_IN_PLACE)).is_equal(
		{"id": "d1", "expectedRevision": 2, "type": "decide-claim", "optionId": "dry-in-place"})
	assert_dict(RWTypes.complete_claim("c1", 3)).is_equal({"id": "c1", "expectedRevision": 3, "type": "complete-claim"})


func test_decision_card_shows_exactly_the_service_options() -> void:
	var panel := auto_free(RWClaimPanel.new()) as RWClaimPanel
	assert_array(panel.displayed().options).is_empty()
	panel.show_claim(claim("on-site"))
	var options: Array = panel.displayed().options
	assert_int(options.size()).is_equal(4)
	assert_dict(options[0]).is_equal({"label": "Dry in place", "drying_time": "Est. drying: 72 h", "cost": "Cost: AUD 1,850",
		"client_satisfaction": "Client satisfaction: +8", "reputation": "Reputation: +6", "boundary": "", "shown_consequence": ""})
	assert_dict(options[3]).is_equal({"label": "Power on early", "drying_time": "Est. drying: 96 h", "cost": "Cost: AUD 2,950",
		"client_satisfaction": "Client satisfaction: -12", "reputation": "Reputation: -15",
		"boundary": "SIMULATION BOUNDARY: unsafe shortcut", "shown_consequence": "An electrician must clear the circuit first."})
	assert_str(panel.displayed().chosen).is_equal("Chosen: -")
	assert_str(panel._drying_note.text).is_equal("Drying ends on readings; hours are estimates")
	assert_bool(panel._drying_note.visible).is_true()
	# A second state replaces the rows; it does not add to them.
	var three := claim("on-site")
	three.options = OPTIONS.slice(0, 3)
	panel.show_claim(three)
	assert_int(panel.displayed().options.size()).is_equal(3)
	# No options, no note.
	panel.show_claim({})
	assert_bool(panel._drying_note.visible).is_false()


func test_decision_card_without_hours_shows_no_estimate() -> void:
	var panel := auto_free(RWClaimPanel.new()) as RWClaimPanel
	var no_hours := claim("on-site")
	no_hours.options = [{"id": "dry-in-place", "label": "Dry in place", "simulationBoundary": false, "shownConsequence": null,
		"effects": {"costAud": 1850, "clientSatisfaction": 8, "reputation": 6}}]
	panel.show_claim(no_hours)
	assert_str(panel.displayed().options[0].drying_time).is_equal("Est. drying: -")


func test_decision_card_reads_back_the_labels_not_the_state() -> void:
	var panel := auto_free(RWClaimPanel.new()) as RWClaimPanel
	var decided := claim("decided")
	decided.chosenOptionId = "dry-in-place"
	decided.consequence = "Dried in 72 h."
	panel.show_claim(decided)
	assert_str(panel.displayed().chosen).is_equal("Chosen: Dry in place")
	assert_str(panel.displayed().consequence).is_equal("Consequence: Dried in 72 h.")
	panel._rows[1].cost.text = "Cost: AUD 1"
	panel._fields.consequence.text = "Consequence: something else"
	assert_str(panel.displayed().options[1].cost).is_equal("Cost: AUD 1")
	assert_str(panel.displayed().consequence).is_equal("Consequence: something else")


func test_decision_card_label_off_the_screen_reads_as_not_shown() -> void:
	# The headless test window is 64 x 64; give it the size the game runs at, and put it back after.
	var root := get_tree().root
	var size_before := root.size
	root.size = Vector2i(1920, 1080)
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.show_claim(claim("on-site"))
	await await_idle_frame()
	await await_idle_frame()
	assert_str(panel.displayed().title).is_equal("Burst hose")
	# Push the card below the bottom of the screen: nothing on it can be seen.
	var card := panel.get_child(0) as Control
	card.offset_top = 5000
	card.offset_bottom = 6000
	await await_idle_frame()
	await await_idle_frame()
	assert_str(panel.displayed().title).is_equal("")
	assert_str(panel.displayed().options[3].boundary).is_equal("")
	panel.free()
	root.size = size_before


# Pre-review of 743ad69, F11: Tab order stays inside one CanvasLayer, so the card gives its first row keyboard focus
# once when it becomes choosable, and a later redraw does not move focus off the row the player is on.
func test_card_gives_the_first_option_keyboard_focus_when_it_becomes_choosable() -> void:
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.show_claim(claim("on-site"))
	await await_idle_frame()
	var rows := panel.option_rows()
	assert_object(get_viewport().gui_get_focus_owner()).override_failure_message("first row has no focus").is_same(rows[0].box)
	(rows[1].box as Control).grab_focus()
	panel.show_claim(claim("on-site"))
	await await_idle_frame()
	assert_object(get_viewport().gui_get_focus_owner()).override_failure_message("redraw moved focus").is_same(rows[1].box)
	panel.free()


# Pre-review of 743ad69, F12: while the service does not answer, the card takes no choice and says it is waiting; the
# client reports the lost link; the world shows how old the state on screen is.
func test_lost_service_link_stops_choices_and_is_shown() -> void:
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.show_claim(claim("on-site"))
	var chosen := []
	panel.option_chosen.connect(func(id: String) -> void: chosen.append(id))
	panel.set_link_ok(false)
	var row := panel.option_rows()[0].box as Control
	assert_int(row.focus_mode).is_equal(Control.FOCUS_NONE)
	var enter := InputEventAction.new()
	enter.action = "ui_accept"
	enter.pressed = true
	panel._on_row_input(enter, panel.option_rows()[0].id)
	assert_array(chosen).override_failure_message("a choice was taken while the service is down").is_empty()
	assert_str(panel._heading.text).contains("waiting for the service")
	panel.set_link_ok(true)
	assert_int(row.focus_mode).is_equal(Control.FOCUS_ALL)
	panel.free()

	var client := RWServiceClient.new("http://127.0.0.1:1")
	add_child(client)
	var links := []
	client.link_changed.connect(func(ok: bool, detail: String) -> void: links.append([ok, detail]))
	await client.refresh()
	assert_bool(client.link_ok).is_false()
	assert_array(links).override_failure_message("no link_changed on a failed read").is_not_empty()
	client.queue_free()

	var world := (load("res://levels/world/world.tscn") as PackedScene).instantiate() as RWWorld
	add_child(world)
	world._on_link(false, "no answer")
	assert_bool(world._link_label.visible).is_true()
	assert_str(world._link_label.text).contains("Service unreachable (no answer)")
	world._on_link(true, "")
	assert_bool(world._link_label.visible).is_false()
	world.free()


# Release review of 044fa91, P1-FAILED-CLAIM-DECISION-SILENT: a choice the service does not take is said on the card, a
# lost request and a refusal read differently, the rows stay choosable for another try, and a taken choice clears it.
func test_failed_choice_is_said_on_the_card_and_can_be_retried() -> void:
	var site := (load("res://levels/l2_claim_site/claim_site.tscn") as PackedScene).instantiate() as RWClaimSite
	add_child(site)
	site._panel.show_claim(claim("on-site"))
	site._client.base_url = "http://127.0.0.1:1"
	await site.choose(RWTypes.OPTIONID_DRY_IN_PLACE)
	assert_str(site._panel._notice.text).override_failure_message("a lost choice was silent") \
		.contains("did not reach the service (no answer)")
	assert_bool(site._panel._choosable).is_true()
	site._panel.show_send_result(site._panel.begin_send(), {"ok": false, "status": 409, "body": {"ok": false, "code": "stale-revision"}})
	assert_str(site._panel._notice.text).contains("refused the choice (HTTP 409, stale-revision)")
	site._panel.show_send_result(site._panel.begin_send(), {"ok": false, "status": 503, "body": {"ok": false, "code": "internal-error"}})
	assert_str(site._panel._notice.text).contains("did not reach the service (HTTP 503)")
	site._panel.show_send_result(site._panel.begin_send(), {"ok": true, "status": 200, "body": {"ok": true}})
	assert_str(site._panel._notice.text).is_empty()
	# The awaited choose() resumed inside its HTTPRequest's request_completed signal; freeing the site there frees that
	# request mid-emission and crashed Godot with signal 11 (Done verify of 594dd14, C5). Free it after the emission ends.
	await await_idle_frame()
	site.free()


# Release review of 4c921d3, P1-STALE-POLL-MARKS-LIVE-SERVICE-OFFLINE: polls overlap; the link shown and whether the card
# takes a choice follow the newest request, whichever finishes last.
func test_older_poll_does_not_override_the_link_state_of_a_newer_one() -> void:
	var world := (load("res://levels/world/world.tscn") as PackedScene).instantiate() as RWWorld
	add_child(world)
	var c := world._client
	var older := RWServiceClient._begin()
	var newer := RWServiceClient._begin()
	c._set_link(newer, true, "")
	c._set_link(older, false, "HTTP 503")
	assert_bool(world._link_label.visible).override_failure_message("an older failed poll marked the service down") \
		.is_false()
	assert_bool(world._site._panel._link_ok).is_true()
	older = RWServiceClient._begin()
	newer = RWServiceClient._begin()
	c._set_link(newer, false, "HTTP 503")
	c._set_link(older, true, "")
	assert_bool(world._link_label.visible).override_failure_message("an older good poll hid a newer failure").is_true()
	assert_bool(world._site._panel._link_ok).is_false()
	world.free()


# Release review of 18b1d98, P1-DISCARDED-STATE-ADVANCES-LAST-UPDATE-TIME: the outage line names the time of the update on
# screen; a reply the screen drops, or a read by the scripted-run executor's client, does not move it.
func test_outage_line_names_the_update_on_screen_not_a_dropped_one() -> void:
	RWServiceClient._shown_rev = -1
	RWServiceClient._low_mark = -1
	RWServiceClient._floor = 0
	var shown_client := RWServiceClient.new()
	shown_client.ordered = true
	shown_client._finish(RWServiceClient._begin(), {"revision": 6})
	assert_str(RWServiceClient.shown_time).is_not_empty()
	RWServiceClient.shown_time = "sentinel"
	shown_client._finish(RWServiceClient._begin(), {"revision": 5})
	assert_str(RWServiceClient.shown_time).override_failure_message("a dropped reply moved the last update time") \
		.is_equal("sentinel")
	var plain := RWServiceClient.new()
	plain._finish(RWServiceClient._begin(), {"revision": 7})
	assert_str(RWServiceClient.shown_time).override_failure_message("the executor's read moved the last update time") \
		.is_equal("sentinel")
	var world := (load("res://levels/world/world.tscn") as PackedScene).instantiate() as RWWorld
	add_child(world)
	world._on_link(false, "HTTP 503")
	assert_str(world._link_label.text).contains("Showing the last update, from sentinel.")
	# Release review of 6a95c81: the claim site is shown; a reply read by the hidden home base's own poll draws nothing on
	# screen and must not move the time. The claim site's own reply does.
	world._show_level(RWWorld.SITE)
	world._home._client._finish(RWServiceClient._begin(), {"revision": 8})
	assert_str(RWServiceClient.shown_time).override_failure_message("a hidden level's poll moved the last update time") \
		.is_equal("sentinel")
	world._site._client._finish(RWServiceClient._begin(), {"revision": 9})
	assert_str(RWServiceClient.shown_time).is_not_equal("sentinel")
	RWServiceClient.shown_time = "sentinel"
	world.free()
	shown_client._finish(RWServiceClient._begin(), {"revision": 10})
	assert_str(RWServiceClient.shown_time).is_not_equal("sentinel")
	RWServiceClient._shown_rev = -1
	RWServiceClient._low_mark = -1
	RWServiceClient._floor = 0
	RWServiceClient.shown_time = ""
	shown_client.free()
	plain.free()


# Pre-review of 743ad69, F13: the world and the claim site each have a service client. A reply to an older request,
# arriving after a newer reply is shown, is dropped by every client, so a slow poll cannot undo a decision on screen.
## Release review of 756d241: both reply orders, whichever request was sent first, and a service reset.
func test_reply_to_an_older_request_does_not_replace_a_newer_one() -> void:
	RWServiceClient._shown_rev = -1
	RWServiceClient._low_mark = -1
	RWServiceClient._floor = 0
	var poller := RWServiceClient.new()
	var decider := RWServiceClient.new()
	poller.ordered = true
	decider.ordered = true
	var shown := []
	for c: RWServiceClient in [poller, decider]:
		c.state_changed.connect(func(s: Dictionary) -> void: shown.append(int(s.revision)))
	poller._finish(RWServiceClient._begin(), {"revision": 5})
	# The decision is sent, then a poll is sent; the poll was answered before the decision was applied.
	var decide_seq := RWServiceClient._begin()
	var poll_seq := RWServiceClient._begin()
	decider._finish(decide_seq, {"revision": 6})
	poller._finish(poll_seq, {"revision": 5})
	assert_array(shown).override_failure_message("a later-sent stale poll undid the decision").is_equal([5, 6])
	# Reverse order: decision sent, then a poll sent; the poll's older reply lands first, then the decision, which must
	# still be shown.
	decide_seq = RWServiceClient._begin()
	poll_seq = RWServiceClient._begin()
	poller._finish(poll_seq, {"revision": 6})
	decider._finish(decide_seq, {"revision": 7})
	assert_array(shown).override_failure_message("the decision was dropped").is_equal([5, 6, 6, 7])
	# A reset: a lower revision, confirmed by a request sent after the first lower reply, is shown. A request sent before
	# the reset and answered late must not bring the old state back (release review of 8e97a91); a later reply after the
	# reset is shown.
	var held_seq := RWServiceClient._begin()
	poller._finish(RWServiceClient._begin(), {"revision": 0})
	assert_array(shown).is_equal([5, 6, 6, 7])
	poller._finish(RWServiceClient._begin(), {"revision": 0})
	assert_array(shown).override_failure_message("a service reset never reached the screen").is_equal([5, 6, 6, 7, 0])
	decider._finish(held_seq, {"revision": 7})
	assert_array(shown).override_failure_message("a reply sent before the reset brought the old state back") \
		.is_equal([5, 6, 6, 7, 0])
	poller._finish(RWServiceClient._begin(), {"revision": 1})
	assert_array(shown).is_equal([5, 6, 6, 7, 0, 1])
	# A stale poll lands before a reset and leaves a lower reply pending; a request sent after it but before the reset must
	# still be dropped once the reset is shown (internal pre-review of a574a8c).
	var stale_seq := RWServiceClient._begin()
	decider._finish(RWServiceClient._begin(), {"revision": 2})
	poller._finish(stale_seq, {"revision": 1})
	var pre_reset_seq := RWServiceClient._begin()
	poller._finish(RWServiceClient._begin(), {"revision": 0})
	poller._finish(pre_reset_seq, {"revision": 2})
	assert_array(shown).override_failure_message("a reply sent before the reset brought the old state back") \
		.is_equal([5, 6, 6, 7, 0, 1, 2, 0])
	# A client that is not a display client shows every reply as it comes (the scripted-run executor).
	var plain := RWServiceClient.new()
	var plain_shown := []
	plain.state_changed.connect(func(s: Dictionary) -> void: plain_shown.append(int(s.revision)))
	plain._finish(RWServiceClient._begin(), {"revision": 3})
	assert_array(plain_shown).is_equal([3])
	RWServiceClient._shown_rev = -1
	RWServiceClient._low_mark = -1
	RWServiceClient._floor = 0
	poller.free()
	decider.free()
	plain.free()


# Release review of a54612c, P1-CLAIM-FOCUS-INDICATOR-LOST-ON-POLL: the world redraws the card every poll with the same
# claim; a keyboard-focused option row must keep its outline.
func test_option_row_keeps_its_focus_outline_when_the_card_is_redrawn() -> void:
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.show_claim(claim("on-site"))
	await await_idle_frame()
	var row := panel.option_rows()[0].box as PanelContainer
	row.grab_focus()
	await await_idle_frame()
	assert_bool(row.get_theme_stylebox("panel") is StyleBoxFlat).override_failure_message("no outline on focus").is_true()
	panel.show_claim(claim("on-site"))
	assert_bool(row.has_focus()).is_true()
	assert_bool(row.get_theme_stylebox("panel") is StyleBoxFlat).override_failure_message("outline lost on redraw").is_true()
	panel.free()


func test_decision_card_label_faded_tiny_or_covered_reads_as_not_shown() -> void:
	var root := get_tree().root
	var size_before := root.size
	root.size = Vector2i(1920, 1080)
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.show_claim(claim("on-site"))
	await await_idle_frame()
	await await_idle_frame()
	assert_str(panel.displayed().options[0].cost).is_equal("Cost: AUD 1,850")
	# Faded: the label is on screen at 0 opacity.
	panel._rows[0].cost.modulate.a = 0.0
	assert_str(panel.displayed().options[0].cost).is_equal("")
	panel._rows[0].cost.modulate.a = 1.0
	# Tiny: the whole card drawn at a tenth of its size.
	(panel.get_child(0) as Control).scale = Vector2(0.1, 0.1)
	assert_str(panel.displayed().title).is_equal("")
	(panel.get_child(0) as Control).scale = Vector2.ONE
	# Covered: an opaque rectangle in a higher layer, under a zero-size root control, drawn over the boundary line.
	var over := CanvasLayer.new()
	over.layer = 50
	var holder := Control.new()
	over.add_child(holder)
	var block := ColorRect.new()
	block.global_position = panel._rows[3].boundary.get_global_rect().position
	block.size = Vector2(40, 40)
	holder.add_child(block)
	add_child(over)
	assert_str(panel.displayed().options[3].boundary).is_equal("")
	assert_str(panel.displayed().options[0].cost).is_equal("Cost: AUD 1,850")
	over.free()
	assert_str(panel.displayed().options[3].boundary).is_equal("SIMULATION BOUNDARY: unsafe shortcut")
	# Round 4: a cover the old class list missed, text half revealed, a see-through font colour, the layer moved away.
	var over2 := CanvasLayer.new()
	over2.layer = 50
	var rich := RichTextLabel.new()
	rich.text = "x"
	rich.global_position = panel._rows[3].boundary.get_global_rect().position
	rich.size = Vector2(40, 40)
	over2.add_child(rich)
	add_child(over2)
	assert_str(panel.displayed().options[3].boundary).is_equal("")
	over2.free()
	# A drawn 2D polygon in a higher layer covers as a control does.
	var over3 := CanvasLayer.new()
	over3.layer = 50
	var poly := Polygon2D.new()
	var at: Vector2 = panel._rows[3].boundary.get_global_rect().position
	poly.polygon = PackedVector2Array([at, at + Vector2(40, 0), at + Vector2(40, 40), at + Vector2(0, 40)])
	over3.add_child(poly)
	add_child(over3)
	assert_str(panel.displayed().options[3].boundary).is_equal("")
	over3.free()
	# A canvas layer 0 inside a sub-window still draws above every main-window layer (headless Godot cannot open a
	# sub-window, so the draw order is checked on nodes outside the tree).
	var win := Window.new()
	var inner := CanvasLayer.new()
	var item := ColorRect.new()
	inner.add_child(item)
	win.add_child(inner)
	assert_int(RWScreenRead.layer_of(item, null)).is_equal(RWScreenRead.WINDOW_LAYER + inner.layer)
	win.free()
	# Round 7: a sub-window's place moves what is in it; two windows side by side may each draw over the other; a
	# window inside another draws over it, not under it.
	var host := Node.new()
	var w1 := Window.new()
	w1.position = Vector2i(300, 200)
	var w2 := Window.new()
	var w3 := Window.new()
	w3.position = Vector2i(10, 20)
	var in_w3 := ColorRect.new()
	w3.add_child(in_w3)
	w1.add_child(w3)
	host.add_child(w1)
	host.add_child(w2)
	assert_vector(RWScreenRead.window_offset(in_w3)).is_equal(Vector2(310, 220))
	assert_bool(RWScreenRead.may_draw_over(w1, w2)).is_true()
	assert_bool(RWScreenRead.may_draw_over(w2, w1)).is_true()
	assert_bool(RWScreenRead.may_draw_over(w3, w1)).is_true()
	assert_bool(RWScreenRead.may_draw_over(w1, w3)).is_false()
	assert_bool(RWScreenRead.may_draw_over(w1, null)).is_true()
	assert_bool(RWScreenRead.may_draw_over(null, w1)).is_false()
	host.free()
	# Round 7: every 2D node that paints covers, an unknown painter covers everywhere, an inverted polygon covers round
	# its hole, and a plain Node2D draws nothing.
	var spot: Vector2 = panel._rows[3].boundary.get_global_rect().position
	var tex := ImageTexture.create_from_image(Image.create(40, 40, false, Image.FORMAT_RGBA8))
	var frames := SpriteFrames.new()
	frames.add_frame("default", tex)
	var anim := AnimatedSprite2D.new()
	anim.sprite_frames = frames
	anim.position = spot
	var line := Line2D.new()
	line.points = PackedVector2Array([spot, spot + Vector2(40, 0)])
	var quad := QuadMesh.new()
	quad.size = Vector2(40, 40)
	var mesh2d := MeshInstance2D.new()
	mesh2d.mesh = quad
	mesh2d.position = spot
	var drawer := GDScript.new()
	drawer.source_code = "extends Node2D\nfunc _draw() -> void:\n\tdraw_rect(Rect2(0, 0, 40, 40), Color.WHITE)\n"
	drawer.reload()
	var custom := Node2D.new()
	custom.set_script(drawer)
	var hole := Polygon2D.new()
	hole.polygon = PackedVector2Array([Vector2(0, 0), Vector2(1, 0), Vector2(1, 1)])
	hole.invert_enabled = true
	hole.invert_border = 5000.0
	var touch := TouchScreenButton.new()
	touch.texture_normal = tex
	touch.position = spot
	# Round 9: a 40 px line whose sharp corner sits 25 px above the text; its miter tip reaches about 31 px below it.
	var corner := spot + Vector2(20, -25)
	var vee := Line2D.new()
	vee.width = 40.0
	vee.points = PackedVector2Array([corner + Vector2(-50, -60), corner, corner + Vector2(50, -60)])
	for cover: Node2D in [anim, line, mesh2d, CPUParticles2D.new(), custom, hole, touch, vee]:
		var top := CanvasLayer.new()
		top.layer = 50
		top.add_child(cover)
		add_child(top)
		assert_str(panel.displayed().options[3].boundary).override_failure_message(cover.get_class()).is_equal("")
		top.free()
	var top2 := CanvasLayer.new()
	top2.layer = 50
	top2.add_child(Node2D.new())
	var joint := PinJoint2D.new()
	joint.position = spot + Vector2(5, 5)
	top2.add_child(joint)
	# Round 8: an animated sprite with no frames paints nothing, and a 10 px line 8 px above the text does not reach it.
	var empty := AnimatedSprite2D.new()
	empty.position = spot + Vector2(5, 5)
	top2.add_child(empty)
	var near := Line2D.new()
	near.width = 10.0
	near.points = PackedVector2Array([spot + Vector2(0, -8), spot + Vector2(40, -8)])
	top2.add_child(near)
	add_child(top2)
	assert_str(panel.displayed().options[3].boundary).is_equal("SIMULATION BOUNDARY: unsafe shortcut")
	# Round 9: a zero-size control whose script draws round itself covers.
	var self_drawn := GDScript.new()
	self_drawn.source_code = "extends Control\nfunc _draw() -> void:\n\tdraw_rect(Rect2(-200, -200, 400, 400), Color.WHITE)\n"
	self_drawn.reload()
	var dot := Control.new()
	dot.set_script(self_drawn)
	dot.position = spot
	top2.add_child(dot)
	assert_str(panel.displayed().options[3].boundary).is_equal("")
	dot.free()
	assert_str(panel.displayed().options[3].boundary).is_equal("SIMULATION BOUNDARY: unsafe shortcut")
	top2.free()
	# Round 7: text cut by a clipping parent, clipped to a narrow or short box, or on a layer the viewport does not draw.
	var cost: Label = panel._rows[0].cost
	var card := panel.get_child(0) as Control
	cost.position.x -= card.size.x
	assert_str(panel.displayed().options[0].cost).is_equal("Cost: AUD 1,850")
	card.clip_contents = true
	assert_str(panel.displayed().options[0].cost).is_equal("")
	card.clip_contents = false
	cost.position.x += card.size.x
	cost.clip_text = true
	cost.autowrap_mode = TextServer.AUTOWRAP_OFF
	var box := cost.size
	cost.size = Vector2(20, box.y)
	assert_str(panel.displayed().options[0].cost).is_equal("")
	cost.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	cost.size = Vector2(box.x, 2)
	assert_str(panel.displayed().options[0].cost).is_equal("")
	cost.clip_text = false
	cost.size = box
	assert_str(panel.displayed().options[0].cost).is_equal("Cost: AUD 1,850")
	cost.visibility_layer = 0
	assert_str(panel.displayed().options[0].cost).is_equal("")
	cost.visibility_layer = 1
	# Gate review of 80ad87d: a parent on no drawn layer hides the label (P1-CLAIM-PARENT-LAYER), and so does a parent that
	# clips its children to its own drawn pixels (P1-CLAIM-CHILD-MASK).
	card.visibility_layer = 0
	assert_str(panel.displayed().options[0].cost).is_equal("")
	card.visibility_layer = 1
	var cost_parent := cost.get_parent() as CanvasItem
	cost_parent.clip_children = CanvasItem.CLIP_CHILDREN_ONLY
	assert_str(panel.displayed().options[0].cost).is_equal("")
	cost_parent.clip_children = CanvasItem.CLIP_CHILDREN_DISABLED
	assert_str(panel.displayed().options[0].cost).is_equal("Cost: AUD 1,850")
	panel._rows[0].cost.visible_ratio = 0.5
	assert_str(panel.displayed().options[0].cost).is_equal("")
	panel._rows[0].cost.visible_ratio = 1.0
	panel._rows[0].cost.add_theme_color_override("font_color", Color(1, 1, 1, 0))
	assert_str(panel.displayed().options[0].cost).is_equal("")
	panel._rows[0].cost.remove_theme_color_override("font_color")
	var see_through := LabelSettings.new()
	see_through.font_color = Color(1, 1, 1, 0)
	panel._rows[0].cost.label_settings = see_through
	assert_str(panel.displayed().options[0].cost).is_equal("")
	panel._rows[0].cost.label_settings = null
	panel._rows[0].cost.max_lines_visible = 0
	assert_str(panel.displayed().options[0].cost).is_equal("")
	panel._rows[0].cost.max_lines_visible = -1
	panel.offset = Vector2(5000, 0)
	assert_str(panel.displayed().title).is_equal("")
	panel.offset = Vector2.ZERO
	assert_str(panel.displayed().options[0].cost).is_equal("Cost: AUD 1,850")
	# Round 9: a cover earlier in the panel's own layer is drawn under the text, unless its z index raises it.
	var raised := ColorRect.new()
	raised.position = panel._rows[0].cost.get_global_rect().position
	raised.size = Vector2(40, 40)
	panel.add_child(raised)
	panel.move_child(raised, 0)
	assert_str(panel.displayed().options[0].cost).is_equal("Cost: AUD 1,850")
	raised.z_index = 100
	assert_str(panel.displayed().options[0].cost).is_equal("")
	raised.free()
	# Round 10: text sunk below its own card by an absolute z index is drawn under the card's background.
	var cost_label: Label = panel._rows[0].cost
	cost_label.z_as_relative = false
	cost_label.z_index = -10
	assert_str(panel.displayed().options[0].cost).is_equal("")
	cost_label.z_as_relative = true
	cost_label.z_index = 0
	assert_str(panel.displayed().options[0].cost).is_equal("Cost: AUD 1,850")
	# Round 10: an empty Label whose script draws over the text covers it.
	var label_drawer := GDScript.new()
	label_drawer.source_code = "extends Label\nfunc _draw() -> void:\n\tdraw_rect(Rect2(-200, -200, 400, 400), Color.WHITE)\n"
	label_drawer.reload()
	var empty_label := Label.new()
	empty_label.set_script(label_drawer)
	empty_label.position = cost_label.get_global_rect().position
	var top3 := CanvasLayer.new()
	top3.layer = 50
	top3.add_child(empty_label)
	add_child(top3)
	assert_str(panel.displayed().options[0].cost).is_equal("")
	top3.free()
	# Round 10: a zero-size control that draws on NOTIFICATION_DRAW, or from its draw signal, covers too.
	var notifier := GDScript.new()
	notifier.source_code = "extends Control\nfunc _notification(what: int) -> void:\n\tif what == NOTIFICATION_DRAW:\n\t\tdraw_rect(Rect2(-200, -200, 400, 400), Color.WHITE)\n"
	notifier.reload()
	var by_note := Control.new()
	by_note.set_script(notifier)
	var by_signal := Control.new()
	by_signal.draw.connect(func() -> void: by_signal.draw_rect(Rect2(-200, -200, 400, 400), Color.WHITE))
	for drawer_node: Control in [by_note, by_signal]:
		drawer_node.position = cost_label.get_global_rect().position
		var top4 := CanvasLayer.new()
		top4.layer = 50
		top4.add_child(drawer_node)
		add_child(top4)
		assert_str(panel.displayed().options[0].cost).is_equal("")
		top4.free()
	# Round 10: a line's box cap reaches round the corner on a diagonal: its corner, not its bounds grown by half the
	# width, reaches the text.
	var capped := Line2D.new()
	capped.width = 40.0
	capped.end_cap_mode = Line2D.LINE_CAP_BOX
	var end := cost_label.get_global_rect().position + Vector2(-24, 5)
	capped.points = PackedVector2Array([end - Vector2(60, 60), end])
	var top5 := CanvasLayer.new()
	top5.layer = 50
	top5.add_child(capped)
	add_child(top5)
	assert_str(panel.displayed().options[0].cost).is_equal("")
	top5.free()
	# Round 10: Godot holds a summed z index to 4096, so a cover at 3000 + 3000 ties with a label at 4096 and the later
	# label draws on top.
	var tall := Control.new()
	tall.z_index = 3000
	var tall_cover := ColorRect.new()
	tall_cover.z_index = 3000
	tall_cover.position = cost_label.get_global_rect().position
	tall_cover.size = Vector2(40, 40)
	tall.add_child(tall_cover)
	panel.add_child(tall)
	panel.move_child(tall, 0)
	cost_label.z_as_relative = false
	cost_label.z_index = 4096
	assert_str(panel.displayed().options[0].cost).is_equal("Cost: AUD 1,850")
	cost_label.z_as_relative = true
	cost_label.z_index = 0
	tall.free()
	var at_cost := cost_label.get_global_rect().position
	# Round 11: a script-less Node2D drawing from its draw signal covers.
	var signal_2d := Node2D.new()
	signal_2d.position = at_cost
	signal_2d.draw.connect(func() -> void: signal_2d.draw_rect(Rect2(-200, -200, 400, 400), Color.WHITE))
	# Round 11: a 1 x 1 panel far off whose stylebox expands over the text covers.
	var wide_style := StyleBoxFlat.new()
	wide_style.expand_margin_left = 2000.0
	wide_style.expand_margin_top = 2000.0
	var far_panel := Panel.new()
	far_panel.add_theme_stylebox_override("panel", wide_style)
	far_panel.position = Vector2(1900, 1060)
	far_panel.size = Vector2.ONE
	for cover_node: CanvasItem in [signal_2d, far_panel]:
		var top6 := CanvasLayer.new()
		top6.layer = 50
		top6.add_child(cover_node)
		add_child(top6)
		assert_str(panel.displayed().options[0].cost).override_failure_message(cover_node.get_class()).is_equal("")
		top6.free()
	# Round 11: a cover under a plain node is drawn outside tree order, so it covers even when earlier in the tree.
	var plain := Node.new()
	var plain_cover := ColorRect.new()
	plain_cover.position = at_cost
	plain_cover.size = Vector2(40, 40)
	plain.add_child(plain_cover)
	panel.add_child(plain)
	panel.move_child(plain, 0)
	assert_str(panel.displayed().options[0].cost).is_equal("")
	plain.free()
	# Round 11: lines that stop short of the text do not cover it: a level box-capped line ending 25 px before the
	# text (its cap reaches 20 px), and a corner at sharp_limit 3 whose tip (at most 3 half-widths) stops 40 px above.
	var level := Line2D.new()
	level.width = 40.0
	level.end_cap_mode = Line2D.LINE_CAP_BOX
	level.points = PackedVector2Array([at_cost + Vector2(-125, 10), at_cost + Vector2(-25, 10)])
	var high := at_cost + Vector2(20, -100)
	var wide_vee := Line2D.new()
	wide_vee.width = 40.0
	wide_vee.sharp_limit = 3.0
	wide_vee.points = PackedVector2Array([high + Vector2(-50, -60), high, high + Vector2(50, -60)])
	var top7 := CanvasLayer.new()
	top7.layer = 50
	top7.add_child(level)
	top7.add_child(wide_vee)
	add_child(top7)
	assert_str(panel.displayed().options[0].cost).is_equal("Cost: AUD 1,850")
	top7.free()
	# Round 11: a raised ancestor in another canvas layer does not cover the label in the layer above it.
	var raised_parent := ColorRect.new()
	raised_parent.z_index = 3
	raised_parent.position = Vector2(100, 600)
	raised_parent.size = Vector2(300, 100)
	var upper := CanvasLayer.new()
	upper.layer = 5
	var lifted := Label.new()
	lifted.text = "Lifted"
	lifted.position = Vector2(120, 620)
	upper.add_child(lifted)
	raised_parent.add_child(upper)
	add_child(raised_parent)
	await await_idle_frame()
	assert_str(RWClaimPanel._shown(lifted)).is_equal("Lifted")
	raised_parent.free()
	# Round 12: an ancestor in a higher canvas layer than the label paints over it.
	var high_layer := CanvasLayer.new()
	high_layer.layer = 5
	var over_parent := ColorRect.new()
	over_parent.position = Vector2(100, 600)
	over_parent.size = Vector2(300, 100)
	var low_layer := CanvasLayer.new()
	low_layer.layer = 1
	var sunk := Label.new()
	sunk.text = "Sunk"
	sunk.position = Vector2(120, 620)
	low_layer.add_child(sunk)
	over_parent.add_child(low_layer)
	high_layer.add_child(over_parent)
	add_child(high_layer)
	await await_idle_frame()
	assert_str(RWClaimPanel._shown(sunk)).is_equal("")
	high_layer.free()
	# Round 12: a stylebox reached through the control's theme type variation widens it.
	var variation_theme := Theme.new()
	var far_style := StyleBoxFlat.new()
	far_style.expand_margin_left = 2000.0
	far_style.expand_margin_top = 2000.0
	variation_theme.set_stylebox("panel", "FarPanel", far_style)
	variation_theme.set_type_variation("FarPanel", "Panel")
	var varied := Panel.new()
	varied.theme = variation_theme
	varied.theme_type_variation = "FarPanel"
	varied.position = Vector2(1900, 1060)
	varied.size = Vector2.ONE
	var top8 := CanvasLayer.new()
	top8.layer = 50
	top8.add_child(varied)
	add_child(top8)
	assert_str(panel.displayed().options[0].cost).is_equal("")
	top8.free()
	# Round 13: rows packed with no gap, and a label at the screen's edge, still read (a focus box that is not drawn
	# grew them); a box with an expand margin and a shadow covers with both; an empty label whose stylebox draws covers;
	# a clipping panel's shadow does not let it hold text it cuts off.
	var rows := VBoxContainer.new()
	rows.add_theme_constant_override("separation", 0)
	rows.position = Vector2(100, 700)
	var first := Label.new()
	first.text = "First row"
	rows.add_child(first)
	var second := Label.new()
	second.text = "Second row"
	rows.add_child(second)
	add_child(rows)
	var edge := Label.new()
	edge.text = "At the edge"
	edge.position = Vector2(0, 900)
	add_child(edge)
	await await_idle_frame()
	assert_str(RWClaimPanel._shown(first)).is_equal("First row")
	assert_str(RWClaimPanel._shown(edge)).is_equal("At the edge")
	rows.free()
	edge.free()
	var target := Label.new()
	target.text = "Target"
	target.position = Vector2(300, 300)
	add_child(target)
	var both := StyleBoxFlat.new()
	both.expand_margin_left = 400.0
	both.shadow_size = 2
	both.shadow_color = Color(0, 0, 0, 0.5)
	both.shadow_offset = Vector2(300, 0)
	var shadowed := Panel.new()
	shadowed.add_theme_stylebox_override("panel", both)
	shadowed.position = Vector2(700, 280)
	shadowed.size = Vector2(1, 100)
	var filled := StyleBoxFlat.new()
	var blank := Label.new()
	blank.add_theme_stylebox_override("normal", filled)
	blank.position = Vector2(250, 250)
	blank.size = Vector2(300, 100)
	# Round 13 (Codex note 2): a line stylebox's grow reaches along the line, over the text, and not across it.
	var along := StyleBoxLine.new()
	along.grow_begin = 400.0
	var lined := Panel.new()
	lined.add_theme_stylebox_override("panel", along)
	lined.position = Vector2(700, 310)
	lined.size = Vector2.ONE
	# Round 13 (Claude notes 1 and 3): a line thicker than its box paints that far down from the box's top; a skewed
	# box leans past its sides by half its height times the skew.
	var thick := StyleBoxLine.new()
	thick.thickness = 220
	var slab := Panel.new()
	slab.add_theme_stylebox_override("panel", thick)
	slab.position = Vector2(250, 100)
	slab.size = Vector2(200, 60)
	var leaning := StyleBoxFlat.new()
	leaning.skew = Vector2(0.8, 0.0)
	var leaner := Panel.new()
	leaner.add_theme_stylebox_override("panel", leaning)
	leaner.position = Vector2(380, 250)
	leaner.size = Vector2(100, 120)
	var upward := StyleBoxLine.new()
	upward.vertical = true
	upward.grow_begin = 400.0
	var pole := Panel.new()
	pole.add_theme_stylebox_override("panel", upward)
	pole.position = Vector2(310, 700)
	pole.size = Vector2.ONE
	# Round 14 (Codex note 1): a large negative grow turns the line over, past its box's far end, onto the text.
	var flipped := StyleBoxLine.new()
	flipped.grow_begin = -300.0
	var turned := Panel.new()
	turned.add_theme_stylebox_override("panel", flipped)
	turned.position = Vector2(150, 310)
	turned.size = Vector2(100, 1)
	var backward := StyleBoxLine.new()
	backward.grow_end = -300.0
	var returned := Panel.new()
	returned.add_theme_stylebox_override("panel", backward)
	returned.position = Vector2(450, 310)
	returned.size = Vector2(100, 1)
	# Round 14 (Claude note 5): a negative thickness paints upward from the box's top edge.
	var upturned := StyleBoxLine.new()
	upturned.thickness = -20
	var ledge := Panel.new()
	ledge.add_theme_stylebox_override("panel", upturned)
	ledge.position = Vector2(280, 330)
	ledge.size = Vector2(100, 1)
	# Round 15 (Kimi note 1): a vertical line with a negative thickness paints left of its box, over the text.
	var leftward := StyleBoxLine.new()
	leftward.vertical = true
	leftward.thickness = -30
	var post := Panel.new()
	post.add_theme_stylebox_override("panel", leftward)
	post.position = Vector2(target.get_global_rect().end.x + 5.0, 280)
	post.size = Vector2(1, 100)
	for painter: Control in [shadowed, blank, lined, slab, leaner, pole, turned, returned, ledge, post]:
		var top9 := CanvasLayer.new()
		top9.layer = 50
		top9.add_child(painter)
		add_child(top9)
		await await_idle_frame()
		assert_str(RWClaimPanel._shown(target)).override_failure_message(painter.get_class()).is_equal("")
		top9.free()
	# Round 13: the same line 50 px above or below the text, and an empty label whose stylebox draws nothing (Codex
	# note 1), do not cover it.
	var above := Panel.new()
	above.add_theme_stylebox_override("panel", along)
	above.position = Vector2(700, 250)
	above.size = Vector2.ONE
	var below := Panel.new()
	below.add_theme_stylebox_override("panel", along)
	below.position = Vector2(700, 380)
	below.size = Vector2.ONE
	var bare := StyleBoxFlat.new()
	bare.draw_center = false
	var unpainted := Label.new()
	unpainted.add_theme_stylebox_override("normal", bare)
	unpainted.position = Vector2(250, 250)
	unpainted.size = Vector2(300, 100)
	var untextured := Label.new()
	untextured.add_theme_stylebox_override("normal", StyleBoxTexture.new())
	untextured.position = Vector2(250, 250)
	untextured.size = Vector2(300, 100)
	var upright := Panel.new()
	upright.add_theme_stylebox_override("panel", StyleBoxFlat.new())
	upright.position = Vector2(380, 250)
	upright.size = Vector2(100, 120)
	for idle: Control in [above, below, unpainted, untextured, upright]:
		var top10 := CanvasLayer.new()
		top10.layer = 50
		top10.add_child(idle)
		add_child(top10)
		await await_idle_frame()
		assert_str(RWClaimPanel._shown(target)).override_failure_message(idle.get_class()).is_equal("Target")
		top10.free()
	assert_str(RWClaimPanel._shown(target)).is_equal("Target")
	target.free()
	var halo := StyleBoxFlat.new()
	halo.shadow_size = 150
	halo.shadow_color = Color(0, 0, 0, 0.02)
	var clip := Panel.new()
	clip.add_theme_stylebox_override("panel", halo)
	clip.clip_contents = true
	clip.position = Vector2(250, 250)
	clip.size = Vector2(300, 100)
	var cut := Label.new()
	cut.text = "Cut off here"
	cut.position = Vector2(250, 20)
	clip.add_child(cut)
	add_child(clip)
	await await_idle_frame()
	assert_str(RWClaimPanel._shown(cut)).is_equal("")
	clip.free()
	panel.free()
	root.size = size_before


func test_zone_label_faded_tiny_or_covered_reads_as_not_shown() -> void:
	var root := get_tree().root
	var size_before := root.size
	root.size = Vector2i(1920, 1080)
	var site := (load("res://levels/l2_claim_site/claim_site.tscn") as PackedScene).instantiate() as RWClaimSite
	add_child(site)
	site.set_active(true)
	RWClaimSite.apply_zones(site._world, [
		{"id": "laundry-floor", "label": "Laundry floor tiles", "wetAreaPercent": 100, "dryingProgressPercent": 0},
		{"id": "lounge-carpet", "label": "Lounge carpet by the doorway", "wetAreaPercent": 45, "dryingProgressPercent": 0},
		{"id": "lounge-wall", "label": "Lounge wall behind the laundry", "wetAreaPercent": 30, "dryingProgressPercent": 0}])
	await await_idle_frame()
	await await_idle_frame()
	var carpet := site._world.get_node("zone_lounge-carpet") as Label3D
	var shown := "Lounge carpet by the doorway\nwet area 45% | dried 0%"
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal(shown)
	carpet.modulate.a = 0.0
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal("")
	carpet.modulate.a = 1.0
	carpet.pixel_size = 0.0005
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal("")
	carpet.pixel_size = 0.005
	carpet.offset = Vector2(4000, 0)
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal("")
	carpet.offset = Vector2.ZERO
	carpet.scale = Vector3.ONE * 0.1
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal("")
	carpet.scale = Vector3.ONE
	# Round 7: on a render layer the camera does not draw, drawn as a shadow only, culled by a moved bounding box, or
	# drawn with a material that replaces its text.
	carpet.layers = 2
	site._cam.cull_mask = 1
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal("")
	carpet.layers = 1
	site._cam.cull_mask = 0xFFFFF
	carpet.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal("")
	carpet.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	carpet.custom_aabb = AABB(Vector3(100, 100, 100), Vector3.ONE)
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal("")
	carpet.custom_aabb = AABB()
	carpet.visibility_range_end = 0.1
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal("")
	carpet.visibility_range_end = 0.0
	carpet.material_override = StandardMaterial3D.new()
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal("")
	carpet.material_override = null
	carpet.material_overlay = StandardMaterial3D.new()
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal("")
	carpet.material_overlay = null
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal(shown)
	# A cover under a zero-size root control in a canvas layer, over the label's outline.
	var outline: Rect2 = site._outline(carpet)
	var over := CanvasLayer.new()
	var holder := Control.new()
	over.add_child(holder)
	var block := ColorRect.new()
	block.position = outline.get_center()
	block.size = Vector2(20, 20)
	holder.add_child(block)
	add_child(over)
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal("")
	over.free()
	assert_str(site.displayed_state().zone_labels["lounge-carpet"]).is_equal(shown)
	site.free()
	root.size = size_before


# Demo slice item 5: a state whose drying progress rose plays the time-lapse on the level itself: the laundry floor keeps
# its wet material while its patch shrinks, under the dry standard caption, and then draws the new state. A
# repeated state and the power-on shortcut play none.
func test_drying_progress_rise_plays_the_time_lapse_then_draws_the_new_state() -> void:
	var site := (load("res://levels/l2_claim_site/claim_site.tscn") as PackedScene).instantiate() as RWClaimSite
	add_child(site)
	var zones := func(progress: int) -> Array:
		return [{"id": "laundry-floor", "label": "Laundry floor tiles", "wetAreaPercent": 100, "dryingProgressPercent": progress},
			{"id": "lounge-carpet", "label": "Lounge carpet by the doorway", "wetAreaPercent": 45, "dryingProgressPercent": progress},
			{"id": "lounge-wall", "label": "Lounge wall behind the laundry", "wetAreaPercent": 30, "dryingProgressPercent": progress}]
	var on_site := claim("on-site")
	on_site["zones"] = zones.call(0)
	var decided := claim("decided")
	decided["zones"] = zones.call(100)
	decided["chosenOptionId"] = "dry-in-place"
	var floor := RWHomeBase._meshes(site._world.get_node("piece_0"), [])[0] as MeshInstance3D
	site._show({"revision": 1, "claim": on_site})
	var start := float(floor.get_instance_shader_parameter("wet_radius"))
	site._show({"revision": 2, "claim": decided})
	assert_str((site._world.get_node("lapse_read") as Label3D).text).is_equal(RWClaimSite.LAPSE_TEXT)
	assert_str(floor.get_surface_override_material(0).resource_path).is_equal(RWClaimSite.MATERIALS["tile"]["wet"])
	site._show({"revision": 2, "claim": decided})
	assert_float(float(floor.get_instance_shader_parameter("wet_radius"))).is_equal_approx(start, 0.05)
	site._process(RWClaimSite.DRY_LAPSE_S / 2.0)
	assert_float(float(floor.get_instance_shader_parameter("wet_radius"))).is_between(0.01, start - 0.01)
	site._process(RWClaimSite.DRY_LAPSE_S)
	assert_object(site._world.get_node_or_null("lapse_read")).is_null()
	assert_str(floor.get_surface_override_material(0).resource_path).is_equal(RWClaimSite.MATERIALS["tile"]["dry"])
	site._show({"revision": 3, "claim": decided})
	assert_object(site._world.get_node_or_null("lapse_read")).is_null()
	site._show({"revision": 4, "claim": on_site})
	var shortcut := claim("decided")
	shortcut["zones"] = zones.call(0)
	shortcut["chosenOptionId"] = "power-on-shortcut"
	site._show({"revision": 5, "claim": shortcut})
	assert_object(site._world.get_node_or_null("lapse_read")).is_null()
	site.free()


func test_world_shows_the_level_the_state_names() -> void:
	assert_str(RWWorld.level_for({"claim": null})).is_equal(RWWorld.HOME)
	assert_str(RWWorld.level_for({})).is_equal(RWWorld.HOME)
	assert_str(RWWorld.level_for({"claim": claim("on-site")})).is_equal(RWWorld.SITE)
	assert_str(RWWorld.level_for({"claim": claim("decided")})).is_equal(RWWorld.SITE)
	assert_str(RWWorld.level_for({"claim": claim("complete")})).is_equal(RWWorld.HOME)
	assert_str(RWWorld.level_for({"claim": "on-site"})).is_equal(RWWorld.HOME)


## The L1 area labels read back through the same check as the L2 zone labels: a hidden or see-through label reads as ""
## (gate review of 80ad87d, P1-L1-HIDDEN-LABEL: home_base returned each label's text whether or not it could be seen).
func test_home_base_hidden_area_label_reads_as_not_shown(_timeout := 30000) -> void:
	var root := get_tree().root
	var size_before := root.size
	root.size = Vector2i(1920, 1080)
	var home := (load("res://levels/l1_home_base/home_base.tscn") as PackedScene).instantiate() as RWHomeBase
	add_child(home)
	home.set_active(true)
	await home.show_view("wide", 0.001)
	home._show({"stage": "briefing", "revision": 1, "homeBase": {"areas": [{"id": "office", "label": "Office"}]},
		"business": {"name": "Fictional Restorers Pty Ltd", "currency": "AUD", "stats": {"reputation": 0, "businessCredits": 0}},
		"person": {"stats": {"capability": 0, "industryContribution": 0, "reputation": 0}}})
	await await_idle_frame()
	assert_str(home.displayed_state().area_labels["office"]).is_equal("Office")
	var label := home.get_node("World/label_office") as Label3D
	label.visible = false
	assert_str(home.displayed_state().area_labels["office"]).is_equal("")
	label.visible = true
	label.transparency = 1.0
	assert_str(home.displayed_state().area_labels["office"]).is_equal("")
	label.transparency = 0.0
	assert_str(home.displayed_state().area_labels["office"]).is_equal("Office")
	home.free()
	root.size = size_before


## A state from the world's own poll switches to the claim site and draws the claim on it; no scripted refresh is called
## (gate review of 80ad87d, P1-L2-STALE-NORMAL-PLAY: the card stayed empty until a harness refresh). The state arrives
## only through the world's refresh timer calling the client (release review of 9770a9f, P0-POLL-TEST-DOES-NOT-EXERCISE-
## POLL: the test emitted the state itself and passed with the timer disconnected).
func test_world_poll_draws_the_claim_it_switches_to(_timeout := 10000) -> void:
	var world := (load("res://levels/world/world.tscn") as PackedScene).instantiate() as RWWorld
	add_child(world)
	await await_idle_frame()
	assert_str(world._site._panel._fields.title.text).is_not_equal("Burst hose")
	var fake := PollFake.new()
	fake.answer = {"stage": "briefing", "revision": 3, "claim": claim("on-site"), "business": {
		"name": "Fictional Restorers Pty Ltd", "currency": "AUD", "stats": {"reputation": 0, "businessCredits": 0}},
		"person": {"stats": {"capability": 0, "industryContribution": 0, "reputation": 0}}}
	world._client.queue_free()
	world._client = fake
	world.add_child(fake)
	fake.state_changed.connect(world._on_state)
	await get_tree().create_timer(RWWorld.REFRESH_S * 2.5).timeout
	assert_int(fake.polls).is_greater(0)
	assert_str(world.shown_level()).is_equal(RWWorld.SITE)
	assert_str(world._site._panel._fields.title.text).is_equal("Burst hose")
	assert_str(world._site._panel._fields.stage.text).is_equal("Claim stage: on-site")
	world.free()


## A service client whose refresh answers with a fixed state, as the service would, and counts the polls.
class PollFake extends RWServiceClient:
	var answer: Dictionary = {}
	var polls := 0

	func refresh() -> Dictionary:
		polls += 1
		_accept(answer)
		return {"ok": true}
