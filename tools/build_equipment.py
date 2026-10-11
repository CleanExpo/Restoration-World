"""Builds the core training-equipment props (Phase 5, UNI-2952) headless in Blender, one .glb each.

Run:  blender --background --python tools/build_equipment.py -- <out dir>
Simple low-poly stand-ins modelled from primitives in this script (source: this script, licence: project-owned).
Origin sits at floor level, centred. Writes <out dir>/equipment-manifest.json.
"""
import bpy
import bmesh
import hashlib
import json
import math
import os
import sys
from mathutils import Matrix, Vector

OUT = os.path.abspath(sys.argv[sys.argv.index("--") + 1]) if "--" in sys.argv else os.path.abspath("equipment")


def clear():
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete()


def make(name, build):
    bm = bmesh.new()
    build(bm)
    mesh = bpy.data.meshes.new(name)
    bm.to_mesh(mesh)
    bm.free()
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.collection.objects.link(obj)
    return obj


def box(bm, size, center):
    bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))


def cylinder(bm, radius, depth, center, segments=12):
    bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
                          matrix=Matrix.Translation(center))


def air_mover(bm):  # snail-shell blower on the floor
    cylinder(bm, 0.22, 0.30, Vector((0, 0, 0.25)))
    box(bm, (0.30, 0.20, 0.18), Vector((0.25, 0, 0.18)))
    box(bm, (0.08, 0.40, 0.05), Vector((0, 0, 0.025)))


def dehumidifier(bm):  # upright box with a top handle
    box(bm, (0.40, 0.30, 0.65), Vector((0, 0, 0.325)))
    box(bm, (0.25, 0.04, 0.04), Vector((0, 0, 0.69)))


def moisture_meter(bm):  # hand-held meter lying flat
    box(bm, (0.07, 0.16, 0.025), Vector((0, 0, 0.0125)))
    box(bm, (0.01, 0.01, 0.06), Vector((0.015, 0.085, 0.03)))
    box(bm, (0.01, 0.01, 0.06), Vector((-0.015, 0.085, 0.03)))


PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}


def main():
    os.makedirs(OUT, exist_ok=True)
    manifest = []
    for name, build in PIECES.items():
        clear()
        obj = make(name, build)
        bpy.context.view_layer.objects.active = obj
        obj.select_set(True)
        bpy.ops.object.mode_set(mode="EDIT")
        bpy.ops.mesh.select_all(action="SELECT")
        bpy.ops.mesh.quads_convert_to_tris()
        bpy.ops.object.mode_set(mode="OBJECT")
        path = os.path.join(OUT, name + ".glb")
        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB")
        with open(path, "rb") as f:
            digest = hashlib.sha256(f.read()).hexdigest()
        manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "sha256": digest,
                         "source": "tools/build_equipment.py (modelled from primitives)", "licence": "project-owned, no third-party content"})
    with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
        json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
    print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")


main()
