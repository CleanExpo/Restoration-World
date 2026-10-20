"""Builds the modular room kit (Phase 5, UNI-2952) headless in Blender and exports one .glb per piece.

Run:  blender --background --python tools/build_room_kit.py -- <out dir>
Every piece is modelled from primitives here, so its source is this script and its licence is the project's own.
Grid: 2 m modules, 3 m wall height. Origin of every piece sits at floor level, centred on its footprint.
Writes <out dir>/kit-manifest.json (name, size, triangle count, sha256 of the file) for the asset log and the budget check.
UVs: every face is projected along its dominant axis (a sloped face onto its own plane) in WORLD METRES (1 UV unit =
1 m), so a material's uv1_scale is simply 1 / texture physical size and tiles stay true to scale on every piece.
"""
import bpy
import bmesh
import hashlib
import json
import math
import os
import sys

OUT = os.path.abspath(sys.argv[sys.argv.index("--") + 1]) if "--" in sys.argv else os.path.abspath("kit")
MODULE, HEIGHT, THICK = 2.0, 3.0, 0.15


def clear():
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete()


def box(name, size, center):
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= size[0]
        v.co.y *= size[1]
        v.co.z *= size[2]
        v.co += __import__("mathutils").Vector(center)
    mesh = bpy.data.meshes.new(name)
    bm.to_mesh(mesh)
    bm.free()
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.collection.objects.link(obj)
    return obj


def shaped(name, place):
    """A box whose unit-cube corner (x, y, z), each in 0..1, is put at place(x, y, z): for parts that are not upright.
    Face normals are worked out again afterwards, since a mirrored placement turns the faces inside out."""
    obj = box(name, (1, 1, 1), (0.5, 0.5, 0.5))
    for v in obj.data.vertices:
        v.co = place(v.co.x, v.co.y, v.co.z)
    outward(obj)
    return obj


def prism(name, outline, depth):
    """An upright slab: the (x, z) outline, a convex polygon, extruded depth metres along y, centred on y = 0."""
    bm = bmesh.new()
    front = [bm.verts.new((x, -depth / 2, z)) for x, z in outline]
    back = [bm.verts.new((x, depth / 2, z)) for x, z in outline]
    bm.faces.new(front)
    bm.faces.new(list(reversed(back)))
    for i in range(len(outline)):
        j = (i + 1) % len(outline)
        bm.faces.new((front[i], front[j], back[j], back[i]))
    mesh = bpy.data.meshes.new(name)
    bm.to_mesh(mesh)
    bm.free()
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.collection.objects.link(obj)
    outward(obj)
    return obj


def outward(obj):
    bm = bmesh.new()
    bm.from_mesh(obj.data)
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    bm.to_mesh(obj.data)
    bm.free()


def material(obj, name):
    """Names the part's surface: the glTF material name, which Godot keeps as the mesh surface name."""
    mat = bpy.data.materials.get(name) or bpy.data.materials.new(name)
    obj.data.materials.append(mat)
    return obj


def uv_metres(obj):
    """Box-project UVs in world metres: a face facing +-Z gets (x, y), +-Y gets (x, z), +-X gets (y, z). A sloped face
    (a roof) is projected onto its own plane, along its level edge and down its slope, so lengths stay true there too."""
    Vector = __import__("mathutils").Vector
    bm = bmesh.new()
    bm.from_mesh(obj.data)
    uv = bm.loops.layers.uv.verify()
    for face in bm.faces:
        n = face.normal
        ax = max(range(3), key=lambda i: abs(n[i]))
        if abs(n[ax]) < 0.999:
            across = Vector((0, 0, 1)).cross(n).normalized()
            down = n.cross(across)
            for loop in face.loops:
                loop[uv].uv = (loop.vert.co.dot(across), loop.vert.co.dot(down))
            continue
        for loop in face.loops:
            co = loop.vert.co
            if ax == 2:
                loop[uv].uv = (co.x, co.y)
            elif ax == 1:
                loop[uv].uv = (co.x, co.z)
            else:
                loop[uv].uv = (co.y, co.z)
    bm.to_mesh(obj.data)
    bm.free()


def join(name, parts):
    bpy.ops.object.select_all(action="DESELECT")
    for p in parts:
        p.select_set(True)
    bpy.context.view_layer.objects.active = parts[0]
    bpy.ops.object.join()
    obj = bpy.context.active_object
    obj.name = name
    return obj


PIECES = {
    "floor_2x2": lambda: [box("floor", (MODULE, MODULE, THICK), (0, 0, -THICK / 2))],
    "ceiling_2x2": lambda: [box("ceiling", (MODULE, MODULE, THICK), (0, 0, HEIGHT + THICK / 2))],
    "wall_2": lambda: [box("wall", (MODULE, THICK, HEIGHT), (0, 0, HEIGHT / 2))],
    "wall_door_2": lambda: [
        box("jamb_l", (0.5, THICK, HEIGHT), (-0.75, 0, HEIGHT / 2)),
        box("jamb_r", (0.5, THICK, HEIGHT), (0.75, 0, HEIGHT / 2)),
        box("lintel", (1.0, THICK, HEIGHT - 2.1), (0, 0, 2.1 + (HEIGHT - 2.1) / 2)),
    ],
    "corner_post": lambda: [box("post", (THICK * 2, THICK * 2, HEIGHT), (0, 0, HEIGHT / 2))],
    # Demo slice item 2b part 2. A wall with a 1.6 m x 1.8 m window opening (sill 0.6 m, head 2.4 m), and the window
    # that fills it: a black frame with a centre mullion ("frame") round one clear pane ("glass").
    "wall_window_2": lambda: [
        box("jamb_l", (0.2, THICK, HEIGHT), (-0.9, 0, HEIGHT / 2)),
        box("jamb_r", (0.2, THICK, HEIGHT), (0.9, 0, HEIGHT / 2)),
        box("sill", (1.6, THICK, 0.6), (0, 0, 0.3)),
        box("head", (1.6, THICK, HEIGHT - 2.4), (0, 0, 2.4 + (HEIGHT - 2.4) / 2)),
    ],
    "window_2": lambda: [
        material(box("frame_l", (0.05, 0.06, 1.8), (-0.775, 0, 1.5)), "frame"),
        material(box("frame_r", (0.05, 0.06, 1.8), (0.775, 0, 1.5)), "frame"),
        material(box("frame_b", (1.5, 0.06, 0.05), (0, 0, 0.625)), "frame"),
        material(box("frame_t", (1.5, 0.06, 0.05), (0, 0, 2.375)), "frame"),
        material(box("mullion", (0.04, 0.06, 1.7), (0, 0, 1.5)), "frame"),
        material(box("pane", (1.5, 0.008, 1.7), (0, 0, 1.5)), "glass"),
    ],
    # A 20 degree gable roof over a house 6 m wide (walls on x = -3 and +3 from the ridge), one 2 m module along the
    # ridge: two sloped sheets from the ridge out 3.5 m (0.425 m of eave past the outer wall face), and a ridge cap.
    "roof_gable_2": lambda: [
        shaped("sheet_r", lambda x, y, z: roof_point(1, x, y, z)),
        shaped("sheet_l", lambda x, y, z: roof_point(-1, x, y, z)),
        box("ridge_cap", (0.3, MODULE, 0.06), (0, 0, ROOF_RIDGE + 0.06)),
    ],
    # The wall under each end of the gable: from the wall top up to the underside of the roof.
    # Ground round a site: 200 m square, its top 0.1 m below floor level, so a yard slab stands on it as a concrete pad.
    "ground_200": lambda: [box("ground", (200.0, 200.0, 0.1), (0, 0, -0.15))],
    "gable_end_6": lambda: [prism("gable", [(-ROOF_WALL, HEIGHT), (ROOF_WALL, HEIGHT), (ROOF_WALL, ROOF_SEAT),
                                            (0, ROOF_RIDGE), (-ROOF_WALL, ROOF_SEAT)], THICK)],
}
ROOF_PITCH = math.radians(20)
ROOF_RUN = 3.5                    # ridge to eave, horizontal
ROOF_WALL = 3.0 + THICK / 2       # ridge to the outer wall face, horizontal
ROOF_SEAT = HEIGHT + THICK        # the roof's underside sits on the ceiling at the outer wall face
ROOF_RIDGE = ROOF_SEAT + ROOF_WALL * math.tan(ROOF_PITCH)
ROOF_SHEET = 0.05


def roof_point(side, run, along, through):
    """A point of one roof sheet. side +1 or -1 picks the slope; run 0..1 goes from the ridge to the eave, along 0..1 down
    the module, through 0..1 from the underside to the top face (normal to the sheet)."""
    x = side * run * ROOF_RUN
    under = ROOF_RIDGE - run * ROOF_RUN * math.tan(ROOF_PITCH)
    return (x + side * math.sin(ROOF_PITCH) * through * ROOF_SHEET, (along - 0.5) * MODULE,
            under + math.cos(ROOF_PITCH) * through * ROOF_SHEET)


def main():
    os.makedirs(OUT, exist_ok=True)
    manifest = []
    for name, build in PIECES.items():
        clear()
        obj = join(name, build())
        bpy.context.view_layer.objects.active = obj
        bpy.ops.object.mode_set(mode="EDIT")
        bpy.ops.mesh.select_all(action="SELECT")
        bpy.ops.mesh.remove_doubles()
        bpy.ops.mesh.quads_convert_to_tris()
        bpy.ops.object.mode_set(mode="OBJECT")
        uv_metres(obj)
        path = os.path.join(OUT, name + ".glb")
        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=False)
        with open(path, "rb") as f:
            digest = hashlib.sha256(f.read()).hexdigest()
        manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons), "dimensions_m": [round(d, 3) for d in obj.dimensions],
                         "sha256": digest, "source": "tools/build_room_kit.py (modelled from primitives, UVs in world metres)", "licence": "project-owned, no third-party content"})
    with open(os.path.join(OUT, "kit-manifest.json"), "w", encoding="utf-8") as f:
        json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
    print("KIT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")


main()
