class_name RWHouseSolids
extends Resource
## Every closed solid of the see-through house as plain numbers, so the game can draw the faces a cut opens. Written by
## tools/see_through_house/build_house.py. Positions are where the parts stand in the game.

## Part names and material names, looked up by the numbers in `heads`.
@export var part_names: PackedStringArray
@export var material_names: PackedStringArray
## Eight numbers a solid: part, material, first point, points, first corner, corners, 1 if it bulges outward everywhere, 0.
@export var heads: PackedInt32Array
## Points as three 32-bit numbers each, and triangle corners as 32-bit numbers counted from the solid's first point.
@export var points: PackedByteArray
@export var corners: PackedByteArray
