"""Builds the modular room kit (Phase 5, UNI-2952) headless in Blender and exports one .glb per piece.

Run:  blender --background --python tools/build_room_kit.py -- <out dir>
Every piece is modelled from primitives here, so its source is this script and its licence is the project's own.
Grid: 2 m modules, 3 m wall height. Origin of every piece sits at floor level, centred on its footprint.
Writes <out dir>/kit-manifest.json (name, size, triangle count, sha256 of the file) for the asset log and the budget check.
UVs: every face is projected along its dominant axis in WORLD METRES (1 UV unit = 1 m), so a material's uv1_scale is
simply 1 / texture physical size and tiles stay true to scale on every piece.
"""
import bpy
import bmesh
import hashlib
import json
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


def uv_metres(obj):
    """Box-project UVs in world metres: a face facing +-Z gets (x, y), +-Y gets (x, z), +-X gets (y, z)."""
    bm = bmesh.new()
    bm.from_mesh(obj.data)
    uv = bm.loops.layers.uv.verify()
    for face in bm.faces:
        n = face.normal
        ax = max(range(3), key=lambda i: abs(n[i]))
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
}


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
