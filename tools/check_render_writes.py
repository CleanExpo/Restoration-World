"""Render-write guard for the game code (docs/PLAN.md, "Render profiles").

harness/profile_live_check.gd compares RWRenderState.state_dump (harness/render_state.gd), every readable property of
every node, resource and engine singleton and every project setting, with a committed snapshot. Godot also lets code
change the render where no property shows it: calls straight to the RenderingServer or a RenderingDevice, in-place
vertex buffer updates, and custom drawing (a _draw function, draw_* calls, a resource drawn into a canvas item). This
check refuses those in game code, so the dump stays the whole story. Project settings changed at run time are refused
here too, although the dump now reads them.

Scope: every .gd file under client/, except client/addons (the gdUnit4 test framework), client/tests and
client/harness (checks and tools that never ship in a player build).

The rule is an allow-list, not a list of bad calls:
  - RenderingServer may be named only as RenderingServer.<name> with <name> in RENDERING_SERVER_READS, and never
    assigned (RenderingServer.<name> = ...);
  - ProjectSettings only as ProjectSettings.<name> with <name> in PROJECT_SETTINGS_READS;
  - RenderingDevice, get_rendering_device, Engine.get_singleton (which hands out any server by its name) and the
    ArrayMesh in-place updates (surface_update_vertex_region and the other two) may not appear at all;
  - no custom drawing: no _draw, no draw_*( call, no .draw( call, no draw method named in a string, no
    get_canvas_item (DRAW below).
Comments are skipped; text inside strings is checked, so "RenderingServer" passed by name is refused too.

Exit 0 pass, 1 fail. `--control` also runs in-memory planted samples (twelve forbidden, six allowed) and fails unless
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
# Custom drawing: a _draw function, a draw_* call (CanvasItem, Font, TextLine and the rest), a resource's draw() into a
# canvas item, a draw method named in a string, and the canvas item handle those draw into. What they draw is held by
# no property, so the state dump cannot see it. A property that merely starts with draw_ (StyleBoxFlat.draw_center) is
# not a call and passes.
DRAW = re.compile(r"\b_draw\b|\bdraw_[A-Za-z0-9_]+\s*\(|\.\s*draw\s*\(|[\"']_?draw_[A-Za-z0-9_]*[\"']|\bget_canvas_item\b")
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
    for m in DRAW.finditer(code):
        line = code.count("\n", 0, m.start()) + 1
        out.append("%s:%d: custom drawing (%s) is not allowed in game code" % (label, line, m.group(0).strip()))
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
    ("a custom draw function (func _draw)", "func _draw() -> void:\n\tpass\n"),
    ("a CanvasItem draw call (draw_rect)", "draw_rect(Rect2(0, 0, 10, 10), Color.RED)\n"),
    ("a texture drawn into a canvas item", "tex.draw(get_canvas_item(), Vector2.ZERO)\n"),
    ("a draw method called by name", 'call("draw_line", Vector2.ZERO, Vector2.ONE, Color.RED)\n'),
]
CONTROLS_ALLOWED = [
    ("the renderer read", "var m := RenderingServer.get_current_rendering_method()\n"),
    ("a comment naming a write", "# RenderingServer.environment_set_fog is refused here\nvar x := 1\n"),
    ("a constant read", "z = clampi(z, RenderingServer.CANVAS_ITEM_Z_MIN, RenderingServer.CANVAS_ITEM_Z_MAX)\n"),
    ("an allowed name compared", "if RenderingServer.render_loop_enabled == true:\n\tpass\n"),
    ("a StyleBoxFlat property named draw_center", "s.draw_center = false\n"),
    ("a function whose name only contains draw", "func _draws(sb: StyleBox) -> bool:\n\treturn may_draw_over(a, b)\n"),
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
