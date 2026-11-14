class_name RWSendGate
extends RefCounted
## One owner for "which command is out" on a screen (UNI-3390). The world makes one gate and gives it to every widget
## that sends a command: the play bar, the job board and the claim card. While a command is out no widget takes
## another. The gate also owns what became of the last command: the answer applies only to the request that asked for
## it, a refusal or a failure is kept as the outcome for the asker's message line, and a newer screen ends both. A
## widget on its own (a unit test) makes its own gate; the rules are the same.
## History: an older failed reply unlocked a newer job-board request (review of 83e2f21); two plans were sent before
## either answer, and a notice outlived its screen (review of b211bc0); the play bar had its own sequence and revision
## check (UNI-3390, the same kind a third time).

## Something changed: a command went out, was answered, or the screen moved on. Every widget redraws from the gate.
signal changed

## Returned by a sender that sent nothing because a command was already on its way.
const NOT_SENT := {"ok": false, "status": 0, "not_sent": true}
## Who asked, which decides the line that says what became of the request: the play bar's message line for the play
## bar and the job board (SCREEN), the claim card's notice for the claim card (CARD).
const SCREEN := "screen"
const CARD := "card"

var _next := 0
var _active := 0
## True once a sender has taken the request that is out: one request is sent once.
var _taken := false
var _asker := ""
var _outcome := {}
## The revision the screen last showed (shown()); -1 before the first.
var _revision := -1


## Starts a request for `asker` (the widget that was pressed) and returns its token. Any earlier request stops being
## current and the last outcome is forgotten.
func begin(asker := "") -> int:
	_next += 1
	_active = _next
	_taken = false
	_asker = asker
	_outcome = {}
	changed.emit()
	return _active


## The token a sender sends with: the request a press just began, or a new one when nothing is out (a sender called
## directly, not from a press). 0 when the request that is out was already taken: nothing more may be sent.
func take(asker := "") -> int:
	if not is_out():
		begin(asker)
	elif _taken:
		return 0
	_taken = true
	return _active


## The token of the request that is out, or 0.
func active() -> int:
	return _active


func is_out() -> bool:
	return _active != 0


## Whether `token` names the request that is still out.
func is_current(token: int) -> bool:
	return token != 0 and token == _active


## The answer to request `token`. It applies only while that request is still out: an answer to an older request, or
## one that arrives after the screen moved on, changes nothing. A command the service took stays out until the screen
## shows the state the service made of it (shown() or clear()). One it did not take is over: the outcome says why
## (the service's refusal code and reason, or the status when it gave none) and the person may try again.
func end(token: int, r: Dictionary) -> void:
	if not is_current(token):
		return
	var body: Dictionary = r.get("body") if typeof(r.get("body")) == TYPE_DICTIONARY else {}
	var refused: bool = body.get("ok") == false
	if r.get("ok", false) and not refused:
		return
	var asker := _asker
	_close()
	_outcome = {"asker": asker, "status": int(r.get("status", 0)), "refused": refused,
		"code": String(body.get("code", "")), "reason": String(body.get("reason", ""))}
	changed.emit()


## The screen shows revision `revision`. A revision other than the last one shown is a newer screen: the request made
## on the old one is over and its outcome no longer describes what is shown.
func shown(revision: int) -> void:
	if revision == _revision:
		return
	_revision = revision
	clear()


## Nothing is out any more and there is nothing to say: the screen moved on.
func clear() -> void:
	if not is_out() and _outcome.is_empty():
		return
	_close()
	changed.emit()


## What became of the last request `asker` made: {} while there is nothing to say, else status, refused, code, reason.
func outcome(asker := "") -> Dictionary:
	return _outcome if _outcome.get("asker", "") == asker else {}


func _close() -> void:
	_active = 0
	_taken = false
	_asker = ""
	_outcome = {}
