class_name DamageTest extends GdUnitTestSuite


func test_after_armor(amount: int, armor: int, expected: int, test_parameters := [
		[10, 0, 10],
		[10, 4, 6],
		[3, 10, 1],
	]) -> void:
	assert_int(Damage.after_armor(amount, armor)).is_equal(expected)


func test_critical(amount: int, expected: int, test_parameters := [[10, 15], [3, 5]]) -> void:
	assert_int(Damage.critical(amount)).is_equal(expected)


func test_falloff_at_half_range() -> void:
	assert_float(Damage.falloff(100.0, 5.0, 10.0)).is_equal_approx(50.0, 0.001)


func test_falloff_out_of_range() -> void:
	assert_float(Damage.falloff(100.0, 12.0, 10.0)).is_zero()


func test_multiplier_is_above_one() -> void:
	assert_float(Damage.CRIT_MULTIPLIER).is_greater(1.0)


func test_must_fail_multiplier_is_two() -> void:
	assert_float(Damage.CRIT_MULTIPLIER).is_equal(2.0)
