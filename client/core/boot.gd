extends Node
## Autoload "Boot".
## - Attaches the DebugConsole ONLY in a debug build AND only if its script exists. Player exports exclude
##   res://debug/ entirely (export_presets.cfg), so in a player build there is nothing to load.
## - Routes harness entry points from user command-line args (after "--"):
##     --rw-probe=<out.json>   exported-client smoke probe (observe only)
##     --rw-bench=<out.json>   live performance benchmark
##     --rw-run=<run.json> --rw-record=<out.json>   scripted run (debug builds only; lives in res://debug/)

const DEBUG_DIR := "res://debug/"
const DEBUG_CONSOLE_SCRIPT := DEBUG_DIR + "debug_console.gd"
const RUN_EXECUTOR_SCRIPT := DEBUG_DIR + "run_executor.gd"

var debug_console: Node = null


func _ready() -> void:
	if OS.is_debug_build() and ResourceLoader.exists(DEBUG_CONSOLE_SCRIPT):
		debug_console = (load(DEBUG_CONSOLE_SCRIPT) as GDScript).new()
		debug_console.name = "DebugConsole"
		get_tree().root.add_child.call_deferred(debug_console)

	var probe_out := user_arg("--rw-probe=")
	if probe_out != "":
		var probe: Node = preload("res://harness/probe.gd").new()
		add_child(probe)
		probe.call_deferred("run", probe_out)
		return

	var bench_out := user_arg("--rw-bench=")
	if bench_out != "":
		var bench: Node = preload("res://harness/benchmark.gd").new()
		add_child(bench)
		bench.call_deferred("run", bench_out)
		return

	var run_file := user_arg("--rw-run=")
	if run_file != "":
		if not (OS.is_debug_build() and ResourceLoader.exists(RUN_EXECUTOR_SCRIPT)):
			push_error("scripted runs need a debug harness build")
			get_tree().quit(3)
			return
		var executor: Node = (load(RUN_EXECUTOR_SCRIPT) as GDScript).new()
		add_child(executor)
		executor.call_deferred("run", run_file, user_arg("--rw-record="))


static func user_arg(prefix: String) -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with(prefix):
			return a.substr(prefix.length())
	return ""
