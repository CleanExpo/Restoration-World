"""Bakes the bounced light of the see-through house (Godot's own LightmapGI, sun and sky from the game's scene).

Run:  python3 tools/see_through_house/bake_light.py --godot <Godot 4.7.2> [--quality 0..3]
Godot only bakes from the editor's Bake Lightmaps button, so, like tools/bake_home_base_lightmap.py, this copies the
client to a throwaway folder, writes the house there as a plain scene, has the editor press that button, and copies back
only the bake (client/assets/see_through_house/light/). It never opens the editor on the real client. On a machine with
no screen, run it under xvfb-run. Rebake after any change to the shell, the sun or the sky.
"""
import argparse
import os
import shutil
import subprocess
import sys
import tempfile
import time

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
CLIENT = os.path.join(ROOT, "client")
LIGHT = os.path.join("assets", "see_through_house", "light")

MAKE = """extends SceneTree
func _init() -> void:
	var h := RWSeeThroughHouse.new()
	var old := h.get_node_or_null("LightmapGI")
	if old != null:
		h.remove_child(old)
	h.set_script(null)
	h.add_child(RWSeeThroughHouse.build_sun())
	h.add_child(RWSeeThroughHouse.build_environment())
	for l in RWSeeThroughHouse.build_lamps():
		h.add_child(l)
	var lm := LightmapGI.new()
	lm.name = "LightmapGI"
	lm.quality = %d
	lm.bounces = 3
	lm.directional = false
	lm.max_texture_size = 2048
	lm.use_denoiser = true
	lm.denoiser_strength = 0.1
	lm.environment_mode = LightmapGI.ENVIRONMENT_MODE_SCENE
	lm.generate_probes_subdiv = LightmapGI.GENERATE_PROBES_SUBDIV_4
	h.add_child(lm)
	for c in h.get_children():
		c.owner = h
		for m in c.get_meta_list():
			c.remove_meta(m)
	var p := PackedScene.new()
	p.pack(h)
	print("RW BAKE scene ", ResourceSaver.save(p, "res://bake_house.tscn"), " children ", h.get_child_count())
	quit()
"""
PLUGIN = """@tool
extends EditorPlugin
const DATA := "res://assets/see_through_house/light/house_light.lmbake"
var _step := 0
var _frames := 0
func _process(_d: float) -> void:
	_frames += 1
	if _step == 0 and _frames > 60:
		EditorInterface.open_scene_from_path("res://bake_house.tscn")
		_step = 1; _frames = 0
	elif _step == 1 and _frames > 20:
		var lm := EditorInterface.get_edited_scene_root().get_node("LightmapGI")
		EditorInterface.get_selection().clear()
		EditorInterface.get_selection().add_node(lm)
		EditorInterface.edit_node(lm)
		_step = 2; _frames = 0
	elif _step == 2 and _frames > 20:
		var b := _find(EditorInterface.get_base_control())
		if b == null:
			printerr("RW BAKE FAILED: no Bake Lightmaps button"); get_tree().quit(4); return
		print("RW BAKE: baking on ", RenderingServer.get_video_adapter_name())
		_step = 3; _frames = 0
		b.pressed.emit()
	elif _step == 3 and _frames > 5:
		var ask := _ask(get_tree().root)
		if ask != null:
			_step = 4; _frames = 0
			ask.hide()
			ask.file_selected.emit(DATA)
	elif _step == 4 and _frames > 10:
		var lm: LightmapGI = EditorInterface.get_edited_scene_root().get_node("LightmapGI")
		if lm.light_data != null and FileAccess.file_exists(DATA):
			print("RW BAKE: saved, ", lm.light_data.get_user_count(), " parts lit")
			get_tree().quit(0)
		elif _frames > 20000:   # frames also pass while the baker reports progress, more of them at a finer quality
			_say(get_tree().root); get_tree().quit(5)
func _find(n: Node) -> Button:
	if n is Button and (n as Button).text == "Bake Lightmaps" and (n as Button).is_visible_in_tree(): return n
	for c in n.get_children():
		var b := _find(c)
		if b != null: return b
	return null
func _ask(n: Node) -> EditorFileDialog:
	if n is EditorFileDialog and (n as Window).visible and (n as Window).title.begins_with("Select lightmap bake file"): return n
	for c in n.get_children():
		var d := _ask(c)
		if d != null: return d
	return null
func _say(n: Node) -> void:
	if n is AcceptDialog and (n as Window).visible: printerr("RW BAKE FAILED: ", (n as AcceptDialog).dialog_text)
	for c in n.get_children(): _say(c)
"""


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--godot", required=True)
    ap.add_argument("--quality", type=int, default=1)
    a = ap.parse_args()
    tmp = tempfile.mkdtemp(prefix="rw-house-bake-")
    try:
        # Only what the house needs goes in the throwaway project, so the editor has nothing else to import.
        c = os.path.join(tmp, "client")
        for d in (os.path.join("assets", "see_through_house"), os.path.join("assets", "environment", "hdri")):
            shutil.copytree(os.path.join(CLIENT, d), os.path.join(c, d))
        shutil.rmtree(os.path.join(c, LIGHT), ignore_errors=True)
        os.makedirs(os.path.join(c, LIGHT))
        lv = os.path.join("levels", "see_through_house")
        os.makedirs(os.path.join(c, lv))
        for n in ("see_through_house.gd", "house_materials.gd", "house_solids.gd", "house_caps.gd"):
            shutil.copyfile(os.path.join(CLIENT, lv, n), os.path.join(c, lv, n))
        write = lambda p, t: (os.makedirs(os.path.dirname(os.path.join(c, p)), exist_ok=True), open(os.path.join(c, p), "w", newline="\n").write(t))
        write("make_bake_scene.gd", MAKE % a.quality)
        write("addons/rw_house_bake/plugin.cfg", '[plugin]\nname="rw_house_bake"\ndescription=""\nauthor=""\nversion="1"\nscript="plugin.gd"\n')
        write("addons/rw_house_bake/plugin.gd", PLUGIN)
        write("project.godot", 'config_version=5\n\n[application]\n\nconfig/name="bake"\nconfig/features=PackedStringArray("4.7", "Forward Plus")\n\n[editor_plugins]\n\nenabled=PackedStringArray("res://addons/rw_house_bake/plugin.cfg")\n')
        subprocess.run([a.godot, "--headless", "--path", c, "--import"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        for cmd in ([a.godot, "--headless", "--path", c, "--script", "res://make_bake_scene.gd"], [a.godot, "--verbose", "--audio-driver", "Dummy", "--editor", "--path", c]):
            t = time.time()
            p = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
            for line in p.stdout:
                if "Leaked instance" in line or "~Dependency" in line:
                    continue
                print("%5.0f s  %s" % (time.time() - t, line.rstrip()), flush=True)
            if p.wait():
                sys.exit("bake failed (%d)" % p.returncode)
        made = os.listdir(os.path.join(c, LIGHT))
        if not any(n.endswith(".lmbake") for n in made):
            sys.exit("no bake written: %s" % made)
        shutil.rmtree(os.path.join(CLIENT, LIGHT), ignore_errors=True)
        shutil.copytree(os.path.join(c, LIGHT), os.path.join(CLIENT, LIGHT))
        for n in made:
            print(n, os.path.getsize(os.path.join(CLIENT, LIGHT, n)))
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    subprocess.run([a.godot, "--headless", "--path", CLIENT, "--import"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


if __name__ == "__main__":
    main()
