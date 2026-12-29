"""Kitchen, bathroom, laundry, furniture and the lot round the house. Called by build_house.py."""
import math

import geom
from geom import RND, box, disc, poly, rbox, stick, sweep, tube

SITE = {"ground", "soil", "paving", "fence", "plants", "street", "neighbours"}


def rod(name, mat, a, b, r, n=16):
    tube(name, mat, [a, b], r, n=n)


def cabinet(n, x0, x1, y0, y1, z0, z1, face, doors, mat="cabinet_paint", kick=True, drawers=False, handle="black_metal", top=True):
    """A hollow carcass (top=False under a sink) with door fronts on one face ('x','X','y','Y'), 2 mm gaps and slim handles."""
    k = .10 if kick else 0
    t = .018
    c = [x0, x1, y0, y1]
    i = {"x": 0, "X": 1, "y": 2, "Y": 3}[face]
    s = -1 if face in "xy" else 1
    q = list(c)
    q[i] -= s * t
    p, lo, hi = .016, z0 + k, z1
    box(n, mat, *q, lo, lo + p)
    if top:
        box(n, mat, *q, hi - p, hi)
        hi -= p
    lo += p
    if i > 1:   # sides, then the back
        box(n, mat, q[0], q[0] + p, q[2], q[3], lo, hi)
        box(n, mat, q[1] - p, q[1], q[2], q[3], lo, hi)
        box(n, mat, q[0] + p, q[1] - p, *((q[3] - p, q[3]) if i == 2 else (q[2], q[2] + p)), lo, hi)
    else:
        box(n, mat, q[0], q[1], q[2], q[2] + p, lo, hi)
        box(n, mat, q[0], q[1], q[3] - p, q[3], lo, hi)
        box(n, mat, *((q[1] - p, q[1]) if i == 0 else (q[0], q[0] + p)), q[2] + p, q[3] - p, lo, hi)
    if kick:
        q2 = list(c)
        q2[i] -= s * .06
        box(n, "black_metal", *q2, z0, z0 + k)
    ax = 0 if face in "yY" else 2
    a0, a1 = c[ax], c[ax + 1]
    w = (a1 - a0) / doors
    rows = [(z0 + k + .002, z1 - .022)] if not drawers else [(z0 + k + .002 + j * (z1 - .02 - z0 - k) / 3, z0 + k + (j + 1) * (z1 - .02 - z0 - k) / 3 - .002) for j in range(3)]
    f0, f1 = sorted((c[i] - s * t, c[i]))
    for d in range(doors):
        for z_0, z_1 in rows:
            b0, b1 = a0 + d * w + .0015, a0 + (d + 1) * w - .0015
            r = (b0, b1, f0, f1) if ax == 0 else (f0, f1, b0, b1)
            rbox(n, mat, *r, z_0, z_1, r=.0015)
            h0, h1 = sorted((c[i] + s * .002, c[i] + s * .022))
            if drawers:
                m = (b0, b1)
                hb = ((m[0] + m[1]) / 2 - .09, (m[0] + m[1]) / 2 + .09)
                zz = (z_1 - .05, z_1 - .038)
            else:
                e = b1 - .045 if d % 2 == 0 else b0 + .033
                hb = (e, e + .012)
                zz = (z_1 - .22, z_1 - .05) if z0 < 1 else (z_0 + .04, z_0 + .2)
            r = (*hb, h0, h1) if ax == 0 else (h0, h1, *hb)
            rbox(n, handle, *r, *zz, r=.003)


def tap(n, x, y, z, dx, dy, h=.30, reach=.20):
    m = "brushed_steel"
    pts = [(x, y, z), (x, y, z + h - .06)]
    for t in range(1, 7):
        a = math.pi * t / 6
        pts.append((x + dx * reach / 2 * (1 - math.cos(a)), y + dy * reach / 2 * (1 - math.cos(a)), z + h - .06 + reach / 2 * math.sin(a) * .8))
    pts.append((pts[-1][0], pts[-1][1], pts[-1][2] - .04))
    tube(n, m, pts, .011, n=10)
    disc(n, m, (x, y), .024, z, z + .035, n=16)
    rbox(n, m, x - .008, x + .008, y - .008, y + .008, z + .035, z + .10, r=.004)


def basin(n, mat, x0, x1, y0, y1, ztop, depth, r=.012, t=.012):
    """An open-topped bowl: four thin sides and a floor."""
    box(n, mat, x0, x1, y0, y1, ztop - depth, ztop - depth + t)
    for q in ((x0, x0 + t, y0, y1), (x1 - t, x1, y0, y1), (x0 + t, x1 - t, y0, y0 + t), (x0 + t, x1 - t, y1 - t, y1)):
        box(n, mat, *q, ztop - depth + t, ztop)
    disc(n, "brushed_steel", ((x0 + x1) / 2, (y0 + y1) / 2), .035, ztop - depth + t, ztop - depth + t + .003, n=16)


def top_with_hole(n, mat, x0, x1, y0, y1, z0, z1, h):
    for q in ((x0, h[0], y0, y1), (h[1], x1, y0, y1), (h[0], h[1], y0, h[2]), (h[0], h[1], h[3], y1)):
        box(n, mat, *q, z0, z1)


def kitchen(H):
    n, X, Y = "fitout-kitchen", H.W - H.IN, H.D - H.IN
    cabinet(n, 8.95, 9.55, Y - .58, Y, 0, .87, "y", 1, drawers=True)
    cabinet(n, 9.55, 10.45, Y - .58, Y, 0, .87, "y", 2, top=False)
    cabinet(n, 10.45, 11.05, Y - .58, Y, 0, .87, "y", 1)
    cabinet(n, 11.05, X, Y - .58, Y, 0, .87, "y", 1)
    top_with_hole(n, "stone", 8.94, X, Y - .60, Y, .87, .90, (9.68, 10.32, Y - .50, Y - .12))
    basin(n, "brushed_steel", 9.68, 10.32, Y - .50, Y - .12, .885, .20)
    tap(n, 10.0, Y - .07, .90, 0, -1)
    y0 = 7.15
    cabinet(n, X - .58, X, y0, 7.75, 0, .87, "x", 1, drawers=True)
    cabinet(n, X - .58, X, 8.35, Y - .60, 0, .87, "x", 1)
    # Oven under a black glass cooktop.
    box(n, "black_metal", X - .57, X, 7.75, 8.35, .10, .87)
    rbox(n, "glass_dark", X - .585, X - .57, 7.755, 8.345, .16, .72, r=.003)
    rbox(n, "brushed_steel", X - .585, X - .57, 7.755, 8.345, .725, .86, r=.003)
    rbox(n, "brushed_steel", X - .625, X - .61, 7.82, 8.28, .66, .675, r=.005)
    for y in (7.84, 8.26):
        box(n, "brushed_steel", X - .62, X - .585, y - .005, y + .005, .662, .673)
    for y in (7.85, 7.95, 8.15, 8.25):
        rod(n, "black_metal", (X - .605, y, .79), (X - .585, y, .79), .016)
    box(n, "stone", X - .60, X, y0 - .01, Y - .60, .87, .90)
    rbox(n, "glass_dark", X - .55, X - .05, 7.77, 8.33, .90, .906, r=.002)
    cabinet(n, X - .34, X, y0, 7.75, 1.50, 2.22, "x", 1, kick=False)
    cabinet(n, X - .34, X, 8.35, Y, 1.50, 2.22, "x", 2, kick=False)
    cabinet(n, X - .34, X, 7.75, 8.35, 1.72, 2.22, "x", 1, kick=False)
    rbox(n, "brushed_steel", X - .48, X, 7.76, 8.34, 1.64, 1.72, r=.004)
    for q in ((X - .008, X, y0, Y), (8.95, 9.03, Y - .008, Y), (10.98, X, Y - .008, Y)):
        box(n, "wall_tile", *q, .90, 1.50)
    box(n, "wall_tile", 9.03, 10.98, Y - .008, Y, .90, 1.02)
    # Refrigerator.
    for z0, z1 in ((.05, .62), (.63, 1.76)):
        rbox(n, "stainless", 8.25, 8.91, Y - .70, Y - .65, z0, z1, r=.008, seg=2)
    box(n, "black_metal", 8.26, 8.90, Y - .65, Y - .03, .02, 1.75)
    for z0, z1 in ((.40, .58), (.68, 1.1)):
        rbox(n, "brushed_steel", 8.30, 8.318, Y - .74, Y - .722, z0, z1, r=.005)
        for z in (z0 + .015, z1 - .015):
            box(n, "brushed_steel", 8.303, 8.315, Y - .73, Y - .70, z - .006, z + .006)
    # Island with a waterfall end and three stools.
    cabinet(n, 8.75, 10.55, 7.55, 8.10, 0, .86, "Y", 3, mat="cabinet_dark")
    box(n, "cabinet_dark", 8.75, 10.55, 7.53, 7.55, 0, .86)
    box(n, "stone", 8.70, 10.60, 7.20, 8.12, .86, .90)
    box(n, "stone", 8.70, 8.74, 7.20, 8.12, 0, .86)
    box(n, "stone", 10.56, 10.60, 7.20, 8.12, 0, .86)
    for x in (9.1, 9.65, 10.2):
        disc("furniture-stools", "walnut", (x, 7.05), .175, .63, .665, n=24)
        for a in range(4):
            t = math.pi / 4 + a * math.pi / 2
            rod("furniture-stools", "black_metal", (x + .10 * math.cos(t), 7.05 + .10 * math.sin(t), .63), (x + .19 * math.cos(t), 7.05 + .19 * math.sin(t), .008), .009, n=6)
    # Fruit bowl, boards, kettle: the clutter that makes a bench look used.
    disc("furniture-bits", "ceramic", (9.7, 7.72), .07, .90, .965, n=24, r1=.15)
    for i in range(5):
        a = i * 1.257
        ball("furniture-bits", ("fruit_green", "fruit_orange")[i % 2], (9.7 + .06 * math.cos(a), 7.72 + .06 * math.sin(a), .985), .038)
    rbox("furniture-bits", "walnut", 11.45, 11.72, 8.55, 8.575, .90, 1.28, r=.004)
    disc("furniture-bits", "stainless", (11.45, 8.85), .085, .90, 1.10, n=24, r1=.065)


def ball(n, mat, c, r, seg=10, rings=6, squash=1.0):
    P = lambda i, j: (c[0] + r * math.sin(math.pi * i / rings) * math.cos(2 * math.pi * j / seg),
                      c[1] + r * math.sin(math.pi * i / rings) * math.sin(2 * math.pi * j / seg), c[2] + r * squash * math.cos(math.pi * i / rings))
    for i in range(rings):
        for j in range(seg):
            q = [P(i, j), P(i + 1, j), P(i + 1, j + 1), P(i, j + 1)]
            q = q[1:] if i == 0 else (q[:3][:2] + q[3:] if i == rings - 1 else q)
            poly(n, mat, q, uvs=[(p[0], p[2]) for p in q], smooth=True)


def wet_rooms(H):
    n = "fitout-bath"
    y = 5.46 - .008
    cabinet(n, 1.35, 2.55, y - .46, y, .28, .84, "y", 2, mat="walnut_cab", kick=False, top=False)
    top_with_hole(n, "stone", 1.34, 2.56, y - .47, y, .84, .86, (1.70, 2.20, y - .40, y - .10))
    basin(n, "ceramic", 1.70, 2.20, y - .40, y - .10, .87, .13)
    tap(n, 1.95, y - .055, .86, 0, -1, h=.22, reach=.13)
    rbox(n, "mirror", 1.40, 2.50, y - .025, y - .003, 1.10, 1.95, r=.002)
    # Toilet suite.
    y = 3.56 + .008
    rbox(n, "ceramic", 2.57, 2.93, y, y + .17, .40, .84, r=.02, seg=3)
    rbox(n, "ceramic", 2.565, 2.935, y - .0, y + .18, .84, .87, r=.01, seg=2)
    rbox(n, "ceramic", 2.58, 2.92, y, y + .66, .012, .40, r=.06, seg=4)
    rbox(n, "ceramic", 2.565, 2.935, y + .20, y + .68, .40, .445, r=.02, seg=3)
    # Walk-in shower: screen, rail, rose, grate.
    rbox("glass-in", "glass", 1.345, 1.355, 3.57, 4.60, .02, 2.05, r=0)
    box(n, "black_metal", 1.338, 1.362, 3.568, 3.58, .012, 2.05)
    box(n, "black_metal", 1.338, 1.362, 3.568, 4.60, .010, .022)
    tube(n, "brushed_steel", [(1.0, y, 2.02), (1.0, y + .30, 2.05), (1.0, y + .30, 2.0)], .011, n=10)
    disc(n, "brushed_steel", (1.0, y + .30), .11, 1.985, 2.0, n=28)
    for x in (.93, 1.09):
        rod(n, "brushed_steel", (x, y, 1.05), (x, y + .05, 1.05), .028)
    disc(n, "brushed_steel", (.95, 4.05), .05, .012, .015, n=20)
    rod(n, "brushed_steel", (2.9, y + .06, 1.3), (3.6, y + .06, 1.3), .009)
    for x in (2.92, 3.58):
        rod(n, "brushed_steel", (x, y, 1.3), (x, y + .06, 1.3), .012)
    rbox("furniture-linen", "towel", 3.0, 3.45, y + .045, y + .075, .72, 1.312, r=.012, seg=2)

    n, y = "fitout-laundry", 5.57
    cabinet(n, 1.75, 2.58, y, y + .56, 0, .87, "Y", 2, top=False)
    top_with_hole(n, "stone", 1.74, 3.32, y, y + .60, .87, .90, (1.92, 2.40, y + .10, y + .48))
    basin(n, "brushed_steel", 1.92, 2.40, y + .10, y + .48, .89, .24)
    tap(n, 2.16, y + .05, .90, 0, 1, h=.26, reach=.16)
    box(n, "wall_tile", 1.74, 3.32, y, y + .008, .90, 1.50)
    box(n, "cabinet_paint", 3.28, 3.31, y, y + .58, 0, .87)
    cabinet(n, 1.75, 3.31, y, y + .34, 1.55, 2.22, "Y", 3, kick=False)
    # Front-loading washing machine, 600 x 600 x 850, and the two hoses that feed it.
    x0, x1, m = 2.645, 3.235, "fitout-washer"
    rbox(m, "white_gloss", x0, x1, y + .06, y + .62, .015, .855, r=.008, seg=2)
    rbox(m, "white_plastic", x0 + .004, x1 - .004, y + .62, y + .628, .74, .85, r=.002)
    c, f = ((x0 + x1) / 2, .42), y + .62
    rod(m, "stainless", (c[0], f, c[1]), (c[0], f + .022, c[1]), .205, n=40)
    rod(m, "glass_dark", (c[0], f + .021, c[1]), (c[0], f + .034, c[1]), .150, n=40)
    rod(m, "stainless", (x0 + .44, f + .006, .795), (x0 + .44, f + .026, .795), .026, n=24)
    box(m, "glass_dark", x0 + .24, x0 + .38, f + .007, f + .0095, .775, .815)
    for i, (x, mat) in enumerate(((2.92, "pipe_cold"), (2.98, "pipe_hot"))):
        rod("plumbing-taps", "brushed_steel", (x, y + .005, 1.25 - .28), (x, y + .055, 1.25 - .28), .014)
        disc("plumbing-taps", "brushed_steel", (x, y + .05), .013, .945, .97, n=12)
        tube("plumbing-hoses", "hose_grey", [(x, y + .05, .945), (x, y + .05, .84), (x - .01, y + .032, .70), (x, y + .030, .60), (x, y + .06, .60)], .0095, n=8)
        disc("plumbing-hoses", mat, (x, y + .05), .0125, .915, .945, n=12)


def cushion(n, mat, x0, x1, y0, y1, z0, z1, r=.05, turn=0, about=None):
    rbox(n, mat, x0, x1, y0, y1, z0, z1, r=r, seg=3, turn=turn, about=about)


def chair(n, x, y, turn):
    a = (x, y)
    r = lambda mat, x0, x1, y0, y1, z0, z1, e=.004, s=1: rbox(n, mat, x + x0, x + x1, y + y0, y + y1, z0, z1, r=e, seg=s, turn=turn, about=a)
    r("fabric_dark", -.22, .22, -.21, .22, .43, .48, .02, 2)
    r("fabric_dark", -.21, .21, .19, .23, .56, .84, .018, 2)
    for sx in (-.20, .175):
        r("walnut", sx, sx + .025, -.20, -.175, .008, .44)
        r("walnut", sx, sx + .025, .19, .215, .008, .80)
    r("walnut", -.19, .19, -.195, -.18, .39, .43)


def curtain(n, side, H, a0, a1, z0, z1, mat, waves):
    d0 = H.IN + .085
    pts = []
    N = waves * 4
    for i in range(N + 1):
        t = i / N
        a = a0 + (a1 - a0) * t
        pts.append((H.loc(side, a, d0 + .028 * math.sin(2 * math.pi * waves * t)), (a1 - a0) * t * 1.5))
    for (p, u), (q, v) in zip(pts, pts[1:]):
        f = [(*p, z0), (*q, z0), (*q, z1), (*p, z1)]
        poly(n, mat, f, uvs=[(u, z0), (v, z0), (v, z1), (u, z1)], smooth=True)


def bed(n, x, y, w, turn, doona="linen_blue"):
    """Head at (x, y), the bed runs 2.03 m along +y before turning."""
    a = (x, y)
    r = lambda mat, x0, x1, y0, y1, z0, z1, e, s: rbox(n, mat, x + x0, x + x1, y + y0, y + y1, z0, z1, r=e, seg=s, turn=turn, about=a)
    r("fabric_dark", -w / 2 - .04, w / 2 + .04, .0, .08, .10, 1.10, .03, 2)
    r("fabric_dark", -w / 2, w / 2, .08, 2.08, .12, .32, .02, 2)
    r("linen_white", -w / 2 + .01, w / 2 - .01, .09, 2.07, .32, .55, .05, 3)
    r(doona, -w / 2 - .04, w / 2 + .04, .62, 2.11, .36, .60, .05, 3)
    r("linen_white", -w / 2 - .035, w / 2 + .035, .55, .82, .37, .613, .05, 3)
    k = 2 if w > 1.2 else 1
    for i in range(k):
        c = (i - (k - 1) / 2) * w / 2
        r("linen_white", c - .33 if k > 1 else -.35, c + .33 if k > 1 else .35, .12, .50, .55, .68, .06, 3)
    for sx in (-w / 2 + .05, w / 2 - .10):
        for sy in (.15, 1.95):
            r("walnut", sx, sx + .05, sy, sy + .05, .012, .12, .004, 1)


def bedside(n, x0, x1, y0, y1, face):
    cabinet(n, x0, x1, y0, y1, .14, .50, face, 1, mat="walnut", kick=False, drawers=False)
    cx, cy = (x0 + x1) / 2, (y0 + y1) / 2
    for a in (x0 + .03, x1 - .03):
        for b in (y0 + .03, y1 - .03):
            rod(n, "black_metal", (a, b, .012), (a, b, .14), .010, n=6)
    disc(n, "ceramic", (cx, cy), .06, .50, .68, n=20, r1=.035)
    disc(n, "lampshade", (cx, cy), .13, .70, .90, n=24, r1=.10)


def rooms(H):
    X, Y, I = H.W - H.IN, H.D - H.IN, H.IN
    n = "furniture-living"
    box(n, "rug", 6.45, 9.25, .70, 3.10, .008, .020)
    # Sofa facing the television wall.
    rbox(n, "fabric_sofa", 8.75, 9.65, .75, 3.05, .12, .34, r=.03, seg=2)
    rbox(n, "fabric_sofa", 9.42, 9.68, .75, 3.05, .30, .80, r=.06, seg=3)
    for y0, y1 in ((.72, .94), (2.86, 3.08)):
        rbox(n, "fabric_sofa", 8.74, 9.66, y0, y1, .12, .60, r=.05, seg=3)
    for i in range(2):
        y0 = .945 + i * .957
        cushion(n, "fabric_sofa", 8.70, 9.43, y0, y0 + .950, .33, .48)
        cushion(n, "fabric_sofa", 9.24, 9.46, y0 + .01, y0 + .94, .46, .84, r=.07)
    cushion(n, "cushion_rust", 9.10, 9.24, 1.00, 1.42, .48, .88, r=.05, turn=8, about=(9.17, 1.2))
    cushion(n, "linen_white", 9.10, 9.24, 2.38, 2.80, .48, .88, r=.05, turn=-10, about=(9.17, 2.6))
    for x in (8.80, 9.58):
        for y in (.80, 2.96):
            rod(n, "walnut", (x, y, .008), (x, y, .13), .018, n=8)
    disc(n, "walnut", (7.75, 1.9), .42, .36, .39, n=40)
    disc(n, "walnut", (7.75, 1.9), .20, .02, .36, n=28)
    rbox(n, "book_a", 7.62, 7.84, 1.80, 1.96, .39, .415, r=.002, turn=12, about=(7.7, 1.9))
    rbox(n, "book_b", 7.64, 7.83, 1.81, 1.95, .415, .435, r=.002, turn=-6, about=(7.7, 1.9))
    cabinet(n, 5.18, 5.60, .85, 2.85, .16, .52, "X", 4, mat="walnut", kick=False)
    for y in (.95, 2.75):
        for x in (5.24, 5.52):
            rod(n, "black_metal", (x, y, .008), (x, y, .16), .012, n=6)
    rbox(n, "screen", 5.215, 5.245, 1.13, 2.57, .72, 1.54, r=.004)
    box(n, "black_metal", 5.172, 5.215, 1.6, 2.1, .95, 1.3)
    # Armchair, floor lamp, a picture and a pot plant.
    a = (7.2, 3.55)
    for q in ((-.36, .36, -.36, .36, .14, .34, .03), (-.30, .30, -.38, .22, .33, .46, .05), (-.36, .36, .22, .40, .30, .82, .06),
              (-.40, -.27, -.36, .38, .14, .58, .04), (.27, .40, -.36, .38, .14, .58, .04)):
        rbox(n, "fabric_dark", a[0] + q[0], a[0] + q[1], a[1] + q[2], a[1] + q[3], q[4], q[5], r=q[6], seg=3, turn=-14, about=a)
    for sx in (-.3, .3):
        for sy in (-.3, .3):
            rod(n, "walnut", (a[0] + sx, a[1] + sy, .008), (a[0] + sx, a[1] + sy, .16), .016, n=8)
    disc(n, "black_metal", (10.05, .62), .14, .008, .025, n=24)
    rod(n, "black_metal", (10.05, .62, .02), (10.05, .62, 1.45), .010, n=8)
    disc(n, "lampshade", (10.05, .62), .20, 1.42, 1.68, n=28, r1=.16)
    # Dining.
    n = "furniture-dining"
    rbox(n, "walnut", 8.95, 10.75, 4.90, 5.80, .71, .745, r=.006, seg=2)
    for x in (9.05, 10.59):
        for y in (4.98, 5.66):
            rbox(n, "walnut", x, x + .06, y, y + .06, .008, .71, r=.006)
    for x in (9.3, 9.85, 10.4):
        chair(n, x, 4.72, 180)
        chair(n, x, 5.98, 0)
    disc(n, "ceramic", (9.85, 5.35), .055, .745, .95, n=20, r1=.04)
    for i in range(16):
        t = RND.random() * 6.28
        l = .10 + .14 * RND.random()
        q = (9.85 + l * .6 * math.cos(t), 5.35 + l * .6 * math.sin(t), .95 + l)
        leafcard("greenery-in", q, .20)
        if i % 2 == 0:
            stem((9.85, 5.35, .90), q, .0025)
    for y in (5.1, 5.6):
        rod(n, "black_metal", (9.85, y, 1.62), (9.85, y, H.CEIL), .003, n=5)
        disc(n, "black_metal", (9.85, y), .15, 1.48, 1.62, n=28, r1=.03)
        disc(n, "lamp", (9.85, y), .10, 1.482, 1.484, n=20)
    # Bedrooms.
    bed("furniture-bed1", .28, 1.85, 1.53, -90)
    bedside("furniture-bed1", .27, .69, .53, .95, "X")
    bedside("furniture-bed1", .27, .69, 2.75, 2.81 + .02, "X") if False else None
    bed("furniture-bed2", 1.55, 7.09, 1.07, 0, "linen_green")
    bedside("furniture-bed2", 2.20, 2.62, 7.08, 7.46, "Y")
    bed("furniture-bed3", 6.9, 7.09, .92, 0, "linen_rust") if False else None
    # Bedroom 3 is set up as a study.
    n = "furniture-study"
    rbox(n, "walnut", 5.85, 7.45, 9.05, 9.70, .71, .74, r=.004)
    for x in (5.88, 7.38):
        for y in (9.08, 9.62):
            rbox(n, "black_metal", x, x + .04, y, y + .04, .012, .71, r=.003)
    rbox(n, "screen", 6.35, 6.95, 9.50, 9.52, .86, 1.20, r=.003)
    box(n, "black_metal", 6.62, 6.68, 9.52, 9.55, .74, 1.0)
    box(n, "black_metal", 6.52, 6.78, 9.45, 9.62, .74, .75)
    chair(n, 6.65, 8.75, 180)
    cabinet(n, 7.70, 8.08, 7.10, 8.70, 0.012, 1.9, "x", 4, mat="cabinet_paint", kick=False)
    # Built-in robe in bedroom 1: mirrored sliding doors.
    n = "fitout-robe"
    box(n, "cabinet_paint", I, 2.35, 2.87, 2.90, 2.10, H.CEIL - .066)
    box(n, "cabinet_paint", 2.33, 2.36, 2.87, 3.45, .012, H.CEIL - .066)
    for x0, x1, y in ((I, 1.32, 2.900), (1.28, 2.33, 2.925)):
        rbox(n, "aluminium", x0, x1, y, y + .022, .015, 2.10, r=.002)
        box(n, "mirror", x0 + .025, x1 - .025, y - .001, y + .001, .04, 2.075)
    for s, a, b, z in (("S", 7.05, 7.55, 2.28), ("S", 9.28, 9.78, 2.28), ("E", 1.12, 1.55, 2.28), ("E", 2.58, 2.98, 2.28), ("S", 1.0, 1.35, 2.28), ("S", 2.78, 3.12, 2.28), ("W", 7.5, 7.95, 2.28), ("W", 8.98, 9.42, 2.28)):
        curtain("furniture-curtains", s, H, a, b, .02, z, "curtain", 5)
    for s, a, b in (("S", 6.98, 9.84), ("E", 1.05, 3.05), ("S", .95, 3.17), ("W", 7.44, 9.48)):
        p, q = H.loc(s, a, H.IN + .085), H.loc(s, b, H.IN + .085)
        rod("furniture-curtains", "black_metal", (*p, 2.285), (*q, 2.285), .011, n=8)
    # Pictures.
    for x, y0, y1, z0, z1, m in ((3.848, 1.0, 1.9, 1.25, 1.85, "art_a"),):
        rbox("furniture-bits", "walnut", x - .025, x, y0, y1, z0, z1, r=.002)
        a, b, c, d = y0 + .03, y1 - .03, z0 + .03, z1 - .03
        poly("furniture-bits", m, [(x - .0262, b, c), (x - .0262, a, c), (x - .0262, a, d), (x - .0262, b, d)], uvs=[(0, 0), (1, 0), (1, 1), (0, 1)])
    rbox("furniture-bits", "walnut", 6.0, 7.5, 6.925, 6.95, 1.15, 1.95, r=.002)
    poly("furniture-bits", "art_b", [(6.03, 6.9238, 1.18), (7.47, 6.9238, 1.18), (7.47, 6.9238, 1.92), (6.03, 6.9238, 1.92)], uvs=[(0, 0), (1, 0), (1, 1), (0, 1)])
    disc("furniture-bits", "ceramic", (5.55, 6.55), .17, .008, .36, n=28, r1=.21)
    for i in range(46):
        t, l = RND.random() * 6.28, RND.random()
        q = (5.55 + .30 * l * math.cos(t), 6.55 + .30 * l * math.sin(t), .5 + .9 * RND.random())
        leafcard("greenery-in", q, .34)
        if i % 5 == 0:
            stem((5.55, 6.55, .34), q, .006)


def stem(a, b, r):
    """A thin bent stalk, so that leaves grow out of their pot. Leaves the random numbers as they were."""
    was = RND.getstate()
    m = (a[0] + (b[0] - a[0]) * .3, a[1] + (b[1] - a[1]) * .3, a[2] + (b[2] - a[2]) * .6)
    tube("greenery-in", "bark", [a, m, b], r, n=4)
    RND.setstate(was)


def leafcard(n, c, s, mat="leaves"):
    t, k = RND.random() * 6.28, (RND.random() - .5) * 1.4
    u = (math.cos(t), math.sin(t), 0)
    v = (-math.sin(t) * math.sin(k), math.cos(t) * math.sin(k), math.cos(k))
    h = s / 2
    P = lambda a, b: tuple(c[i] + u[i] * a * h + v[i] * b * h for i in range(3))
    o = (RND.randrange(2) * .5, RND.randrange(2) * .5)
    uv = [(o[0] + .01, o[1] + .01), (o[0] + .49, o[1] + .01), (o[0] + .49, o[1] + .49), (o[0] + .01, o[1] + .49)]
    poly(n, mat, [P(-1, -1), P(1, -1), P(1, 1), P(-1, 1)], uvs=uv, smooth=False)


def slab_uv(q, along, vscale=1.0):
    """UVs for a roof slope: u along the eave, v up the slope."""
    a, b = q[0], q[along]
    L = math.dist(a[:2], b[:2])
    d = ((b[0] - a[0]) / L, (b[1] - a[1]) / L)
    out = []
    for p in q:
        u = (p[0] - a[0]) * d[0] + (p[1] - a[1]) * d[1]
        out.append((u, math.sqrt(max(0, math.dist(p, a) ** 2 - u * u))))
    return out


def shrub(c, r, h, cards, mat="leaves"):
    for _ in range(cards):
        t, k = RND.random() * 6.28, math.acos(1 - RND.random())
        q = .75 + .25 * RND.random()
        leafcard("plants-shrubs", (c[0] + r * q * math.sin(k) * math.cos(t), c[1] + r * q * math.sin(k) * math.sin(t), c[2] + h * (.12 + .88 * q * math.cos(k))), .42 * min(1, r * 1.8), mat)


def tree(x, y, h, spread, cards):
    """A suburban gum: a leaning trunk that forks, bare limbs, and hanging leaf sprays in clumps at the ends."""
    z = -.26
    fork = h * .36
    lean = RND.uniform(-.25, .25)
    tube("plants-trees", "bark", [(x, y, z), (x + lean * .4, y, z + fork * .5), (x + lean, y + .05, z + fork)], .030 * h, n=8)
    limbs = 6
    for b in range(limbs):
        t = b * 2 * math.pi / limbs + RND.random() * .7
        k = RND.uniform(.45, .8)
        e = (x + lean + spread * k * math.cos(t), y + spread * k * math.sin(t), z + h * RND.uniform(.66, .9))
        m = (x + lean + (e[0] - x - lean) * .4, y + (e[1] - y) * .4, z + fork + (e[2] - z - fork) * .55)
        tube("plants-trees", "bark", [(x + lean, y + .05, z + fork - .1), m, e], .013 * h, n=5)
        for _ in range(cards // limbs):
            a, k, q = RND.random() * 6.28, math.acos(2 * RND.random() - 1), RND.random() ** .33
            leafcard("plants-trees", (e[0] + spread * .50 * q * math.sin(k) * math.cos(a), e[1] + spread * .50 * q * math.sin(k) * math.sin(a), e[2] - .2 + spread * .34 * q * math.cos(k)), .18 * h * RND.uniform(.65, 1.2), "gum")


def site(H):
    G = H.GROUND
    x0, x1, y0, y1 = -3.0, 15.0, -7.0, 19.0
    W, D = H.W, H.D
    path = (3.85, 5.15)
    bed = 1.0
    # Lawn round the house, garden beds along the front, path to the door, hardstand down the side.
    lawn = [(x0, 3.85, y0, -bed), (5.15, 12.4, y0, -bed), (x0, 0, -bed, D), (W, 12.4, -bed, D), (12.4, x1, 4.0, D), (x0, x1, D, y1)]
    for a in lawn:
        box("ground-lawn", "lawn", *a, G - .03, G)
    for a in ((.0, 3.85, -bed, 0), (5.15, W, -bed, 0)):
        box("ground-beds", "mulch", *a, G - .03, G + .012)
        box("paving-edge", "paver", a[0], a[1], a[2] - .05, a[2], G - .04, G + .03)
    box("paving-path", "paver", *path, y0, -1.25, G - .07, G + .012)
    box("paving-path", "paver", *path, -1.25, -.012, G - .07, -.170)
    box("paving-drive", "concrete", 12.4, x1, y0, 4.0, G - .10, G + .012)
    box("paving-patio", "paver", W + .012, 14.9, 4.05, 7.4, G - .07, -.170)
    box("paving-path", "paver", -1.0, -.012, 5.6, 6.9, G - .07, -.170)
    # Deep ground, so a cut through the house is a cut through the site as well.
    for a in ((-60, 60, y0, 0), (-60, 60, D, 70), (-60, 0, 0, D), (W, 60, 0, D)):
        box("soil-around", "soil", *a, -7, G - .03)
    box("soil-under", "soil", 0, W, 0, D, -7, -.3625)
    box("soil-sand", "sand", .0, W, .0, D, -.3625, -.3125)
    # Street, nature strip, and grass beyond.
    box("street-road", "asphalt", -60, 60, -17.0, -10.4, G - .4, G - .12)
    for y in (-10.4, -17.15):
        box("street-kerb", "concrete", -60, 60, y, y + .15, G - .3, G + .0)
    box("street-verge", "lawn", -60, 60, -10.25, y0, G - .3, G - .001, skip="z")
    box("street-verge", "lawn", -60, 60, -40, -17.15, G - .3, G - .001, skip="z")
    for a in ((-60, x0, y0, 70), (x1, 60, y0, 70), (x0, x1, y1, 70)):
        box("ground-far", "lawn", *a, G - .03, G - .002)
    # Steel sheet fence, 1.8 m, down both sides and across the back.
    def fence(p, q):
        L = math.dist(p, q)
        d = ((q[0] - p[0]) / L, (q[1] - p[1]) / L)
        nrm = (-d[1], d[0])
        n = int(L / .19)
        prof = [(0, 0), (.055, 0), (.075, .03), (.17, .03), (.19, 0)]
        for i in range(n):
            for (a, h), (b, k) in zip(prof, prof[1:]):
                A = lambda t, o, z: (p[0] + d[0] * (i * .19 + t) + nrm[0] * o, p[1] + d[1] * (i * .19 + t) + nrm[1] * o, z)
                f = [A(a, h, G), A(b, k, G), A(b, k, G + 1.78), A(a, h, G + 1.78)]
                poly("fence-sheet", "fence_paint", f)
        for z in (G + .02, G + 1.78):
            stick("fence-sheet", "fence_paint", (*p, z), (*q, z), .05, .04)
        for i in range(int(L / 2.38) + 1):
            c = (p[0] + d[0] * i * 2.38, p[1] + d[1] * i * 2.38)
            box("fence-sheet", "fence_paint", c[0] - .032, c[0] + .032, c[1] - .032, c[1] + .032, G - .02, G + 1.82)
    fence((x0, 1.0), (x0, y1))
    fence((x0, y1), (x1, y1))
    fence((x1, y1), (x1, 1.0))
    # Neighbouring houses, plain shapes only.
    for nx, ny in ((-18.5, 1.0), (18.6, .5), (3.0, 27.0), (-17.0, 28.0), (21, 27)):
        box("neighbours-all", "brick_pale", nx, nx + 13, ny, ny + 9, G, 2.15, skip="zZ")
        o, z, k = .5, 2.1, 2.1
        a, b, c_, d_ = (nx - o, ny - o, z), (nx + 13 + o, ny - o, z), (nx + 13 + o, ny + 9 + o, z), (nx - o, ny + 9 + o, z)
        r0, r1 = (nx + 4.6, ny + 4.5, z + k), (nx + 8.4, ny + 4.5, z + k)
        for f in ([a, b, r1, r0], [c_, d_, r0, r1], [d_, a, r0], [b, c_, r1]):
            poly("neighbours-all", "roof_plain", f, uvs=slab_uv(f, 1))
        poly("neighbours-all", "soffit_paint", [d_, c_, b, a])
        box("neighbours-all", "fascia_paint", nx - o - .1, nx + 13 + o + .1, ny - o - .1, ny + 9 + o + .1, z - .06, z + .07)
        for wx in (1.2, 5.2, 9.2):
            box("neighbours-all", "glass_dark", nx + wx, nx + wx + 2.1, ny - .012, ny, .7, 2.0)
            box("neighbours-all", "glass_dark", nx + wx, nx + wx + 2.1, ny + 9, ny + 9.012, .7, 2.0)
        for wy in (1.5, 5.5):
            box("neighbours-all", "glass_dark", nx - .012, nx, ny + wy, ny + wy + 1.8, .8, 2.0)
            box("neighbours-all", "glass_dark", nx + 13, nx + 13.012, ny + wy, ny + wy + 1.8, .8, 2.0)
        for wx in (1.2, 5.2, 9.2):   # window frames and a sill
            for fx0, fx1, fz0, fz1 in ((wx - .05, wx + 2.15, 1.95, 2.0), (wx - .08, wx + 2.18, .62, .70), (wx - .05, wx, .7, 1.95), (wx + 2.1, wx + 2.15, .7, 1.95), (wx + 1.03, wx + 1.07, .7, 1.95)):
                box("neighbours-all", "white_paint", nx + fx0, nx + fx1, ny - .035, ny, fz0, fz1)
    # Their side and back fences and driveways.
    for a in ((-19.6, -19.55, 1.0, 45), (32.2, 32.25, 1.0, 45), (-19.6, -3.0, 19.0, 19.05), (15.0, 32.2, 19.0, 19.05), (-19.6, 32.2, 40.0, 40.05), (0.5, .55, 19.0, 40), (18.2, 18.25, 19.0, 40)):
        box("neighbours-fences", "fence_paint", *a, G - .02, G + 1.8)
    for x in (-5.6, 28.6):
        box("neighbours-fences", "concrete", x - 1.5, x + 1.5, y0, 1.0, G - .05, G + .012)
    for x in (.55, 1.35, 2.2, 3.05):
        shrub((x, -.52, G), .40, .55 + .15 * RND.random(), 46)
    for x in (6.0, 6.75, 7.6, 8.5, 9.35, 10.2, 11.1):
        shrub((x, -.52, G), .40, .50 + .20 * RND.random(), 46)
    for i in range(9):
        shrub((x0 + .6, 2.2 + i * 1.9, G), .55, 1.2 + .5 * RND.random(), 44)
    for i in range(8):
        shrub((-1.8 + i * 2.2, y1 - .7, G), .65, 1.4 + .6 * RND.random(), 44)
    for t in ((-1.4, -4.6, 5.4, 2.4), (11.6, 15.6, 6.4, 3.0), (1.0, 16.4, 5.4, 2.6)):
        tree(*t, 480)
    for t in ((-9, -9.0, 7.5, 3.4), (19.8, -8.9, 6.8, 3.0), (-24, 14, 10, 4.6), (33, 15, 10, 4.6), (12, 41, 12, 5.4), (-8, 44, 11, 5.2)):
        tree(*t, 300)
    # Loose tufts over the front lawn and the nature strip, thickest near the street where a person stands.
    left = 2600
    while left:
        gx, gy = RND.uniform(x0, 14.8), -.95 - 9.2 * RND.random() ** .8
        if path[0] - .05 < gx < path[1] + .05 and gy > y0 or gx > 12.35 and gy > y0 or gy > -1.1 or -10.2 > gy:
            continue
        left -= 1
        t, w, hh = RND.random() * math.pi, RND.uniform(.045, .075), RND.uniform(.03, .055)
        dx, dy = math.cos(t) * w, math.sin(t) * w
        o = (RND.randrange(2) * .5, RND.randrange(2) * .5)
        poly("plants-grass", "grass", [(gx - dx, gy - dy, G - .004), (gx + dx, gy + dy, G - .004), (gx + dx, gy + dy, G + hh), (gx - dx, gy - dy, G + hh)],
             uvs=[(o[0] + .01, o[1] + .008), (o[0] + .49, o[1] + .008), (o[0] + .49, o[1] + .49), (o[0] + .01, o[1] + .49)])
    # The rest of the suburb, a far line of trees all round.
    n, R, cx, cy = 28, 58, 6, 14
    for i in range(n):
        a, b = (2 * math.pi * k / n for k in (i, i + 1))
        p, q = (cx + R * math.cos(a), cy + R * math.sin(a)), (cx + R * math.cos(b), cy + R * math.sin(b))
        u0, u1 = i * .25, (i + 1) * .25
        poly("plants-far", "treeline", [(*q, G - .1), (*p, G - .1), (*p, 5.6), (*q, 5.6)], uvs=[(u1, .02), (u0, .02), (u0, .98), (u1, .98)])


def build(H):
    kitchen(H)
    wet_rooms(H)
    rooms(H)
    site(H)
