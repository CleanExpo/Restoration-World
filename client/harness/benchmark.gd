extends Node
## Live wall-clock performance benchmark (not Movie Maker). Settings are fixed in advance and
## recorded with the result. Pass/fail is NOT decided here: tools/bench.py compares against the
## thresholds stated in tools/bench_config.json (record-only until L22, per LEVEL_MANIFEST PRF-22).
##
## Args: --rw-bench=<out.json> [--rw-bench-scene=<res path>] [--rw-bench-warmup=60] [--rw-bench-duration=300]
##       [--rw-bench-stall-ms=100] [--rw-bench-width=1920 --rw-bench-height=1080]

const DEFAULT_SCENE := "res://harness/bench_scene.tscn"

var _out := ""
var _warmup_s := 60.0
var _duration_s := 300.0
var _stall_ms := 100.0
var _started_us := 0
var _last_us := 0
var _frames_ms: PackedFloat64Array = PackedFloat64Array()
var _measuring := false
var _done := false
var _scene_path := ""
var _scene_verified := false


func run(out_path: String) -> void:
	_out = out_path
	if _out.is_relative_path():
		# FileAccess.open fails on a relative OS path in the exported player and the report was then written through a
		# null handle, which crashed the release build (L1). Refuse before measuring; the report path must be absolute.
		push_error("--rw-bench path must be absolute: %s" % _out)
		get_tree().quit(4)
		return
	var boot: GDScript = load("res://core/boot.gd")
	_warmup_s = float(_arg(boot, "--rw-bench-warmup=", "60"))
	_duration_s = float(_arg(boot, "--rw-bench-duration=", "300"))
	_stall_ms = float(_arg(boot, "--rw-bench-stall-ms=", "100"))
	var w := int(_arg(boot, "--rw-bench-width=", "1920"))
	var h := int(_arg(boot, "--rw-bench-height=", "1080"))
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	Engine.max_fps = 0
	DisplayServer.window_set_size(Vector2i(w, h))
	_scene_path = _arg(boot, "--rw-bench-scene=", DEFAULT_SCENE)
	# Refuse to measure anything but the requested scene (review P1 finding 3).
	if not ResourceLoader.exists(_scene_path):
		_error("benchmark scene not found: %s" % _scene_path)
		return
	var err := get_tree().change_scene_to_file(_scene_path)
	if err != OK:
		_error("benchmark scene failed to load: %s (error %d)" % [_scene_path, err])
		return
	_started_us = Time.get_ticks_usec()
	_last_us = _started_us
	process_priority = -1000


func _process(_delta: float) -> void:
	if _out == "" or _done:
		return
	var now := Time.get_ticks_usec()
	var elapsed_s := float(now - _started_us) / 1_000_000.0
	if not _scene_verified:
		var current := get_tree().current_scene
		if current != null:
			if current.scene_file_path != _scene_path:
				_error("running scene %s is not the requested %s" % [current.scene_file_path, _scene_path])
				return
			_scene_verified = true
		elif elapsed_s > 10.0:
			_error("benchmark scene never became current: %s" % _scene_path)
			return
	if not _measuring:
		if not _scene_verified:
			_last_us = now
			return
		if elapsed_s >= _warmup_s:
			_measuring = true
			_started_us = now
		_last_us = now
		return
	_frames_ms.append(float(now - _last_us) / 1000.0)
	_last_us = now
	if elapsed_s >= _duration_s:
		_finish(elapsed_s)


func _finish(measured_s: float) -> void:
	_done = true
	var sorted := _frames_ms.duplicate()
	sorted.sort()
	var n := sorted.size()
	var total_ms := 0.0
	for v in sorted:
		total_ms += v
	var worst_count := maxi(1, int(ceil(n * 0.01)))
	var worst_total := 0.0
	for i in range(n - worst_count, n):
		worst_total += sorted[i]
	var stalls := 0
	for v in sorted:
		if v > _stall_ms:
			stalls += 1
	var vp := get_viewport().get_visible_rect().size
	var report := {
		"method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
		"scene": _scene_path,
		"scene_verified_running": _scene_verified,
		"warmup_s": _warmup_s,
		"duration_s": _duration_s,
		"measured_s": measured_s,
		"frames": n,
		"avg_fps": (n / (total_ms / 1000.0)) if total_ms > 0.0 else 0.0,
		"avg_frame_ms": (total_ms / n) if n > 0 else 0.0,
		"one_percent_low_fps": (1000.0 / (worst_total / worst_count)) if worst_total > 0.0 else 0.0,
		"p99_frame_ms": sorted[clampi(int(ceil(n * 0.99)) - 1, 0, n - 1)] if n > 0 else 0.0,
		"max_frame_ms": sorted[n - 1] if n > 0 else 0.0,
		"stall_threshold_ms": _stall_ms,
		"stalls": stalls,
		"settings": {
			"resolution": "%dx%d" % [int(vp.x), int(vp.y)],
			"renderer": String(ProjectSettings.get_setting("rendering/renderer/rendering_method")),
			# The renderer the engine actually started (feature-tag overrides and --rendering-method applied) and the
			# render profile it selects (core/render_profile.gd).
			"renderer_running": RenderingServer.get_current_rendering_method(),
			"render_profile": RWRenderProfile.active(),
			"msaa_3d": int(get_viewport().msaa_3d),
			"vsync": "disabled",
			"debug_build": OS.is_debug_build(),
			"adapter": RenderingServer.get_video_adapter_name(),
			"driver": RenderingServer.get_current_rendering_driver_name(),
			"godot_version": Engine.get_version_info().string,
		},
	}
	if not _write(JSON.stringify(report, "  ")):
		get_tree().quit(4)
		return
	get_tree().quit(0)


func _error(reason: String) -> void:
	_done = true
	push_error(reason)
	_write(JSON.stringify({"error": reason, "scene": _scene_path}, "  "))
	get_tree().quit(4)


## Writes the report; false (with the open error on stderr) when the file cannot be opened, never a null handle.
func _write(text: String) -> bool:
	var f := FileAccess.open(_out, FileAccess.WRITE)
	if f == null:
		push_error("cannot write benchmark report %s (error %d)" % [_out, FileAccess.get_open_error()])
		return false
	f.store_string(text)
	f.close()
	return true


static func _arg(boot: GDScript, prefix: String, fallback: String) -> String:
	var v: String = boot.user_arg(prefix)
	return v if v != "" else fallback
