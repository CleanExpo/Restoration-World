extends RefCounted
## The one owner of the text formats the tax engine reads (UNI-3393 S3, Codex review round 2 of 1f5502c).
## Godot's String.is_valid_int() accepts a leading sign, so "+1234567890" passed an 11-digit ABN check and "2026-+7-01"
## parsed as a date. Every digit format goes through digits() instead: the whole text, exactly `count` characters,
## each one an ASCII 0 to 9. tools/p3a_check.py k4t refuses is_valid_int and is_valid_float in client/economy and
## client/physics, so a new format cannot quietly go back to them.


## True only when s is a String of exactly `count` ASCII digits, nothing before, between or after.
static func digits(s: Variant, count: int) -> bool:
	if typeof(s) != TYPE_STRING or count < 1:
		return false
	var t: String = s
	if t.length() != count:
		return false
	for i in t.length():
		var c := t.unicode_at(i)
		if c < 48 or c > 57:
			return false
	return true
