extends SceneTree
## Lists every file inside a Godot .pck. Run from an EMPTY throwaway project so res:// holds only the pack:
##   godot --headless --path <empty_project> --script <this file> -- <pack.pck> <out.txt>


func _init() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() < 2:
		printerr("usage: -- <pack.pck> <out.txt>")
		quit(2)
		return
	if not ProjectSettings.load_resource_pack(args[0], true):
		printerr("could not load pack: ", args[0])
		quit(3)
		return
	var files: PackedStringArray = []
	_walk("res://", files)
	var f := FileAccess.open(args[1], FileAccess.WRITE)
	for p in files:
		f.store_line(p)
	f.close()
	quit(0)


func _walk(dir_path: String, out: PackedStringArray) -> void:
	var d := DirAccess.open(dir_path)
	if d == null:
		return
	d.include_hidden = true
	d.list_dir_begin()
	var name := d.get_next()
	while name != "":
		var full := dir_path.path_join(name)
		if d.current_is_dir():
			_walk(full, out)
		else:
			out.append(full)
		name = d.get_next()
	d.list_dir_end()
