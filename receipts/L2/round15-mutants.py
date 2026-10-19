"""Switches off each round 7 to 13 check in turn, runs the tests or the audit, restores each file byte for byte.
A mutant is caught when the run fails (gdUnit exit != 0, or the audit exits 1)."""
import re
import subprocess
import sys

ROOT = r"D:\Restoration World\restoration-world-r0"
sys.path.insert(0, ROOT + r"\tools")
from run_harness import GODOT  # noqa: E402

SR = r"client\ui\screen_read.gd"
CP = r"client\ui\claim_panel.gd"
CS = r"client\levels\l2_claim_site\claim_site.gd"
CA = r"client\harness\claim_audit.gd"
OLD_LIST = ('prop in ["billboard", "no_depth_test", "font_size", "pixel_size", "outline_size", "modulate", '
            '"outline_modulate", "transparency", "visible", "layers", "visibility_range_begin", "visibility_range_end", '
            '"font", "double_sided", "alpha_cut", "texture_filter", "fixed_size", "offset"] and ')
MUTANTS = [
    ("test", SR, "at += Vector2((p as Window).position)", "at += Vector2.ZERO"),
    ("test", SR, "return lw == null or not cw.is_ancestor_of(lw)", "return lw == null"),
    ("test", SR, "elif n is Node2D and paints_2d(n as Node2D):", "elif (n is Sprite2D or n is Polygon2D) and paints_2d(n as Node2D):"),
    ("test", SR, "return EVERYWHERE\n\n\n## True if the item has a script", "return Rect2()\n\n\n## True if the item has a script"),
    ("test", SR, "return r.grow(pg.invert_border) if pg.invert_enabled else r", "return r"),
    ("test", SR, "var r := _bounds(ln.points, Vector2.ZERO).grow(hw * reach)", "var r := Rect2()"),
    ("test", SR, "var hw := ln.width / 2.0 *", "var hw := ln.width *"),
    ("test", SR, "grow(hw * reach)", "grow(hw)"),
    ("test", SR, "if cap[0] == Line2D.LINE_CAP_BOX and cap[1] != cap[2]:", "if false:"),
    ("test", SR, "\t\tvar reach := 1.0\n", "\t\tvar reach := sqrt(2.0) if ln.end_cap_mode == Line2D.LINE_CAP_BOX else 1.0\n"),
    ("test", SR, "minf(ln.sharp_limit, 1.5)", "minf(ln.sharp_limit, PI)"),
    ("test", SR, "\tif draws_itself(n):\n\t\treturn true", "\tif false:\n\t\treturn true"),
    ("test", SR, "if canvas_of(c) == canvas_of(l):", "if true:"),
    ("test", SR, "elif entry[0] > own_layer and window_of(c, root) == own_window:", "elif false:"),
    ("test", SR, "side = [a, back, b, maxf(0.0, ln.thickness - c.size.y) + 1.0]", "side = [1.0, 1.0, 1.0, 1.0]"),
    ("test", SR, "side = [a, back, b,", "side = [a, a, b,"),
    ("test", SR, "b, maxf(0.0, ln.thickness - c.size.y) + 1.0]", "b, b]"),
    ("test", SR, "b, maxf(0.0, ln.thickness - c.size.y) + 1.0]", "b, a]"),
    ("test", SR, "side = [back, a,", "side = [back, 1.0,"),
    ("test", SR, "if f.skew != Vector2.ZERO:", "if false:"),
    ("test", SR, "var back := maxf(0.0, -ln.thickness) + 1.0", "var back := 1.0"),
    ("test", SR, "side = [back, a,", "side = [1.0, a,"),
    ("test", SR, "var b := maxf(0.0, maxf(from, to) - length) + 1.0", "var b := maxf(0.0, ln.grow_end) + 1.0"),
    ("test", SR, "var a := maxf(0.0, -minf(from, to)) + 1.0", "var a := maxf(0.0, ln.grow_begin) + 1.0"),
    ("test", SR, "var sx: float = absf(f.skew.x) * (c.size.y + side[1] + side[3]) / 2.0", "var sx: float = 0.0"),
    ("test", SR, "return (sb as StyleBoxTexture).texture != null", "return true"),
    ("test", SR, "return ((f.draw_center and f.bg_color.a > 0.0)", "return (true"),
    ("test", SR, "(detached(c) or drawn_after(c, l))", "drawn_after(c, l)"),
    ("test", SR, "local = local.grow_individual(m[0], m[1], m[2], m[3])", "pass"),
    ("test", SR, "overlaps(paint_rect(c), rect)", "overlaps(screen_rect(c), rect)"),
    ("test", SR, "\t\treturn Rect2(Vector2.ZERO, (c as Control).size)\n", "\t\treturn Rect2(Vector2.ZERO, (c as Control).size).grow(2.0)\n"),
    ("test", SR, "if name == &\"focus\" and not c.has_focus():", "if false:"),
    ("test", SR, "side[i] = maxf(side[i], side[i] + s + off[i])", "side[i] = side[i] + s + off[i]"),
    ("test", SR, " or _draws((c as Label).get_theme_stylebox(\"normal\"))", ""),
    ("test", SR, "not screen_rect(p as Control).encloses(rect)", "not paint_rect(p as Control).encloses(rect)"),
    ("test", SR, "\tif draws_itself(c):\n\t\treturn EVERYWHERE", "\tif false:\n\t\treturn EVERYWHERE"),
    ("test", SR, "\tif draws_itself(c):\n\t\treturn true", "\tif false:\n\t\treturn true"),
    ("test", SR, "if z_of(c) > z_of(l):\n\t\t\t\t\treturn true", "if false:\n\t\t\t\t\treturn true"),
    ("test", SR, " or not c.get_signal_connection_list(\"draw\").is_empty()", ""),
    ("test", SR, "return c.get_script() != null or", "return (c.get_script() != null and c.has_method(\"_draw\")) or"),
    ("test", SR, "reach = maxf(1.0 / cos(minf(ln.sharp_limit, 1.5) / 2.0), ln.sharp_limit)", "reach = 1.0"),
    ("test", SR, "return clampi(z, RenderingServer.CANVAS_ITEM_Z_MIN, RenderingServer.CANVAS_ITEM_Z_MAX)", "return z"),
    ("test", SR, "return cz > lz or (cz == lz and c.is_greater_than(l))", "return c.is_greater_than(l)"),
    ("test", SR, "\"PinJoint2D\", ", ""),
    ("test", SR, "\"NavigationObstacle2D\", \"NavigationLink2D\",", "\"NavigationObstacle2D\", \"TouchScreenButton\", \"NavigationLink2D\","),
    ("test", SR, "return cover.has_area() and cover.intersects(value)", "return cover.intersects(value)"),
    ("test", CS, " or label.material_overlay != null", ""),
    ("test", SR, "return Rect2(a.offset - (size / 2.0 if a.centered else Vector2.ZERO), size)", "return Rect2()"),
    ("test", SR, "return _flat(m.get_aabb()) if m != null else Rect2()", "return Rect2()"),
    ("test", CP, " or RWScreenRead.clipped(l):", ":"),
    ("test", CP, "if (l.visibility_layer & l.get_viewport().canvas_cull_mask) == 0:", "if false:"),
    ("test", CP, "if l.get_visible_line_count() < l.get_line_count():", "if false:"),
    ("test", CP, "if l.autowrap_mode == TextServer.AUTOWRAP_OFF and _text_width(l) > l.size.x:", "if false:"),
    ("test", CS, "return (label.layers & cam.cull_mask) == 0 or", "return false and (label.layers & cam.cull_mask) == 0 or"),
    ("test", CS, "or label.cast_shadow == GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY", "or false"),
    ("test", CS, "or label.visibility_range_end != 0.0", "or false"),
    ("test", CS, "or label.custom_aabb != AABB()", "or false"),
    ("test", CS, "or label.material_override != null", "or false"),
    ("audit", CA, "if p[\"usage\"] & PROPERTY_USAGE_STORAGE and ", "if p[\"usage\"] & PROPERTY_USAGE_STORAGE and " + OLD_LIST),
    ("audit", CA, "if mi.cast_shadow == GeometryInstance3D.SHADOW_CASTING_SETTING_SHADOWS_ONLY or mi.custom_aabb != AABB():", "if false:"),
]


def run(kind):
    if kind == "test":
        args = [GODOT, "--headless", "--path", ROOT + r"\client", "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd",
                "--ignoreHeadlessMode", "-a", "res://tests/test_l2_claim.gd"]
    else:
        args = [GODOT, "--headless", "--path", ROOT + r"\client", "--script", "res://harness/claim_audit.gd", "--", "--control"]
    try:
        r = subprocess.run(args, capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=240)
    except subprocess.TimeoutExpired:
        return None, "timeout (parse error at the debugger prompt?)"
    out = re.sub(r"\x1b\[[0-9;]*m", "", r.stdout + r.stderr)
    if kind == "test":
        lines = [l.strip() for l in out.splitlines() if "Overall Summary" in l]
        return r.returncode, lines[-1] if lines else "no summary"
    missed = [l.strip() for l in out.splitlines() if "control not caught" in l]
    return r.returncode, "; ".join(missed) or "no control reported missed"


caught = 0
for kind, rel, old, new in MUTANTS:
    path = ROOT + "\\" + rel
    original = open(path, "rb").read()
    try:
        text = original.decode("utf-8")
        assert text.count(old) == 1, (rel, old)
        open(path, "wb").write(text.replace(old, new).encode("utf-8"))
        code, info = run(kind)
        ok = code not in (0, None)
        caught += ok
        print(f"{'CAUGHT' if ok else 'MISSED'} {kind} {rel.split(chr(92))[-1]}: {old[:70]!r} -> exit {code}; {info}")
    finally:
        open(path, "wb").write(original)
        assert open(path, "rb").read() == original
print(f"{caught} of {len(MUTANTS)} mutants caught; all files restored")
