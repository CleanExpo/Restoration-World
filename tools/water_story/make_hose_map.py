"""Works out where the water from a burst hose under the kitchen sink spreads, and when it reaches each place.

A thin sheet of water on a level slab: it moves from high to low, a floor keeps the last few millimetres, carpet keeps more,
and a wall lets a little through under its bottom plate. The rates are chosen here to look right. They are not measured, so
the game calls the motion ILLUSTRATIVE and shows no figure from it.

Run:  python3 tools/water_story/make_hose_map.py
Writes client/assets/water_story/hose_map.tres, a texture of 240 x 200 cells of two half-floats, back wall first:
  arrival  when water reaches the cell, 0 = the hose lets go, 1 = the tap is turned off; dry cells carry on past DRY
  depth    how deep it stands once it has settled, 1 = 4 mm
and hose_map.json (size, sha256, what each number means).
"""
import base64
import hashlib
import json
import os

import numpy as np
from scipy import ndimage

import floor_plan as fp

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "client", "assets", "water_story")
SOURCE = (10.0, 0.40)          # x, z of the split in the hose
REACH_Z = 3.7                  # the job says the floor is wet out to the dining table: the tap goes off as it gets close
SETTLE = 2.0                   # how long the water is followed after that, in units of the time to the tap going off
FLOW = 0.008                   # metres of water added to the source cells each step, all cells together
DRY = 4.0
KEEP = {fp.OAK: 2.6e-3, fp.CARPET: 7e-3, fp.VINYL: 2.6e-3, fp.TILE: 2.4e-3, fp.WALL: 1.2e-3, fp.CAVITY: 1.0e-3, fp.OUT: 1.0}
EASE = {fp.OAK: 1.0, fp.CARPET: 0.35, fp.VINYL: 1.0, fp.TILE: 1.0, fp.WALL: 0.0008, fp.CAVITY: 0.02, fp.OUT: 0.0}
LEVEL = {fp.OAK: 6e-3, fp.CARPET: 0.0, fp.VINYL: 3e-3, fp.TILE: 9e-3, fp.WALL: 1e-3, fp.CAVITY: -20e-3, fp.OUT: 1.0}


def rough(rng, size, scale, amount):
    n = ndimage.gaussian_filter(rng.standard_normal(size), scale, mode="wrap")
    return n / n.std() * amount


def spread():
    rng = np.random.default_rng(27)
    kind, under = fp.kinds(), fp.covered()
    pick = lambda table: np.vectorize(table.get)(kind).astype(float)
    keep = pick(KEEP) * np.clip(1 + rough(rng, kind.shape, 3.0, 0.10), 0.7, 1.4)
    ease = pick(EASE) * np.where(under, 0.55, 1.0)
    bed = pick(LEVEL) + rough(rng, kind.shape, 11, 0.9e-3)    # no floor is dead level
    # Only the corner the water can reach is worked out; the edge of it acts as dry floor.
    part = slice(0, int(6.2 / fp.CELL)), slice(int(4.6 / fp.CELL), None)
    whole = np.zeros(kind.shape), np.full(kind.shape, np.inf)
    keep, ease, bed = keep[part], ease[part], bed[part]
    h = np.zeros(keep.shape)
    arrival = np.full(keep.shape, np.inf)
    left = part[1].start
    src = fp.cell(SOURCE[0] - left * fp.CELL, SOURCE[1])
    pour = np.zeros(keep.shape)
    pour[src[0] - 2:src[0] + 3, src[1] - 3:src[1] + 4] = 1.0
    pour *= FLOW / pour.sum()
    rate, limit = 1.0, 0.2
    rows = slice(int(REACH_Z / fp.CELL) - 1, int(REACH_Z / fp.CELL) + 1), slice(int(8.9 / fp.CELL) - left, int(10.9 / fp.CELL) - left)
    off, step = None, 0
    pairs = []
    for axis, more in ((0, 1.0), (1, 1.2)):    # a little faster along the boards
        a = [slice(None)] * 2
        b = [slice(None)] * 2
        a[axis], b[axis] = slice(0, -1), slice(1, None)
        a, b = tuple(a), tuple(b)
        pairs.append((a, b, more * np.sqrt(ease[a] * ease[b])))
    while off is None or step < off * (1 + SETTLE):
        if off is None:
            h += pour
        top = bed + h
        loose = np.maximum(h - keep, 0.0)
        move = np.zeros_like(h)
        for a, b, c in pairs:
            d = top[a] - top[b]
            f = np.clip(rate * c * d / 1e-3, -limit, limit)
            f = np.where(f > 0, f * loose[a], f * loose[b])
            move[a] -= f
            move[b] += f
        h += move
        arrival[(h > 0.55 * keep) & np.isinf(arrival)] = step
        step += 1
        if off is None and h[rows].max() > keep[rows].min() * 0.6:
            off = step
        if step > 60000:
            raise SystemExit("the water never reached the table")
    whole[0][part], whole[1][part] = h, arrival / off
    return kind, *whole, off


def carry_on(arrival):
    """Dry cells carry on past DRY, further the further they are from water, so the edge draws smoothly between cells."""
    dry = np.isinf(arrival)
    far, at = ndimage.distance_transform_edt(dry, return_indices=True)
    out = np.where(dry, 0, arrival)
    out[dry] = np.maximum(out[at[0][dry], at[1][dry]], 1 + SETTLE) + 1.0 + far[dry]
    return out


def smooth(kind, arrival):
    """Rounds off the front inside each room, never through a wall."""
    out = arrival.copy()
    solid = (kind == fp.WALL) | (kind == fp.CAVITY) | (kind == fp.OUT)
    for part in (solid, ~solid):
        w = ndimage.gaussian_filter(part.astype(float), 1.3)
        out[part] = (ndimage.gaussian_filter(np.where(part, arrival, 0.0), 1.3) / np.maximum(w, 1e-6))[part]
    return out


def main():
    kind, h, arrival, steps = spread()
    wet = np.isfinite(arrival)
    data = np.stack([smooth(kind, carry_on(arrival)), np.clip(h / 4e-3, 0, 4)], -1).astype("<f2")
    os.makedirs(OUT, exist_ok=True)
    raw = data.tobytes()
    with open(os.path.join(OUT, "hose_map.tres"), "w", newline="\n") as f:
        f.write('[gd_resource type="ImageTexture" load_steps=2 format=3]\n\n[sub_resource type="Image" id="map"]\n')
        f.write('data = {\n"data": PackedByteArray("%s"),\n"format": "RGHalf",\n"height": %d,\n"mipmaps": false,\n"width": %d\n}\n\n' % (base64.b64encode(raw).decode(), fp.NZ, fp.NX))
        f.write('[resource]\nimage = SubResource("map")\n')
    info = {"what": "Illustrative spread of water from a burst hose under the kitchen sink. Not a measurement.", "made_by": "tools/water_story/make_hose_map.py",
            "licence": "Made for Restoration World", "width": fp.NX, "height": fp.NZ, "cell_m": fp.CELL, "source_xz": SOURCE, "settled": 1 + SETTLE,
            "channels": ["arrival (1 = tap off)", "settled depth (1 = 4 mm, drawing only)"], "sha256_of_values": hashlib.sha256(raw).hexdigest()}
    with open(os.path.join(OUT, "hose_map.json"), "w", newline="\n") as f:
        json.dump(info, f, indent=1)
        f.write("\n")
    names = {v: k for k, v in vars(fp).items() if k in ("OAK", "CARPET", "WALL", "CAVITY", "VINYL", "TILE")}
    print("tap off after", steps, "steps; square metres reached:", {n: round(float((wet & (kind == k)).sum()) * fp.CELL ** 2, 2) for k, n in names.items()})
    return kind, h, arrival


if __name__ == "__main__":
    main()
