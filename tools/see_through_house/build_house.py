"""Builds the see-through house: a slab-on-ground brick veneer project home (house type T1, 12 x 10 m) with every
construction layer as its own part, so the game can lift, hide or cut each one.

Run:  <python with bpy 5.3> tools/see_through_house/build_house.py
Writes client/assets/see_through_house/house_core.glb (layers normally hidden: slab, frame, trusses, insulation, wrap,
pipes, wiring), house_shell.glb (what you see: brick, roof, linings, joinery, fit-out, furniture), site.glb (the lot)
and house-manifest.json (triangles and sha256 per file, triangles per layer).

Axes here: x along the street, y from the street to the back, z up; 0 is the top of the slab. Part names are
"<layer>-<where>"; the game reads the layer from the name. Sizes and their sources: docs/see-through-house/CONSTRUCTION.md.
"""
import base64
import hashlib
import json
import math
import os
import struct
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bpy
import bmesh
from mathutils import Vector

import geom
from geom import RND, box, disc, panels, poly, rbox, stick, sweep, tube

OUT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", "client", "assets", "see_through_house"))
W, D = 12.0, 10.0
BRICK, CAV, FRAME, BOARD = 0.110, 0.040, 0.090, 0.010
F0 = BRICK + CAV                 # outside face of the wall frame
F1 = F0 + FRAME                  # inside face of the wall frame
IN = F1 + BOARD                  # finished inside face
PLATE = 2.45                     # top of the wall frame
CEIL = 2.412                     # underside of the ceiling board
BRICK0, BRICK1 = -0.172, 2.150   # two courses down in the rebate, 27 courses in all
GROUND = -0.24
SOFFIT = 2.130
EAVE = 0.45
EDGE = 0.36                      # inside of the edge beam: leaves 210 mm of concrete behind the brick rebate
PITCH = math.tan(math.radians(22.5))
HEAD = 2.10

# side: which wall; a: along it; z: height. S is the street.
EXT = [
    dict(side="S", a=(1.15, 2.96), z=(0.90, HEAD), kind="slider", name="bed1"),
    dict(side="S", a=(4.03, 4.99), z=(0.0, HEAD), kind="door", name="front"),
    dict(side="S", a=(7.20, 9.61), z=(0.60, HEAD), kind="slider", name="living"),
    dict(side="W", a=(4.15, 4.75), z=(1.50, HEAD), kind="awning", name="bath"),
    dict(side="W", a=(5.82, 6.69), z=(0.0, HEAD), kind="door", name="laundry"),
    dict(side="W", a=(7.70, 9.21), z=(0.90, HEAD), kind="slider", name="bed2"),
    dict(side="N", a=(5.90, 7.41), z=(0.90, HEAD), kind="slider", name="bed3"),
    dict(side="N", a=(9.10, 10.91), z=(1.10, HEAD), kind="slider", name="kitchen"),
    dict(side="E", a=(4.40, 6.81), z=(0.0, HEAD), kind="patio", name="patio"),
    dict(side="E", a=(1.30, 2.81), z=(0.60, HEAD), kind="slider", name="living2"),
]
# Inside walls: frame box (x0, x1, y0, y1) and openings along the wall.
INT = [
    dict(n="V1", ax="y", lo=3.86, a=(F1, D - F1), op=[(2.40, 3.27, "bed1"), (4.10, 4.97, "bath"), (5.85, 6.72, "laundry"), (7.15, 8.02, "bed2")]),
    dict(n="V2", ax="y", lo=5.07, a=(F1, D - F1), op=[(3.60, 5.20, ""), (7.15, 8.02, "bed3")]),
    dict(n="H1", ax="x", lo=3.46, a=(F1, 3.86), op=[]),
    dict(n="H2", ax="x", lo=5.47, a=(F1, 3.86), op=[]),
    dict(n="H3", ax="x", lo=6.96, a=(F1, 3.86), op=[]),
    dict(n="H4", ax="x", lo=8.16, a=(3.95, 5.07), op=[(4.07, 4.95, "linen")]),
    dict(n="H5", ax="x", lo=6.96, a=(5.16, 8.20), op=[]),
    dict(n="V3", ax="y", lo=8.11, a=(7.05, D - F1), op=[]),
]
ROOMS = {
    "bed1": ([(IN, IN), (3.85, IN), (3.85, 3.45), (IN, 3.45)], "carpet"),
    "bath": ([(IN, 3.56), (3.85, 3.56), (3.85, 5.46), (IN, 5.46)], "floor_tile"),
    "laundry": ([(IN, 5.57), (3.85, 5.57), (3.85, 6.95), (IN, 6.95)], "vinyl"),
    "bed2": ([(IN, 7.06), (3.85, 7.06), (3.85, D - IN), (IN, D - IN)], "carpet"),
    "hall": ([(3.96, IN), (5.06, IN), (5.06, 8.15), (3.96, 8.15)], "carpet"),
    "linen": ([(3.96, 8.26), (5.06, 8.26), (5.06, D - IN), (3.96, D - IN)], "carpet"),
    "bed3": ([(5.17, 7.06), (8.10, 7.06), (8.10, D - IN), (5.17, D - IN)], "carpet"),
    "living": ([(5.17, IN), (W - IN, IN), (W - IN, D - IN), (8.21, D - IN), (8.21, 6.95), (5.17, 6.95)], "oak_floor"),
}
WET = {"bath", "laundry"}
SIDES = {"S": W, "N": W, "W": D, "E": D}


def loc(side, a, d):
    return {"S": (a, d), "N": (a, D - d), "W": (d, a), "E": (W - d, a)}[side]


def sbox(fn, name, mat, side, a0, a1, d0, d1, z0, z1, **k):
    """A box given along a wall (a), in from its brick face (d) and up (z)."""
    p, q = loc(side, a0, d0), loc(side, a1, d1)
    fn(name, mat, min(p[0], q[0]), max(p[0], q[0]), min(p[1], q[1]), max(p[1], q[1]), z0, z1, **k)


def along(side):
    return "x" if side in "SN" else "y"


# ---------------------------------------------------------------- slab
def slab():
    e = F0
    box("slab-top", "concrete", e, W - e, e, D - e, -0.085, 0.0)
    # Edge beam 350 wide with the 172 mm brick rebate, ribs 110 between 1090 pods.
    for n, (x0, x1, y0, y1) in {"S": (0.01, W - .01, 0.01, EDGE), "N": (0.01, W - .01, D - EDGE, D - .01),
                               "W": (0.01, EDGE, EDGE, D - EDGE), "E": (W - EDGE, W - .01, EDGE, D - EDGE)}.items():
        box("slab-edge" + n, "concrete", x0, x1, y0, y1, -0.31, BRICK0)
        i0, i1, j0, j1 = max(x0, e), min(x1, W - e), max(y0, e), min(y1, D - e)
        box("slab-edge" + n, "concrete", i0, i1, j0, j1, BRICK0, -0.085)
    xs = [EDGE + 1.2 * i for i in range(10)]
    ys = [EDGE + 1.2 * j for j in range(8)]
    for i, x in enumerate(xs):
        xe = min(x + 1.09, W - EDGE)
        for j, y in enumerate(ys):
            ye = min(y + 1.09, D - EDGE)
            box("pods-all", "polystyrene", x, xe, y, ye, -0.31, -0.085)
        if xe < W - EDGE:
            box("slab-ribs", "concrete", xe, min(xe + .11, W - EDGE), EDGE, D - EDGE, -0.31, -0.085)
    for j, y in enumerate(ys[1:]):
        for x in xs:
            box("slab-ribs", "concrete", x, min(x + 1.09, W - EDGE), y - .11, y, -0.31, -0.085)
    # SL72 mesh (200 mm grid) near the top; one N12 bar in the bottom of each rib.
    for k in range(int((W - .4) / .2) + 1):
        stick("steel-mesh", "steel_bar", (.2 + k * .2, .2, -.036), (.2 + k * .2, D - .2, -.036), .007, .007)
    for k in range(int((D - .4) / .2) + 1):
        stick("steel-mesh", "steel_bar", (.2, .2 + k * .2, -.029), (W - .2, .2 + k * .2, -.029), .007, .007)
    for y in (.09, .16, .23, D - .09, D - .16, D - .23):
        stick("steel-mesh", "steel_bar", (.06, y, -.26), (W - .06, y, -.26), .012, .012)
    for x in (.09, .16, .23, W - .09, W - .16, W - .23):
        stick("steel-mesh", "steel_bar", (x, .06, -.248), (x, D - .06, -.248), .012, .012)
    for i in range(1, len(xs)):
        stick("steel-mesh", "steel_bar", (xs[i] - .055, .06, -.274), (xs[i] - .055, D - .06, -.274), .012, .012)
    for j in range(1, len(ys)):
        stick("steel-mesh", "steel_bar", (.06, ys[j] - .055, -.286), (W - .06, ys[j] - .055, -.286), .012, .012)
    # The film turns up the outside of the beam to finish at ground level.
    for side in "SNWE":
        sbox(box, "membrane-under", "vapour_film", side, .005, SIDES[side] - .005, .0075, .0098, -.31, GROUND)
    box("membrane-under", "vapour_film", 0.005, W - .005, 0.005, D - .005, -0.3125, -0.31)


# ---------------------------------------------------------------- walls
def ext_holes(side, grow=0.0, base=None):
    return [(o["a"][0] - grow, o["a"][1] + grow, (o["z"][0] - grow) if o["z"][0] > 0 else (base if base is not None else -1), o["z"][1] + grow)
            for o in EXT if o["side"] == side]


BAYS = []
# Upright movement joints in the brick skin, metres along each wall (HP 5.6.8: 5 m centres at most, within 1.2 m of openings).
JOINTS = {"S": (3.5, 6.6, 10.4), "N": (4.9, 8.3), "W": (3.6, 6.9), "E": (3.6, 7.2)}


def frame_wall(part, ax, lo, a0, a1, holes, ext):
    """A stick frame: 90 x 45 plates (two at the top), 90 x 35 studs at 450, one row of noggings, trimmed openings."""
    def m(kind, p0, p1, wide, deep):
        def w3(p):
            a, z = p
            return (a, lo + FRAME / 2, z) if ax == "x" else (lo + FRAME / 2, a, z)
        side = (0, 1, 0) if ax == "x" else (1, 0, 0)
        stick(part, "pine", w3(p0), w3(p1), wide, deep, side=side)
    holes = sorted(holes)
    at = a0
    for h in holes:
        if h[2] <= 0:
            m("bp", (at, .0225), (h[0], .0225), FRAME, .045)
            at = h[1]
    m("bp", (at, .0225), (a1, .0225), FRAME, .045)
    m("tp", (a0, PLATE - .0675), (a1, PLATE - .0675), FRAME, .045)
    m("tp", (a0, PLATE - .0225), (a1, PLATE - .0225), FRAME, .045)
    top = PLATE - .09
    studs = [a0 + .0175]
    n = int((a1 - a0) / .45)
    studs += [a0 + .45 * k for k in range(1, n + 1) if a0 + .45 * k < a1 - .06] + [a1 - .0175]
    full = []
    for s in studs:
        h = next((h for h in holes if h[0] - .075 < s < h[1] + .075), None)
        if h is None:
            full.append(s)
        else:
            lint = .19 if ext or h[1] - h[0] > 1.2 else .09
            if h[0] < s < h[1]:
                if h[2] > .1:
                    m("jack", (s, .045), (s, h[2] - .045), FRAME, .035)
                if top - (h[3] + lint) > .03:
                    m("jack", (s, h[3] + lint), (s, top), FRAME, .035)
    for h in holes:
        lint = .19 if ext or h[1] - h[0] > 1.2 else .09
        for s in (h[0] - .0525, h[1] + .0525):
            full.append(s)
        for s in (h[0] - .0175, h[1] + .0175):
            m("jamb", (s, .045), (s, h[3]), FRAME, .035)
        m("lintel", (h[0] - .035, h[3] + lint / 2), (h[1] + .035, h[3] + lint / 2), FRAME, lint)
        if h[2] > .1:
            m("sill", (h[0], h[2] - .0225), (h[1], h[2] - .0225), FRAME, .045)
    full.sort()
    for s in full:
        m("stud", (s, .045), (s, top), FRAME, .035)
    for s0, s1 in zip(full, full[1:]):
        if s1 - s0 < .06 or any(h[0] - .02 < (s0 + s1) / 2 < h[1] + .02 for h in holes):
            for h in holes:
                if ext and h[0] - .02 < (s0 + s1) / 2 < h[1] + .02 and h[2] > .1:
                    BAYS.append((ax, lo, h[0], h[1], .045, h[2] - .045))
            continue
        z = 1.2 + (.04 if len(BAYS) % 2 else -.04)
        m("nogging", (s0 + .0175, z), (s1 - .0175, z), FRAME, .035)
        if ext:
            BAYS.append((ax, lo, s0 + .0175, s1 - .0175, .045, z - .0175))
            BAYS.append((ax, lo, s0 + .0175, s1 - .0175, z + .0175, top))


def walls():
    for side in "SNWE":
        L = SIDES[side]
        ax = along(side)
        lo = {"S": F0, "N": D - F1, "W": F0, "E": W - F1}[side]
        a0, a1 = (F0, L - F0) if side in "SN" else (F1, L - F1)
        holes = ext_holes(side, .01)
        BAYS.clear()
        frame_wall("frame-" + side, ax, lo, a0, a1, holes, True)
        for (ax_, lo_, s0, s1, z0, z1) in BAYS:
            if s1 - s0 < .03:
                continue
            j = RND.random() * .006
            if ax == "x":
                rbox("batts-" + side, "glasswool", s0, s1, lo + .004, lo + .086 - j, z0, z1, r=.012)
            else:
                rbox("batts-" + side, "glasswool", lo + .004, lo + .086 - j, s0, s1, z0, z1, r=.012)
        # Steel strap bracing, a cross in the longest clear run of each wall, nailed to the outside of the studs.
        s0, s1 = max(zip([a0] + [h[1] + .1 for h in sorted(holes)], [h[0] - .1 for h in sorted(holes)] + [a1]), key=lambda q: q[1] - q[0])
        s1 = min(s1, s0 + 2.7)
        for p, q in ((s0, s1), (s1, s0)):
            c = F0 - .0012
            stick("frame-" + side, "galvanised", (*loc(side, p, c), .03), (*loc(side, q, c), PLATE - .03), .0012, .030, side=(0, 1, 0) if side in "SN" else (1, 0, 0))
        # Wall wrap over the outside of the frame, cut round the openings. It laps over the flashings, so water sheds
        # outward: above a window tray it ends in front of the upturn, and below it starts again under the tray.
        trays = [(h[0] - .14, h[1] + .14, h[2] - .094, h[2] - .066) for h in holes if h[2] > .1]
        for p in panels(F0 - .001, L - F0 + .001, -.03, PLATE, holes + trays):
            sbox(box, "wrap-" + side, "wall_wrap", side, p[0], p[1], F0 - .0065, F0 - .0050, p[2], p[3])
        # Cavity flashing: down the frame, falling 20 mm across the cavity and out through the brick joint one course below floor
        # level. It carries on under the doors.
        def tray(q0, q1, zj):
            """The flashing through one brick joint at zj, then rising across the cavity to the frame."""
            m = (q0 + q1) / 2
            sbox(box, "flashing-" + side, "black_plastic", side, q0, q1, -.004, BRICK, zj - .001, zj + .001)
            stick("flashing-" + side, "black_plastic", (*loc(side, m, BRICK), zj), (*loc(side, m, F0 - .003), zj + .020), q1 - q0, .0018,
                  side=(1, 0, 0) if side in "SN" else (0, 1, 0))
        tray(0, L, -.0805)
        for p in panels(F0, L - F0, 0, 1, [h for h in holes if h[2] <= 0]):
            sbox(box, "flashing-" + side, "black_plastic", side, p[0], p[1], F0 - .0040, F0 - .0022, -.0612, .15)
        for h in holes:
            if h[2] <= 0:
                sbox(box, "flashing-" + side, "black_plastic", side, h[0], h[1], F0 - .0040, F0 - .0022, -.0612, -.003)
        # Brick skin. Openings are cut to the top: the eave lining closes over the heads.
        bh = [(o["a"][0] - .004, o["a"][1] + .004, (o["z"][0] - .102) if o["z"][0] > 0 else -.0005, 9) for o in EXT if o["side"] == side]
        b0, b1 = (0, L) if side in "SN" else (BRICK, L - BRICK)
        for p in panels(b0, b1, BRICK0, BRICK1, bh):
            sbox(box, "brick-" + side, "brick", side, p[0], p[1], 0, BRICK, p[2], p[3])
        for o in [o for o in EXT if o["side"] == side]:
            a, b = o["a"]
            z = o["z"][0]
            sbox(box, "eaves-trim" + side, "white_paint", side, a - .004, b + .004, .05, F0, HEAD, SOFFIT)
            if z > 0:   # brick-on-edge sill, sloping out
                n = max(1, round((b - a) / .086))
                w = (b - a) / n
                for i in range(n):
                    s0, s1 = a + i * w + .005, a + (i + 1) * w - .005
                    pt = lambda s, d, q: (*loc(side, s, d), q)
                    A = [pt(s, d, q) for s in (s0, s1) for d, q in ((-.018, z - .105), (.10, z - .083), (.10, z - .010), (-.018, z - .034))]
                    u = RND.randrange(8) * .24 + .12
                    uv = [(u + .02, .02), (u + .22, .02), (u + .22, .066), (u + .02, .066)]
                    fs = [(0, 1, 2, 3), (7, 6, 5, 4), (3, 2, 6, 7), (0, 3, 7, 4), (1, 0, 4, 5), (2, 1, 5, 6)]
                    for f in fs:
                        q = [A[i_] for i_ in f]
                        q = q if side in "NW" else q[::-1]
                        poly("brick-" + side, "brick_sill", q, uvs=uv)
                sbox(box, "brick-" + side, "mortar", side, a, b, -.010, .10, z - .1, z - .036)
                # Sill flashing: under the sill bricks, back across the cavity, up the frame behind the wrap. It runs 150 mm
                # past the opening each side, in the cavity (HP 5.7.4).
                tray(a, b, z - .101)
                for q0, q1 in ((a - .15, a), (b, b + .15)):
                    stick("flashing-" + side, "black_plastic", (*loc(side, (q0 + q1) / 2, BRICK), z - .101), (*loc(side, (q0 + q1) / 2, F0 - .003), z - .081), .15, .0018,
                          side=(1, 0, 0) if side in "SN" else (0, 1, 0))
                sbox(box, "flashing-" + side, "black_plastic", side, a - .15, b + .15, F0 - .0040, F0 - .0022, z - .0817, z - .0100)
                sbox(box, "flashing-" + side, "black_plastic", side, a - .008, b + .008, F0 - .0040, F0 + .05, z - .0098, z - .0082)
        # Weepholes: open upright joints in the course above the flashing, 1.2 m apart at most.
        k = .6
        while k < L:
            if not any(h[0] - .02 < k < h[1] + .02 and h[2] <= 0 for h in bh):
                sbox(box, "brick-" + side, "dark_gap", side, k - .005, k + .005, -.0006, BRICK + .0006, -.074, -.004)
            k += 1.2 if k + 1.2 < L else 9
        for a in JOINTS[side]:
            sbox(box, "brick-" + side, "sealant", side, a - .005, a + .005, -.0006, .012, BRICK0, SOFFIT - .02)
        # Brick ties, bedded in the mortar: each stud line, each side of an opening, six courses apart (516 mm), and one in
        # the second course below each sill (HP 5.6.5).
        lines = {round(a0 + .45 * k, 4) for k in range(1, int((L - F0 - a0) / .45) + 1)} | {round(e, 4) for h in holes for e in (h[0] - .0525, h[1] + .0525)}
        for a in sorted(lines):
            under = [h for h in bh if h[0] - .05 < a < h[1] + .05]
            rows = {1, 7, 13, 19, 24} | {int((h[2] - .1) / .086) for h in under if h[2] > .1}
            for z in (k * .086 + .004 for k in rows):
                if a < L - .2 and not any(h[2] - .03 < z for h in under) and not any(abs(a - q) < .02 for q in JOINTS[side]):
                    sbox(box, "ties-" + side, "galvanised", side, a - .012, a + .012, .055, F0 - .0066, z, z + .002, skip="yY" if side in "SN" else "xX")
                    sbox(box, "ties-" + side, "galvanised", side, a - .012, a + .012, F0 - .0078, F0 - .0066, z, z + .04, skip="z")
    for w in INT:
        holes = [(o[0], o[1], 0.0, HEAD) for o in w["op"]]
        frame_wall("frame-in" + w["n"], w["ax"], w["lo"], w["a"][0], w["a"][1], holes, False)


# ---------------------------------------------------------------- linings
def room_edges(pts):
    n = len(pts)
    for i in range(n):
        yield pts[i], pts[(i + 1) % n]


def edge_holes(p, q):
    """Openings in the wall behind a room edge, as (along0, along1, z0, z1, kind, name)."""
    ax = "x" if abs(p[1] - q[1]) < 1e-6 else "y"
    c = p[1] if ax == "x" else p[0]
    lo, hi = sorted((p[0], q[0]) if ax == "x" else (p[1], q[1]))
    out = []
    for o in EXT:
        if along(o["side"]) == ax and abs({"S": IN, "N": D - IN, "W": IN, "E": W - IN}[o["side"]] - c) < 1e-6:
            if o["a"][0] > lo and o["a"][1] < hi:
                out.append((*o["a"], *o["z"], o["kind"], o["name"]))
    for w in INT:
        if w["ax"] == ax and min(abs(w["lo"] - BOARD - c), abs(w["lo"] + FRAME + BOARD - c)) < 1e-6:
            for o in w["op"]:
                if o[0] > lo and o[1] < hi:
                    out.append((o[0], o[1], 0.0, HEAD, "open" if not o[2] else "int", o[2]))
    return ax, c, lo, hi, out


ARCH, SKIRT = .067, .067


def linings():
    for room, (pts, floor) in ROOMS.items():
        for i, (p, q) in enumerate(room_edges(pts)):
            ax, c, lo, hi, hs = edge_holes(p, q)
            left = (Vector((q[0] - p[0], q[1] - p[1])).normalized())
            nx, ny = -left.y, left.x           # into the room (rooms run anticlockwise)
            holes = [(h[0], h[1], h[2] if h[2] > 0 else -1, h[3]) for h in hs]
            tag = "%s_%s%d" % ({(0, 1): "S", (0, -1): "N", (1, 0): "W", (-1, 0): "E"}[(round(nx), round(ny))], room, i)

            def wb(name, mat, a0, a1, d0, d1, z0, z1, f=box, **k):   # d: out from the lined face, into the room
                if ax == "x":
                    y = sorted((c + ny * d0, c + ny * d1))
                    f(name, mat, a0, a1, y[0], y[1], z0, z1, **k)
                else:
                    x = sorted((c + nx * d0, c + nx * d1))
                    f(name, mat, x[0], x[1], a0, a1, z0, z1, **k)
            for a0, a1, z0, z1 in panels(lo - .0, hi + .0, .010, CEIL + .01, holes):
                wb("lining-" + tag, "paint" if room not in ("bath",) else "paint", a0, a1, -BOARD, 0, z0, z1)
            if room == "bath":
                for a0, a1, z0, z1 in panels(lo, hi, 0, 2.10, holes):
                    wb("walltile-" + tag, "wall_tile", a0, a1, 0, .008, z0, z1)
                for a0, a1, z0, z1 in panels(lo, hi, 0, 1.8 if i in (0, 3) else .15, holes):
                    wb("waterproofing-" + tag, "waterproofing", a0, a1, -.0005, .0006, z0, z1)
            elif room == "laundry":
                for a0, a1, z0, z1 in panels(lo, hi, 0, .15, holes):
                    wb("walltile-" + tag, "wall_tile", a0, a1, 0, .008, z0, z1)
            # Skirting between the door openings.
            if room not in WET:
                at = lo
                stops = [(h[0] - (ARCH if h[4] != "open" else 0), h[1] + (ARCH if h[4] != "open" else 0)) for h in sorted(hs) if h[2] <= 0]
                for s0, s1 in stops + [(hi, hi)]:
                    if s0 - at > .02:
                        A, B = (at, s0)
                        path = [(A, c), (B, c)] if ax == "x" else [(c, A), (c, B)]
                        fwd = (left.x + left.y) > 0
                        path = path if fwd else path[::-1]
                        sweep("joinery-skirt_" + room, "white_gloss", path, [(0, .008), (.012, .008), (.012, .060), (.006, .075), (0, .075)])
                    at = s1
            for h in hs:   # architraves
                if h[4] == "open":
                    continue
                z0 = h[2] - (ARCH if h[2] > 0 else -.008)
                for a0, a1, zz0, zz1 in ((h[0] - ARCH, h[0], z0, h[3] + ARCH), (h[1], h[1] + ARCH, z0, h[3] + ARCH), (h[0], h[1], h[3], h[3] + ARCH)):
                    if room != "bath" or h[4] == "int":
                        wb("joinery-arch_" + room, "white_gloss", a0, a1, 0 if room != "bath" else .008, .012 if room != "bath" else .018, zz0, zz1, f=rbox, r=.004)
                if h[2] > 0 and room != "bath":
                    wb("joinery-arch_" + room, "white_gloss", h[0] - ARCH - .02, h[1] + ARCH + .02, 0, .035, h[2] - .018, h[2], f=rbox, r=.004)
                    wb("joinery-arch_" + room, "white_gloss", h[0] - ARCH, h[1] + ARCH, 0, .012, h[2] - .018 - ARCH, h[2] - .018, f=rbox, r=.004)
        # Ceiling board, furring channels above it, 90 mm cove cornice.
        rects = [(pts[0], pts[2])] if len(pts) == 4 else [((5.17, IN), (W - IN, 6.95)), ((8.21, 6.95), (W - IN, D - IN))]
        for (x0, y0), (x1, y1) in rects:
            g0, g1 = (x0 - .01 if x0 != 8.21 or True else x0), x1 + .01
            box("ceiling-" + room, "ceiling_paint", g0, g1, y0 - (.01 if y0 != 6.95 or len(pts) == 4 else 0), y1 + .01, CEIL, CEIL + .01)
            y = y0 + .15
            while y < y1:
                box("furring-" + room, "galvanised", x0, x1, y - .02, y + .02, CEIL + .01, PLATE)
                y += .45
        cove = [(0, CEIL - .064)] + [(.064 - .064 * math.cos(t * math.pi / 8) + .001, CEIL - .064 + .064 * math.sin(t * math.pi / 8)) for t in range(1, 4)] + [(.064, CEIL), (0, CEIL)]
        sweep("cornice-" + room, "ceiling_paint", pts, cove, closed=True)
        t = {"carpet": .012, "oak_floor": .008, "floor_tile": .012, "vinyl": .003}[floor]
        for (x0, y0), (x1, y1) in rects:
            if room == "bath":   # floor membrane, turned up the walls above
                box("waterproofing-floor", "waterproofing", x0, x1, y0, y1, .0002, .0018)
            box("floor-" + room, floor, x0, x1, y0, y1, .002 if room == "bath" else 0.0005, t, grain="x" if floor == "oak_floor" else None)
    # Floor finish through the doorways.
    for w in INT:
        for o in w["op"]:
            f = {"bed1": "carpet", "bed2": "carpet", "bed3": "carpet", "linen": "carpet", "bath": "floor_tile", "laundry": "vinyl", "": "oak_floor"}[o[2]]
            q = (w["lo"] - BOARD, w["lo"] + FRAME + BOARD)
            r = (o[0], o[1], *q) if w["ax"] == "x" else (*q, o[0], o[1])
            box("floor-sills", f, *r, 0.0005, {"carpet": .012, "oak_floor": .008, "floor_tile": .012, "vinyl": .003}[f])
            if not o[2]:   # square-set opening lined in board
                for a0, a1, z0, z1 in ((o[0], o[0] + .01, 0.01, HEAD), (o[1] - .01, o[1], 0.01, HEAD), (o[0], o[1], HEAD - .01, HEAD)):
                    box("lining-in_open", "paint", q[0], q[1], a0, a1, z0, z1)


# ---------------------------------------------------------------- windows and doors
def windows():
    for o in EXT:
        s, (a0, a1), (z0, z1), n = o["side"], o["a"], o["z"], "windows-" + o["side"]
        al = "aluminium"

        def fr(x0, x1, y0, y1, w, d0, d1, mat=al, r=.002):
            sbox(rbox, n, mat, s, x0, x0 + w, d0, d1, y0, y1, r=r)
            sbox(rbox, n, mat, s, x1 - w, x1, d0, d1, y0, y1, r=r)
            sbox(rbox, n, mat, s, x0 + w, x1 - w, d0, d1, y0, y0 + w, r=r)
            sbox(rbox, n, mat, s, x0 + w, x1 - w, d0, d1, y1 - w, y1, r=r)
        if o["kind"] in ("slider", "patio", "awning"):
            fr(a0, a1, z0, z1, .035, .065, .165)
            i0, i1, k0, k1 = a0 + .030, a1 - .030, z0 + .030, z1 - .030
            if o["kind"] == "awning":
                fr(i0, i1, k0, k1, .040, .085, .115)
                sbox(box, "glass-" + s, "glass_obscure", s, i0 + .04, i1 - .04, .097, .103, k0 + .04, k1 - .04)
            else:
                m, st = (i0 + i1) / 2, .055 if o["kind"] == "patio" else .042
                fr(i0, m + st / 2, k0, k1, st, .082, .108)
                fr(m - st / 2, i1, k0, k1, st, .116, .142)
                sbox(box, "glass-" + s, "glass", s, i0 + st, m - st / 2, .092, .098, k0 + st, k1 - st)
                sbox(box, "glass-" + s, "glass", s, m + st / 2, i1 - st, .126, .132, k0 + st, k1 - st)
                sbox(rbox, n, "black_metal", s, m - st / 2 + .012, m + st / 2 - .012, .142, .160, (k0 + k1) / 2 - .09, (k0 + k1) / 2 + .09, r=.004)
            for x0, x1, y0, y1 in ((a0, a0 + .018, z0, z1), (a1 - .018, a1, z0, z1), (a0 + .018, a1 - .018, z1 - .018, z1)) + (((a0 + .018, a1 - .018, z0, z0 + .018),) if z0 > 0 else ()):
                sbox(box, "joinery-reveal" + s, "white_gloss", s, x0, x1, .165, IN + .002, y0, y1)
            if o["kind"] == "patio":
                sbox(box, n, al, s, a0, a1, .02, .165, -.03, .001)
        else:
            front = o["name"] == "front"
            for x0, x1, y0, y1 in ((a0, a0 + .032, 0, z1), (a1 - .032, a1, 0, z1), (a0 + .032, a1 - .032, z1 - .032, z1)):
                sbox(box, "joinery-reveal" + s, "white_gloss", s, x0, x1, .10, IN + .002, y0, y1)
            sbox(box, "joinery-reveal" + s, al, s, a0, a1, -.012, IN, -.03, .012)
            leaf = "walnut" if front else "white_gloss"
            sbox(rbox, "doors-" + s, leaf, s, a0 + .035, a1 - .035, .135, .175, .016, z1 - .035, r=.002, grain="z")
            if front:
                for k in range(4):
                    sbox(box, "doors-" + s, "glass_dark", s, a0 + .60, a0 + .78, .1335, .1765, .45 + k * .40, .72 + k * .40)
                for d in (.10, .21):
                    sbox(rbox, "doors-" + s, "brushed_steel", s, a0 + .10, a0 + .13, d - .012, d + .012, .75, 1.45, r=.006)
                for z in (.82, 1.38):
                    sbox(box, "doors-" + s, "brushed_steel", s, a0 + .108, a0 + .122, .10, .21, z - .007, z + .007)
            else:
                sbox(box, "doors-" + s, "glass_obscure", s, a0 + .17, a1 - .17, .134, .176, 1.05, 1.85)
                for d0, d1 in ((.095, .135), (.175, .215)):
                    sbox(rbox, "doors-" + s, "brushed_steel", s, a0 + .07, a0 + .19, d0 if d0 < .1 else d1 - .015, d0 + .015 if d0 < .1 else d1, 1.0, 1.02, r=.005)
                    sbox(box, "doors-" + s, "brushed_steel", s, a0 + .075, a0 + .095, d0, d1, 1.0, 1.02)
    # Inside doors, each standing open into its room at a different angle.
    swing = {"bed1": (-1, 0, 78), "bath": (-1, 1, 82), "laundry": (-1, 1, 86), "bed2": (-1, 1, 74), "bed3": (1, 1, 80)}
    for w in INT:
        for o in w["op"]:
            if not o[2]:
                continue
            c, q0, q1 = w["lo"] + FRAME / 2, w["lo"] - BOARD, w["lo"] + FRAME + BOARD
            for a0, a1, z0, z1 in ((o[0], o[0] + .02, 0, HEAD), (o[1] - .02, o[1], 0, HEAD), (o[0] + .02, o[1] - .02, HEAD - .02, HEAD)):
                r = (a0, a1, q0, q1) if w["ax"] == "x" else (q0, q1, a0, a1)
                box("joinery-jamb", "white_gloss", *r, z0, z1)
            if o[2] == "linen":
                m = (o[0] + o[1]) / 2
                for a0, a1, h in ((o[0] + .022, m - .001, m - .05), (m + .001, o[1] - .022, m + .05)):
                    rbox("doors-in", "white_gloss", a0, a1, q0 + .002, q0 + .037, .016, HEAD - .022, r=.002)
                    rbox("doors-in", "brushed_steel", h - .006, h + .006, q0 - .028, q0 - .012, .95, 1.10, r=.004)
                    for z in (.96, 1.09):
                        box("doors-in", "brushed_steel", h - .004, h + .004, q0 - .02, q0 + .004, z - .004, z + .004)
                continue
            sx, hi, ang = swing[o[2]]
            hy = o[1] - .022 if hi else o[0] + .022
            hx = q0 if sx < 0 else q1
            away = -1 if hi else 1
            y0, y1 = sorted((hy, hy + away * .826))
            x0, x1 = sorted((hx, hx - sx * .035))
            turn = ang * (-sx * away) * -1
            rbox("doors-in", "white_gloss", x0, x1, y0, y1, .018, HEAD - .024, r=.002, turn=turn, about=(hx, hy))
            ky = hy + away * .77
            for off in (-.03, .065):
                xk = (x0 if off < 0 else x0) + off
                rbox("doors-in", "brushed_steel", xk - .006, xk + .006, min(ky, ky - away * .11), max(ky, ky - away * .11), 1.0, 1.018, r=.005, turn=turn, about=(hx, hy))
            rbox("doors-in", "brushed_steel", x0 - .03, x1 + .03, ky - .009, ky + .009, 1.0, 1.018, r=.004, turn=turn, about=(hx, hy))


# ---------------------------------------------------------------- roof
def zt(r):
    """Top of the top chords at r metres in from the outside of the frame."""
    return PLATE + .10 + r * PITCH


def truss(part, ax, c, a0, a1, cut=None, ply=1):
    """A nail-plated truss across the span a0..a1 at position c. cut: height of a flat top (hip end trusses)."""
    def P(a, z, off=0):
        return (c + off, a, z) if ax == "y" else (a, c + off, z)
    side = (1, 0, 0) if ax == "y" else (0, 1, 0)
    L = a1 - a0
    mid = (a0 + a1) / 2
    e = EAVE + F0 - .02
    v = .09 / math.cos(math.radians(22.5)) / 2
    for k in range(ply):
        o = (k - (ply - 1) / 2) * .036
        m = lambda p, q, d, w=.035: stick(part, "pine", P(*p, o), P(*q, o), w, d, side=side)
        zc = PLATE + .045
        m((a0, zc), (a1, zc), .09)
        rt = L / 2 if cut is None else (cut - PLATE - .10) / PITCH
        top = zt(rt) - v
        m((a0 - e, zt(-e) - v), (a0 + rt, top), .09)
        m((a1 + e, zt(-e) - v), (a1 - rt, top), .09)
        b1, b2 = a0 + L / 3, a1 - L / 3
        nodes = [(b1, zc), (b2, zc), (a0 + .2, zc + .02), (a1 - .2, zc + .02)]
        if cut is None:
            q1, q2 = a0 + L / 4, a1 - L / 4
            webs = [((q1, zt(L / 4) - .1), (b1, zc)), ((b1, zc), (mid, top)), ((mid, top), (b2, zc)), ((b2, zc), (q2, zt(L / 4) - .1))]
            nodes += [(q1, zt(L / 4) - .06), (q2, zt(L / 4) - .06), (mid, top - .02)]
        else:
            t1, t2 = a0 + rt, a1 - rt
            m((t1, top), (t2, top), .09)
            webs = [((t1, top), (t1, zc)), ((t2, top), (t2, zc))]
            n = max(1, round((t2 - t1) / 1.7))
            for i in range(n):
                p, q = t1 + (t2 - t1) * i / n, t1 + (t2 - t1) * (i + 1) / n
                webs.append(((p, top), (q, zc)) if i < n / 2 else ((p, zc), (q, top)))
                if 0 < i:
                    webs.append(((p, top), (p, zc)))
            nodes += [(t1, top), (t2, top), (t1, zc), (t2, zc)]
        for p, q in webs:
            m(p, q, .07)
    for (a, z) in nodes:
        for s in (-1, 1):
            o = s * (.0185 + (ply - 1) * .018)
            q = [P(a - .06, z - .045, o), P(a + .06, z - .045, o), P(a + .06, z + .045, o), P(a - .06, z + .045, o)]
            poly(part, "galvanised", q if (s > 0) == (ax == "x") else q[::-1])
            poly(part, "galvanised", (q if (s > 0) == (ax == "x") else q[::-1])[::-1])


STD = [5.0, 5.6, 6.0, 6.4, 7.0]
CUT = [2.55, 3.15, 3.75, 4.35]


def roof_frame():
    for x in STD:
        truss("trusses-main", "y", x, F0, D - F0)
    for k in CUT:
        for x in (k, W - k):
            truss("trusses-main", "y", x, F0, D - F0, cut=zt(k - F0) - .10, ply=2 if k == CUT[0] else 1)
    v = .09 / math.cos(math.radians(22.5)) / 2
    e = EAVE + F0 - .02
    g = CUT[0]
    for sx in (0, 1):
        X = (lambda x: x) if not sx else (lambda x: W - x)
        y = g
        while y <= D - g + .01:   # jacks from the end wall to the girder, then rafters over the cut-off trusses
            stick("trusses-main", "pine", (X(F0), y, PLATE + .045), (X(g), y, PLATE + .045), .035, .09)
            r = min(y, D - y) - F0
            stick("trusses-main", "pine", (X(F0 - e), y, zt(-e) - v), (X(F0 + r), y, zt(r) - v), .035, .09)
            y += .6 if y + .6 < D - g else max(.05, min(.6, D - g - y)) if y < D - g - .01 else 1
        for sy in (0, 1):
            Y = (lambda q: q) if not sy else (lambda q: D - q)
            r = 5.0 - F0
            stick("trusses-main", "pine", (X(F0 - e), Y(F0 - e), zt(-e) - .075), (X(5.0), Y(5.0), zt(r) - .075), .035, .13)
            for k in (.15, .75, 1.35, 1.95):   # creepers
                q = k + F0 + .0
                stick("trusses-main", "pine", (X(F0 - e), Y(q), zt(-e) - v), (X(q), Y(q), zt(q - F0) - v), .035, .09)
                stick("trusses-main", "pine", (X(q), Y(F0 - e), zt(-e) - v), (X(q), Y(q), zt(q - F0) - v), .035, .09)
                if k > .2:
                    stick("trusses-main", "pine", (X(F0), Y(q), PLATE + .045), (X(q), Y(q), PLATE + .045), .035, .09)
    for y in (3.4, 6.6):
        stick("trusses-main", "pine", (2.6, y + .06, PLATE + .1175), (W - 2.6, y + .06, PLATE + .1175), .07, .035)
    # Ceiling batts between the bottom chords.
    xs = sorted(CUT + STD + [W - k for k in CUT])
    for x0, x1 in zip(xs, xs[1:]):
        y = F1
        while y < D - F1 - .05:
            y1 = min(y + 1.16, D - F1)
            rbox("ceilbatts-all", "glasswool", x0 + .02, x1 - .02, y + .003, y1 - .003, PLATE + .002, PLATE + .185 + RND.random() * .02, r=.02)
            y = y1
    for x0, x1 in ((F1, g - .04), (W - g + .04, W - F1)):
        ys = [F1, .9, 1.5, 2.1, 2.55, 3.15, 3.75, 4.35, 4.95, 5.55, 6.15, 6.75, 7.35, 7.45, 7.9, 8.5, 9.1, D - F1]
        for y0, y1 in zip(ys, ys[1:]):
            for a, b in ((x0, (x0 + x1) / 2), ((x0 + x1) / 2, x1)):
                if y1 - y0 > .12:
                    rbox("ceilbatts-all", "glasswool", a + .003, b - .003, y0 + .02, y1 - .02, PLATE + .002, PLATE + .185 + RND.random() * .02, r=.02)


# Each slope: corner on the eave line, direction along the eave, direction up the slope in plan, length of the eave.
O = EAVE + .045
SLOPES = {"S": ((-O, -O), (1, 0), (0, 1), W + 2 * O), "N": ((W + O, D + O), (-1, 0), (0, -1), W + 2 * O),
          "W": ((-O, D + O), (0, -1), (1, 0), D + 2 * O), "E": ((W + O, -O), (0, 1), (-1, 0), D + 2 * O)}
HALF = D / 2 + O


def roof_cover():
    cosp, sinp = math.cos(math.atan(PITCH)), math.sin(math.atan(PITCH))
    for s, (c, u, up, L) in SLOPES.items():
        base = zt(-(F0 + O))

        def at(a, v, h):
            r = v * cosp - h * sinp
            return (c[0] + u[0] * a + up[0] * r, c[1] + u[1] * a + up[1] * r, base + v * sinp + h * cosp)
        slope = HALF / cosp
        # Foil sarking over the rafters.
        top = [(0.03, 0.03 / cosp), (L - 0.03, 0.03 / cosp), (L - HALF, slope), (HALF, slope)]
        q = [at(a, v, .003) for a, v in top]
        if L - 2 * HALF < .01:
            q = q[:3]
        poly("sarking-" + s, "sarking", q, uvs=[(a, v) for a, v in top][:len(q)])
        poly("sarking-" + s, "sarking_under", [at(a, v, .0005) for a, v in top][:len(q)][::-1], uvs=[(a, v) for a, v in top][:len(q)][::-1])
        rows = 18
        g = (slope - .06) / rows
        for k in range(rows + 1):   # 38 x 25 battens at the tile gauge
            v = min(.05 + k * g, slope - .07)
            r = v * cosp
            stick("battens-" + s, "pine", at(r + .03, v, .0165), at(L - r - .03, v, .0165), .038, .025, side=[up[0] * cosp, up[1] * cosp, sinp])
        # Eave comb: the vented black strip that closes the gap under the first course.
        stick("battens-" + s, "black_plastic", at(.06, .022, .026), at(L - .06, .022, .026), .006, .040, side=[up[0] * cosp, up[1] * cosp, sinp])
        # Flat-profile concrete tiles, 300 cover, broken bond, each nose lapped over the course below.
        w = .300
        bm = bmesh.new()
        uvl = bm.loops.layers.uv.new()
        for k in range(rows):
            v0, v1 = .0 + k * g, .0 + (k + 1) * g + (.0 if k < rows - 1 else .05)
            r0 = v0 * cosp
            i = -1
            sh = .15 * (k % 2)
            while i * w + sh < L:
                a0 = i * w + sh
                i += 1
                if a0 + w < r0 - .02 or a0 > L - r0 + .02:
                    continue
                t, y = (RND.random() - .5) * .0035, (RND.random() - .5) * .004
                ou, ov = RND.random() * 1.2, RND.random() * 1.2
                # A 22 mm tile hung on the batten above, its nose resting on the course below.
                hn, hb = .070 + t, .047 + t * .5
                E = [(a0 + .0015, hn - .006), (a0 + .008, hn), (a0 + w - .008, hn), (a0 + w - .0015, hn - .006)]
                fr = [bm.verts.new((a, v0 + y, h)) for a, h in E]
                bk = [bm.verts.new((a, v1 + .055, h - hn + hb)) for a, h in E]
                lo = [bm.verts.new((E[q][0], v0 + y + .004, hn - .024)) for q in (0, 3)]
                bl = [bm.verts.new((E[q][0], v1 + .055, hb - .017)) for q in (0, 3)]
                fs = [bm.faces.new((fr[j], fr[j + 1], bk[j + 1], bk[j])) for j in range(3)]
                fs += [bm.faces.new((lo[0], lo[1], fr[3], fr[2], fr[1], fr[0])), bm.faces.new((bl[1], bl[0], bk[0], bk[1], bk[2], bk[3])),
                       bm.faces.new((lo[1], lo[0], bl[0], bl[1])), bm.faces.new((lo[0], fr[0], bk[0], bl[0])), bm.faces.new((fr[3], lo[1], bl[1], bk[3]))]
                for f in fs:
                    for l in f.loops:
                        l[uvl].uv = (l.vert.co.x + ou, l.vert.co.y + ov - (l.vert.co.z if l.vert in lo else 0))
        for co, no in (((0, 0, 0), (cosp, 0, 0)), ((L, 0, 0), (-cosp, 0, 0))):
            n = Vector((1 if no[0] > 0 else -1, -cosp, 0)).normalized()
            geo = list(bm.verts) + list(bm.edges) + list(bm.faces)
            cut = bmesh.ops.bisect_plane(bm, geom=geo, plane_co=co, plane_no=n, clear_inner=True)
            bmesh.ops.holes_fill(bm, edges=[e for e in cut["geom_cut"] if isinstance(e, bmesh.types.BMEdge)], sides=0)
        for f in bm.faces:
            poly("tiles-" + s, "roof_tile", [at(*l.vert.co) for l in f.loops], uvs=[tuple(l[uvl].uv) if l[uvl].uv.length > 1e-9 else (l.vert.co.x, l.vert.co.z) for l in f.loops])
        bm.free()
    # Ridge and hip caps bedded in mortar.
    zz = lambda r: zt(-(F0 + O)) + r * PITCH + .074
    lines = [((HALF - O, HALF - O), (W - HALF + O, HALF - O), zz(HALF), zz(HALF))]
    for sx in (0, 1):
        for sy in (0, 1):
            cx, cy = (-O, W + O)[sx], (-O, D + O)[sy]
            lines.append(((cx, cy), ((HALF - O, W - HALF + O)[sx], HALF - O), zz(0), zz(HALF)))
    for (p, q, z0, z1) in lines:
        P, Q = Vector((*p, z0)), Vector((*q, z1))
        d = (Q - P)
        LL = d.length
        d.normalize()
        s = Vector((0, 0, 1)).cross(d).normalized()
        n = d.cross(s)
        drop = .045 if z0 == z1 else .032
        prof = [(-.125, -drop), (-.075, .012), (-.03, .032), (.03, .032), (.075, .012), (.125, -drop)]
        cnt = round(LL / .37)
        for i in range(cnt):
            a, b = i * LL / cnt, (i + 1) * LL / cnt + .03
            off = RND.random()
            f0 = [P + d * a + s * x + n * (h + .012) for x, h in prof]
            f1 = [P + d * min(b, LL) + s * x + n * h for x, h in prof]
            for j in range(5):
                poly("tiles-caps", "roof_tile", [f0[j + 1], f0[j], f1[j], f1[j + 1]][::-1],
                     uvs=[(a + off, prof[j + 1][0]), (a + off, prof[j][0]), (b + off, prof[j][0]), (b + off, prof[j + 1][0])][::-1], smooth=True)
            g0 = [P + d * a + s * x + n * (h - .012) for x, h in prof]
            for j in range(5):
                poly("tiles-caps", "roof_tile", [g0[j], g0[j + 1], f0[j + 1], f0[j]][::-1] if False else [f0[j], f0[j + 1], g0[j + 1], g0[j]][::-1])
        if z0 != z1:   # the open end of a hip run is filled with bedding
            e = [P + d * .012 + s * x + n * (h - .004) for x, h in prof]
            poly("tiles-caps", "bedding", e, uvs=[(x, h) for x, h in prof])
            poly("tiles-caps", "bedding", e[::-1], uvs=[(x, h) for x, h in prof][::-1])
        for sg in (-1, 1):
            a0, a1 = P + s * sg * .112 - n * (drop + .03), Q + s * sg * .112 - n * (drop + .03)
            b0, b1 = P + s * sg * .100 + n * .0, Q + s * sg * .100 + n * .0
            f = [a0, a1, b1, b0]
            poly("tiles-caps", "bedding", f if sg < 0 else f[::-1], uvs=[(0, 0), (LL, 0), (LL, .06), (0, .06)])
    # Fascia, quad gutter, downpipes and eave lining.
    ring = lambda o: [(-o, -o), (W + o, -o), (W + o, D + o), (-o, D + o)]
    zf = zt(-(F0 + EAVE)) + .0
    sweep("eaves-fascia", "fascia_paint", ring(EAVE), [(0, SOFFIT - .02), (.020, SOFFIT - .02), (.020, zf), (0, zf)], closed=True)
    gz = zf - .012
    outer = [(0, gz - .100), (-.075, gz - .100), (-.100, gz - .078), (-.112, gz - .02), (-.118, gz), (-.110, gz)]
    inner = [(-.110, gz - .004), (-.104, gz - .022), (-.094, gz - .074), (-.073, gz - .094), (-.004, gz - .094), (-.004, gz + .004), (0, gz + .004)]
    sweep("eaves-gutter", "fascia_paint", ring(EAVE), outer + inner, closed=True)
    for i, (a, b) in enumerate((((0, W), (-EAVE + .02, -.001)), ((0, W), (D + .001, D + EAVE - .02)))):
        box("eaves-soffit", "soffit_paint", -EAVE + .02, W + EAVE - .02, b[0], b[1], SOFFIT, SOFFIT + .006)
    box("eaves-soffit", "soffit_paint", -EAVE + .02, -.001, 0, D, SOFFIT, SOFFIT + .006)
    box("eaves-soffit", "soffit_paint", W + .001, W + EAVE - .02, 0, D, SOFFIT, SOFFIT + .006)
    for x in range(1, 5):
        for y0, y1 in ((-EAVE + .02, 0), (D, D + EAVE - .02)):
            box("eaves-soffit", "soffit_paint", x * 2.4 - .012, x * 2.4 + .012, y0, y1, SOFFIT - .003, SOFFIT)
    ring2 = [(0, 0), (W, 0), (W, D), (0, D)]
    sweep("eaves-soffit", "soffit_paint", ring2, [(0, SOFFIT - .019), (-.019, SOFFIT - .019), (-.019, SOFFIT), (0, SOFFIT)], closed=True)
    for x, y, dx, dy in ((.16, 0, 0, -1), (W - .16, 0, 0, -1), (.16, D, 0, 1), (W - .16, D, 0, 1)):
        q = lambda o, z: (x, y + dy * o, z)
        for a, b in zip([(EAVE + .055, gz - .1), (EAVE + .055, gz - .16), (.05, SOFFIT - .28)], [(EAVE + .055, gz - .16), (.05, SOFFIT - .28), (.05, GROUND - .05)]):
            stick("eaves-downpipe", "fascia_paint", q(*a), q(*b), .10, .05, side=(1, 0, 0))
        for z in (.45, 1.5):
            box("eaves-downpipe", "fascia_paint", x - .062, x + .062, y - .08 if dy < 0 else y, y if dy < 0 else y + .08, z, z + .025)


# ---------------------------------------------------------------- pipes and wires
def under_roof(pts):
    """Keeps a run under the rafters: where it meets an outside wall it slopes down to the top of the frame first."""
    out = []
    for i, p in enumerate(pts):
        if p[2] < 2.6 or min(p[0], p[1], W - p[0], D - p[1]) >= .9:
            out.append(p)
            continue
        inner = (max(.95, min(W - .95, p[0])), max(.95, min(D - .95, p[1])), p[2])
        drop = lambda q: q[2] < 2.6 and math.dist(q[:2], p[:2]) < 1e-6
        low = (p[0], p[1], PLATE + .012)
        out += [low, inner] if i and drop(pts[i - 1]) else [inner, low] if i + 1 < len(pts) and drop(pts[i + 1]) else [inner]
    return [p for i, p in enumerate(out) if i == 0 or math.dist(p, out[i - 1]) > 1e-4]


def services():
    hot, cold, pvc = "pipe_hot", "pipe_cold", "pvc"
    up = PLATE + .25
    kx, ky = 9.95, D - F0 - .045      # kitchen sink wall
    ly = 5.515                        # wall between bathroom and laundry holds the laundry taps on one side, vanity on the other
    # The kitchen pair comes down beside the window, then along to the sink.
    # Mains in through the slab at the laundry corner, up the wall, along the roof space, down to each fitting.
    for c, o in ((cold, 0), (hot, .06)):
        tube("plumbing-supply", c, under_roof([(F0 + .045, 5.62 + o, .05 if c == cold else 1.30), (F0 + .045, 5.62 + o, up), (2.2 + o, 5.62 + o, up), (2.2 + o, ly, up), (2.2 + o, ly, 1.05)]), .010)
        tube("plumbing-supply", c, under_roof([(2.2 + o, 5.62 + o, up), (2.92 + o, 5.62 + o, up), (2.92 + o, ly, up), (2.92 + o, ly, 1.25 if o == 0 else 1.25)]), .010)
        tube("plumbing-supply", c, under_roof([(2.92 + o, 5.62 + o, up), (11.02 + o, 5.62 + o, up), (11.02 + o, ky, up), (11.02 + o, ky, .62 + o), (kx + o, ky, .62 + o)]), .010)
        tube("plumbing-supply", c, under_roof([(1.0 + o, 5.62 + o, up), (1.0 + o, 3.505, up), (1.0 + o, 3.505, 1.05)]), .010)
        if c == cold:
            tube("plumbing-supply", c, under_roof([(2.62, 5.62, up), (2.62, 3.505, up), (2.62, 3.505, .2)]), .010)
    # Hot water unit on its own slab outside the laundry: cold in low, hot out high.
    hx, hy = -.35, 5.16
    box("plumbing-heater", "concrete", hx - .32, -.03, hy - .32, hy + .32, GROUND - .05, GROUND + .06)
    disc("plumbing-heater", "white_gloss", (hx, hy), .285, GROUND + .06, 1.42, n=28)
    disc("plumbing-heater", "white_gloss", (hx, hy), .285, 1.42, 1.47, n=28, r1=.20)
    tube("plumbing-supply", hot, [(hx + .25, hy, 1.30), (F0 + .045, hy, 1.30), (F0 + .045, 5.68, 1.30)], .010)
    tube("plumbing-supply", cold, [(F0 + .045, 5.62, .20), (F0 + .045, hy, .20), (hx + .25, hy, .20)], .010)
    # Drains. The 100 mm line falls at least 1 in 60 to the west side, 50 mm wastes at 1 in 40 or steeper. Each sink has a
    # trap: the bend of water that keeps drain air out.
    J = (1.9, 6.1)

    def trap(x, y, z, foot):
        tube("plumbing-waste", pvc, [(x, y, z), (x, y, z - .15), (x + .03, y, z - .19), (x + .07, y, z - .19), (x + .10, y, z - .15), (x + .10, y, z - .10), (x + .13, y, z - .07),
                                     (x + .17, y, z - .07), (x + .20, y, z - .10), (x + .20, y, foot)], .025)
        return x + .20, y
    ky2 = D - IN - .31
    vx, vy = trap(1.95, 5.20, .74, -.48)
    lx, ly2 = trap(2.16, 5.86, .65, -.50)
    sx, sy = trap(10.0, ky2, .685, -.38)
    tube("plumbing-waste", pvc, [(2.75, 3.95, .05), (2.75, 3.95, -.44), (2.70, 5.0, -.47), (*J, -.57), (-1.2, J[1], -.63)], .05, n=12)
    tube("plumbing-waste", pvc, [(sx, sy, -.40), (3.4, J[1], -.53), (*J, -.57)], .05, n=12)
    for x, y, z in ((lx, ly2, -.50), (vx, vy, -.48)):
        tube("plumbing-waste", pvc, [(x, y, z), (*J, z - .05)], .025)
    tube("plumbing-waste", pvc, [(.95, 4.05, .0), (.95, 4.05, -.40), (1.02, 4.05, -.44), (1.10, 4.05, -.44), (1.17, 4.05, -.40), (1.24, 4.05, -.42), (*J, -.54)], .025)
    # The vent leaves the toilet drain and rises through the roof.
    tube("plumbing-vent", pvc, [(2.75, 3.95, -.44), (2.75, 3.62, -.40), (2.75, 3.505, -.32), (2.75, 3.505, 3.95)], .025)
    # Overflow relief gully: the drain's safety outlet, below the lowest fixture and above the ground.
    tube("plumbing-gully", pvc, [(-.45, 4.4, -.17), (-.45, 4.4, -.50), (-.45, J[1], -.60)], .05, n=12)
    disc("plumbing-gully", pvc, (-.45, 4.4), .080, -.19, -.160, n=20)
    disc("plumbing-gully", "stainless", (-.45, 4.4), .068, -.160, -.156, n=20)
    for x, y in ((2.75, 3.95), (.95, 4.05)):
        disc("plumbing-waste", pvc, (x, y), .055, -.02, .013, n=16)
    # Bathroom and laundry fans, ducted out through the eave.
    for y in (4.5, 6.3):
        box("fans-all", "white_gloss", 1.85, 2.15, y - .15, y + .15, CEIL - .012, CEIL)
        disc("fans-all", "white_plastic", (2.0, y), .13, CEIL + .012, CEIL + .21, n=16)
        tube("fans-all", "duct_foil", [(2.0, y, CEIL + .18), (1.8, y, 2.88), (1.2, y, 2.82), (.3, y, 2.60), (-.05, y, 2.35), (-.22, y, SOFFIT + .02)], .075, n=12)
        box("fans-all", "white_gloss", -.32, -.12, y - .1, y + .1, SOFFIT - .008, SOFFIT - .0005)
    # Meter box, then cables over the ceiling and down the studs to each point.
    box("electrical-board", "fascia_paint", -.012, .10, 7.02, 7.48, 1.15, 1.85)
    box("electrical-board", "fascia_paint", -.020, -.012, 7.05, 7.45, 1.18, 1.82)
    pts = [("x", 3.86, 1.0, .30, 1), ("x", 3.86, 3.36, 1.1, 1), ("x", 3.95, 4.00, 1.1, -1), ("x", 3.86, 6.80, 1.1, 1), ("x", 3.86, 9.4, .30, 1), ("x", 5.16, 1.2, .30, -1), ("x", 5.16, 5.6, .30, -1),
           ("x", 5.16, 3.45, 1.1, -1), ("x", 5.07, 2.4, .30, 1), ("y", 6.96, 2.95, 1.10, 1), ("y", 6.96, 6.4, .30, 1), ("y", 7.05, 6.9, .30, -1), ("y", D - F1, 9.0 - .25, 1.10, 1), ("y", D - F1, 11.25, 1.10, 1),
           ("y", 5.47, 2.75, 1.25, 1), ("x", F1, 1.0, .3, -1), ("x", F1, 9.5, .3, -1), ("x", W - F1, 3.6, .3, 1)]
    for ax, c, a, z, s in pts:
        # ax: the wall's normal axis; c: the frame face; s: +1 if the room is on the low side of c.
        inside = c + s * .045
        face = c - s * BOARD
        P = (lambda d, a_: (d, a_)) if ax == "x" else (lambda d, a_: (a_, d))
        x, y = P(inside, a)
        rise = 2.72
        tube("electrical-cable", "cable", under_roof([(F0 + .045, 7.25, 1.5), (F0 + .045, 7.25, rise), (x, 7.25, rise), (x, y, rise), (x, y, z)] if abs(y - 7.25) > .05 else
             [(F0 + .045, 7.25, 1.5), (F0 + .045, 7.25, rise), (x, y, rise), (x, y, z)]), .005, n=5, cap=False)
        lo, hi = sorted((face, face - s * .009))
        gp = z < 1.05 or z > 1.09 and (z == 1.10 and ax == "y") or z == 1.25
        hw, hh = (.058, .036) if gp else (.036, .058)
        r = (lo, hi, a - hw, a + hw) if ax == "x" else (a - hw, a + hw, lo, hi)
        rbox("electrical-plate", "white_plastic", *r, z - hh, z + hh, r=.002)
        blo, bhi = sorted((c, c + s * .05))
        b = (blo, bhi, a - .045, a + .045) if ax == "x" else (a - .045, a + .045, blo, bhi)
        box("electrical-box", "cable_box", *b, z - .03, z + .03)
    # Lighting cable from light to light over the batts, and the smoke alarm in the hall.
    run = [(F0 + .045, 7.25), *sorted(LIGHTS, key=lambda q: (round(q[1] / 2.4), q[0] if round(q[1] / 2.4) % 2 else -q[0]))]
    for (xa, ya), (xb, yb) in zip(run[1:], run[2:]):
        tube("electrical-cable", "cable", [(xa, ya, CEIL + .07), (xa, ya, 2.70), (xb, ya, 2.70), (xb, yb, 2.70), (xb, yb, CEIL + .07)], .004, n=4, cap=False)
    disc("lights-all", "white_plastic", (4.5, 3.1), .058, CEIL - .042, CEIL, n=28)
    for x, y in LIGHTS:
        disc("lights-all", "white_plastic", (x, y), .052, CEIL - .004, CEIL + .001, n=20)
        disc("lights-all", "lamp", (x, y), .036, CEIL - .0055, CEIL - .0045, n=16)
        disc("lights-all", "brushed_steel", (x, y), .036, CEIL + .01, CEIL + .075, n=12)


LIGHTS = [(6.7, 1.5), (10.2, 1.5), (6.7, 3.6), (10.2, 3.6), (6.7, 5.6), (10.2, 5.6), (9.2, 7.6), (10.8, 7.6), (9.2, 9.0), (10.8, 9.0),
          (4.5, 1.6), (4.5, 4.4), (4.5, 7.2), (2.0, 1.8), (.9, 4.5), (3.0, 4.5), (3.0, 6.3), (1.2, 6.3), (2.0, 8.4), (6.6, 8.4)]


def export(name, objs):
    bpy.ops.object.select_all(action="DESELECT")
    for o in objs:
        o.select_set(True)
    p = os.path.join(OUT, name)
    bpy.ops.export_scene.gltf(filepath=p, export_format="GLB", use_selection=True, export_apply=True, export_materials="EXPORT",
                              export_animations=False, export_yup=True, export_tangents=False, export_extras=False)
    return p


CORE = ("slab", "pods", "steel", "membrane", "frame", "batts", "wrap", "flashing", "ties", "furring", "trusses", "ceilbatts", "sarking",
        "battens", "plumbing", "fans", "electrical", "waterproofing", "tiles", "lights", "greenery")


def write_solids():
    """The closed solids as numbers (client/levels/see_through_house/house_solids.gd), for drawing cut faces. Stops the
    build if a solid is wound inside out."""
    parts, mats, heads, pts, cor, wrong, sheets = [], [], [], [], [], [], {}
    for name, mat, p, t, closed, vol, bulges in geom.solids():
        word = name.split("-")[0]
        if word in ("street", "neighbours", "plants", "glass"):
            continue
        if not closed:
            sheets[name] = sheets.get(name, 0) + 1
            continue
        if vol < -1e-9:
            wrong.append((name, mat, tuple(round(c, 2) for c in p[0])))
        for lst, v in ((parts, name), (mats, mat)):
            if v not in lst:
                lst.append(v)
        heads += [parts.index(name), mats.index(mat), len(pts), len(p), len(cor), 3 * len(t), int(bulges), 0]
        pts += [(q[0], q[2], D - q[1]) for q in p]
        cor += [i for q in t for i in q]
    if wrong:
        sys.exit("solids wound inside out: %d, first %s" % (len(wrong), wrong[:12]))
    b64 = lambda fmt, v: base64.b64encode(struct.pack("<%d%s" % (len(v), fmt), *v)).decode()
    strs = lambda v: "PackedStringArray(%s)" % ", ".join('"%s"' % x for x in v)
    with open(os.path.join(OUT, "house_solids.tres"), "w", newline="\n") as f:
        f.write('[gd_resource type="Resource" script_class="RWHouseSolids" load_steps=2 format=4]\n\n'
                '[ext_resource type="Script" path="res://levels/see_through_house/house_solids.gd" id="1"]\n\n[resource]\nscript = ExtResource("1")\n'
                'part_names = %s\nmaterial_names = %s\nheads = PackedInt32Array(%s)\npoints = PackedByteArray("%s")\ncorners = PackedByteArray("%s")\n'
                % (strs(parts), strs(mats), ", ".join(map(str, heads)), b64("f", [c for q in pts for c in q]), b64("i", cor)))
    print("solids", len(heads) // 8, "points", len(pts), "open sheets", sheets)


def main():
    import fitout
    bpy.ops.wm.read_factory_settings(use_empty=True)
    slab()
    walls()
    linings()
    windows()
    roof_frame()
    roof_cover()
    services()
    fitout.build(sys.modules[__name__])
    write_solids()
    objs = geom.build({})
    site = [o for n, o in objs.items() if n.split("-")[0] in fitout.SITE]
    core = [o for n, o in objs.items() if n.split("-")[0] in CORE and o not in site]
    shell = [o for o in objs.values() if o not in site and o not in core]
    tri = {}
    for n, o in objs.items():
        # What the export writes: a face whose corners run together has no triangles left.
        k = n.split("-")[0]
        o.data.calc_loop_triangles()
        tri[k] = tri.get(k, 0) + len(o.data.loop_triangles)
    man = {"source": "tools/see_through_house/build_house.py", "blender": bpy.app.version_string, "licence": "made here, project-owned",
           "triangles_per_layer": dict(sorted(tri.items())), "triangles": sum(tri.values()), "files": {}}
    for f, o in (("house_core.glb", core), ("house_shell.glb", shell), ("site.glb", site)):
        p = export(f, o)
        man["files"][f] = {"bytes": os.path.getsize(p), "sha256": hashlib.sha256(open(p, "rb").read()).hexdigest(), "parts": len(o)}
    json.dump(man, open(os.path.join(OUT, "house-manifest.json"), "w", newline="\n"), indent=1)
    print(json.dumps(man["triangles_per_layer"]), man["triangles"], {k: v["bytes"] for k, v in man["files"].items()})


if __name__ == "__main__":
    sys.modules["build_house"] = sys.modules[__name__]
    main()
