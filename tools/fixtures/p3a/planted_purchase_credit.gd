extends Node
## PLANTED CONTROL for tools/p3a_check.py ac5. This file is deliberately wrong: a store purchase callback that credits the
## wallet. The static scan must flag it. It lives outside client/ so it is never scanned as product code or exported.

var _plugin


func _ready() -> void:
	_plugin = Engine.get_singleton("InAppStore")
	_plugin.connect("purchase_completed", _on_purchase_completed)


func _on_purchase_completed(product_id: String) -> void:
	var state = preload("res://economy/economy_state.gd")
	state.settle({}, {"settlement_id": product_id, "invoice_cents": 99900, "earned_gear": []})
