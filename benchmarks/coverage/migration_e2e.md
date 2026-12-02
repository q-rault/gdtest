## GUT `v9.7.1`: migrated suite vs original

gdtest 0.2.17, generated 2026-12-02 21:40 UTC. Each test GUT ran on its own suite, after `gdtest migrate gut` and a run with gdtest.

| Bucket | Tests | Meaning |
| --- | ---: | --- |
| Migrated and pass | 152 | no migrator warning, passes in gdtest |
| **Behaviour regressions** | 822 | no migrator warning, passes in GUT, fails or does not run in gdtest |
| Flagged | 160 | migrator asked for a manual follow-up (0 pass anyway) |
| Not convertible | 624 | blocked pattern, or file not migrated |
| Not passing in GUT | 4 | failed, skipped or pending upstream: not compared |
| Total | 1762 | |

Of the tests migrated without a warning, 15.6% behave the same.

Migrator: 59 files (27 clean, 32 with follow-ups), 134 blocked patterns, 122 manual follow-ups.

### Why regressions fail

| Tests | Reason |
| ---: | --- |
| 429 | parse error: Function "autoref()" not found in base self. |
| 115 | parse error: Identifier "ParameterFactory" not declared in the current scope. |
| 69 | parse error: Function "use_parameters()" not found in base self. |
| 32 | parse error: Function "register_inner_classes()" not found in base self. |
| 29 | parse error: Invalid argument for "mock()" function: argument N should be "GDScript" but is "GDScriptNativeClass". |
| 25 | parse error: Identifier "InputFactory" not declared in the current scope. |
| 23 | parse error: Function "assert_signal()" not found in base self. |
| 20 | parse error: Identifier "gut" not declared in the current scope. |
| 19 | parse error: Function "run_x_times()" not found in base self. |
| 14 | parse error: Identifier "DOUBLE_STRATEGY" not declared in the current scope. |
| 10 | parse error: Function "add_child()" not found in base self. |
| 7 | parse error: Function "double()" not found in base self. |
| 6 | parse error: Function "is_passing()" not found in base self. |
| 5 | parse error: Identifier "CompareResult" not declared in the current scope. |
| 4 | error: script error: Invalid access to property or key 'error_tracker' on a base object of type 'Nil'. (<path> in describe_TestOptParse._assert_error_count) (st |
| 4 | parse error: Cannot pass a value of type "bool" as "String". |
| 3 | error: script error: Invalid access to property or key 'error_tracker' on a base object of type 'Nil'. (<path> in describe_TestOptionAliases._assert_error_count |
| 2 | parse error: Function "get_tree()" not found in base self. |
| 2 | parse error: Identifier "InputSender" not declared in the current scope. |
| 1 | parse error: Function "partial_double()" not found in base self. |
| 1 | parse error: Function "get_node()" not found in base self. |
| 1 | error: script error: Invalid call. Nonexistent function 'get_current_test_object' in base 'Nil'. (<path> in describe_TestOptParse.is_failing) (stderr: SCRIPT ER |
| 1 | error: script error: Invalid call. Nonexistent function 'get_doubler' in base 'Nil'. (<path> in describe_TestSpy._smart_double) \| Invalid call. Nonexistent func |

### Regressions by file

| Tests | File |
| ---: | --- |
| 220 | `test/unit/test_test.gd` |
| 87 | `test/unit/test_input_sender.gd` |
| 58 | `test/unit/test_doubler.gd` |
| 46 | `test/unit/test_test_spy_asserts.gd` |
| 40 | `test/unit/test_script_parser.gd` |
| 30 | `test/unit/test_gut.gd` |
| 29 | `test/unit/test_strutils.gd` |
| 29 | `test/unit/test_utils.gd` |
| 25 | `test/unit/test_input_factory.gd` |
| 23 | `test/unit/test_awaiter.gd` |
| 22 | `test/integration/test_doubler_and_stubber.gd` |
| 22 | `test/unit/test_signal_asserts.gd` |
| 19 | `test/unit/test_comparator.gd` |
| 19 | `test/unit/test_test_await_methods.gd` |
| 19 | `test/unit/test_update_detector.gd` |
| 14 | `test/unit/test_autofree.gd` |
| 14 | `test/unit/test_bugs/test_i482_double_resource.gd` |
| 10 | `test/unit/test_gut_directory.gd` |
| 9 | `test/integration/test_double_return_value_are_unique.gd` |
| 9 | `test/integration/test_everything_together.gd` |
| 9 | `test/unit/test_method_maker.gd` |
| 8 | `test/unit/test_optparse.gd` |
| 7 | `test/unit/test_nothing.gd` |
| 6 | `test/unit/test_bugs/test_i288_wait_times.gd` |
| 6 | `test/unit/test_config_validator.gd` |
| 6 | `test/unit/test_warnings_manager.gd` |
| 5 | `test/unit/test_compare_result.gd` |
| 5 | `test/unit/test_parameter_factory.gd` |
| 4 | `test/integration/test_gut_and_spy.gd` |
| 4 | `test/unit/test_gut_yielding.gd` |
| 4 | `test/unit/test_results_tree_control.gd` |
| 3 | `test/unit/test_version_numbers.gd` |
| 2 | `test/integration/test_i780_change_scene_run_from_editor.gd` |
| 2 | `test/unit/test_bugs/test_i578.gd` |
| 1 | `test/integration/test_gut_and_error_tracker.gd` |
| 1 | `test/integration/test_version_configuration.gd` |
| 1 | `test/unit/test_bugs/test_i436.gd` |
| 1 | `test/unit/test_command_line_auto_load.gd` |
| 1 | `test/unit/test_gut_runner.gd` |
| 1 | `test/unit/test_gut_user_preferences.gd` |

### Why tests are flagged or not convertible

| Tests | Migrator issue |
| ---: | --- |
| 485 | file not migrated (not recognised as a GUT test file) |
| 81 | flagged: wait_for_signal(...) |
| 62 | flagged: watch_signals(...) |
| 43 | blocked: use_parameters(...) |
| 42 | blocked: double(...) |
| 29 | blocked: should_skip_script() |
| 25 | blocked: double_singleton()/partial_double_singleton() |
| 18 | flagged: stub(...).to_* |
| 14 | blocked: partial_double(...) |
| 9 | blocked: assert_engine_error* |
| 7 | flagged: wait_idle_frames(...) |
| 2 | flagged: wait_process_frames(...) |
| 2 | flagged: assert_signal_emitted(signal_ref, ...) |

## gdUnit4 `v6.2.3`: migrated suite vs original

gdtest 0.2.17, generated 2026-12-02 21:41 UTC. Each test gdUnit4 ran on its own suite, after `gdtest migrate gdunit4` and a run with gdtest.

| Bucket | Tests | Meaning |
| --- | ---: | --- |
| Migrated and pass | 284 | no migrator warning, passes in gdtest |
| **Behaviour regressions** | 491 | no migrator warning, passes in gdUnit4, fails or does not run in gdtest |
| Flagged | 147 | migrator asked for a manual follow-up (0 pass anyway) |
| Not convertible | 356 | blocked pattern, or file not migrated |
| Not passing in gdUnit4 | 31 | failed, skipped or pending upstream: not compared |
| Total | 1309 | |

Of the tests migrated without a warning, 36.6% behave the same.

Migrator: 148 files (90 clean, 58 with follow-ups), 696 blocked patterns, 269 manual follow-ups.

### Why regressions fail

| Tests | Reason |
| ---: | --- |
| 204 | parse error: Function "assert_failure()" not found in base self. |
| 74 | parse error: Function "assert_result()" not found in base self. |
| 30 | parse error: Function "assert_error()" not found in base self. |
| 28 | parse error: Function "clean_temp_dir()" not found in base self. |
| 19 | parse error: Function "assert_failure_await()" not found in base self. |
| 18 | parse error: Function "tuple()" not found in base self. |
| 13 | parse error: Function "any_vectorNi()" not found in base self. |
| 11 | parse error: Invalid argument for "mock()" function: argument N should be "GDScript" but is "GDScriptNativeClass". |
| 9 | parse error: Function "await_idle_frame()" not found in base self. |
| 9 | parse error: Function "resource_as_string()" not found in base self. |
| 7 | parse error: Function "await_signal_on()" not found in base self. |
| 6 | parse error: Function "assert_func()" not found in base self. |
| 5 | parse error: Function "discard_error_interupted_by_timeout()" not found in base self. |
| 4 | error: `test_split_argumensN` takes N argument(s) and has no `get_test_split_argumensN_cases` to provide them |
| 3 | expected Object(Resource,"resource_local_to_scene":false,"resource_name":"","script":Resource("uid://bnNqdbNjeNvss", "<path> "<path> ,"_resource_path":"","_suit |
| 3 | expected Object(Resource,"resource_local_to_scene":false,"resource_name":"","script":Resource("uid://cNdyNbNqNeNho", "<path> message","_current_value":null,"_er |
| 2 | expected Object(Resource,"resource_local_to_scene":false,"resource_name":"","script":Resource("uid://bnNqdbNjeNvss", "<path> "<path> ,"_resource_path":"path","_ |
| 2 | error: script error: Invalid call to function 'contains_exactly' in base 'RefCounted (GdUnitNChain)'. Expected N argument(s). (<path> in test_get_parameters_fro |
| 2 | expected N < N at <path>   N \| assert_int(elapsed_time/ITERATIONS).is_less(N) |
| 2 | expected Array[Resource("uid://detmbNmbkklb", "<path> "<path> ]) == [Object(RefCounted,"script":Resource("uid://detmbNmbkklb", "<path> ] (order matters) at <pat |
| 2 | error: script error: Invalid type in function 'contains_keys' in base 'RefCounted (GdUnitNChain)'. Cannot convert argument N from int to Array. (<path> in test_ |
| 2 | expected Object(RefCounted,"script":Resource("uid://wlkNukiNxlN", "<path> "<path> "<path> , Object(RefCounted,"script":Resource("uid://guwdqyvNgawk", "<path> ,  |
| 2 | parse error: Invalid argument for "spy()" function: argument N should be "Object" but is "String". |
| 2 | expected [Object(RefCounted,"script":Resource("uid://dogkmrebupjfs", "<path> , Object(RefCounted,"script":Resource("uid://dogkmrebupjfs", "<path> , Object(RefCo |
| 1 | error: `test_as_string` takes N argument(s) and has no `get_test_as_string_cases` to provide them |
| 1 | error: `test_filter_value` takes N argument(s) and has no `get_test_filter_value_cases` to provide them |
| 1 | error: `test_is_array_type` takes N argument(s) and has no `get_test_is_array_type_cases` to provide them |
| 1 | expected Object(RefCounted,"script":Resource("uid://dogkmrebupjfs", "<path>  == Object(RefCounted,"script":Resource("uid://dogkmrebupjfs", "<path>  at <path>    |
| 1 | expected Object(RefCounted,"script":Resource("uid://cdnuNgvrpNng", "<path> "info": "test", "meta": N })  == Object(RefCounted,"script":Resource("uid://cdnuNgvrp |
| 1 | expected N == N at <path>   N \| assert_int(_instance_called).is_equal(N) |
| 1 | expected Object(RefCounted,"script":Resource("uid://guwdqyvNgawk", "<path>  == Object(RefCounted,"script":Resource("uid://guwdqyvNgawk", "<path>  at <path>   N  |
| 1 | error: `test_parameterized_dynamic` takes N argument(s) and has no `get_test_parameterized_dynamic_cases` to provide them |
| 1 | error: `test_parameterized_static` takes N argument(s) and has no `get_test_parameterized_static_cases` to provide them |
| 1 | error: `test_parameterized_static_external` takes N argument(s) and has no `get_test_parameterized_static_external_cases` to provide them |
| 1 | expected Object(Resource,"resource_local_to_scene":false,"resource_name":"","script":Resource("uid://cNdyNbNqNeNho", "<path> is a error","_current_value":null," |
| 1 | error: `test_project_settings_auto_save_is_passed_to_the_sub_contexts` takes N argument(s) and has no `get_test_project_settings_auto_save_is_passed_to_the_sub_ |
| 1 | error: script error: Invalid call to function 'contains_exactly' in base 'RefCounted (GdUnitNChain)'. Expected N argument(s). (<path> in test_get_parameters_dyn |
| 1 | error: script error: Invalid call. Nonexistent function 'is_valid' in base 'RefCounted (GdUnitNChain)'. (<path> in test_get_parameters_typed_static_created) |
| 1 | error: script error: Invalid call. Nonexistent function 'is_valid' in base 'RefCounted (GdUnitNChain)'. (<path> in test_get_parameters_untyped) (stderr: SCRIPT  |
| 1 | error: script error: Trying to return a value of type "RefCounted (GdUnitNChain)" from a function whose return type is "GdUnitStringAssert". (<path> in assert_i |

### Regressions by file

| Tests | File |
| ---: | --- |
| 33 | `addons/gdUnit4/test/asserts/GdUnitArrayAssertImplTest.gd` |
| 33 | `addons/gdUnit4/test/core/GdObjectsTest.gd` |
| 29 | `addons/gdUnit4/test/asserts/GdUnitStringAssertImplTest.gd` |
| 28 | `addons/gdUnit4/test/core/GdUnitFileAccessTest.gd` |
| 24 | `addons/gdUnit4/test/asserts/GdUnitVectorAssertImplTest.gd` |
| 20 | `addons/gdUnit4/test/core/parameters/GdInlineParameterSetResolverTest.gd` |
| 19 | `addons/gdUnit4/test/asserts/GdUnitDictionaryAssertImplTest.gd` |
| 19 | `addons/gdUnit4/test/asserts/GdUnitFloatAssertImplTest.gd` |
| 19 | `addons/gdUnit4/test/asserts/GdUnitIntAssertImplTest.gd` |
| 19 | `addons/gdUnit4/test/asserts/GdUnitSignalAssertImplTest.gd` |
| 13 | `addons/gdUnit4/test/core/GdUnitSettingsTest.gd` |
| 13 | `addons/gdUnit4/test/matchers/AnyBuildInTypeArgumentMatcherTest.gd` |
| 12 | `addons/gdUnit4/test/asserts/GdUnitObjectAssertImplTest.gd` |
| 12 | `addons/gdUnit4/test/asserts/GdUnitPackedArrayAssertTest.gd` |
| 12 | `addons/gdUnit4/test/cmd/CmdCommandHandlerTest.gd` |
| 11 | `addons/gdUnit4/test/asserts/GdUnitFailureAssertImplTest.gd` |
| 11 | `addons/gdUnit4/test/core/GdUnitStackTraceTest.gd` |
| 10 | `addons/gdUnit4/test/core/execution/GdUnitProjectSettingsAutoSaveTest.gd` |
| 9 | `addons/gdUnit4/test/asserts/GdUnitResultAssertImplTest.gd` |
| 9 | `addons/gdUnit4/test/core/hooks/GdUnitTestSessionHookServiceTest.gd` |
| 9 | `addons/gdUnit4/test/core/parameters/GdCallableParameterSetResolverTest.gd` |
| 9 | `addons/gdUnit4/test/ui/parts/GdUnitReportPanelTest.gd` |
| 9 | `addons/gdUnit4/test/update/GdMarkDownReaderTest.gd` |
| 8 | `addons/gdUnit4/test/asserts/GdUnitAssertImplTest.gd` |
| 8 | `addons/gdUnit4/test/asserts/GdUnitBoolAssertImplTest.gd` |
| 6 | `addons/gdUnit4/test/asserts/GdUnitFuncAssertImplTest.gd` |
| 6 | `addons/gdUnit4/test/asserts/GdUnitGodotErrorAssertImplTest.gd` |
| 6 | `addons/gdUnit4/test/core/GdUnitRunnerConfigTest.gd` |
| 6 | `addons/gdUnit4/test/core/event/GdUnitTestEventSerdeTest.gd` |
| 5 | `addons/gdUnit4/test/GdUnitTestCaseTimeoutTest.gd` |
| 5 | `addons/gdUnit4/test/cmd/CmdArgumentParserTest.gd` |
| 5 | `addons/gdUnit4/test/core/parse/GdFunctionDescriptorTest.gd` |
| 4 | `addons/gdUnit4/test/GdUnitAwaiterTest.gd` |
| 4 | `addons/gdUnit4/test/asserts/GdUnitVariantAssertThatTest.gd` |
| 4 | `addons/gdUnit4/test/core/parameters/GdPropertyParameterSetResolverTest.gd` |
| 3 | `addons/gdUnit4/test/core/GdArrayToolsTest.gd` |
| 3 | `addons/gdUnit4/test/core/GdUnitSignalAwaiterTest.gd` |
| 3 | `addons/gdUnit4/test/core/discovery/GdUnitTestDiscovererTest.gd` |
| 3 | `addons/gdUnit4/test/core/discovery/resources/DiscoverExampleTestSuite.gd` |
| 3 | `addons/gdUnit4/test/core/report/GdUnitReportTest.gd` |

### Why tests are flagged or not convertible

| Tests | Migrator issue |
| ---: | --- |
| 30 | file not migrated (not recognised as a gdUnit4 test file) |
| 170 | blocked: override_failure_message(...) |
| 170 | flagged: verify(...) |
| 159 | blocked: reset(...) |
| 82 | flagged: clean_temp_dir(...) |
| 70 | flagged: scene_runner(...) |
| 56 | blocked: verify_no_more_interactions(...) |
| 42 | blocked: GdUnitTuple / tuple(...) |
| 35 | blocked: append_failure_message(...) |
| 31 | blocked: assert_array(...).extract(...) |
| 11 | blocked: simulate_screen_touch_* |
| 8 | flagged: monitor_signals(...) |
| 2 | blocked: assert_array(...).contains_same(...) |
| 2 | blocked: simulate_mouse_move_relative(...) |
