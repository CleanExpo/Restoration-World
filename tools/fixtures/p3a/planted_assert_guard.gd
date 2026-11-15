extends RefCounted
## Planted control for tools/p3a_check.py k4. Not loaded by the game: it lives outside the Godot project.
## It guards with assert, which release builds drop, so the scan for assert must flag this file.

var dir: String


func _init(folder: String) -> void:
	dir = folder
	assert(not folder.begins_with("user://save"), "economy store must not use user://save/")
