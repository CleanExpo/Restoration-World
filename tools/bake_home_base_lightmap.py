"""Rebake the L1 home base lightmap for the mobile render profile (docs/PLAN.md, "Render profiles").

Godot 4.7 has no bake call for scripts and no headless bake: only the editor's Bake Lightmaps button bakes, on the GPU.
This tool presses that button without a person at the screen, and never opens the editor on the real client (the
editor rewrites project.godot and texture import settings when it opens a project):

  1. writes the scene to bake from home_base.gd (harness/lightmap_scene.gd, headless);
  2. copies client/ to a throwaway folder, removes the old bake there and writes the scene again without it, and adds
     an editor plugin there that opens the scene, selects its
     LightmapGI and presses the editor's own Bake Lightmaps button, then quits;
  3. runs the Godot editor (windowed, so it has the GPU) on the copy;
  4. copies back only the bake output (the .lmbake, its .exr lightmap and the .exr's import settings);
  5. writes the scene again, so it keeps the new .lmbake, and imports the lightmap.

Run on a machine with a GPU and the Godot 4.7.2 editor:
  python tools/bake_home_base_lightmap.py [--godot <path to the Godot editor exe>]
Exit 0 = baked; anything else = not baked (the real client then holds the scene from step 1 and no new bake).
"""
import argparse
import os
import shutil
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLIENT = os.path.join(ROOT, "client")
LM_DIR = os.path.join("levels", "l1_home_base", "lightmap")
BASE = "home_base_lightmap"
PLUGIN_DIR = os.path.join("addons", "rw_lightmap_bake")

PLUGIN_CFG = """[plugin]
name="rw_lightmap_bake"
description="Throwaway: presses Bake Lightmaps on the home base lightmap scene, then quits."
author="tools/bake_home_base_lightmap.py"
version="1"
script="plugin.gd"
"""

PLUGIN_GD = """@tool
extends EditorPlugin
## Written by tools/bake_home_base_lightmap.py into a throwaway copy of the client; never part of the real client.

const SCENE := "res://levels/l1_home_base/lightmap/home_base_lightmap.tscn"
const DATA := "res://levels/l1_home_base/lightmap/home_base_lightmap.lmbake"
const TIMEOUT_MS := 1200000
var _started := Time.get_ticks_msec()
var _step := 0
var _frames := 0


func _process(_delta: float) -> void:
	_frames += 1
	if _step == 0 and _frames > 120:
		EditorInterface.open_scene_from_path(SCENE)
		_step = 1
		_frames = 0
	elif _step == 1 and _frames > 60:
		if EditorInterface.get_edited_scene_root() == null:
			_quit(6, "the editor did not open " + SCENE)
			return
		var lm := EditorInterface.get_edited_scene_root().get_node_or_null("LightmapGI")
		if lm == null:
			_quit(3, "the scene has no LightmapGI")
			return
		EditorInterface.get_selection().clear()
		EditorInterface.get_selection().add_node(lm)
		EditorInterface.edit_node(lm)
		_step = 2
		_frames = 0
	elif _step == 2 and _frames > 60:
		_step = 3
		var button := _find(EditorInterface.get_base_control())
		if button == null:
			_quit(4, "no visible Bake Lightmaps button")
			return
		print("RW BAKE: pressing ", button.text, " on ", RenderingServer.get_video_adapter_name())
		button.pressed.emit()
		_frames = 0
	elif _step == 3 and _frames > 30:
		# With no light data yet, the editor first asks where to save it; answer with the scene's own .lmbake path.
		var ask := _find_file_dialog(EditorInterface.get_base_control().get_tree().root)
		if ask != null:
			print("RW BAKE: saving the bake to ", DATA)
			ask.hide()
			ask.file_selected.emit(DATA)
		_step = 4
		_frames = 0
	elif _step == 4:
		# The bake runs over many frames; it is finished once the LightmapGI holds the saved data.
		var lm: LightmapGI = EditorInterface.get_edited_scene_root().get_node("LightmapGI")
		if lm.light_data != null and lm.light_data.resource_path == DATA and FileAccess.file_exists(DATA):
			print("RW BAKE: saved ", DATA, " users ", lm.light_data.get_user_count())
			_step = 5
			_frames = 0
		elif Time.get_ticks_msec() - _started > TIMEOUT_MS:
			_print_dialogs(EditorInterface.get_base_control().get_tree().root)
			_quit(5, "no saved light data after %d s" % (TIMEOUT_MS / 1000))
	elif _step == 5 and _frames > 60:
		_quit(0, "")


func _find(node: Node) -> Button:
	if node is Button and (node as Button).text == "Bake Lightmaps" and (node as Button).is_visible_in_tree():
		return node
	for c in node.get_children():
		var b := _find(c)
		if b != null:
			return b
	return null


func _find_file_dialog(node: Node) -> EditorFileDialog:
	if node is EditorFileDialog and (node as Window).visible and (node as Window).title.begins_with("Select lightmap bake file"):
		return node
	for c in node.get_children():
		var d := _find_file_dialog(c)
		if d != null:
			return d
	return null


## The editor reports a failed bake in a dialog, not in the log.
func _print_dialogs(node: Node) -> void:
	if node is Window and (node as Window).visible and node != node.get_tree().root:
		var text := (node as AcceptDialog).dialog_text if node is AcceptDialog else ""
		for l in node.find_children("*", "Label", true, false):
			if (l as Label).is_visible_in_tree() and (l as Label).text != "":
				text += " | " + (l as Label).text
		printerr("RW BAKE DIALOG: [", (node as Window).title, "] ", text)
	for c in node.get_children():
		_print_dialogs(c)


func _quit(code: int, why: String) -> void:
	if why != "":
		printerr("RW BAKE FAILED: ", why)
	get_tree().quit(code)
"""


def run(cmd, timeout):
    print(">", " ".join(cmd))
    p = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=timeout)
    return p.returncode, p.stdout + p.stderr


def generate(godot, client=CLIENT):
    code, out = run([godot, "--headless", "--path", client, "--script", "res://harness/lightmap_scene.gd"], 600)
    print(out.strip().splitlines()[-1] if out.strip() else "")
    if code != 0:
        sys.exit("scene generation failed (exit %d)\n%s" % (code, out[-2000:]))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--godot", default=shutil.which("godot") or "godot", help="Godot 4.7.2 editor exe (not the console exe)")
    args = ap.parse_args()
    generate(args.godot)
    tmp = tempfile.mkdtemp(prefix="rw-lightmap-bake-")
    try:
        copy = os.path.join(tmp, "client")
        shutil.copytree(CLIENT, copy)
        for name in os.listdir(os.path.join(copy, LM_DIR)):
            if name.startswith(BASE) and not name.endswith(".tscn"):
                os.remove(os.path.join(copy, LM_DIR, name))  # bake fresh, never on top of the old data
        generate(args.godot, copy)  # the copy's scene must not point at the data just removed, or the editor will not open it
        os.makedirs(os.path.join(copy, PLUGIN_DIR))
        with open(os.path.join(copy, PLUGIN_DIR, "plugin.cfg"), "w", encoding="utf-8", newline="\n") as f:
            f.write(PLUGIN_CFG)
        with open(os.path.join(copy, PLUGIN_DIR, "plugin.gd"), "w", encoding="utf-8", newline="\n") as f:
            f.write(PLUGIN_GD)
        with open(os.path.join(copy, "project.godot"), "a", encoding="utf-8", newline="\n") as f:
            f.write('\n[editor_plugins]\n\nenabled=PackedStringArray("res://%s/plugin.cfg")\n' % PLUGIN_DIR.replace(os.sep, "/"))
        code, out = run([args.godot, "--editor", "--path", copy], 1800)
        for line in out.splitlines():
            if "RW BAKE" in line:
                print(line)
        if code != 0 or "RW BAKE: saved" not in out:
            sys.exit("bake failed (exit %d)\n%s" % (code, out[-3000:]))
        made = sorted(n for n in os.listdir(os.path.join(copy, LM_DIR))
                      if n.startswith(BASE) and (n.endswith(".lmbake") or ".exr" in n))
        if not any(n.endswith(".lmbake") for n in made) or not any(n.endswith(".exr") for n in made):
            sys.exit("bake output missing: %s" % made)
        for n in os.listdir(os.path.join(CLIENT, LM_DIR)):
            if n.startswith(BASE) and not n.endswith(".tscn"):
                os.remove(os.path.join(CLIENT, LM_DIR, n))
        for n in made:
            shutil.copyfile(os.path.join(copy, LM_DIR, n), os.path.join(CLIENT, LM_DIR, n))
            print("copied", n, os.path.getsize(os.path.join(CLIENT, LM_DIR, n)), "bytes")
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    code, out = run([args.godot, "--headless", "--path", CLIENT, "--import"], 900)
    if code != 0:
        sys.exit("import of the bake failed (exit %d)\n%s" % (code, out[-2000:]))
    generate(args.godot)
    print("baked: rerun the look audit (harness/look_audit.gd) and commit levels/l1_home_base/lightmap/")


if __name__ == "__main__":
    main()
