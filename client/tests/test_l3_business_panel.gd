extends GdUnitTestSuite
## L3 Business tab (docs/checks/L3-exact-checks.md). The tab shows only what the service returned: the people list and
## the vacancy from the state, the actions from GET /permissions for the acting identity. Hire and Post a vacancy appear
## only while the service permits them, a refusal shows its code and reason, and the controls obey the screen's gate.

const OWNER_PERMS := {"ok": true, "actor": "local-test-identity", "personId": "player", "roles": ["owner"],
	"actions": ["add-person", "change-roles", "post-vacancy", "hire-candidate", "read-people", "read-record-any"]}
const SENIOR_PERMS := {"ok": true, "actor": "test-identity-riley-okafor", "personId": "riley-okafor",
	"roles": ["senior-technician"], "actions": ["read-people", "read-record-own"]}
const ADMIN_PERMS := {"ok": true, "actor": "test-identity-jordan-pike", "personId": "jordan-pike",
	"roles": ["administrator"], "actions": ["post-vacancy", "read-people", "read-record-any"]}


func _state(revision: int, vacancy: Variant) -> Dictionary:
	return {"revision": revision, "business": {"people": [
		{"id": "player", "name": "You", "roles": ["owner"], "progression": null},
		{"id": "riley-okafor", "name": "Riley Okafor", "roles": ["senior-technician"], "progression": {}},
		{"id": "jordan-pike", "name": "Jordan Pike", "roles": ["senior-technician", "administrator"], "progression": {}}],
		"vacancy": vacancy}}


func _open_vacancy() -> Dictionary:
	return {"id": "vacancy-5", "role": "senior-technician", "status": "open", "hiredId": null, "candidates": [
		{"id": "mia-tran", "name": "Mia Tran", "summary": "Fictional: five years drying homes after storms."},
		{"id": "leo-hart", "name": "Leo Hart", "summary": "Fictional: three years on carpet and contents work."}]}


func _panel() -> RWBusinessPanel:
	var p := RWBusinessPanel.new()
	add_child(auto_free(p.root))
	return p


func test_shows_people_and_roles_from_the_state() -> void:
	var p := _panel()
	p.show_state(_state(4, null))
	p.show_permissions(OWNER_PERMS, 4)
	var shown := p.displayed()
	assert_array(shown.people).is_equal([{"name": "You", "roles": "Owner"}, {"name": "Riley Okafor", "roles": "Senior technician"},
		{"name": "Jordan Pike", "roles": "Senior technician, Administrator"}])
	assert_str(shown.acting_as).is_equal("Acting as: You (Owner)")
	assert_str(shown.vacancy).is_equal("")


func test_owner_sees_hire_and_senior_technician_does_not() -> void:
	var p := _panel()
	p.show_state(_state(5, _open_vacancy()))
	p.show_permissions(OWNER_PERMS, 5)
	var owner := p.displayed()
	assert_array(owner.candidates).is_equal([
		{"name": "Mia Tran", "summary": "Fictional: five years drying homes after storms.", "hire": true},
		{"name": "Leo Hart", "summary": "Fictional: three years on carpet and contents work.", "hire": true}])
	assert_array(owner.post).is_empty()  # a vacancy is open
	p.show_permissions(SENIOR_PERMS, 5)
	var senior := p.displayed()
	assert_bool(senior.candidates.any(func(c: Dictionary) -> bool: return c.hire)).is_false()
	assert_array(senior.actions).is_equal(["See the people list", "Read your own employment record"])
	assert_bool(p.press("hire:mia-tran")).is_false()


func test_post_shown_only_when_permitted_and_no_vacancy_is_open() -> void:
	var p := _panel()
	p.show_state(_state(4, null))
	p.show_permissions(ADMIN_PERMS, 4)
	assert_array(p.displayed().post).is_equal(["Post a vacancy: Senior technician", "Post a vacancy: Administrator"])
	p.show_permissions(SENIOR_PERMS, 4)
	assert_array(p.displayed().post).is_empty()


func test_press_emits_the_ids_only() -> void:
	var p := _panel()
	p.show_state(_state(5, _open_vacancy()))
	p.show_permissions(OWNER_PERMS, 5)
	var got: Array = []
	p.hire_requested.connect(func(v: String, c: String) -> void: got.append([v, c]))
	assert_bool(p.press("hire:leo-hart")).is_true()
	assert_array(got).is_equal([["vacancy-5", "leo-hart"]])


func test_refusal_notice_until_the_identity_or_revision_changes() -> void:
	var p := _panel()
	p.show_state(_state(5, _open_vacancy()))
	p.show_permissions(SENIOR_PERMS, 5)
	p.show_reply({"status": 403, "ok": false, "body": {"ok": false, "code": "permission-denied", "reason": "not-permitted"}})
	assert_str(p.displayed().notice).is_equal("Refused: permission-denied (not-permitted)")
	p.show_state(_state(5, _open_vacancy()))
	assert_str(p.displayed().notice).is_equal("Refused: permission-denied (not-permitted)")
	p.show_permissions(OWNER_PERMS, 5)
	assert_str(p.displayed().notice).is_equal("")
	p.show_reply({"status": 403, "ok": false, "body": {"ok": false, "code": "permission-denied", "reason": "not-permitted"}})
	p.show_state(_state(6, null))
	assert_str(p.displayed().notice).is_equal("")


func test_controls_wait_while_a_command_is_out() -> void:
	var p := _panel()
	var gate := RWSendGate.new()
	p.use_gate(gate)
	p.show_state(_state(4, null))
	p.show_permissions(OWNER_PERMS, 4)
	var token := gate.take(RWSendGate.SCREEN)
	assert_int(token).is_not_equal(0)
	assert_bool(p.press("post:administrator")).is_false()
	gate.end(token, {"status": 200, "ok": true, "body": {"ok": true}})
	assert_bool(p.press("post:administrator")).is_false()  # accepted: out until the new revision is shown
	gate.shown(5)
	assert_bool(p.press("post:administrator")).is_true()


func test_no_permissions_answer_shows_no_actions() -> void:
	var p := _panel()
	p.show_state(_state(5, _open_vacancy()))
	p.show_permissions({}, 5)
	var shown := p.displayed()
	assert_array(shown.actions).is_empty()
	assert_bool(shown.candidates.any(func(c: Dictionary) -> bool: return c.hire)).is_false()


func test_the_home_base_hud_passes_the_state_to_the_tab() -> void:
	var hud: RWHud = auto_free(RWHud.new(true))
	add_child(hud)
	hud.show_state(_state(5, _open_vacancy()))
	hud.business.show_permissions(OWNER_PERMS, 5)
	assert_dict(hud.displayed()).not_contains_keys(["business"])  # the tab is closed
	hud.show_menu("Business")
	var shown: Dictionary = hud.displayed().business
	assert_int(shown.people.size()).is_equal(3)
	assert_str(shown.vacancy).is_equal("Vacancy: Senior technician (open)")
	assert_int(shown.candidates.size()).is_equal(2)


func test_other_levels_huds_have_no_business_tab() -> void:
	var hud: RWHud = auto_free(RWHud.new())
	add_child(hud)
	hud.show_state(_state(5, _open_vacancy()))
	hud.show_menu("Business")
	assert_object(hud.business).is_null()
	assert_dict(hud.displayed()).not_contains_keys(["business"])


func test_the_tab_owns_no_scripted_control() -> void:
	# A scripted Control reads as painting the whole screen (RWScreenRead.draws_itself) and would hide the area labels.
	var hud: RWHud = auto_free(RWHud.new(true))
	add_child(hud)
	hud.show_state(_state(5, _open_vacancy()))
	hud.business.show_permissions(OWNER_PERMS, 5)
	hud.show_menu("Business")
	for n in hud.business.root.find_children("*", "Control", true, false) + [hud.business.root]:
		assert_bool(RWScreenRead.draws_itself(n as CanvasItem)).override_failure_message("%s draws itself" % n).is_false()


func test_an_answer_for_an_old_revision_shows_no_actions() -> void:
	var p := _panel()
	p.show_state(_state(4, null))
	p.show_permissions(OWNER_PERMS, 4)
	assert_array(p.displayed().post).is_not_empty()
	p.show_state(_state(5, null))  # a new revision: the answer on hand was asked at 4
	assert_array(p.displayed().actions).is_empty()
	assert_array(p.displayed().post).is_empty()
	assert_bool(p.press("post:administrator")).is_false()
	p.show_permissions(OWNER_PERMS, 4)  # a late answer for revision 4
	assert_array(p.displayed().post).is_empty()
	p.show_permissions(OWNER_PERMS, 5)
	assert_array(p.displayed().post).is_equal(["Post a vacancy: Senior technician", "Post a vacancy: Administrator"])


func test_forget_permissions_hides_every_control_until_the_next_answer() -> void:
	var p := _panel()
	p.show_state(_state(5, _open_vacancy()))
	p.show_permissions(SENIOR_PERMS, 5)
	p.show_reply({"status": 403, "ok": false, "body": {"ok": false, "code": "permission-denied", "reason": "not-permitted"}})
	p.forget_permissions()
	assert_str(p.displayed().acting_as).is_equal("Acting as: -")
	assert_str(p.displayed().notice).is_equal("Refused: permission-denied (not-permitted)")
	p.show_permissions(SENIOR_PERMS, 5)  # the same identity again: the notice stays
	assert_str(p.displayed().notice).is_equal("Refused: permission-denied (not-permitted)")
	p.show_permissions(OWNER_PERMS, 5)  # another identity: the notice goes
	assert_str(p.displayed().notice).is_equal("")
	assert_bool(p.press("hire:mia-tran")).is_true()
	p.forget_permissions()  # what the world does before it acts as someone else
	assert_bool(p.displayed().candidates.any(func(c: Dictionary) -> bool: return c.hire)).is_false()
	assert_bool(p.press("hire:mia-tran")).is_false()
