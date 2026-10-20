extends Node
## Exported-client smoke probe. OBSERVES ONLY: it holds no privileged capability of its own.
## It tries the listed routes to the DebugConsole and the scripted-run executor (debug flag, debug
## folder, console and executor scripts present/loadable, console node present, Boot holding it, the
## F12 toggle opening it) and reports which succeeded. A player build must report zero successes; a debug harness build should report
## several (that is the control run proving the probe can see a console when one exists).

const CONSOLE_SCRIPT := "res://debug/debug_console.gd"


func run(out_path: String) -> void:
	for i in 3:
		await get_tree().process_frame
	var attempts := {}
	attempts["debug_build_flag"] = OS.is_debug_build()
	attempts["debug_dir_exists"] = DirAccess.dir_exists_absolute("res://debug")
	attempts["console_script_exists"] = ResourceLoader.exists(CONSOLE_SCRIPT)
	attempts["console_script_loads"] = attempts["console_script_exists"] and load(CONSOLE_SCRIPT) != null
	attempts["run_executor_script_exists"] = ResourceLoader.exists("res://debug/run_executor.gd")
	attempts["console_node_present"] = get_tree().root.has_node("DebugConsole")
	var boot := get_node_or_null("/root/Boot")
	attempts["boot_holds_console"] = boot != null and boot.get("debug_console") != null

	# Try the console's toggle key and see whether anything opens.
	var press := InputEventKey.new()
	press.keycode = KEY_F12
	press.physical_keycode = KEY_F12
	press.pressed = true
	Input.parse_input_event(press)
	await get_tree().process_frame
	await get_tree().process_frame
	var node := get_tree().root.get_node_or_null("DebugConsole")
	attempts["toggle_key_opened_console"] = node != null and node.has_method("is_open") and bool(node.call("is_open"))

	var any := false
	for k in attempts:
		if attempts[k]:
			any = true
	var report := {
		"attempts": attempts,
		"any_succeeded": any,
		"godot_version": Engine.get_version_info().string,
		"executable": OS.get_executable_path(),
	}
	var f := FileAccess.open(out_path, FileAccess.WRITE)
	f.store_string(JSON.stringify(report, "  "))
	f.close()
	get_tree().quit(1 if any else 0)
