extends RefCounted
## Planted control for tools/p3a_check.py k4t. Not part of the game and outside the Godot project. Both checks below
## accept a leading sign, so the scan must flag both lines.


static func looks_like_an_abn(s: String) -> bool:
	return s.length() == 11 and s.is_valid_int()


static func looks_like_a_rate(s: String) -> bool:
	return s.is_valid_float()
