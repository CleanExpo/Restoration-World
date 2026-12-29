"""Makes every surface texture of the see-through house from maths alone (no photographs, no downloads).

Run:  python tools/see_through_house/make_textures.py [name ...]
Each surface gets <name>_diff.jpg (colour), <name>_nor.jpg (OpenGL normal) and <name>_orm.jpg (occlusion, roughness,
metallic). Every texture tiles seamlessly. SIZE_M is the real width and height one tile covers, so the game can draw it
at true scale: bricks are 230 x 76 mm on 10 mm joints because that is the brick the wall is built from.
Deterministic: the same seed gives the same picture. Writes textures-manifest.json (size, sha256, licence).
"""
import hashlib
import json
import os
import sys

import numpy as np
from PIL import Image
from scipy import ndimage as ndi

OUT = os.path.join(os.path.dirname(__file__), "..", "..", "client", "assets", "see_through_house", "textures")
MADE = {}


def noise(h, w, beta, seed, stretch=(1.0, 1.0)):
    """Seamless 1/f^beta noise, 0 mean, unit deviation. stretch >1 lengthens features along (y, x)."""
    r = np.random.default_rng(seed)
    fy = np.fft.fftfreq(h)[:, None] * h * stretch[0]
    fx = np.fft.rfftfreq(w)[None, :] * w * stretch[1]
    f = np.sqrt(fy ** 2 + fx ** 2)
    f[0, 0] = 1
    a = f ** (-beta / 2.0)
    a[0, 0] = 0
    n = np.fft.irfft2(a * np.exp(2j * np.pi * r.random(a.shape)), s=(h, w))
    return n / n.std()


def blur(a, s):
    return ndi.gaussian_filter(a, s, mode="wrap")


def mix(a, b, t):
    t = np.clip(t, 0, 1)[..., None]
    return np.asarray(a) * (1 - t) + np.asarray(b) * t


def srgb(r, g, b):
    return np.array([r, g, b]) / 255.0


def save(name, size_m, colour, height_m, rough, metal=0.0, ao=None):
    """colour HxWx3 (sRGB 0..1), height in metres, rough 0..1. size_m = (width, height) of the tile."""
    if ARGS and name not in ARGS:
        return
    h, w = height_m.shape
    dx = (np.roll(height_m, -1, 1) - np.roll(height_m, 1, 1)) / (2 * size_m[0] / w)
    dy = (np.roll(height_m, -1, 0) - np.roll(height_m, 1, 0)) / (2 * size_m[1] / h)
    n = np.dstack([-dx, dy, np.ones_like(dx)])  # image rows run down, OpenGL green runs up
    n /= np.linalg.norm(n, axis=2, keepdims=True)
    if ao is None:
        d = blur(height_m, w / 128) - height_m
        ao = 1 - np.clip(d / (np.abs(d).max() + 1e-9), 0, 1) * 0.5
    full = lambda v: np.broadcast_to(v, (h, w))
    maps = {"diff": colour, "nor": n * 0.5 + 0.5, "orm": np.dstack([full(ao), full(rough), full(metal)])}
    for k, m in maps.items():
        p = os.path.join(OUT, "%s_%s.jpg" % (name, k))
        Image.fromarray((np.clip(m, 0, 1) * 255 + 0.5).astype(np.uint8)).save(p, quality=90, subsampling=0)
        MADE[os.path.basename(p)] = {"px": [w, h], "size_m": list(size_m), "bytes": os.path.getsize(p),
                                     "sha256": hashlib.sha256(open(p, "rb").read()).hexdigest()}
    print(name, w, h)


def cells(h, w, size_m, cw, ch, offset, joint, wobble=0.0, seed=1):
    """Running-bond cells: returns (id, distance in metres to the cell edge past half the joint, column u, row v)."""
    y, x = np.mgrid[0:h, 0:w]
    X = (x + 0.5) * size_m[0] / w
    Y = (y + 0.5) * size_m[1] / h
    if wobble:
        X = X + noise(h, w, 2.2, seed) * wobble
        Y = Y + noise(h, w, 2.2, seed + 1) * wobble
    row = np.floor(Y / ch).astype(int)
    nrow = int(round(size_m[1] / ch))
    ncol = int(round(size_m[0] / cw))
    Xo = X + (row % nrow % 2) * offset * cw if not callable(offset) else X + offset(row % nrow) * cw
    col = np.floor(Xo / cw).astype(int)
    fx = Xo - col * cw
    fy = Y - row * ch
    d = np.minimum(np.minimum(fx, cw - fx), np.minimum(fy, ch - fy)) - joint / 2
    return (row % nrow) * 1000 + col % ncol, d, fx / cw, fy / ch


def per_cell(ids, seed, n=1):
    r = np.random.default_rng(seed)
    table = r.random((200000, n))
    return table[ids]


def brick():
    size, w, h = (1.92, 1.376), 2048, 1468
    ids, d, fu, fv = cells(h, w, size, 0.24, 0.086, 0.5, 0.010, wobble=0.0007, seed=3)
    face = np.clip(d / 0.0035, 0, 1)
    face = face * face * (3 - 2 * face)
    r = per_cell(ids, 11, 4)
    fine, mid, big = noise(h, w, 0.7, 5), noise(h, w, 1.6, 6), noise(h, w, 2.4, 7)
    a, b, c = srgb(150, 82, 60), srgb(178, 108, 80), srgb(112, 62, 50)
    col = mix(a, b, r[..., 0] * 0.9)
    col = mix(col, c, (r[..., 1] > 0.78) * 0.65 + (big > 1.1) * 0.12)
    col = col * (1 + 0.05 * mid + 0.055 * fine)[..., None]
    # Fine wire-cut drag marks and a few dark iron specks.
    drag = noise(h, w, 1.0, 8, (1.0, 0.12))
    col *= (1 + 0.03 * drag)[..., None]
    col = mix(col, srgb(62, 40, 36), (blur(noise(h, w, 0.0, 9), 1.1) > 0.82) * 0.55)
    mortar = srgb(188, 180, 166) * (1 + 0.05 * noise(h, w, 0.8, 10) + 0.03 * big)[..., None]
    col = mix(mortar, col, face)
    height = face * 0.0035 + face * (0.00025 * drag + 0.00022 * fine + 0.0006 * (r[..., 2] - 0.5)) \
        + (1 - face) * 0.00035 * noise(h, w, 0.9, 12)
    save("brick", size, col, height, 0.86 + 0.05 * (1 - face) + 0.02 * mid, ao=0.62 + 0.38 * np.clip(d / 0.006 + 0.6, 0, 1))


def pine(name="pine", tint=(1, 1, 1), size=(2.4, 0.6), w=2048, h=512, seed=20, knots=16):
    """Seasoned framing pine: grain runs along u (the length of the stick)."""
    y, x = np.mgrid[0:h, 0:w]
    v = y / h * size[1]
    u = x / w * size[0]
    warp = noise(h, w, 3.0, seed, (1.0, 5.0)) * 0.010
    r = np.random.default_rng(seed + 1)
    knot = np.zeros((h, w))
    for _ in range(knots):
        ku, kv, kr = r.random() * size[0], r.random() * size[1], 0.005 + 0.009 * r.random()
        du = (u - ku + size[0] / 2) % size[0] - size[0] / 2
        dv = (v - kv + size[1] / 2) % size[1] - size[1] / 2
        q = np.sqrt((du / 1.6) ** 2 + dv ** 2)
        warp += np.sign(dv) * kr * 0.9 * np.exp(-(du / (kr * 5)) ** 2 - (dv / (kr * 3)) ** 2)
        knot = np.maximum(knot, np.clip((kr - q) / 0.002, 0, 1))
    rings = 0.5 + 0.5 * np.sin(2 * np.pi * (v / size[1] * 58) + warp * 900)
    late = rings ** 5
    fibre = noise(h, w, 0.6, seed + 2, (1.0, 0.03))
    col = mix(srgb(226, 193, 143), srgb(192, 143, 88), late * 0.62)
    col = col * (1 + 0.03 * fibre + 0.035 * noise(h, w, 2.4, seed + 3))[..., None]
    col = mix(col, srgb(112, 68, 38), knot * 0.85) * np.array(tint)
    save(name, size, col, 0.00006 * fibre + 0.00008 * late - 0.0002 * knot, 0.72 - 0.06 * late)


def planks():
    size, w, h = (3.6, 1.44), 2048, 820
    ids, d, fu, fv = cells(h, w, size, 1.8, 0.18, lambda r: (r * 0.37) % 1.0, 0.0008)
    y, x = np.mgrid[0:h, 0:w]
    r = per_cell(ids, 31, 3)
    sh = (r[..., 1] * w).astype(int)
    grain = noise(h, w, 1.5, 32, (1.0, 0.014))[(y + (r[..., 2] * h).astype(int)) % h, (x + sh) % w]
    cath = noise(h, w, 2.8, 33, (1.0, 0.045))[(y + (r[..., 0] * h).astype(int)) % h, (x + sh) % w]
    lines = 0.5 + 0.5 * np.sin(cath * 9.0)
    col = mix(srgb(181, 149, 113), srgb(154, 121, 88), r[..., 0])
    col = mix(col, srgb(122, 90, 62), lines ** 4 * 0.22) * (1 + 0.05 * grain)[..., None]
    gap = np.clip(d / 0.0012, 0, 1)
    col = mix(srgb(70, 50, 36), col, 0.25 + 0.75 * gap)
    save("oak_floor", size, col, 0.0005 * gap + 0.00004 * grain, 0.42 + 0.05 * grain * 0.5 + 0.04 * lines)


def tiles(name, size, w, h, cw, ch, offset, joint, base, grout, rough, vein=0.0, seed=40, bevel=0.0015):
    ids, d, fu, fv = cells(h, w, size, cw, ch, offset, joint)
    r = per_cell(ids, seed, 2)
    face = np.clip(d / bevel, 0, 1)
    cloud = noise(h, w, 2.6, seed + 1)
    speck = blur(noise(h, w, 0.0, seed + 2), 0.8)
    col = np.array(base) * (1 + vein * (0.06 * cloud + 0.05 * speck) + (r[..., 0] - 0.5) * 0.03)[..., None]
    col = mix(np.array(grout) * (1 + 0.04 * noise(h, w, 0.6, seed + 3))[..., None], col, face)
    save(name, size, col, 0.0012 * face + 0.00003 * cloud + face * 0.0003 * (r[..., 1] - 0.5) * (fu - 0.5) * 2,
         np.where(face > 0.5, rough + 0.03 * vein * cloud, 0.9), ao=0.75 + 0.25 * face)


def plain():
    n = 1024
    f = lambda b, s, st=(1, 1): noise(n, n, b, s, st)
    white = np.ones((n, n, 3))
    # Paint on plasterboard: the faint orange peel a roller leaves.
    peel = blur(noise(n, n, 0.0, 50), 2.6)
    save("paint", (0.8, 0.8), white * srgb(238, 236, 230) * (1 + 0.004 * f(2.4, 51))[..., None],
         0.00012 * peel / peel.std() * 0.5, 0.72 + 0.02 * peel, ao=1.0)
    save("board_paper", (1.2, 1.2), white * srgb(188, 178, 160) * (1 + 0.03 * f(1.2, 52) + 0.03 * f(0.4, 53, (1, .1)))[..., None],
         0.00004 * f(0.8, 54), 0.92)
    # Poured concrete with trowel swirl, fine pores and curing blotches.
    pores = (blur(noise(n, n, 0.0, 55), 1.2) > 0.75) * 1.0
    col = white * srgb(166, 163, 156) * (1 + 0.06 * f(2.6, 56) + 0.03 * f(1.0, 57) - 0.18 * pores)[..., None]
    save("concrete", (2.0, 2.0), col, 0.0004 * f(1.8, 58) - 0.0008 * pores, 0.88 + 0.03 * f(2.0, 59))
    # Glasswool: matted fibres lying in every direction, in soft tufts.
    fib = sum(ndi.rotate(np.tile(noise(n, n, 0.5, 60 + i, (1.0, 0.05)), (1, 1)), a, reshape=False, mode="wrap") for i, a in enumerate((0, 90)))
    fib += f(1.0, 64, (0.12, 1.0)) + f(1.0, 65, (1.0, 0.12))
    fib /= fib.std()
    tuft = f(2.0, 66)
    col = mix(srgb(214, 176, 92), srgb(238, 212, 142), 0.5 + 0.22 * fib + 0.18 * tuft)
    save("glasswool", (0.6, 0.6), col, 0.0016 * fib + 0.0045 * tuft, 0.98)
    # Vapour-permeable wall wrap: a woven, faintly creased pale blue-grey sheet.
    y, x = np.mgrid[0:n, 0:n]
    weave = np.sin(2 * np.pi * x / 8) * np.sin(2 * np.pi * y / 8)
    crease = np.abs(f(2.6, 67))
    crease = np.exp(-(crease / 0.06) ** 2)
    col = white * srgb(206, 214, 220) * (1 + 0.02 * weave - 0.05 * blur(crease, 2) + 0.02 * f(2.2, 68))[..., None]
    save("wall_wrap", (1.0, 1.0), col, 0.00006 * weave + 0.0012 * blur(crease, 3) + 0.003 * f(3.0, 69), 0.55)
    # Reflective roof sarking: crinkled foil.
    crk = np.abs(f(2.2, 70)) + 0.6 * np.abs(f(2.0, 71))
    save("sarking", (1.2, 1.2), white * srgb(198, 203, 208) * (1 + 0.03 * f(2.0, 72))[..., None], 0.0022 * crk,
         0.36 + 0.06 * np.clip(crk, 0, 2), 0.85)
    # Loop-pile carpet, warm grey.
    r = np.random.default_rng(73)
    loops = blur(noise(n, n, 0.0, 74), 2.4)
    loops /= loops.std()
    col = mix(srgb(140, 131, 120), srgb(186, 177, 164), 0.5 + 0.28 * loops + 0.06 * f(0.0, 75))
    save("carpet", (0.4, 0.4), col * (1 + 0.02 * f(2.4, 76))[..., None], 0.0011 * loops, 0.97,
         ao=np.clip(0.72 + 0.2 * loops, 0.4, 1))
    # Sheet vinyl, soft stone look.
    save("vinyl", (1.0, 1.0), mix(srgb(168, 165, 158), srgb(190, 187, 180), 0.5 + 0.3 * f(2.2, 77) + 0.08 * f(0.5, 78)),
         0.00004 * f(1.0, 79), 0.45)
    # Reconstituted stone benchtop.
    sp = blur(noise(n, n, 0.0, 80), 1.0)
    col = white * srgb(232, 230, 225)
    col = mix(col, srgb(176, 172, 166), (sp > 0.55) * 0.5)
    col = mix(col, srgb(250, 250, 248), (sp < -0.6) * 0.7)
    save("stone", (0.6, 0.6), col, np.zeros((n, n)), 0.22)
    # Concrete roof tile: charcoal through-colour with sandy grit and light weathering.
    grit = f(0.4, 81)
    save("roof_tile", (1.2, 1.2), white * srgb(82, 82, 84) * (1 + 0.12 * grit + 0.12 * f(2.4, 82))[..., None],
         0.00035 * grit, 0.82 + 0.03 * f(1.8, 83))
    # Hardwood mulch and garden soil.
    chip = noise(n, n, 1.0, 84, (1.0, 0.3)) + noise(n, n, 1.0, 85, (0.3, 1.0))
    save("mulch", (1.0, 1.0), mix(srgb(52, 34, 24), srgb(128, 88, 58), 0.45 + 0.24 * chip), 0.006 * chip, 0.97,
         ao=np.clip(0.7 + 0.22 * chip, 0.25, 1))
    # Mown couch lawn seen from standing height.
    bl = noise(n, n, 0.6, 86, (0.25, 1.0)) + 0.7 * noise(n, n, 0.6, 87, (1.0, 0.4))
    col = mix(srgb(66, 82, 34), srgb(134, 146, 74), 0.45 + 0.2 * bl)
    col = mix(col, srgb(168, 156, 102), np.clip(0.10 * f(2.4, 88) + 0.04 * bl, 0, 0.3))
    save("lawn", (1.6, 1.6), col, 0.004 * bl, 0.95, ao=np.clip(0.75 + 0.18 * bl, 0.3, 1))
    # Woven upholstery and bed linen.
    y, x = np.mgrid[0:n, 0:n]
    wv = np.where((x // 8 + y // 8) % 2 == 0, np.sin(np.pi * (x % 8 + .5) / 8), np.sin(np.pi * (y % 8 + .5) / 8))
    save("fabric", (0.35, 0.35), white * srgb(214, 211, 204) * (0.86 + 0.14 * wv + 0.03 * f(0.4, 89))[..., None], 0.0004 * wv, 0.95)


def leaves():
    """Four sprigs of narrow leaves on clear ground, one per quarter of the sheet (colour with alpha, PNG)."""
    if ARGS and "leaves" not in ARGS:
        return
    from PIL import ImageDraw
    n, k = 1024, 2
    im = Image.new("RGBA", (n * k, n * k), (74, 88, 50, 0))
    dr = ImageDraw.Draw(im)
    r = np.random.default_rng(90)
    q = n * k // 2
    for cx in (0, 1):
        for cy in (0, 1):
            for tw in range(9):
                a0 = r.uniform(0, 2 * np.pi)
                x, y = cx * q + q / 2 + r.uniform(-.12, .12) * q, cy * q + q / 2 + r.uniform(-.12, .12) * q
                for st in range(11):
                    x2, y2 = x + np.cos(a0) * q * .036, y + np.sin(a0) * q * .036
                    dr.line((x, y, x2, y2), fill=(92, 74, 52, 255), width=5)
                    x, y = x2, y2
                    a0 += r.uniform(-.25, .25)
                    for sgn in (-1, 1):
                        a = a0 + sgn * r.uniform(.5, 1.1)
                        L, wd = q * r.uniform(.07, .12), q * r.uniform(.011, .019)
                        t = np.linspace(0, 1, 9)
                        hw = wd * np.sin(np.pi * t) ** .8
                        cxl = x + np.cos(a) * L * t
                        cyl = y + np.sin(a) * L * t
                        up = np.c_[cxl - np.sin(a) * hw, cyl + np.cos(a) * hw]
                        dn = np.c_[cxl + np.sin(a) * hw, cyl - np.cos(a) * hw][::-1]
                        pts = np.r_[up, dn]
                        m = q * .02
                        if pts[:, 0].min() < cx * q + m or pts[:, 0].max() > (cx + 1) * q - m or pts[:, 1].min() < cy * q + m or pts[:, 1].max() > (cy + 1) * q - m:
                            continue
                        g = r.uniform(.75, 1.25)
                        c = (int(78 * g), int(96 * g), int((48 + r.uniform(-8, 10)) * g), 255)
                        dr.polygon([tuple(p) for p in pts], fill=c)
                        dr.line([tuple(p) for p in np.c_[cxl, cyl]], fill=(int(c[0] * 1.25), int(c[1] * 1.2), int(c[2] * 1.2), 255), width=2)
    p = os.path.join(OUT, "leaves_diff.png")
    im.resize((n, n), Image.LANCZOS).save(p)
    MADE["leaves_diff.png"] = {"px": [n, n], "size_m": None, "bytes": os.path.getsize(p), "sha256": hashlib.sha256(open(p, "rb").read()).hexdigest()}


def _png(name, im):
    p = os.path.join(OUT, name)
    im.save(p)
    MADE[name] = {"px": list(im.size), "size_m": None, "bytes": os.path.getsize(p), "sha256": hashlib.sha256(open(p, "rb").read()).hexdigest()}


def gum():
    """Four hanging sprays of long, curved gum leaves on clear ground (colour with alpha, PNG)."""
    if ARGS and "gum" not in ARGS:
        return
    from PIL import ImageDraw
    n = 2048
    im = Image.new("RGBA", (n, n), (92, 104, 72, 0))
    dr = ImageDraw.Draw(im)
    r = np.random.default_rng(91)
    q = n // 2
    for cx in (0, 1):
        for cy in (0, 1):
            for tw in range(13):
                x, y = cx * q + q * r.uniform(.18, .82), cy * q + q * r.uniform(.05, .5)
                a = np.pi / 2 + r.uniform(-1.0, 1.0)
                for st in range(9):
                    x2, y2 = x + np.cos(a) * q * .032, y + np.sin(a) * q * .032
                    dr.line((x, y, x2, y2), fill=(112, 82, 62, 255), width=5)
                    x, y = x2, y2
                    a += (np.pi / 2 - a) * .2 + r.uniform(-.2, .2)
                    for sgn in (-1, 1):
                        b, bend = np.pi / 2 + sgn * r.uniform(.05, .75), r.uniform(-.5, .5)
                        L, wd = q * r.uniform(.13, .21), q * r.uniform(.009, .0145)
                        t = np.linspace(0, 1, 12)
                        an = b + bend * (t - .3)
                        px, py = x + np.cumsum(np.cos(an)) * L / 12, y + np.cumsum(np.sin(an)) * L / 12
                        hw = wd * np.sin(np.pi * t ** .8) ** .9
                        pts = np.r_[np.c_[px - np.sin(an) * hw, py + np.cos(an) * hw], np.c_[px + np.sin(an) * hw, py - np.cos(an) * hw][::-1]]
                        m = q * .015
                        if pts[:, 0].min() < cx * q + m or pts[:, 0].max() > (cx + 1) * q - m or pts[:, 1].min() < cy * q + m or pts[:, 1].max() > (cy + 1) * q - m:
                            continue
                        g, k = r.uniform(.7, 1.2), r.uniform(-6, 10)
                        c = (int((88 + k) * g), int(103 * g), int((70 - k) * g), 255)
                        dr.polygon([tuple(p_) for p_ in pts], fill=c)
                        dr.line([tuple(p_) for p_ in np.c_[px, py]], fill=(int(c[0] * 1.3), int(c[1] * 1.22), int(c[2] * 1.2), 255), width=2)
    _png("gum_diff.png", im.resize((n // 2, n // 2), Image.LANCZOS))


def treeline():
    """A far line of suburban gums for the horizon (colour with alpha, PNG). Repeats along its length."""
    if ARGS and "treeline" not in ARGS:
        return
    h, w = 256, 2048
    r = np.random.default_rng(92)
    x = np.arange(w)
    # Crowns: overlapping domes of different heights, then ragged leaf edges from noise at three sizes.
    top = np.zeros(w)
    # Broad, uneven crowns: each tree is a handful of rounded clumps, wider than it is tall.
    for _ in range(34):
        c0, hw0, t0 = r.uniform(0, w), r.uniform(70, 150), r.uniform(.34, .72)
        for _ in range(7):
            c, hw = c0 + r.uniform(-.75, .75) * hw0, hw0 * r.uniform(.3, .55)
            t = t0 * (1 - .35 * (abs(c - c0) / hw0) ** 2) * r.uniform(.84, 1.06)
            dx = np.abs((x - c + w / 2) % w - w / 2) / hw
            top = np.maximum(top, t * np.clip(1 - dx ** 2, 0, 1) ** .35)
    up = 1 - np.arange(h)[:, None] / h
    rag = .045 * noise(h, w, 1.6, 94, (8, 1)) + .03 * noise(h, w, .7, 95, (8, 1))
    a = np.clip((np.maximum(top, .26)[None] - up + rag) * 26, 0, 1)
    light = .60 + .13 * noise(h, w, 1.5, 93, (8, 1)) + .08 * noise(h, w, .5, 96, (8, 1)) + .30 * np.clip(1 - (top[None] - up) * 3.2, 0, 1)
    rgb = np.stack([light * v for v in (112, 122, 108)], -1)
    rgb = rgb * .72 + np.array([146, 158, 166]) * .28   # distance haze
    _png("treeline_diff.png", Image.fromarray(np.dstack([np.clip(rgb, 0, 255), a * 255]).astype(np.uint8), "RGBA"))


def grass():
    """Four short tufts of couch grass on clear ground (colour with alpha, PNG)."""
    if ARGS and "grass" not in ARGS:
        return
    from PIL import ImageDraw
    n = 1024
    im = Image.new("RGBA", (n, n), (104, 118, 62, 0))
    dr = ImageDraw.Draw(im)
    r = np.random.default_rng(100)
    q = n // 2
    for cx in (0, 1):
        for cy in (0, 1):
            for _ in range(120):
                x, y = cx * q + q * r.uniform(.12, .88), (cy + 1) * q - 4
                L, a, bend, wd = q * r.uniform(.35, .9) * (1 - abs((x - cx * q) / q - .5)), r.uniform(-.35, .35), r.uniform(-.7, .7), r.uniform(4, 7)
                t = np.linspace(0, 1, 9)
                an = a + bend * t
                px, py = np.clip(x + np.cumsum(np.sin(an)) * L / 9, cx * q + 6, (cx + 1) * q - 6), np.maximum(y - np.cumsum(np.cos(an)) * L / 9, cy * q + 8)
                hw = wd * (1 - t) ** .6
                g = r.uniform(.75, 1.2)
                c = (int((112 + 30 * (r.random() < .2)) * g), int(126 * g), int(66 * g), 255)
                dr.polygon([tuple(p_) for p_ in np.r_[np.c_[px - hw, py], np.c_[px + hw, py][::-1]]], fill=c)
    _png("grass_diff.png", im.resize((n // 2, n // 2), Image.LANCZOS))


def art():
    """Two plain abstract landscapes for the picture frames, painted here."""
    h, w = 512, 1024
    for name, seed, pal in (("art_a", 98, ((214, 206, 190), (142, 160, 166), (74, 98, 112), (196, 170, 132), (112, 92, 74))),
                            ("art_b", 99, ((226, 214, 194), (206, 158, 112), (164, 92, 62), (92, 104, 88), (44, 58, 66)))):
        r = np.random.default_rng(seed)
        col = np.zeros((h, w, 3)) + srgb(*pal[0])
        y = np.arange(h)[:, None] / h
        for k, c in enumerate(pal[1:]):
            edge = .30 + .17 * k + .055 * noise(h, w, 3.0, seed * 10 + k)[h // 2][None] + .006 * noise(h, w, 1.4, seed * 10 + 5 + k)
            t = np.clip((y - edge) * 60, 0, 1)
            col = mix(col, srgb(*c) * (1 + .07 * noise(h, w, 1.2, seed * 10 + 9 + k, (1, 5)))[..., None], t)
        save(name, (1.0, 1.0), np.clip(col, 0, 1), np.zeros((h, w)) + 1e-5 * noise(h, w, 1.0, seed), .8)


def roof_far():
    """Tiled roof for the neighbouring houses: the courses and joints drawn, not modelled."""
    if ARGS and "roof_far" not in ARGS:
        return
    h, w = 1024, 1024
    size = (1.2, 1.28)
    ids, d, u, v = cells(h, w, size, .3, .32, .5, .004)
    t = per_cell(ids, 96)
    base = srgb(122, 104, 95) * (.82 + .36 * t) * (1 + .05 * noise(h, w, 1.2, 97)[..., None])
    y = (np.arange(h)[:, None] / h * size[1]) % .32 / .32 * np.ones((1, w))
    lip = np.clip(1 - np.minimum(y, 1 - y) * .32 / .022, 0, 1)
    col = base * (1 - .72 * lip[..., None])
    col = np.where((d < 0)[..., None], col * .55, col)
    save("roof_far", size, np.clip(col, 0, 1), -.012 * lip, .85)


ARGS = sys.argv[1:]
if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    man = os.path.join(OUT, "textures-manifest.json")
    if ARGS and os.path.exists(man):
        MADE = json.load(open(man))["files"]
    brick()
    pine()
    pine("walnut", (0.62, 0.5, 0.42), seed=25, knots=0)
    planks()
    tiles("wall_tile", (1.2, 1.2), 1024, 1024, 0.6, 0.3, 0.0, 0.002, srgb(240, 240, 237), srgb(205, 203, 198), 0.12, 0.1)
    tiles("floor_tile", (1.2, 1.2), 1024, 1024, 0.3, 0.3, 0.0, 0.003, srgb(150, 148, 143), srgb(120, 118, 113), 0.5, 1.0, 45)
    tiles("paver", (1.2, 1.2), 1024, 1024, 0.4, 0.4, 0.5, 0.005, srgb(176, 168, 154), srgb(128, 120, 106), 0.85, 1.2, 47, 0.004)
    plain()
    leaves()
    gum()
    treeline()
    grass()
    art()
    roof_far()
    json.dump({"source": "tools/see_through_house/make_textures.py", "licence": "made here, project-owned",
               "files": dict(sorted(MADE.items()))}, open(man, "w", newline="\n"), indent=1)
