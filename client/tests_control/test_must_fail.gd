extends GdUnitTestSuite
## CONTROL suite: this test is deliberately wrong. phase4_check runs it and REQUIRES gdUnit4 to report a
## failure, proving the test runner can fail. It is never part of the real suite (res://tests).


func test_control_deliberately_fails() -> void:
	assert_int(1 + 1).is_equal(3)
