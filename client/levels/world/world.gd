class_name RWWorld
extends Node
## L2 main scene. Holds both levels and shows the one the service state names: the claim site while a claim is open
## (present and not complete), the home base otherwise. The level follows the service; the client never moves the
## technician on its own. Scripted runs call camera_ready, show_view, refresh and displayed_state on this scene, and it
## passes each to the level on screen.

const HOME_BASE := preload("res://levels/l1_home_base/home_base.tscn")
const CLAIM_SITE := preload("res://levels/l2_claim_site/claim_site.tscn")
const HOME := "home-base"
const SITE := "claim-site"
const REFRESH_S := 1.0

var _client: RWServiceClient
var _home: RWHomeBase
var _site: RWClaimSite


func _ready() -> void:
	_home = HOME_BASE.instantiate()
	add_child(_home)
	_site = CLAIM_SITE.instantiate()
	add_child(_site)
	_show_level(HOME)
	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
	_client = RWServiceClient.new(url)
	add_child(_client)
	_client.state_changed.connect(_on_state)
	var timer := Timer.new()
	timer.wait_time = REFRESH_S
	timer.autostart = true
	timer.timeout.connect(func() -> void: _client.refresh())
	add_child(timer)
	_client.refresh()


## The level a service state names. A claim that is present and not complete means the technician is on site.
static func level_for(state: Dictionary) -> String:
	var claim: Variant = state.get("claim")
	if typeof(claim) == TYPE_DICTIONARY and claim.get("stage") != RWTypes.CLAIMSTAGE_COMPLETE:
		return SITE
	return HOME


## Every state the world reads shows the level it names and is drawn on that level, so ordinary polling keeps the site
## current without a scripted refresh (gate review of 80ad87d, P1-L2-STALE-NORMAL-PLAY: the claim site has no poll of its
## own and showed an empty card after the world switched to it).
func _on_state(state: Dictionary) -> void:
	_show_level(level_for(state))
	_active()._show(state)


func _show_level(level: String) -> void:
	_site.set_active(level == SITE)
	_home.set_active(level == HOME)


## The level on screen, read from which level is visible (not from the state it was given).
func shown_level() -> String:
	if _site.visible and not _home.visible:
		return SITE
	if _home.visible and not _site.visible:
		return HOME
	return "none"


func _active() -> Node:
	return (_site as Node) if shown_level() == SITE else (_home as Node)


func camera_ready() -> void:
	await _active().camera_ready()


## Reads the service, shows the level it names, then has that level re-read and render.
func refresh() -> Dictionary:
	var r: Dictionary = await _client.refresh()
	await _active().refresh()
	return r


## Moves the camera of the level the service names to `view`. A view the level does not have is an error.
func show_view(view: String) -> void:
	await _client.refresh()
	var level := _active()
	if not level.VIEWS.has(view):
		push_error("%s has no camera view %s" % [shown_level(), view])
		return
	# The level renders the latest state before the camera moves, so a checkpoint after the move never reads a card
	# built in the same frame and not yet laid out (L2 round 3: the claim-wide read raced the level's own refresh).
	await level.refresh()
	await level.show_view(view)


func displayed_state() -> Dictionary:
	var shown: Dictionary = _active().displayed_state()
	shown["level"] = shown_level()
	return shown
