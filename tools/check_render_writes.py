"""Render-write guard for the game code (docs/PLAN.md, "Render profiles").

harness/profile_live_check.gd compares RWRenderProfile.state_dump, every stored property of every node and resource in
the running scene tree, with a committed snapshot. Godot also lets code change the render below those objects, where
no dump can see it: calls straight to the RenderingServer or a RenderingDevice, project settings changed at run time,
and in-place vertex buffer updates. This check refuses those in game code, so the dump stays the whole story.

Scope: every .gd file under client/, except client/addons (the gdUnit4 test framework), client/tests and
client/harness (checks and tools that never ship in a player build).

The rule is an allow-list, not a list of bad calls:
  - RenderingServer may be named only as RenderingServer.<name> with <name> in RENDERING_SERVER_READS, and never
    assigned (RenderingServer.<name> = ...);
  - ProjectSettings only as ProjectSettings.<name> with <name> in PROJECT_SETTINGS_READS;
  - RenderingDevice, get_rendering_device, Engine.get_singleton (which hands out any server by its name) and the
    ArrayMesh in-place updates (surface_update_vertex_region and the other two) may not appear at all.
Comments are skipped; text inside strings is checked, so "RenderingServer" passed by name is refused too.

Exit 0 pass, 1 fail. `--control` also runs in-memory planted samples (eight forbidden, four allowed) and fails unless
every forbidden one is refused and every allowed one passes.
"""
import os
import re
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "client")
SKIP_DIRS = {"addons", "tests", "harness"}
RENDERING_SERVER_READS = {
    "get_current_rendering_method", "get_current_rendering_driver_name", "get_video_adapter_name",
    "frame_post_draw", "render_loop_enabled", "CANVAS_ITEM_Z_MIN", "CANVAS_ITEM_Z_MAX",
}
PROJECT_SETTINGS_READS = {"get_setting", "has_setting", "globalize_path", "localize_path"}
GATED = {"RenderingServer": RENDERING_SERVER_READS, "ProjectSettings": PROJECT_SETTINGS_READS}
FORBIDDEN = ["RenderingDevice", "get_rendering_device", "get_singleton", "surface_update_vertex_region",
             "surface_update_attribute_region", "surface_update_skin_region"]
WORD = re.compile(r"\b(RenderingServer|ProjectSettings|" + "|".join(FORBIDDEN) + r")\b")
ACCESS = re.compile(r"\s*\.\s*([A-Za-z_][A-Za-z0-9_]*)(\s*=(?!=))?")


def strip_comments(src):
    """The source with every comment blanked (newlines kept, so line numbers hold). Strings are kept."""
    out = []
    i, n = 0, len(src)
    quote = None
    while i < n:
        c = src[i]
        if quote:
            if c == "\\" and i + 1 < n:
                out.append(src[i:i + 2])
                i += 2
                continue
            if src.startswith(quote, i):
                out.append(quote)
                i += len(quote)
                quote = None
                continue
            out.append(c)
            i += 1
            continue
        if c == "#":
            while i < n and src[i] != "\n":
                i += 1
            continue
        if src.startswith('"""', i) or src.startswith("'''", i):
            quote = src[i:i + 3]
            out.append(quote)
            i += 3
            continue
        if c in "\"'":
            quote = c
        out.append(c)
        i += 1
    return "".join(out)


def findings(src, label):
    code = strip_comments(src)
    out = []
    for m in WORD.finditer(code):
        word = m.group(1)
        line = code.count("\n", 0, m.start()) + 1
        if word in GATED:
            a = ACCESS.match(code, m.end())
            if not a:
                out.append("%s:%d: %s named without a member (passed around or by name)" % (label, line, word))
            elif a.group(1) not in GATED[word]:
                out.append("%s:%d: %s.%s is not an allowed read" % (label, line, word, a.group(1)))
            elif a.group(2):
                out.append("%s:%d: %s.%s is assigned" % (label, line, word, a.group(1)))
        else:
            out.append("%s:%d: %s is not allowed in game code" % (label, line, word))
    return out


def game_files():
    files = []
    for dirpath, dirnames, filenames in os.walk(ROOT):
        top = os.path.relpath(dirpath, ROOT).split(os.sep)[0]
        if top != "." and (top in SKIP_DIRS or top.startswith(".")):
            dirnames[:] = []
            continue
        files += [os.path.join(dirpath, f) for f in filenames if f.endswith(".gd")]
    return sorted(files)


CONTROLS_FORBIDDEN = [
    ("a direct RenderingServer write", "RenderingServer.environment_set_fog(env, true, Color.WHITE, 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0)\n"),
    ("RenderingServer passed around", "var rs = RenderingServer\n"),
    ("a server fetched by name", 'Engine.get_singleton("RenderingServer").call("viewport_set_scaling_3d_scale", vp, 0.25)\n'),
    ("a project setting changed", 'ProjectSettings.set_setting("rendering/anti_aliasing/quality/msaa_3d", 0)\n'),
    ("an allowed name assigned", "RenderingServer.render_loop_enabled = false\n"),
    ("a rendering device", "var rd := RenderingServer.create_local_rendering_device()\nvar d: RenderingDevice = rd\n"),
    ("a vertex buffer updated in place", "mesh.surface_update_vertex_region(0, 0, bytes)\n"),
    ("a server named in a string", 'var name := "RenderingServer"\n'),
]
CONTROLS_ALLOWED = [
    ("the renderer read", "var m := RenderingServer.get_current_rendering_method()\n"),
    ("a comment naming a write", "# RenderingServer.environment_set_fog is refused here\nvar x := 1\n"),
    ("a constant read", "z = clampi(z, RenderingServer.CANVAS_ITEM_Z_MIN, RenderingServer.CANVAS_ITEM_Z_MAX)\n"),
    ("an allowed name compared", "if RenderingServer.render_loop_enabled == true:\n\tpass\n"),
]


def main():
    fails = []
    files = game_files()
    for path in files:
        with open(path, encoding="utf-8") as f:
            fails += findings(f.read(), os.path.relpath(path, os.path.join(ROOT, "..")).replace(os.sep, "/"))
    if "--control" in sys.argv:
        caught = 0
        for name, src in CONTROLS_FORBIDDEN:
            if findings(src, "control"):
                caught += 1
                print("  control %s: caught" % name)
            else:
                fails.append("control not caught: %s" % name)
        for name, src in CONTROLS_ALLOWED:
            got = findings(src, "control")
            if got:
                fails.append("allowed sample refused: %s (%s)" % (name, "; ".join(got)))
            else:
                print("  allowed %s: passes" % name)
        print("render-write controls: %d of %d caught, %d allowed samples checked" % (caught, len(CONTROLS_FORBIDDEN), len(CONTROLS_ALLOWED)))
    for f in fails:
        print("FAIL: " + f)
    if fails or not files:
        print("RENDER WRITES: FAIL (%d problems, %d files)" % (len(fails), len(files)))
        return 1
    print("RENDER WRITES: PASS (%d game .gd files)" % len(files))
    return 0


if __name__ == "__main__":
    sys.exit(main())
