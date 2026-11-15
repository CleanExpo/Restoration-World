extends RefCounted
## P3-A S3: game-calendar helpers for the tax engine. Dates are "YYYY-MM-DD" strings; the working form is a day number
## (days since 1970-01-01, proleptic Gregorian). No OS clock, no Time singleton, so the result never depends on the environment.
## Business days are Monday to Friday with no public holidays (spec 9.3, our design default).

const _Text := preload("res://economy/text_format.gd")
const BAD := -2147483648


static func days_from_civil(y: int, m: int, d: int) -> int:
	var yy := y - (1 if m <= 2 else 0)
	var era := (yy if yy >= 0 else yy - 399) / 400
	var yoe := yy - era * 400
	var mp := (m + 9) % 12
	var doy := (153 * mp + 2) / 5 + d - 1
	var doe := yoe * 365 + yoe / 4 - yoe / 100 + doy
	return era * 146097 + doe - 719468


static func civil_from_days(z: int) -> Array:
	var zz := z + 719468
	var era := (zz if zz >= 0 else zz - 146096) / 146097
	var doe := zz - era * 146097
	var yoe := (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365
	var y := yoe + era * 400
	var doy := doe - (365 * yoe + yoe / 4 - yoe / 100)
	var mp := (5 * doy + 2) / 153
	var d := doy - (153 * mp + 2) / 5 + 1
	var m := mp + 3 if mp < 10 else mp - 9
	return [y + (1 if m <= 2 else 0), m, d]


static func days_in_month(y: int, m: int) -> int:
	return days_from_civil(y + (1 if m == 12 else 0), 1 if m == 12 else m + 1, 1) - days_from_civil(y, m, 1)


## "YYYY-MM-DD" to a day number, or BAD when it is not a real calendar date.
static func parse(s: Variant) -> int:
	if typeof(s) != TYPE_STRING or (s as String).length() != 10:
		return BAD
	var t: String = s
	if t[4] != "-" or t[7] != "-":
		return BAD
	var ys := t.substr(0, 4)
	var ms := t.substr(5, 2)
	var ds := t.substr(8, 2)
	if not (_Text.digits(ys, 4) and _Text.digits(ms, 2) and _Text.digits(ds, 2)):
		return BAD
	var y := int(ys)
	var m := int(ms)
	var d := int(ds)
	if y < 1 or m < 1 or m > 12 or d < 1 or d > days_in_month(y, m):
		return BAD
	return days_from_civil(y, m, d)


static func format(days: int) -> String:
	var c := civil_from_days(days)
	return "%04d-%02d-%02d" % [c[0], c[1], c[2]]


## 0 = Monday ... 6 = Sunday. Day 0 (1970-01-01) was a Thursday.
static func weekday(days: int) -> int:
	return posmod(days + 3, 7)


static func is_business_day(days: int) -> bool:
	return weekday(days) < 5


## Business days in the half-open span (from, to]: the day paid does not count, the day received does.
static func business_days_between(from: int, to: int) -> int:
	var n := 0
	var d := from + 1
	while d <= to:
		if is_business_day(d):
			n += 1
		d += 1
	return n


## The day by which `n` business days after `from` have passed.
static func add_business_days(from: int, n: int) -> int:
	var d := from
	var left := n
	while left > 0:
		d += 1
		if is_business_day(d):
			left -= 1
	return d


## Same day-of-month `months` away; a day that does not exist there falls back to the last day of that month.
static func add_months(days: int, months: int) -> int:
	var c := civil_from_days(days)
	var idx: int = int(c[0]) * 12 + (int(c[1]) - 1) + months
	var y := idx / 12
	var m := idx % 12 + 1
	return days_from_civil(y, m, mini(int(c[2]), days_in_month(y, m)))


## Quarter index: year * 4 + 0..3 (Jul-Sep is not special; quarters are calendar quarters).
static func quarter_of(days: int) -> int:
	var c := civil_from_days(days)
	return int(c[0]) * 4 + (int(c[1]) - 1) / 3


static func quarter_end(q: int) -> int:
	var y := q / 4
	var m := (q % 4) * 3 + 3
	return days_from_civil(y, m, days_in_month(y, m))
