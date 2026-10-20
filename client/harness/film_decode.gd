extends SceneTree
## Film frame decoder for tools/run_level.py (L1 review round 4, finding 1). Run:
##   <godot console exe> --headless --path client --script res://harness/film_decode.gd -- <absolute avi path> <width> <height>
## Walks the RIFF lists of an MJPEG AVI and decodes every video frame chunk ("##dc" / "##db") with Godot's own JPEG
## decoder. A frame passes only if it decodes, is exactly width x height, and is a picture: at least MIN_COLOURS distinct
## colours on a 64 x 36 sample grid. The L1 film's poorest frame has 106; a decodable JPEG whose scan is padding has 5.
## Prints one JSON line: {"chunks": n, "decoded": n, "min_colours": n, "first_bad": {"index", "reason"} | null}.
## Exit 0 = every chunk passes, 1 = a chunk fails or there are none, 2 = could not run.

const MIN_COLOURS := 50
const GRID := Vector2i(64, 36)


func _init() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() != 3 or not args[0].is_absolute_path():
		printerr("usage: -- <absolute avi path> <width> <height>")
		quit(2)
		return
	var data := FileAccess.get_file_as_bytes(args[0])
	if data.is_empty():
		printerr("cannot read ", args[0], " (", FileAccess.get_open_error(), ")")
		quit(2)
		return
	var want := Vector2i(int(args[1]), int(args[2]))
	var chunks := 0
	var decoded := 0
	var min_colours := 0
	var first_bad: Variant = null
	for payload: PackedByteArray in _frames(data):
		var colours := [0]
		var reason := _check(payload, want, colours)
		min_colours = colours[0] if chunks == 0 else mini(min_colours, colours[0])
		if reason == "":
			decoded += 1
		elif first_bad == null:
			first_bad = {"index": chunks, "reason": reason}
		chunks += 1
	print(JSON.stringify({"chunks": chunks, "decoded": decoded, "min_colours": min_colours, "first_bad": first_bad}))
	quit(0 if chunks > 0 and decoded == chunks else 1)


func _check(payload: PackedByteArray, want: Vector2i, colours: Array) -> String:
	if payload.is_empty():
		return "empty payload"
	var img := Image.new()
	var err := img.load_jpg_from_buffer(payload)
	if err != OK:
		return "does not decode (error %d, %s)" % [err, error_string(err)]
	if img.get_size() != want:
		return "decodes at %dx%d, expected %dx%d" % [img.get_width(), img.get_height(), want.x, want.y]
	var seen := {}
	for gy in GRID.y:
		for gx in GRID.x:
			seen[img.get_pixel(gx * want.x / GRID.x, gy * want.y / GRID.y).to_rgba32()] = true
	colours[0] = seen.size()
	if seen.size() < MIN_COLOURS:
		return "decodes but shows %d colours on the sample grid, fewer than %d (no picture)" % [seen.size(), MIN_COLOURS]
	return ""


## Payloads of the video frame chunks inside every list, walking RIFF lists by their declared sizes.
func _frames(data: PackedByteArray) -> Array:
	var out: Array = []
	if data.size() < 12 or data.slice(0, 4).get_string_from_ascii() != "RIFF" or data.slice(8, 12).get_string_from_ascii() != "AVI ":
		return out
	_walk(data, 12, data.size(), out)
	return out


func _walk(data: PackedByteArray, pos: int, end: int, out: Array) -> void:
	while pos + 8 <= end:
		var tag := data.slice(pos, pos + 4).get_string_from_ascii()
		var size := data.decode_u32(pos + 4)
		var body_end := mini(pos + 8 + size, end)
		if tag == "LIST" and pos + 12 <= end:
			_walk(data, pos + 12, body_end, out)
		elif tag.length() == 4 and (tag.ends_with("dc") or tag.ends_with("db")):
			out.append(data.slice(pos + 8, body_end))
		pos += 8 + size + (size & 1)
