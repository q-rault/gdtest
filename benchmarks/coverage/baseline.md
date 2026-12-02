# GUT / gdUnit4 API coverage of gdtest migration

Generated 2026-11-30 08:29 UTC with gdtest 0.2.17.

Upstream versions: gut `v9.7.1`, gdunit4 `v6.2.3`

Deprecated upstream functions are listed but left out of the percentages. "Works" = native + rewritten + supported hooks. "Reported" adds the ones the migrator flags for manual work. Gaps are calls the migrator leaves untouched that gdtest cannot resolve. Checks are by name only: same name does not guarantee same behaviour.

| Framework | Surface | Functions | Native | Rewritten | Hooks | Flagged | Gaps | Works | Reported |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| gut | **all** | 121 | 31 | 7 | 4 | 13 | 66 | 34.7% | 45.5% |
| gut | GutTest | 121 | 31 | 7 | 4 | 13 | 66 | 34.7% | 45.5% |
| gdunit4 | **all** | 315 | 141 | 2 | 4 | 43 | 125 | 46.7% | 60.3% |
| gdunit4 | GdUnitTestSuite | 87 | 15 | 0 | 4 | 7 | 61 | 21.8% | 29.9% |
| gdunit4 | GdUnitArrayAssert | 23 | 15 | 0 | 0 | 2 | 6 | 65.2% | 73.9% |
| gdunit4 | GdUnitBoolAssert | 8 | 6 | 0 | 0 | 2 | 0 | 75.0% | 100.0% |
| gdunit4 | GdUnitDictionaryAssert | 17 | 12 | 0 | 0 | 2 | 3 | 70.6% | 82.4% |
| gdunit4 | GdUnitFailureAssert | 13 | 4 | 0 | 0 | 2 | 7 | 30.8% | 46.2% |
| gdunit4 | GdUnitFileAssert | 10 | 2 | 0 | 0 | 2 | 6 | 20.0% | 40.0% |
| gdunit4 | GdUnitFloatAssert | 18 | 16 | 0 | 0 | 2 | 0 | 88.9% | 100.0% |
| gdunit4 | GdUnitFuncAssert | 9 | 6 | 0 | 0 | 2 | 1 | 66.7% | 88.9% |
| gdunit4 | GdUnitGodotErrorAssert | 10 | 4 | 0 | 0 | 2 | 4 | 40.0% | 60.0% |
| gdunit4 | GdUnitIntAssert | 19 | 17 | 0 | 0 | 2 | 0 | 89.5% | 100.0% |
| gdunit4 | GdUnitObjectAssert | 13 | 8 | 0 | 0 | 2 | 3 | 61.5% | 76.9% |
| gdunit4 | GdUnitResultAssert | 12 | 5 | 0 | 0 | 2 | 5 | 41.7% | 58.3% |
| gdunit4 | GdUnitSignalAssert | 10 | 2 | 0 | 0 | 2 | 6 | 20.0% | 40.0% |
| gdunit4 | GdUnitStringAssert | 17 | 15 | 0 | 0 | 2 | 0 | 88.2% | 100.0% |
| gdunit4 | GdUnitVectorAssert | 13 | 10 | 0 | 0 | 2 | 1 | 76.9% | 92.3% |
| gdunit4 | GdUnitSceneRunner | 36 | 4 | 2 | 0 | 8 | 22 | 16.7% | 38.9% |

## Gaps

| Framework | Surface | Function | Detail |
| --- | --- | --- | --- |
| gdunit4 | GdUnitArrayAssert | `contains_same` | no `contains_same` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitArrayAssert | `contains_same_exactly` | no `contains_same_exactly` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitArrayAssert | `contains_same_exactly_in_any_order` | no `contains_same_exactly_in_any_order` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitArrayAssert | `extract` | no `extract` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitArrayAssert | `extractv` | no `extractv` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitArrayAssert | `not_contains_same` | no `not_contains_same` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitDictionaryAssert | `contains_same_key_value` | no `contains_same_key_value` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitDictionaryAssert | `contains_same_keys` | no `contains_same_keys` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitDictionaryAssert | `not_contains_same_keys` | no `not_contains_same_keys` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitFailureAssert | `contains_message` | no `contains_message` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitFailureAssert | `has_line` | no `has_line` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitFailureAssert | `has_message` | no `has_message` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitFailureAssert | `has_stack_trace` | no `has_stack_trace` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitFailureAssert | `is_failed` | no `is_failed` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitFailureAssert | `is_success` | no `is_success` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitFailureAssert | `starts_with_message` | no `starts_with_message` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitFileAssert | `contains_exactly` | no `contains_exactly` on GdtFileAssert; migration report does not mention it |
| gdunit4 | GdUnitFileAssert | `is_equal` | no `is_equal` on GdtFileAssert; migration report does not mention it |
| gdunit4 | GdUnitFileAssert | `is_not_equal` | no `is_not_equal` on GdtFileAssert; migration report does not mention it |
| gdunit4 | GdUnitFileAssert | `is_not_null` | no `is_not_null` on GdtFileAssert; migration report does not mention it |
| gdunit4 | GdUnitFileAssert | `is_null` | no `is_null` on GdtFileAssert; migration report does not mention it |
| gdunit4 | GdUnitFileAssert | `is_script` | no `is_script` on GdtFileAssert; migration report does not mention it |
| gdunit4 | GdUnitFuncAssert | `wait_until` | no `wait_until` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitGodotErrorAssert | `is_push_error` | no `is_push_error` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitGodotErrorAssert | `is_push_warning` | no `is_push_warning` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitGodotErrorAssert | `is_runtime_error` | no `is_runtime_error` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitGodotErrorAssert | `is_success` | no `is_success` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitObjectAssert | `is_inheriting` | no `is_inheriting` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitObjectAssert | `is_not_inheriting` | no `is_not_inheriting` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitObjectAssert | `is_valid` | no `is_valid` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitResultAssert | `contains_message` | no `contains_message` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitResultAssert | `is_error` | no `is_error` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitResultAssert | `is_success` | no `is_success` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitResultAssert | `is_value` | no `is_value` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitResultAssert | `is_warning` | no `is_warning` on Gdunit4Chain; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `await_func` | no `await_func` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `await_func_on` | no `await_func_on` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `await_input_processed` | no `await_input_processed` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `await_signal` | no `await_signal` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `await_signal_on` | no `await_signal_on` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `find_child` | no `find_child` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `get_global_mouse_position` | no `get_global_mouse_position` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `get_mouse_position` | no `get_mouse_position` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `get_property` | no `get_property` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `get_screen_touch_drag_position` | no `get_screen_touch_drag_position` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `invoke` | no `invoke` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `move_window_to_background` | no `move_window_to_background` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `move_window_to_foreground` | no `move_window_to_foreground` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `scene` | no `scene` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `set_mouse_position` | no `set_mouse_position` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `set_property` | no `set_property` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `set_time_factor` | no `set_time_factor` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `simulate_action_press` | no `simulate_action_press` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `simulate_mouse_button_press` | no `simulate_mouse_button_press` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `simulate_mouse_move_absolute` | no `simulate_mouse_move_absolute` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `simulate_until_object_signal` | no `simulate_until_object_signal` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSceneRunner | `simulate_until_signal` | no `simulate_until_signal` on SceneRunner; migration report does not mention it |
| gdunit4 | GdUnitSignalAssert | `is_equal` | no `is_equal` on GdtSignalAssert; migration report does not mention it |
| gdunit4 | GdUnitSignalAssert | `is_not_equal` | no `is_not_equal` on GdtSignalAssert; migration report does not mention it |
| gdunit4 | GdUnitSignalAssert | `is_not_null` | no `is_not_null` on GdtSignalAssert; migration report does not mention it |
| gdunit4 | GdUnitSignalAssert | `is_null` | no `is_null` on GdtSignalAssert; migration report does not mention it |
| gdunit4 | GdUnitSignalAssert | `is_signal_exists` | no `is_signal_exists` on GdtSignalAssert; migration report does not mention it |
| gdunit4 | GdUnitSignalAssert | `wait_until` | no `wait_until` on GdtSignalAssert; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `ResourcePath` | no `ResourcePath` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `add_child` | no `add_child` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any` | no `any` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_aabb` | no `any_aabb` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_array` | no `any_array` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_basis` | no `any_basis` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_bool` | no `any_bool` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_class` | no `any_class` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_color` | no `any_color` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_dictionary` | no `any_dictionary` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_float` | no `any_float` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_int` | no `any_int` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_node_path` | no `any_node_path` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_object` | no `any_object` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_packed_byte_array` | no `any_packed_byte_array` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_packed_color_array` | no `any_packed_color_array` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_packed_float32_array` | no `any_packed_float32_array` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_packed_float64_array` | no `any_packed_float64_array` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_packed_int32_array` | no `any_packed_int32_array` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_packed_int64_array` | no `any_packed_int64_array` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_packed_string_array` | no `any_packed_string_array` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_packed_vector2_array` | no `any_packed_vector2_array` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_packed_vector3_array` | no `any_packed_vector3_array` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_plane` | no `any_plane` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_quat` | no `any_quat` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_rect2` | no `any_rect2` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_rid` | no `any_rid` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_string` | no `any_string` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_transform_2d` | no `any_transform_2d` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_transform_3d` | no `any_transform_3d` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_vector` | no `any_vector` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_vector2` | no `any_vector2` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_vector2i` | no `any_vector2i` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_vector3` | no `any_vector3` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_vector3i` | no `any_vector3i` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_vector4` | no `any_vector4` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `any_vector4i` | no `any_vector4i` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `assert_error` | no `assert_error` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `assert_failure` | no `assert_failure` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `assert_failure_await` | no `assert_failure_await` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `assert_func` | no `assert_func` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `assert_not_yet_implemented` | no `assert_not_yet_implemented` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `assert_result` | no `assert_result` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `assert_vector` | no `assert_vector` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `await_idle_frame` | no `await_idle_frame` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `await_millis` | no `await_millis` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `await_signal_on` | no `await_signal_on` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `collect_orphan_node_details` | no `collect_orphan_node_details` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `create_temp_file` | no `create_temp_file` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `discard_error_interupted_by_timeout` | no `discard_error_interupted_by_timeout` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `do_return` | no `do_return` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `error_as_string` | no `error_as_string` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `extr` | no `extr` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `is_failure` | no `is_failure` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `resource_as_array` | no `resource_as_array` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `resource_as_string` | no `resource_as_string` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `resource_as_var` | no `resource_as_var` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `restore_project_settings` | no `restore_project_settings` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `set_active_test_case` | no `set_active_test_case` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `snapshot_project_settings` | no `snapshot_project_settings` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitTestSuite | `verify_no_interactions` | no `verify_no_interactions` on GdTestCompatGdUnit; migration report does not mention it |
| gdunit4 | GdUnitVectorAssert | `is_not_between` | no `is_not_between` on Gdunit4Chain; migration report does not mention it |
| gut | GutTest | `assert_accessors` | no `assert_accessors` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_almost_ne` | no `assert_almost_ne` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_called_count` | no `assert_called_count` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_connected` | no `assert_connected` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_does_not_have` | no `assert_does_not_have` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_eq_deep` | no `assert_eq_deep` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_eq_shallow` | no `assert_eq_shallow` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_file_does_not_exist` | no `assert_file_does_not_exist` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_file_empty` | no `assert_file_empty` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_file_exists` | no `assert_file_exists` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_file_not_empty` | no `assert_file_not_empty` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_freed` | no `assert_freed` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_has_method` | no `assert_has_method` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_has_signal` | no `assert_has_signal` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_ne_deep` | no `assert_ne_deep` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_ne_shallow` | no `assert_ne_shallow` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_not_between` | no `assert_not_between` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_not_connected` | no `assert_not_connected` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_not_freed` | no `assert_not_freed` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_not_same` | no `assert_not_same` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_not_typeof` | no `assert_not_typeof` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_property_with_backing_variable` | no `assert_property_with_backing_variable` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_push_error_count` | no `assert_push_error_count` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_push_warning_count` | no `assert_push_warning_count` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_same` | no `assert_same` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_set_property` | no `assert_set_property` on GdTest; migration report does not mention it |
| gut | GutTest | `assert_typeof` | no `assert_typeof` on GdTest; migration report does not mention it |
| gut | GutTest | `clear_signal_watcher` | no `clear_signal_watcher` on GdTest; migration report does not mention it |
| gut | GutTest | `compare_deep` | no `compare_deep` on GdTest; migration report does not mention it |
| gut | GutTest | `compare_shallow` | no `compare_shallow` on GdTest; migration report does not mention it |
| gut | GutTest | `did_wait_timeout` | no `did_wait_timeout` on GdTest; migration report does not mention it |
| gut | GutTest | `fail_test` | no `fail_test` on GdTest; migration report does not mention it |
| gut | GutTest | `get_assert_count` | no `get_assert_count` on GdTest; migration report does not mention it |
| gut | GutTest | `get_call_count` | no `get_call_count` on GdTest; migration report does not mention it |
| gut | GutTest | `get_call_parameters` | no `get_call_parameters` on GdTest; migration report does not mention it |
| gut | GutTest | `get_double_strategy` | no `get_double_strategy` on GdTest; migration report does not mention it |
| gut | GutTest | `get_elapsed_idle_frames` | no `get_elapsed_idle_frames` on GdTest; migration report does not mention it |
| gut | GutTest | `get_elapsed_msec` | no `get_elapsed_msec` on GdTest; migration report does not mention it |
| gut | GutTest | `get_elapsed_physics_frames` | no `get_elapsed_physics_frames` on GdTest; migration report does not mention it |
| gut | GutTest | `get_elapsed_process_frames` | no `get_elapsed_process_frames` on GdTest; migration report does not mention it |
| gut | GutTest | `get_elapsed_sec` | no `get_elapsed_sec` on GdTest; migration report does not mention it |
| gut | GutTest | `get_elapsed_usec` | no `get_elapsed_usec` on GdTest; migration report does not mention it |
| gut | GutTest | `get_errors` | no `get_errors` on GdTest; migration report does not mention it |
| gut | GutTest | `get_fail_count` | no `get_fail_count` on GdTest; migration report does not mention it |
| gut | GutTest | `get_logger` | no `get_logger` on GdTest; migration report does not mention it |
| gut | GutTest | `get_pass_count` | no `get_pass_count` on GdTest; migration report does not mention it |
| gut | GutTest | `get_pending_count` | no `get_pending_count` on GdTest; migration report does not mention it |
| gut | GutTest | `get_signal_emit_count` | no `get_signal_emit_count` on GdTest; migration report does not mention it |
| gut | GutTest | `get_signal_parameters` | no `get_signal_parameters` on GdTest; migration report does not mention it |
| gut | GutTest | `get_summary` | no `get_summary` on GdTest; migration report does not mention it |
| gut | GutTest | `get_summary_text` | no `get_summary_text` on GdTest; migration report does not mention it |
| gut | GutTest | `ignore_method_when_doubling` | no `ignore_method_when_doubling` on GdTest; migration report does not mention it |
| gut | GutTest | `is_failing` | no `is_failing` on GdTest; migration report does not mention it |
| gut | GutTest | `is_passing` | no `is_passing` on GdTest; migration report does not mention it |
| gut | GutTest | `pause_before_teardown` | no `pause_before_teardown` on GdTest; migration report does not mention it |
| gut | GutTest | `print_tracked_errors` | no `print_tracked_errors` on GdTest; migration report does not mention it |
| gut | GutTest | `register_inner_classes` | no `register_inner_classes` on GdTest; migration report does not mention it |
| gut | GutTest | `replace_node` | no `replace_node` on GdTest; migration report does not mention it |
| gut | GutTest | `reset_start_times` | no `reset_start_times` on GdTest; migration report does not mention it |
| gut | GutTest | `run_x_times` | no `run_x_times` on GdTest; migration report does not mention it |
| gut | GutTest | `set_double_strategy` | no `set_double_strategy` on GdTest; migration report does not mention it |
| gut | GutTest | `set_logger` | no `set_logger` on GdTest; migration report does not mention it |
| gut | GutTest | `should_skip_script` | no `should_skip_script` on GdTest; migration report does not mention it |
| gut | GutTest | `simulate` | no `simulate` on GdTest; migration report does not mention it |
| gut | GutTest | `skip_if_godot_version_lt` | no `skip_if_godot_version_lt` on GdTest; migration report does not mention it |
| gut | GutTest | `skip_if_godot_version_ne` | no `skip_if_godot_version_ne` on GdTest; migration report does not mention it |

## Flagged for manual migration

| Framework | Surface | Function | Detail |
| --- | --- | --- | --- |
| gdunit4 | GdUnitArrayAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitArrayAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitBoolAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitBoolAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitDictionaryAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitDictionaryAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitFailureAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitFailureAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitFileAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitFileAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitFloatAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitFloatAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitFuncAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitFuncAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitGodotErrorAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitGodotErrorAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitIntAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitIntAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitObjectAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitObjectAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitResultAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitResultAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitSceneRunner | `simulate_mouse_move_relative` | blocked: Relative mouse movement has no gdtest equivalent in v1. |
| gdunit4 | GdUnitSceneRunner | `simulate_screen_touch_drag` | blocked: Touch simulation helpers have no gdtest equivalent in v1. |
| gdunit4 | GdUnitSceneRunner | `simulate_screen_touch_drag_absolute` | blocked: Touch simulation helpers have no gdtest equivalent in v1. |
| gdunit4 | GdUnitSceneRunner | `simulate_screen_touch_drag_drop` | blocked: Touch simulation helpers have no gdtest equivalent in v1. |
| gdunit4 | GdUnitSceneRunner | `simulate_screen_touch_drag_relative` | blocked: Touch simulation helpers have no gdtest equivalent in v1. |
| gdunit4 | GdUnitSceneRunner | `simulate_screen_touch_press` | blocked: Touch simulation helpers have no gdtest equivalent in v1. |
| gdunit4 | GdUnitSceneRunner | `simulate_screen_touch_pressed` | blocked: Touch simulation helpers have no gdtest equivalent in v1. |
| gdunit4 | GdUnitSceneRunner | `simulate_screen_touch_release` | blocked: Touch simulation helpers have no gdtest equivalent in v1. |
| gdunit4 | GdUnitSignalAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitSignalAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitStringAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitStringAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gdunit4 | GdUnitTestSuite | `clean_temp_dir` | manual: clean_temp_dir() has no safe generic rewrite in v1; convert it manually to delete_temp_dir(name) when the temp dir name is explicit. |
| gdunit4 | GdUnitTestSuite | `monitor_signals` | manual: monitor_signals() is not auto-migrated; expand it to explicit per-signal gdtest watchers by hand. |
| gdunit4 | GdUnitTestSuite | `reset` | blocked: reset(mock) has no gdtest equivalent in v1. |
| gdunit4 | GdUnitTestSuite | `scene_runner` | manual: scene_runner() only auto-rewrites when the input is a string literal path. |
| gdunit4 | GdUnitTestSuite | `tuple` | blocked: GdUnitTuple-based parameterized tests are not auto-migrated in v1. |
| gdunit4 | GdUnitTestSuite | `verify` | manual: verify() only auto-rewrites for `verify(mock).method()` and `verify(mock, n).method()` with no call arguments. |
| gdunit4 | GdUnitTestSuite | `verify_no_more_interactions` | blocked: verify_no_more_interactions() has no gdtest equivalent in v1. |
| gdunit4 | GdUnitVectorAssert | `append_failure_message` | blocked: Fluent failure-message appends are not supported by the compat layer. |
| gdunit4 | GdUnitVectorAssert | `override_failure_message` | blocked: Fluent failure-message overrides are not supported by the compat layer. |
| gut | GutTest | `assert_engine_error` | blocked: Engine error assertions have no safe canonical gdtest rewrite in v1. |
| gut | GutTest | `assert_engine_error_count` | blocked: Engine error assertions have no safe canonical gdtest rewrite in v1. |
| gut | GutTest | `assert_signal_emit_count` | manual: assert_signal_emit_count had optional arguments or an unsupported shape; convert it manually. |
| gut | GutTest | `assert_signal_emitted` | manual: assert_signal_emitted had optional arguments or an unsupported shape; convert it manually. |
| gut | GutTest | `assert_signal_emitted_with_parameters` | manual: assert_signal_emitted_with_parameters had optional arguments or an unsupported shape; convert it manually. |
| gut | GutTest | `assert_signal_not_emitted` | manual: assert_signal_not_emitted had optional arguments or an unsupported shape; convert it manually. |
| gut | GutTest | `double` | blocked: Only `double(...).new()` is auto-rewritten in v1. Other double() forms need manual review. |
| gut | GutTest | `double_singleton` | blocked: Singleton doubles need manual migration; no safe gdtest rewrite is applied. |
| gut | GutTest | `partial_double` | blocked: Only `partial_double(...).new()` is auto-rewritten in v1. Other partial_double() forms need manual review. |
| gut | GutTest | `partial_double_singleton` | blocked: Singleton doubles need manual migration; no safe gdtest rewrite is applied. |
| gut | GutTest | `use_parameters` | blocked: Parameterized GUT tests need manual restructuring; v1 does not rewrite them. |
| gut | GutTest | `wait_for_signal` | manual: wait_for_signal() is not auto-migrated; use `await wait_until(func(): <flag set by the signal>, timeout_ms)` or await the signal directly. |
| gut | GutTest | `watch_signals` | manual: watch_signals() is not auto-migrated; expand to explicit gdtest per-signal assertions by hand. |
