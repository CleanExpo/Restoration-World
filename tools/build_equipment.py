"""Builds the core training-equipment props headless in Blender, one .glb each (Phase 5 UNI-2952; real scale since R2).

Run:  blender --background --python tools/build_equipment.py -- <out dir>
Modelled in this script from simple solids (source: this script, licence: project-owned, no third-party content).
R2: each prop is built at the real size of its class (sources in client/assets/equipment/real-dimensions.json, which
this script does not read; tools/check_kit.py compares the built files with it). Every part is a closed solid with its
faces pointing outward, and every triangle carries metre UVs (unfolded flat in its own plane, so each edge is as long in
UV as in metres), the same rule as the room kit.
Axes (Blender, z up): x = width, z = height, -y = the front, which becomes +z in the GLB and in Godot (toward the
owner camera). Origin at floor level, centred. Writes <out dir>/equipment-manifest.json.
R6: every part has a role (ROLES), exported as its Blender material, so each .glb has one primitive per role. Godot names
the surface after the material and home_base.gd paints it by role. Untagged parts are "paint".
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


ROLES = ["paint", "white_paint", "trim", "glass"]


def role(bm, name, make):
    """Runs make() and gives every face it added the role name (the material slot exported for it)."""
    before = set(bm.faces)
    make()
    for f in bm.faces:
        if f not in before:
            f.material_index = ROLES.index(name)


def clear():
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete()


def box(bm, lo, hi, bevel=0.0):
    """Closed box from corner lo to corner hi; bevel > 0 chamfers its edges (one segment, still closed)."""
    size = Vector(hi) - Vector(lo)
    center = (Vector(hi) + Vector(lo)) / 2
    made = bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
    if bevel > 0:
        verts = made["verts"]
        edges = list({e for v in verts for e in v.link_edges})
        bmesh.ops.bevel(bm, geom=verts + edges, offset=bevel, segments=1, affect="EDGES", profile=0.5)


def cylinder(bm, radius, lo, hi, axis, center, segments=20):
    """Closed cylinder along axis ("x", "y" or "z") from lo to hi, centred on the other two coordinates in center."""
    depth = hi - lo
    mid = (lo + hi) / 2
    rot = {"x": Matrix.Rotation(math.pi / 2, 4, "Y"), "y": Matrix.Rotation(math.pi / 2, 4, "X"), "z": Matrix.Identity(4)}[axis]
    at = Vector(center)
    at["xyz".index(axis)] = mid
    made = bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
                                 matrix=Matrix.Translation(at) @ rot)
    ax = Vector((1, 0, 0)) if axis == "x" else Vector((0, 1, 0)) if axis == "y" else Vector((0, 0, 1))
    for f in {f for v in made["verts"] for f in v.link_faces}:
        f.normal_update()
        f.smooth = abs(f.normal.dot(ax)) < 0.5  # round sides smooth, flat caps flat


def prism(bm, profile_xz, y0, y1):
    """Closed prism: a polygon in the x-z plane (counter-clockwise) extruded from y0 to y1. Sides smooth."""
    verts = [bm.verts.new((x, y0, z)) for x, z in profile_xz]
    face = bm.faces.new(verts)
    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
    bmesh.ops.translate(bm, verts=moved, vec=(0, y1 - y0, 0))
    for f in [g for g in ext["geom"] if isinstance(g, bmesh.types.BMFace)]:
        f.normal_update()
        f.smooth = abs(f.normal.y) < 0.5


def prism_x(bm, profile_yz, x0, x1):
    """Closed prism: a polygon in the y-z plane extruded along x from x0 to x1 (the side view of a vehicle)."""
    verts = [bm.verts.new((x0, y, z)) for y, z in profile_yz]
    face = bm.faces.new(verts)
    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
    bmesh.ops.translate(bm, verts=moved, vec=(x1 - x0, 0, 0))


def air_mover(bm):
    """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
    cx, cz = -0.023, 0.235  # scroll centre
    pts = []
    steps = 28
    for k in range(steps + 1):  # spiral from the tongue (right) up, over, down to the bottom: radius 0.150 -> 0.195
        t = 1.5 * math.pi * k / steps
        r = 0.150 + 0.045 * k / steps
        pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
    x_out = 0.203
    bottom = pts[-1][1]
    profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
    prism(bm, profile, -0.13, 0.13)
    for side in (-1, 1):  # air inlets on both sides
        lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
        role(bm, "trim", lambda: cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24))
    role(bm, "trim", lambda: cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16))  # motor hub on the front
    for y in (-0.2025, 0.1675):  # skids
        role(bm, "trim", lambda: box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006))
    for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
        role(bm, "trim", lambda: box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045)))
    for x in (-0.12, 0.10):  # handle posts and bar
        role(bm, "trim", lambda: box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475)))
    role(bm, "trim", lambda: cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12))


def dehumidifier(bm):
    """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
    box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
    role(bm, "trim", lambda: box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005))  # intake grille frame on the front
    for k in range(7):  # grille louvres
        z = 0.33 + k * 0.07
        role(bm, "trim", lambda: box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014)))
    role(bm, "trim", lambda: box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008))  # control panel on top, front
    for x in (-0.2825, 0.2825):  # rear wheels
        role(bm, "trim", lambda: cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24))
    role(bm, "trim", lambda: cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10))  # axle
    for x in (-0.2, 0.2):  # front feet
        role(bm, "trim", lambda: box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005))
    for x in (-0.2, 0.2):  # handle posts at the back
        role(bm, "trim", lambda: box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0)))
    role(bm, "trim", lambda: cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12))  # handle bar


def moisture_meter(bm):
    """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
    box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
    role(bm, "glass", lambda: box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028)))  # display window
    role(bm, "trim", lambda: box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027)))  # button
    role(bm, "trim", lambda: box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02)))  # pin head
    for x in (-0.008, 0.008):  # pins
        role(bm, "trim", lambda: cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8))


def van(bm):
    """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
    track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
    front, rear, half = -2.9575, 2.9575, 0.965
    role(bm, "white_paint", lambda: box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06))  # load box with the high roof
    # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
    role(bm, "white_paint", lambda: prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02))
    role(bm, "trim", lambda: box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02))  # front bumper
    role(bm, "trim", lambda: box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02))  # rear bumper
    role(bm, "trim", lambda: box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01))  # grille
    for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
        for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
            role(bm, "trim", lambda: cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24))
    role(bm, "glass", lambda: box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75)))  # side window, left
    role(bm, "glass", lambda: box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75)))  # side window, right (outer face at the 1.95 m class width)
    # R6: windscreen, a 10 mm glass panel lying on the cab's sloped face (y -1.95..-2.55), inset 8% at each end of the slope.
    a, b = Vector((-1.95, 2.22)), Vector((-2.55, 1.30))
    n = Vector((-(b - a).y, (b - a).x)).normalized()  # (y, z) normal of the slope
    if n.x > 0:  # outward is forward (-y) and up
        n = -n
    p0, p1 = a + 0.08 * (b - a), a + 0.92 * (b - a)
    role(bm, "glass", lambda: prism_x(bm, [tuple(p0), tuple(p1), tuple(p1 + 0.01 * n), tuple(p0 + 0.01 * n)], -0.80, 0.80))


def washing_machine(bm):
    """Front-loading washing machine (L2 claim site, the burst hose's source), class of the LG WD1408NPW 8 kg front
    loader: 0.600 x 0.850 x 0.675 m (depth to the front of the door)."""
    role(bm, "white_paint", lambda: box(bm, (-0.30, -0.315, 0.02), (0.30, 0.3375, 0.85), bevel=0.012))  # cabinet
    for x in (-0.24, 0.24):  # feet
        for y in (-0.26, 0.28):
            role(bm, "trim", lambda: box(bm, (x - 0.025, y - 0.025, 0.0), (x + 0.025, y + 0.025, 0.02)))
    role(bm, "trim", lambda: box(bm, (-0.285, -0.325, 0.735), (0.285, -0.315, 0.835), bevel=0.003))  # control panel
    role(bm, "white_paint", lambda: box(bm, (-0.27, -0.33, 0.755), (-0.08, -0.325, 0.815)))  # detergent drawer front
    role(bm, "trim", lambda: cylinder(bm, 0.03, -0.335, -0.325, "y", (0.17, 0, 0.785), 20))  # programme dial
    role(bm, "trim", lambda: cylinder(bm, 0.20, -0.33, -0.315, "y", (0, 0, 0.40), 32))  # door ring
    role(bm, "glass", lambda: cylinder(bm, 0.15, -0.3375, -0.33, "y", (0, 0, 0.40), 32))  # door glass


def metre_uvs(bm):
    """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
    uv = bm.loops.layers.uv.verify()
    for f in bm.faces:
        a, b, c = (l.vert.co for l in f.loops)
        u = (b - a).normalized()
        n = (b - a).cross(c - a).normalized()
        w = n.cross(u)
        for l in f.loops:
            d = l.vert.co - a
            l[uv].uv = (d.dot(u), d.dot(w))


PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van,
          "washing_machine": washing_machine}


def main():
    os.makedirs(OUT, exist_ok=True)
    manifest = []
    for name, build in PIECES.items():
        clear()
        bm = bmesh.new()
        build(bm)
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
        bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
        metre_uvs(bm)
        used = sorted({f.material_index for f in bm.faces})  # one material slot per role this piece uses, in ROLES order
        for f in bm.faces:
            f.material_index = used.index(f.material_index)
        mesh = bpy.data.meshes.new(name)
        bm.to_mesh(mesh)
        bm.free()
        for i in used:
            mesh.materials.append(bpy.data.materials.get(ROLES[i]) or bpy.data.materials.new(ROLES[i]))
        obj = bpy.data.objects.new(name, mesh)
        bpy.context.collection.objects.link(obj)
        bpy.context.view_layer.objects.active = obj
        obj.select_set(True)
        path = os.path.join(OUT, name + ".glb")
        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
        with open(path, "rb") as f:
            digest = hashlib.sha256(f.read()).hexdigest()
        manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
                         "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
                         "licence": "project-owned, no third-party content"})
    with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
        json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
    print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")


main()
