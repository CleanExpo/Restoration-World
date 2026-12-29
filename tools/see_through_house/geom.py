"""Shape helpers for the see-through house: every part is a mesh with real-world UVs (1 unit = 1 metre)."""
import math
import random

import bmesh
import bpy
from mathutils import Matrix, Vector

PARTS = {}
RND = random.Random(7)


class Part:
    def __init__(self, name):
        self.name, self.v, self.f, self.uv, self.m, self.s, self.mats = name, [], [], [], [], [], []

    def face(self, mat, pts, uvs, smooth=False):
        if mat not in self.mats:
            self.mats.append(mat)
        n = len(self.v)
        self.v.extend(tuple(p) for p in pts)
        self.f.append(tuple(range(n, n + len(pts))))
        self.uv.append([tuple(u) for u in uvs])
        self.m.append(self.mats.index(mat))
        self.s.append(smooth)


def part(name):
    if name not in PARTS:
        PARTS[name] = Part(name)
    return PARTS[name]


def world_uv(pts, grain=None, off=(0, 0)):
    """Flat projection in metres along the face's main axis. grain 'x'/'y'/'z' turns the picture so u runs that way."""
    a, b, c = Vector(pts[0]), Vector(pts[1]), Vector(pts[2])
    n = (b - a).cross(c - b)
    ax = max(range(3), key=lambda i: abs(n[i]))
    iu, iv = {0: (1, 2), 1: (0, 2), 2: (0, 1)}[ax]
    if grain is not None and "xyz".index(grain) == iv:
        iu, iv = iv, iu
    return [(p[iu] + off[0], p[iv] + off[1]) for p in pts]


def poly(name, mat, pts, grain=None, uvs=None, smooth=False, off=(0, 0)):
    part(name).face(mat, pts, uvs or world_uv(pts, grain, off), smooth)


def box(name, mat, x0, x1, y0, y1, z0, z1, grain=None, skip="", jitter=False):
    """An upright box. skip: faces to leave out, from 'xXyYzZ' (lower case = low side)."""
    if x1 - x0 < 1e-5 or y1 - y0 < 1e-5 or z1 - z0 < 1e-5:
        return
    off = (RND.random() * 3, RND.random() * 3) if (grain or jitter) else (0, 0)
    p = lambda i, j, k: ((x0, x1)[i], (y0, y1)[j], (z0, z1)[k])
    faces = {"x": [p(0, 1, 0), p(0, 0, 0), p(0, 0, 1), p(0, 1, 1)], "X": [p(1, 0, 0), p(1, 1, 0), p(1, 1, 1), p(1, 0, 1)],
             "y": [p(0, 0, 0), p(1, 0, 0), p(1, 0, 1), p(0, 0, 1)], "Y": [p(1, 1, 0), p(0, 1, 0), p(0, 1, 1), p(1, 1, 1)],
             "z": [p(0, 1, 0), p(1, 1, 0), p(1, 0, 0), p(0, 0, 0)], "Z": [p(0, 0, 1), p(1, 0, 1), p(1, 1, 1), p(0, 1, 1)]}
    for k, f in faces.items():
        if k not in skip:
            poly(name, mat, f, grain, off=off)


def _append(name, mat, bm, grain=None, smooth=True, flat_big=False):
    bm.normal_update()
    for f in bm.faces:
        pts = [v.co.copy() for v in f.verts]
        poly(name, mat, pts, grain, smooth=smooth)


def rbox(name, mat, x0, x1, y0, y1, z0, z1, r=0.003, seg=1, grain=None, turn=0.0, about=None):
    """A box with eased edges (r metres). turn: degrees about the vertical through `about`."""
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co = Vector(((x0 + x1) / 2 + v.co.x * (x1 - x0), (y0 + y1) / 2 + v.co.y * (y1 - y0), (z0 + z1) / 2 + v.co.z * (z1 - z0)))
    if r > 0:
        r = min(r, (x1 - x0) * .49, (y1 - y0) * .49, (z1 - z0) * .49)
        bmesh.ops.bevel(bm, geom=list(bm.edges), offset=r, segments=seg, profile=0.5, affect="EDGES")
    if turn:
        c = Vector((about[0], about[1], 0))
        bmesh.ops.rotate(bm, verts=bm.verts, cent=c, matrix=Matrix.Rotation(math.radians(turn), 3, "Z"))
    _append(name, mat, bm, grain)
    bm.free()


def stick(name, mat, p0, p1, wide, deep, side=None, uoff=None):
    """A straight member from p0 to p1. wide: across `side` (default: horizontal, square to it); deep: the other way.
    The grain runs along the member."""
    p0, p1 = Vector(p0), Vector(p1)
    d = p1 - p0
    L = d.length
    if L < 1e-4:
        return
    d /= L
    s = Vector(side) if side else (Vector((0, 0, 1)).cross(d) if abs(d.z) < 0.99 else Vector((1, 0, 0)))
    s = (s - d * s.dot(d)).normalized()
    t = d.cross(s)
    s, t = s * wide / 2, t * deep / 2
    ou, ov = uoff if uoff else (RND.random() * 2.4, RND.random() * 0.6)
    ring = [-s - t, s - t, s + t, -s + t]
    dims = [wide, deep, wide, deep]
    for i in range(4):
        a, b = ring[i], ring[(i + 1) % 4]
        v = ov + i * 0.11
        poly(name, mat, [p0 + a, p0 + b, p1 + b, p1 + a], uvs=[(ou, v), (ou, v + dims[i]), (ou + L, v + dims[i]), (ou + L, v)])
    e = [(ou, ov), (ou + wide, ov), (ou + wide, ov + deep), (ou, ov + deep)]
    poly(name, mat, [p0 + ring[i] for i in (3, 2, 1, 0)], uvs=e)
    poly(name, mat, [p1 + ring[i] for i in (0, 1, 2, 3)], uvs=e)


def tube(name, mat, pts, r, n=8, cap=True):
    """A pipe through the points, mitred at the bends."""
    pts = [Vector(p) for p in pts]
    rings = []
    ref = None
    for i, p in enumerate(pts):
        a = (p - pts[i - 1]).normalized() if i else (pts[1] - p).normalized()
        b = (pts[i + 1] - p).normalized() if i < len(pts) - 1 else a
        t = (a + b).normalized() if (a + b).length > 1e-6 else a
        if ref is None:
            ref = Vector((0, 0, 1)) if abs(t.z) < 0.9 else Vector((1, 0, 0))
        s = (ref - t * ref.dot(t)).normalized()
        u = t.cross(s)
        k = 1 / max(0.5, t.dot(a))
        ref = s
        ax = (b - a)
        ring = []
        for j in range(n):
            q = s * math.cos(2 * math.pi * j / n) + u * math.sin(2 * math.pi * j / n)
            if ax.length > 1e-6:
                m = ax.normalized()
                q = q + m * q.dot(m) * (k - 1)
            ring.append(p + q * r)
        rings.append(ring)
    L = 0.0
    for i in range(len(pts) - 1):
        l = (pts[i + 1] - pts[i]).length
        for j in range(n):
            k = (j + 1) % n
            poly(name, mat, [rings[i][j], rings[i][k], rings[i + 1][k], rings[i + 1][j]],
                 uvs=[(L, j * .05), (L, j * .05 + .05), (L + l, j * .05 + .05), (L + l, j * .05)], smooth=True)
        L += l
    if cap:
        poly(name, mat, rings[0][::-1])
        poly(name, mat, rings[-1])


def disc(name, mat, c, r, z0, z1, n=24, r1=None, smooth=True):
    """An upright round: radius r at z0 and r1 at z1."""
    r1 = r if r1 is None else r1
    a = [(c[0] + r * math.cos(2 * math.pi * i / n), c[1] + r * math.sin(2 * math.pi * i / n), z0) for i in range(n)]
    b = [(c[0] + r1 * math.cos(2 * math.pi * i / n), c[1] + r1 * math.sin(2 * math.pi * i / n), z1) for i in range(n)]
    for i in range(n):
        j = (i + 1) % n
        poly(name, mat, [a[i], a[j], b[j], b[i]], uvs=[(i * .1, z0), (i * .1 + .1, z0), (i * .1 + .1, z1), (i * .1, z1)], smooth=smooth)
    poly(name, mat, b)
    poly(name, mat, a[::-1])


def sweep(name, mat, path, profile, closed=False, inward=1):
    """Runs a (distance, height) profile along a flat path of (x, y) points with mitred corners. Distance is measured to
    the left of the direction of travel (inward=1) or to the right (-1)."""
    n = len(path)
    P = [Vector((p[0], p[1])) for p in path]

    def at(i, d):
        def normal(a, b):
            t = (b - a).normalized()
            return Vector((-t.y, t.x)) * inward
        prev = P[i - 1] if (i > 0 or closed) else None
        nxt = P[(i + 1) % n] if (i < n - 1 or closed) else None
        if prev is None:
            return P[i] + normal(P[i], nxt) * d
        if nxt is None:
            return P[i] + normal(prev, P[i]) * d
        a, b = normal(prev, P[i]), normal(P[i], nxt)
        m = (a + b)
        return P[i] + m * (d / max(1e-6, m.dot(a)))
    acc = [0.0]
    for q in range(1, len(profile)):
        acc.append(acc[-1] + math.dist(profile[q - 1], profile[q]))
    run = 0.0
    segs = n if closed else n - 1
    cw = sum((profile[i][0] * profile[(i + 1) % len(profile)][1] - profile[(i + 1) % len(profile)][0] * profile[i][1]) for i in range(len(profile))) < 0
    for i in range(segs):
        j = (i + 1) % n
        L = (P[j] - P[i]).length
        for q in range(len(profile)):
            q2 = (q + 1) % len(profile)
            (d0, z0), (d1, z1) = profile[q], profile[q2]
            pts = [(*at(i, d0), z0), (*at(j, d0), z0), (*at(j, d1), z1), (*at(i, d1), z1)]
            v0 = acc[q]
            v1 = acc[q2] if q2 else acc[q] + math.dist(profile[q], profile[0])
            uv = [(run, v0), (run + L, v0), (run + L, v1), (run, v1)]
            if cw != (inward > 0):
                pts, uv = pts[::-1], uv[::-1]
            poly(name, mat, pts, uvs=uv)
        run += L
    if not closed:
        for i in (0, n - 1):
            ring = [(*at(i, d), z) for d, z in profile]
            if (i == 0) == (cw != (inward > 0)):
                ring = ring[::-1]
            poly(name, mat, ring)


def panels(a0, a1, z0, z1, holes):
    """The rectangles left of a wall a0..a1 by z0..z1 after its holes [(a0, a1, z0, z1)] are cut out. Holes may overlap."""
    cuts = sorted({a0, a1, *(min(max(c, a0), a1) for h in holes for c in h[:2])})
    out = []
    for lo, hi in zip(cuts, cuts[1:]):
        if hi - lo < 1e-6:
            continue
        at = z0
        for h in sorted((h for h in holes if h[0] < hi - 1e-6 and h[1] > lo + 1e-6), key=lambda h: h[2]):
            if h[2] > at:
                out.append((lo, hi, at, min(h[2], z1)))
            at = max(at, h[3])
            if at >= z1:
                break
        if at < z1:
            out.append((lo, hi, at, z1))
    return out


def solids():
    """Splits every part into its separate pieces. Yields (part, material, points, triangles, closed, volume, bulges):
    closed if every edge joins two faces, bulges if no point lies outside any face."""
    for name, p in PARTS.items():
        key, up, ids = {}, [], []

        def root(i):
            while up[i] != i:
                up[i] = up[up[i]]
                i = up[i]
            return i
        for v in p.v:
            k = tuple(round(c, 5) for c in v)
            if k not in key:
                key[k] = len(up)
                up.append(len(up))
            ids.append(key[k])
        pos = list(key)
        for f in p.f:
            for i in f[1:]:
                up[root(ids[i])] = root(ids[f[0]])
        groups = {}
        for f, m in zip(p.f, p.m):
            groups.setdefault(root(ids[f[0]]), []).append((f, m))
        for g in groups.values():
            at, pts, tris, edges = {}, [], [], {}
            for f, _ in g:
                q = []
                for i in f:
                    i = ids[i]
                    if i not in at:
                        at[i] = len(pts)
                        pts.append(Vector(pos[i]))
                    if not q or (q[-1] != at[i] and q[0] != at[i]):
                        q.append(at[i])
                for i in range(len(q)):
                    e = (q[i], q[(i + 1) % len(q)])
                    edges[e] = edges.get(e, 0) + 1
                tris += [(q[0], q[i], q[i + 1]) for i in range(1, len(q) - 1)]
            closed = all(edges.get((b, a), 0) == n for (a, b), n in edges.items())
            twisted = any(n > 1 for n in edges.values())
            o = pts[0]
            vol = sum((pts[a] - o).dot((pts[b] - o).cross(pts[c] - o)) for a, b, c in tris) / 6
            bulges = True
            for a, b, c in tris:
                n = (pts[b] - pts[a]).cross(pts[c] - pts[a])
                if n.length > 1e-10 and any(n.normalized().dot(q - pts[a]) > 2e-5 for q in pts):
                    bulges = False
                    break
            yield name, p.mats[g[0][1]], pts, tris, closed or twisted and all((edges.get((b, a), 0) + n) % 2 == 0 for (a, b), n in edges.items()), vol, bulges


def build(materials):
    """Turns every Part into a Blender object. Returns {name: object}."""
    out = {}
    for name, p in PARTS.items():
        me = bpy.data.meshes.new(name)
        me.from_pydata(p.v, [], p.f)
        uvl = me.uv_layers.new(name="UVMap")
        k = 0
        for f, uv in zip(p.f, p.uv):
            # A picture squeezed to a line has no direction, which the game draws as a burst of light.
            if abs(sum(uv[i][0] * uv[i - 1][1] - uv[i - 1][0] * uv[i][1] for i in range(len(uv)))) < 1e-9:
                uv = world_uv([p.v[i] for i in f])
            for t in uv:
                uvl.data[k].uv = t
                k += 1
        for m in p.mats:
            if m not in materials:
                materials[m] = bpy.data.materials.new(m)
            me.materials.append(materials[m])
        me.polygons.foreach_set("material_index", p.m)
        me.polygons.foreach_set("use_smooth", p.s)
        me.update()
        ob = bpy.data.objects.new(name, me)
        bpy.context.scene.collection.objects.link(ob)
        if any(p.s):
            # Join points the smooth faces share, then weight normals by face size so flats stay flat and edges catch light.
            bm = bmesh.new()
            bm.from_mesh(me)
            sm = [v for v in bm.verts if any(f.smooth for f in v.link_faces)]
            bmesh.ops.remove_doubles(bm, verts=sm, dist=1e-6)
            bm.to_mesh(me)
            bm.free()
            mod = ob.modifiers.new("wn", "WEIGHTED_NORMAL")
            mod.keep_sharp = True
        out[name] = ob
    return out
