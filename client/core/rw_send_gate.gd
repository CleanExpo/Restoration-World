class_name RWSendGate
extends RefCounted
## One owner for "which request from a widget is out". A widget begins a request when it sends, and a reply applies
## only while its token is still the active one. A reply that arrives out of order (after a newer request, or after the
## screen moved on and cleared the gate) is not current and changes nothing (review of 83e2f21: an older failed reply
## unlocked a newer job-board request).

var _next := 0
var _active := 0


## Starts a request and returns its token. Any earlier request stops being current.
func begin() -> int:
	_next += 1
	_active = _next
	return _active


## The token of the request that is out, or 0.
func active() -> int:
	return _active


func is_out() -> bool:
	return _active != 0


## Whether `token` names the request that is still out.
func is_current(token: int) -> bool:
	return token != 0 and token == _active


## Nothing is out any more: the request was answered, or the screen moved on.
func clear() -> void:
	_active = 0
