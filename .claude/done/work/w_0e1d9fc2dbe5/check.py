"""Done-contract recipes for rw/mobile-lightmap (contract w_0e1d9fc2dbe5; committed beside it, so an edit shows in git). Each subcommand exits 0 only when its criterion holds."""
import hashlib, json, os, re, shutil, subprocess, sys, tempfile

WT = r"D:\Restoration World\rw-mobile-lightmap"
CLIENT = os.path.join(WT, "client")
BASE = "8ea83bb"  # rw/mobile-profile tip this branch is rebased on (full readable-property state dump, on origin/main 445702c)
HERE = os.path.join(os.path.expanduser("~"), ".cache", "rw-mobile-lightmap-check")  # scratch outputs (helper scripts, frames); never inside the repository; not tied to one session
os.makedirs(HERE, exist_ok=True)
GODOT = r"C:\Users\Disaster Recovery 4\AppData\Local\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.7.2-stable_win64_console.exe"
GIT = r"C:\Program Files\Git\cmd\git.exe"

EVIDENCE = os.path.join(HERE, "evidence")
LM_DIR = "client/levels/l1_home_base/lightmap"
LM_SCENE = LM_DIR + "/home_base_lightmap.tscn"


def env():
    e = dict(os.environ)
    home = os.path.expanduser("~")
    e.setdefault("APPDATA", os.path.join(home, "AppData", "Roaming"))
    e.setdefault("LOCALAPPDATA", os.path.join(home, "AppData", "Local"))
    return e


def run(cmd, cwd=WT, timeout=900):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=timeout, env=env())
    return p.returncode, p.stdout + p.stderr


def godot(client, *args, timeout=900, headless=True):
    return run([GODOT] + (["--headless"] if headless else []) + ["--path", client, *args], timeout=timeout)


def fail(msg):
    print("FAIL:", msg)
    sys.exit(1)


def git(*args):
    code, out = run([GIT, *args])
    if code != 0:
        fail("git %s: %s" % (" ".join(args), out))
    return out


# C1 -------------------------------------------------------------------------------------------------------------
def audit():
    src = open(os.path.join(CLIENT, "core", "render_profile.gd"), encoding="utf-8").read()
    mob = src[src.index("\tMOBILE: {"):]
    mob = mob[:mob.index("\t},")]
    if '"baked_light": "lightmap"' not in mob:
        fail("mobile profile does not say baked_light lightmap")
    st = open(os.path.join(CLIENT, "harness", "expected", "render_state_mobile.txt"), encoding="utf-8").read().splitlines()
    nodes = [l.split(" ")[1] for l in st if l.startswith("node ") and l.endswith(" LightmapGI")]
    if len(nodes) != 1:
        fail("render_state_mobile.txt lists %d LightmapGI nodes, needs exactly 1" % len(nodes))
    data = [l for l in st if l.startswith(nodes[0] + " .light_data=R")]
    if len(data) != 1:
        fail("render_state_mobile.txt: the LightmapGI has no light_data resource")
    label = data[0].split("=", 1)[1]
    head = [l for l in st if l.startswith("resource %s " % label)]
    if len(head) != 1 or not head[0].startswith('resource %s LightmapGIData "res://levels/l1_home_base/lightmap/home_base_lightmap.lmbake" file=' % label):
        fail("render_state_mobile.txt: the LightmapGI light data is not the committed .lmbake: %r" % head)
    print("mobile state dump:", nodes[0], "light_data", head[0])
    desk = open(os.path.join(CLIENT, "harness", "expected", "render_state_desktop.txt"), encoding="utf-8").read()
    if "LightmapGI" in desk:
        fail("render_state_desktop.txt lists a LightmapGI")
    code, out = godot(CLIENT, "--script", "res://harness/look_audit.gd", "--", "--control")
    print(out[-1500:])
    if code != 0 or "LOOK AUDIT: PASS" not in out:
        fail("look audit exit %d" % code)
    for need in ["control mobile / lightmap data removed: caught", "control mobile / lightmap user missing: caught",
                 "control mobile / lightmap textures removed: caught", "control mobile / baked scene stale: caught",
                 "control mobile / no lightmap scene: caught", "control mobile / lightmap data not the committed file: caught",
                 "control mobile / lightmap user outside the home base: caught", "control mobile / no LightmapGI attached: caught",
                 "control mobile / two LightmapGI attached: caught", "control desktop / a LightmapGI added: caught",
                 "control mobile / lightmap mesh source changed: caught", "control mobile / lightmap mesh texel changed: caught"]:
        if need not in out:
            fail("missing control line: " + need)
    print("C1 PASS")


# C2 -------------------------------------------------------------------------------------------------------------
def plant():
    tmp = tempfile.mkdtemp(prefix="rwlm-plant-")
    try:
        c = os.path.join(tmp, "client")
        shutil.copytree(CLIENT, c)
        def audit_copy():
            return godot(c, "--script", "res://harness/look_audit.gd")
        code, out = audit_copy()
        if code != 0:
            fail("positive control: unmodified copy failed (exit %d)\n%s" % (code, out[-1500:]))
        print("unmodified copy: PASS")
        scene = os.path.join(tmp, LM_SCENE.replace("/", os.sep))
        lm = os.path.join(tmp, LM_DIR.replace("/", os.sep))
        hb = os.path.join(c, "levels", "l1_home_base", "home_base.gd")
        rp = os.path.join(c, "core", "render_profile.gd")

        def edit(path, old, new):
            t = open(path, encoding="utf-8").read()
            if old not in t:
                fail("plant anchor missing in %s: %r" % (path, old))
            open(path, "w", encoding="utf-8", newline="\n").write(t.replace(old, new, 1))

        def drop_line(path, pattern):
            t = open(path, encoding="utf-8").read().split("\n")
            kept = [l for l in t if not re.search(pattern, l)]
            if len(kept) == len(t):
                fail("plant anchor missing in %s: %s" % (path, pattern))
            open(path, "w", encoding="utf-8", newline="\n").write("\n".join(kept))

        def lmbake():
            names = [n for n in os.listdir(lm) if n.endswith(".lmbake")]
            if len(names) != 1:
                fail("expected one .lmbake in %s, found %s" % (lm, names))
            return os.path.join(lm, names[0])

        plants = [
            ("light_data line removed from the baked scene", lambda: drop_line(scene, r"^light_data = "), "no light data"),
            (".lmbake file deleted", lambda: os.remove(lmbake()), "no light data"),
            ("a wall moved in home_base.gd", lambda: edit(hb, '["wall_2.glb", 1, 0, 0]', '["wall_2.glb", 1, 0.5, 0]'), "stale"),
            ("mobile profile set to no baked light", lambda: edit(rp, '"baked_light": "lightmap"', '"baked_light": "none"'), "no baked light"),
        ]
        for name, do, expect in plants:
            snap = os.path.join(tmp, "snap")
            shutil.copytree(c, snap)
            do()
            code, out = audit_copy()
            shutil.rmtree(c)
            os.rename(snap, c)
            if code == 0 or expect not in out:
                fail("plant not caught: %s (exit %d, expected '%s')\n%s" % (name, code, expect, out[-1500:]))
            print("plant caught: %s" % name)
        print("C2 PASS")
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


# C3 -------------------------------------------------------------------------------------------------------------
STATS_GD = r'''extends SceneTree
func _init() -> void:
	var scene: PackedScene = load("res://levels/l1_home_base/lightmap/home_base_lightmap.tscn")
	var root := scene.instantiate()
	var lm: LightmapGI = root.find_children("*", "LightmapGI", true, false)[0]
	var data := lm.light_data
	print("USERS=", data.get_user_count())
	var lo := 1e9
	var hi := -1e9
	var layers := 0
	for tex in data.lightmap_textures:
		var arr := tex as TextureLayered
		for i in arr.get_layers():
			layers += 1
			var img := arr.get_layer_data(i)
			if img == null:
				# A headless (dummy) renderer gives no pixel data; fail at once instead of stopping in a script error.
				printerr("no pixel data for layer ", i, " (run with a renderer, not --headless)")
				root.free()
				quit(1)
				return
			if img.is_compressed():
				img.decompress()
			for y in range(0, img.get_height(), 4):
				for x in range(0, img.get_width(), 4):
					var l := img.get_pixel(x, y).get_luminance()
					lo = minf(lo, l)
					hi = maxf(hi, l)
	print("LAYERS=", layers, " LUM_MIN=", lo, " LUM_MAX=", hi)
	root.free()
	quit(0)
'''


def bake():
    tracked = git("ls-files", "--", LM_DIR).split()
    print("tracked:", tracked)
    lmb = [f for f in tracked if f.endswith(".lmbake")]
    tex = [f for f in tracked if f.endswith(".exr") and not f.endswith(".import")]
    if len(lmb) != 1 or not tex or LM_SCENE not in tracked:
        fail("baked scene, one .lmbake and its lightmap texture must be committed")
    if git("status", "--porcelain", "--", LM_DIR).strip():
        fail("lightmap folder has uncommitted changes")
    sizes = {f: os.path.getsize(os.path.join(WT, f)) for f in tracked}
    for f, s in sizes.items():
        print("%10d  %s" % (s, f))
    if sizes[lmb[0]] < 1024:
        fail(".lmbake under 1 KiB")
    total = sum(sizes.values())
    print("total bytes:", total)
    if total > 16 * 1024 * 1024:
        fail("lightmap folder over 16 MiB")
    scene = open(os.path.join(WT, LM_SCENE), encoding="utf-8").read()
    if 'type="LightmapGI"' not in scene or not re.search(r'path="res://levels/l1_home_base/lightmap/[^"]+\.lmbake"', scene):
        fail("scene has no LightmapGI using the committed .lmbake")
    p = os.path.join(HERE, "stats_lm.gd")
    open(p, "w", encoding="utf-8").write(STATS_GD)
    # Not headless: the dummy renderer of --headless gives no pixel data for the lightmap layers.
    code, out = godot(CLIENT, "--script", p, timeout=300, headless=False)
    print(out[-400:])
    m = re.search(r"USERS=(\d+)", out)
    s = re.search(r"LAYERS=(\d+) LUM_MIN=([\d.e+-]+) LUM_MAX=([\d.e+-]+)", out)
    if code != 0 or not m or not s:
        fail("could not read the bake")
    if int(m.group(1)) < 50 or int(s.group(1)) < 1 or float(s.group(3)) - float(s.group(2)) < 0.05:
        fail("bake looks empty or flat")
    print("C3 PASS")


# C4 -------------------------------------------------------------------------------------------------------------
DUMP_GD = r'''extends SceneTree
func _line(n: Node, out: PackedStringArray) -> void:
	var s := "%s %s" % [String(n.get_path()), n.get_class()]
	if n is Node3D:
		var t := (n as Node3D).transform
		s += " vis=%s t=%s" % [(n as Node3D).visible, str(t).replace(" ", "")]
		if n.has_meta("kind"):
			s += " kind=" + String(n.get_meta("kind"))
	if n is MeshInstance3D:
		var mi := n as MeshInstance3D
		s += " mesh=" + (mi.mesh.resource_path if mi.mesh else "<none>")
		for i in mi.get_surface_override_material_count():
			var m := mi.get_surface_override_material(i)
			s += " m%d=%s" % [i, m.resource_path if m else "<none>"]
		s += " gi=%d" % mi.gi_mode
	if n is Light3D:
		var l := n as Light3D
		s += " col=%s e=%s sh=%s ang=%s bake=%d" % [l.light_color, l.light_energy, l.shadow_enabled, l.get_param(Light3D.PARAM_SIZE), l.light_bake_mode]
	if n is WorldEnvironment:
		s += " env=" + (n as WorldEnvironment).environment.resource_path
	if n is ReflectionProbe:
		s += " probe=%s %s" % [(n as ReflectionProbe).size, (n as ReflectionProbe).interior]
	out.append(s)
	for c in n.get_children():
		_line(c, out)
func _init() -> void:
	var hb: Node = (load("res://levels/l1_home_base/home_base.tscn") as PackedScene).instantiate()
	root.add_child(hb)
	for i in 4:
		await process_frame
	var out := PackedStringArray()
	out.append("renderer=%s msaa=%d" % [RenderingServer.get_current_rendering_method(), root.msaa_3d])
	_line(hb, out)
	var f := FileAccess.open(OS.get_cmdline_user_args()[0], FileAccess.WRITE)
	f.store_string("\n".join(out))
	f.close()
	quit(0)
'''


def desktop():
    code, out = run([GIT, "diff", "--quiet", "origin/main", "HEAD", "--", "client/assets/environment/training_room_env.tres"])
    if code != 0:
        fail("training_room_env.tres differs from origin/main")
    def desk_block(text):
        return text[text.index("\tDESKTOP: {"):text.index("\tMOBILE: {")]
    base_rp = git("show", BASE + ":client/core/render_profile.gd")
    head_rp = open(os.path.join(CLIENT, "core", "render_profile.gd"), encoding="utf-8").read()
    if desk_block(base_rp) != desk_block(head_rp):
        fail("desktop profile entry changed")
    code, out = run([GIT, "diff", "--quiet", BASE, "HEAD", "--", "client/harness/expected/render_state_desktop.txt"])
    if code != 0:
        fail("render_state_desktop.txt differs from " + BASE)
    print("env, desktop profile entry and render_state_desktop.txt: identical")
    tmp = tempfile.mkdtemp(prefix="rwlm-desk-")
    try:
        p = os.path.join(HERE, "dump_tree.gd")
        open(p, "w", encoding="utf-8").write(DUMP_GD)
        base = os.path.join(tmp, "base")
        os.makedirs(base)
        arc = os.path.join(tmp, "base.tar")
        git("archive", "-o", arc, BASE, "client")
        code, out = run(["tar", "-xf", arc, "-C", base])
        if code != 0:
            fail("untar: " + out)
        bc = os.path.join(base, "client")
        godot(bc, "--import", timeout=1500)
        dumps = {}
        for name, cl in (("base", bc), ("head", CLIENT)):
            o = os.path.join(tmp, name + ".txt")
            code, out = godot(cl, "--rendering-method", "forward_plus", "--script", p, "--", o)
            if not os.path.exists(o):
                fail("%s dump not written (exit %d)\n%s" % (name, code, out[-1500:]))
            dumps[name] = open(o, encoding="utf-8").read()
        print("desktop tree lines: base %d, head %d" % (dumps["base"].count("\n") + 1, dumps["head"].count("\n") + 1))
        print("sha256 base", hashlib.sha256(dumps["base"].encode()).hexdigest())
        print("sha256 head", hashlib.sha256(dumps["head"].encode()).hexdigest())
        if "renderer=forward_plus" not in dumps["head"] or dumps["head"].count("MeshInstance3D") < 100:
            fail("desktop dump is not a Forward+ home base")
        if dumps["base"] != dumps["head"]:
            import difflib
            print("\n".join(list(difflib.unified_diff(dumps["base"].split("\n"), dumps["head"].split("\n"), lineterm=""))[:40]))
            fail("desktop home base tree differs from the base commit")
        print("C4 PASS")
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


# C5 -------------------------------------------------------------------------------------------------------------
def suite():
    steps = [
        ("import", ["--import"]),
        ("scene audit", ["--script", "res://harness/scene_audit.gd", "--", "--control"]),
        ("claim audit", ["--script", "res://harness/claim_audit.gd", "--", "--control"]),
        ("material audit", ["--script", "res://harness/material_audit.gd", "--", "--control"]),
        ("look audit", ["--script", "res://harness/look_audit.gd", "--", "--control"]),
        ("live desktop", ["--script", "res://harness/profile_live_check.gd", "--", "--expect=desktop", "--control", "--rw-service=offline:"]),
        ("live mobile", ["--rendering-method", "mobile", "--script", "res://harness/profile_live_check.gd", "--", "--expect=mobile", "--control", "--rw-service=offline:"]),
        ("ui audit", ["--script", "res://harness/ui_audit.gd", "--", "--control"]),
        ("gdUnit", ["-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd", "--ignoreHeadlessMode", "-a", "res://tests"]),
    ]
    bad = []
    # CI: the live check must refuse the Compatibility renderer as mobile, with exit 1 exactly.
    code, out = godot(CLIENT, "--rendering-method", "gl_compatibility", "--script", "res://harness/profile_live_check.gd",
                      "--", "--expect=mobile", "--rw-service=offline:", timeout=600)
    print("%-15s exit %d (needs 1)" % ("compat refused", code))
    if code != 1:
        bad.append("compat refused")
    for name, args in steps:
        code, out = godot(CLIENT, *args, timeout=1500)
        print("%-15s exit %d  %s" % (name, code, out.strip().split("\n")[-1][:160]))
        if code != 0:
            bad.append(name)
            print(out[-2000:])
    for tool in ("check_kit.py", "check_staff_framework.py", "check_render_writes.py"):
        code, out = run([sys.executable, os.path.join(WT, "tools", tool), "--control"])
        print("%-15s exit %d  %s" % (tool, code, out.strip().split("\n")[-1][:160]))
        if code != 0:
            bad.append(tool)
            print(out[-2000:])
    if bad:
        fail("failed: " + ", ".join(bad))
    print("C5 PASS")


# C6 -------------------------------------------------------------------------------------------------------------
COMPARE_GD = r'''extends SceneTree
func _mean(img: Image) -> float:
	var s := 0.0
	var n := 0
	for y in range(0, img.get_height(), 2):
		for x in range(0, img.get_width(), 2):
			s += img.get_pixel(x, y).get_luminance()
			n += 1
	return s / n
func _init() -> void:
	var dir: String = OS.get_cmdline_user_args()[0]
	for view in ["office-eye", "wide"]:
		var a := Image.load_from_file(dir.path_join("mobile-%s-standin.png" % view))
		var b := Image.load_from_file(dir.path_join("mobile-%s-lightmap.png" % view))
		var ma := _mean(a)
		var mb := _mean(b)
		var d := 0.0
		var n := 0
		for y in range(0, a.get_height(), 2):
			for x in range(0, a.get_width(), 2):
				d += absf(a.get_pixel(x, y).get_luminance() - b.get_pixel(x, y).get_luminance())
				n += 1
		d /= n
		var ok := ma > 0.03 and ma < 0.97 and mb > 0.03 and mb < 0.97 and d > 0.005
		if view == "office-eye" and mb < 0.30:
			ok = false  # the baked office must not be dark (founder, 14 Nov 2026; daylight-only bake was 0.21)
		print("%s: mean luminance stand-in %.4f lightmap %.4f, mean abs difference %.4f %s" % [view, ma, mb, d, "COMPARE OK" if ok else "COMPARE BAD"])
	quit(0)
'''


def frame():
    os.makedirs(EVIDENCE, exist_ok=True)
    stats = {}
    for world in ("code", "baked"):
        for view in ("office-eye", "wide"):
            d = tempfile.mkdtemp(prefix="rwlm-frame-")
            code, out = godot(CLIENT, "--rendering-method", "mobile", "--write-movie", os.path.join(d, "f.png"),
                              "--fixed-fps", "30", "--quit-after", "40", "--script", "res://harness/home_frames.gd",
                              "--", "--view=" + view, "--world=" + world, timeout=600, headless=False)
            pngs = sorted(n for n in os.listdir(d) if n.endswith(".png"))
            info = re.search(r"HOME FRAMES: (.*)", out)
            if not pngs or not info:
                fail("%s/%s: no frame (exit %d)\n%s" % (world, view, code, out[-1500:]))
            dst = os.path.join(EVIDENCE, "mobile-%s-%s.png" % (view, "standin" if world == "code" else "lightmap"))
            shutil.copyfile(os.path.join(d, pngs[-1]), dst)
            shutil.rmtree(d, ignore_errors=True)
            print(world, view, info.group(1), "->", dst)
            stats[(world, view)] = json.loads(info.group(1))
    for view in ("office-eye", "wide"):
        a, b = stats[("code", view)], stats[("baked", view)]
        if a["renderer"] != "mobile" or b["renderer"] != "mobile":
            fail("a frame was not drawn by the Mobile renderer")
        if a["lightmap_users"] != 0 or b["lightmap_users"] < 50:
            fail("stand-in frame has a lightmap, or the baked frame has none")
    p = os.path.join(HERE, "compare_frames.gd")
    open(p, "w", encoding="utf-8").write(COMPARE_GD)
    code, out = godot(CLIENT, "--script", p, "--", EVIDENCE)
    print(out[-800:])
    if code != 0 or out.count("COMPARE OK") != 2:
        fail("frame compare failed")
    print("C6 PASS")


# C7 -------------------------------------------------------------------------------------------------------------
def plan():
    t = open(os.path.join(WT, "docs", "PLAN.md"), encoding="utf-8").read()
    for need in ["LightmapGI", "home_base_lightmap.tscn", "Bake Lightmaps", "lightmap_scene.gd"]:
        if need not in t:
            fail("PLAN.md does not mention " + need)
    rp = open(os.path.join(CLIENT, "core", "render_profile.gd"), encoding="utf-8").read()
    if "STANDIN_REASON" in rp or "stand-in" in rp:
        fail("render_profile.gd still describes the stand-in")
    print("C7 PASS")


EMOJI = re.compile("[\U0001F300-\U0001FAFF\U00002600-\U000027BF\U0001F000-\U0001F2FF\U0000FE0F]")


def noemoji():
    files = [f for f in git("diff", "--name-only", BASE, "HEAD").split() if not f.startswith(".claude/done")]
    bad = []
    for f in files:
        p = os.path.join(WT, f)
        if not os.path.exists(p) or f.endswith((".lmbake", ".exr", ".res", ".png")):
            continue
        try:
            if EMOJI.search(open(p, encoding="utf-8").read()):
                bad.append(f)
        except UnicodeDecodeError:
            pass
    print("checked %d changed files" % len(files))
    if bad:
        fail("emoji in " + ", ".join(bad))
    print("C8 PASS")


# C9 -------------------------------------------------------------------------------------------------------------
WSL = r"C:\Windows\System32\wsl.exe"


def linux():
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")  # mirror output is UTF-8; a cp1252 console would crash on it
    head = git("rev-parse", "HEAD").strip()
    base = git("rev-parse", BASE).strip()
    code, out = run([GIT, "status", "--porcelain"])
    if out.strip():
        fail("the tree is not clean; C9 checks a commit, not a working tree")
    bundle = os.path.join(HERE, "c9-%s.bundle" % head[:12])
    git("bundle", "create", bundle, "HEAD", BASE)
    drive, rest = os.path.splitdrive(os.path.abspath(bundle))
    lin = "/mnt/" + drive[0].lower() + rest.replace("\\", "/")
    here = os.path.dirname(os.path.abspath(__file__))
    d2, r2 = os.path.splitdrive(here)
    script = "/mnt/" + d2[0].lower() + r2.replace("\\", "/") + "/linux_ci.sh"
    code, out = run([WSL, "-d", "Ubuntu", "--", "bash", script, lin, head, base], timeout=3300)
    print(out[-6000:])
    want = "CI_MIRROR_PASS head=%s" % head
    if code != 0 or want not in out or " fails=0 " not in out:
        fail("Linux CI mirror did not pass on %s (exit %d)" % (head, code))
    print("C9 PASS")


if __name__ == "__main__":
    {"audit": audit, "plant": plant, "bake": bake, "desktop": desktop, "suite": suite, "frame": frame, "plan": plan,
     "noemoji": noemoji, "linux": linux}[sys.argv[1]]()
