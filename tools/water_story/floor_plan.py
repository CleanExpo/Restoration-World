"""The floor of the see-through house as a grid, for the water story. Positions are copied from
tools/see_through_house/build_house.py and fitout.py (thread "Build the see-through house", pull request 22).

Game axes: x along the street, z towards the street, metres. The builder's y runs the other way: z = 10 - y.
"""
import numpy as np

W, D = 12.0, 10.0
CELL = 0.05
NX, NZ = round(W / CELL), round(D / CELL)
F0, F1, IN, FRAME, BOARD = 0.15, 0.24, 0.25, 0.09, 0.01

# Cell kinds.
OUT, OAK, CARPET, VINYL, TILE, WALL, CAVITY = range(7)
ROOMS = {
    "bed1": ((IN, IN, 3.85, 3.45), CARPET), "bath": ((IN, 3.56, 3.85, 5.46), TILE), "laundry": ((IN, 5.57, 3.85, 6.95), VINYL),
    "bed2": ((IN, 7.06, 3.85, D - IN), CARPET), "hall": ((3.96, IN, 5.06, 8.15), CARPET), "linen": ((3.96, 8.26, 5.06, D - IN), CARPET),
    "study": ((5.17, 7.06, 8.10, D - IN), CARPET), "living": ((5.17, IN, W - IN, 6.95), OAK), "kitchen": ((8.21, 6.95, W - IN, D - IN), OAK),
}
# Doorways through inside walls: x0, y0, x1, y1, floor.
DOORS = [(3.85, 2.40, 3.96, 3.27, CARPET), (3.85, 4.10, 3.96, 4.97, TILE), (3.85, 5.85, 3.96, 6.72, VINYL), (3.85, 7.15, 3.96, 8.02, CARPET),
         (5.06, 3.60, 5.17, 5.20, OAK), (5.06, 7.15, 5.17, 8.02, CARPET), (4.07, 8.15, 4.95, 8.26, CARPET)]
# Things standing on the floor that slow the water under them: base cabinets, island, refrigerator.
ON_FLOOR = [(8.95, 9.17, W - IN, D - IN), (11.17, 7.15, W - IN, 9.15), (8.75, 7.53, 10.55, 8.10), (8.25, 9.05, 8.91, D - IN)]


def _fill(grid, box, value):
    x0, y0, x1, y1 = box
    xs = (np.arange(NX) + 0.5) * CELL
    ys = D - (np.arange(NZ) + 0.5) * CELL      # row 0 is z = 0, the back of the house
    grid[np.ix_((ys >= y0) & (ys <= y1), (xs >= x0) & (xs <= x1))] = value


def kinds():
    """[row z, column x] -> kind."""
    g = np.full((NZ, NX), OUT)
    _fill(g, (0.11, 0.11, W - 0.11, D - 0.11), CAVITY)
    _fill(g, (F0, F0, W - F0, D - F0), WALL)
    for box, kind in ROOMS.values():
        _fill(g, box, kind)
    for x0, y0, x1, y1, kind in DOORS:
        _fill(g, (x0 - CELL, y0, x1 + CELL, y1) if x1 - x0 < y1 - y0 else (x0, y0 - CELL, x1, y1 + CELL), kind)
    return g


def covered():
    g = np.zeros((NZ, NX), bool)
    for box in ON_FLOOR:
        _fill(g, box, True)
    return g


def cell(x, z):
    return int(z / CELL), int(x / CELL)
