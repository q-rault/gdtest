## GUT `v9.7.1`: migrated suite vs original

gdtest 0.2.17, generated 2026-12-05 08:36 UTC. Each test GUT ran on its own suite, after `gdtest migrate gut` and a run with gdtest. GUT's suite tests GUT itself, so it calls parts of its API that game tests rarely use: the absolute numbers say less than the changes since the baseline.

| Bucket | Tests | Meaning |
| --- | ---: | --- |
| Migrated and pass | 137 | no migrator warning, passes in gdtest |
| **Behaviour regressions** | 438 | no migrator warning, passes in GUT, fails or does not run in gdtest (402 in files that do not load) |
| Flagged | 597 | migrator asked for a manual follow-up (83 pass anyway) |
| Not convertible | 586 | blocked pattern, or file not migrated |
| Not passing in GUT | 4 | failed, skipped or pending upstream: not compared |
| Total | 1762 | |

Of the tests migrated without a warning, 23.8% behave the same.

Migrator: 59 files (15 clean, 44 with follow-ups), 94 blocked patterns, 438 manual follow-ups.

### Regressions in files that do not load

The migrated file still calls something gdtest does not have, and the migrator did not warn about it. One line usually fails a whole file.

| Tests | Files | Reason |
| ---: | ---: | --- |
| 356 | 7 | parse error: Function "autoref()" not found in base self. |
| 11 | 1 | parse error: Identifier "gut" not declared in the current scope. |
| 7 | 1 | parse error: Function "double()" not found in base self. |
| 6 | 2 | parse error: Function "add_child()" not found in base self. |
| 6 | 1 | parse error: Function "is_passing()" not found in base self. |
| 4 | 1 | parse error: Function "assert_typeof()" not found in base self. |
| 4 | 1 | parse error: Cannot pass a value of type "bool" as "String". |
| 3 | 1 | parse error: Function "run_x_times()" not found in base self. |
| 2 | 1 | parse error: Function "fail()" not found in base self. |
| 1 | 1 | parse error: Function "partial_double()" not found in base self. |
| 1 | 1 | parse error: Function "get_node()" not found in base self. |
| 1 | 1 | parse error: Invalid argument for "mock()" function: argument N should be "GDScript" but is "GDScriptNativeClass". |

### Regressions in tests that run and fail

| Tests | Files | Reason |
| ---: | ---: | --- |
| 12 | 1 | error: script error: Invalid call. Nonexistent function 'get_autofree' in base 'Nil'. (<path> in add_child_autofree) \| Invalid call. Nonexistent function 'wait_ |
| 8 | 1 | error: script error: Invalid call. Nonexistent function 'get_autofree' in base 'Nil'. (<path> in add_child_autofree) \| Invalid call. Nonexistent function 'get_s |
| 7 | 2 | error: timed out after 5000ms, the limit for a test (--timeout) |
| 4 | 1 | error: script error: Invalid call. Nonexistent function 'wait_for_signal' in base 'Nil'. (<path> in describe_TestYieldInBeforeAfterMethods.wait_for_signal) (std |
| 2 | 1 | error: script error: Invalid call. Nonexistent function 'get_autofree' in base 'Nil'. (<path> in add_child_autofree) \| Invalid call. Nonexistent function 'get_a |
| 1 | 1 | error: script error: Invalid call. Nonexistent function 'get_autofree' in base 'Nil'. (<path> in add_child_autofree) \| Invalid access to property or key 'did_la |
| 1 | 1 | error: script error: Invalid call. Nonexistent function 'get_autofree' in base 'Nil'. (<path> in add_child_autofree) \| Invalid call. Nonexistent function 'is_wa |
| 1 | 1 | error: script error: Invalid call. Nonexistent function 'get_current_test_object' in base 'Nil'. (<path> in describe_TestOptParse.is_failing) (stderr: SCRIPT ER |

### Regressions by file

| Tests | File |
| ---: | --- |
| 222 | `test/unit/test_test.gd` |
| 58 | `test/unit/test_signal_asserts.gd` |
| 46 | `test/unit/test_test_spy_asserts.gd` |
| 24 | `test/unit/test_awaiter.gd` |
| 11 | `test/unit/test_autofree.gd` |
| 10 | `test/unit/test_gut_directory.gd` |
| 9 | `test/unit/test_method_maker.gd` |
| 7 | `test/unit/test_nothing.gd` |
| 7 | `test/unit/test_strutils.gd` |
| 6 | `test/unit/test_warnings_manager.gd` |
| 5 | `test/unit/test_version_numbers.gd` |
| 4 | `test/integration/test_gut_and_spy.gd` |
| 4 | `test/integration/test_gut_integration.gd` |
| 4 | `test/unit/test_gut_yielding.gd` |
| 4 | `test/unit/test_parameter_factory.gd` |
| 4 | `test/unit/test_results_tree_control.gd` |
| 3 | `test/unit/test_test_await_methods.gd` |
| 2 | `test/integration/test_everything_together.gd` |
| 2 | `test/unit/test_doubler.gd` |
| 2 | `test/unit/test_script_parser.gd` |
| 1 | `test/unit/test_bugs/test_i436.gd` |
| 1 | `test/unit/test_command_line_auto_load.gd` |
| 1 | `test/unit/test_optparse.gd` |
| 1 | `test/unit/test_utils.gd` |

### Why tests are flagged or not convertible

| Tests | Migrator issue |
| ---: | --- |
| 485 | file not migrated (not recognised as a GUT test file) |
| 282 | flagged: GutUtils |
| 240 | flagged: extends GutInternalTester |
| 106 | flagged: InputSender |
| 62 | flagged: register_inner_classes() |
| 43 | flagged: GutErrorTracker |
| 42 | blocked: double(...) |
| 29 | blocked: should_skip_script() |
| 26 | flagged: DOUBLE_STRATEGY |
| 25 | blocked: double_singleton()/partial_double_singleton() |
| 25 | flagged: InputFactory |
| 18 | flagged: stub(...).to_* |
| 14 | blocked: partial_double(...) |
| 14 | flagged: set_double_strategy() |
| 9 | blocked: assert_engine_error* |
| 9 | flagged: assert_accessors() |
| 8 | flagged: assert_freed() |
| 8 | flagged: assert_push_error_count() |
| 7 | flagged: wait_idle_frames(...) |
| 6 | flagged: assert_has_method() |
| 5 | flagged: CompareResult |
| 5 | flagged: assert_file_does_not_exist() |
| 5 | flagged: assert_file_exists() |
| 4 | flagged: run_x_times() |
| 4 | blocked: use_parameters(...) |
| 3 | flagged: assert_property_with_backing_variable() |
| 2 | flagged: assert_not_freed() |
| 2 | flagged: assert_not_connected() |
| 2 | flagged: assert_typeof() |
| 2 | flagged: pause_before_teardown() |
| 2 | flagged: wait_process_frames(...) |
| 1 | flagged: get_logger() |
| 1 | flagged: get_call_parameters() |
| 1 | flagged: assert_connected() |
| 1 | flagged: assert_almost_ne() |
| 1 | flagged: assert_file_empty() |
| 1 | flagged: assert_file_not_empty() |

## gdUnit4 `v6.2.3`: migrated suite vs original

gdtest 0.2.17, generated 2026-12-05 08:35 UTC. Each test gdUnit4 ran on its own suite, after `gdtest migrate gdunit4` and a run with gdtest. gdUnit4's suite tests gdUnit4 itself, so it calls parts of its API that game tests rarely use: the absolute numbers say less than the changes since the baseline.

| Bucket | Tests | Meaning |
| --- | ---: | --- |
| Migrated and pass | 121 | no migrator warning, passes in gdtest |
| **Behaviour regressions** | 79 | no migrator warning, passes in gdUnit4, fails or does not run in gdtest (57 in files that do not load) |
| Flagged | 722 | migrator asked for a manual follow-up (163 pass anyway) |
| Not convertible | 356 | blocked pattern, or file not migrated |
| Not passing in gdUnit4 | 31 | failed, skipped or pending upstream: not compared |
| Total | 1309 | |

Of the tests migrated without a warning, 60.5% behave the same.

Migrator: 148 files (29 clean, 119 with follow-ups), 696 blocked patterns, 2822 manual follow-ups.

### Regressions in files that do not load

The migrated file still calls something gdtest does not have, and the migrator did not warn about it. One line usually fails a whole file.

| Tests | Files | Reason |
| ---: | ---: | --- |
| 18 | 1 | parse error: Function "assert_error()" not found in base self. |
| 15 | 1 | parse error: Invalid argument for "spy()" function: argument N should be "Object" but is "Callable". |
| 8 | 1 | parse error: Function "any_vector2i()" not found in base self. |
| 6 | 3 | parse error: Function "assert_failure_await()" not found in base self. |
| 5 | 4 | parse error: Function "assert_failure()" not found in base self. |
| 5 | 1 | parse error: Function "assert_result()" not found in base self. |

### Regressions in tests that run and fail

| Tests | Files | Reason |
| ---: | ---: | --- |
| 2 | 1 | error: script error: Invalid call to function 'contains_exactly' in base 'RefCounted (GdUnit4Chain)'. Expected N argument(s). (<path> in test_get_parameters_fro |
| 2 | 1 | error: script error: Invalid type in function 'contains_keys' in base 'RefCounted (GdUnit4Chain)'. Cannot convert argument N from int to Array. (<path> in test_ |
| 1 | 1 | error: `test_parameterized_static` takes N argument(s) and has no `get_test_parameterized_static_cases` to provide them |
| 1 | 1 | error: script error: Invalid call to function 'contains_exactly' in base 'RefCounted (GdUnit4Chain)'. Expected N argument(s). (<path> in test_get_parameters_dyn |
| 1 | 1 | error: script error: Invalid call. Nonexistent function 'is_valid' in base 'RefCounted (GdUnit4Chain)'. (<path> in test_get_parameters_typed_static_created) (st |
| 1 | 1 | error: script error: Invalid call. Nonexistent function 'is_valid' in base 'RefCounted (GdUnit4Chain)'. (<path> in test_get_parameters_untyped) (stderr: SCRIPT  |
| 1 | 1 | error: `test_split_argumens1` takes N argument(s) and has no `get_test_split_argumens1_cases` to provide them |
| 1 | 1 | error: `test_split_argumens2` takes N argument(s) and has no `get_test_split_argumens2_cases` to provide them |
| 1 | 1 | error: `test_split_argumens3` takes N argument(s) and has no `get_test_split_argumens3_cases` to provide them |
| 1 | 1 | error: `test_split_argumens4` takes N argument(s) and has no `get_test_split_argumens4_cases` to provide them |
| 1 | 1 | expected instance of <GDScriptNativeClass#-N>, got null at <path>   N \| assert_object(parameters[N]).is_instanceof(Node).is_valid() script error: Error calling  |
| 1 | 1 | error: `test_get_parameters_of_unresolvable_property_path` takes N argument(s) and has no `get_test_get_parameters_of_unresolvable_property_path_cases` to provi |
| 1 | 1 | error: script error: Invalid type in function 'contains_exactly' in base 'RefCounted (GdUnit4Chain)'. Cannot convert argument N from String to Array. (<path> in |
| 1 | 1 | expected Array[Resource("uid://detmb7mbkklb", "<path> "<path> , Object(RefCounted,"script":Resource("uid://detmb7mbkklb", "<path> , Object(RefCounted,"script":R |
| 1 | 1 | error: script error: Invalid type in function 'has_length' in base 'RefCounted (GdUnit4Chain)'. Cannot convert argument N from int to String. (<path> in test_pa |
| 1 | 1 | expected instance of (<path> got RefCounted at <path>   N \| assert_object(any()).is_instanceof(AnyArgumentMatcher) |
| 1 | 1 | expected "<RefCounted#-N>" == "any()" at <path>   N \| assert_str(str(any())).is_equal("any()") |
| 1 | 1 | expected instance of (<path> got RefCounted at <path>   N \| assert_object(any_class(Node)).is_instanceof(AnyClazzArgumentMatcher) |
| 1 | 1 | error: script error: Parse Error: Parameter "a0" has no static type. (Warning treated as error.) (gdscript://-N.gd:N in GDScript::reload) \| Parse Error: Functio |
| 1 | 1 | error: script error: Parse Error: "for" iterator variable "p" has no static type. (Warning treated as error.) (gdscript://-N.gd:N in GDScript::reload) \| Invalid |

### Regressions by file

| Tests | File |
| ---: | --- |
| 18 | `addons/gdUnit4/test/core/parameters/GdInlineParameterSetResolverTest.gd` |
| 15 | `addons/gdUnit4/test/spy/GdUnitSpyCallableTest.gd` |
| 9 | `addons/gdUnit4/test/core/parameters/GdCallableParameterSetResolverTest.gd` |
| 8 | `addons/gdUnit4/test/matchers/AnyBuildInTypeArgumentMatcherTest.gd` |
| 5 | `addons/gdUnit4/test/cmd/CmdCommandHandlerTest.gd` |
| 3 | `addons/gdUnit4/test/fuzzers/StringFuzzerTest.gd` |
| 2 | `addons/gdUnit4/test/GdUnitAwaiterTest.gd` |
| 2 | `addons/gdUnit4/test/asserts/GdUnitVariantAssertThatTest.gd` |
| 2 | `addons/gdUnit4/test/core/GdUnitSignalAwaiterTest.gd` |
| 2 | `addons/gdUnit4/test/core/GdUnitSignalMonitorTest.gd` |
| 2 | `addons/gdUnit4/test/core/parameters/GdPropertyParameterSetResolverTest.gd` |
| 2 | `addons/gdUnit4/test/matchers/AnyArgumentMatcherTest.gd` |
| 1 | `addons/gdUnit4/test/asserts/GdUnitBoolAssertImplTest.gd` |
| 1 | `addons/gdUnit4/test/asserts/GdUnitFloatAssertImplTest.gd` |
| 1 | `addons/gdUnit4/test/asserts/GdUnitStringAssertImplTest.gd` |
| 1 | `addons/gdUnit4/test/core/discovery/resources/DiscoverExampleTestSuite.gd` |
| 1 | `addons/gdUnit4/test/core/parse/GdFunctionArgumentTest.gd` |
| 1 | `addons/gdUnit4/test/core/parse/GdFunctionDescriptorTest.gd` |
| 1 | `addons/gdUnit4/test/matchers/AnyClazzArgumentMatcherTest.gd` |
| 1 | `addons/gdUnit4/test/matchers/CustomArgumentMatcherTest.gd` |
| 1 | `addons/gdUnit4/test/spy/GdUnitSpyBuilderTest.gd` |

### Why tests are flagged or not convertible

| Tests | Migrator issue |
| ---: | --- |
| 30 | file not migrated (not recognised as a gdUnit4 test file) |
| 273 | flagged: GdUnitSettings |
| 260 | flagged: assert_failure() |
| 170 | blocked: override_failure_message(...) |
| 159 | blocked: reset(...) |
| 152 | flagged: reset() |
| 99 | flagged: GdObjects |
| 84 | flagged: GdUnitTestCase |
| 82 | flagged: clean_temp_dir() |
| 82 | flagged: clean_temp_dir(...) |
| 72 | flagged: GdUnitEvent |
| 72 | flagged: GdUnitReport |
| 68 | flagged: GdUnitSceneRunner |
| 65 | flagged: GdUnitTools |
| 56 | blocked: verify_no_more_interactions(...) |
| 56 | flagged: verify_no_more_interactions() |
| 53 | flagged: assert_result() |
| 52 | flagged: GdUnitFileAccess |
| 50 | flagged: GdUnitTestResourceLoader |
| 50 | flagged: GdUnitThreadManager |
| 49 | flagged: GdUnitResult |
| 42 | blocked: GdUnitTuple / tuple(...) |
| 39 | flagged: extr() |
| 37 | flagged: GdUnitSceneRunnerImpl |
| 37 | flagged: GdUnitGUID |
| 36 | flagged: GdUnitTestDiscoverer |
| 35 | blocked: append_failure_message(...) |
| 34 | flagged: assert_failure_await() |
| 32 | flagged: GdUnitTestSuiteExecutor |
| 31 | flagged: GdUnitArrayAssert |
| 31 | blocked: assert_array(...).extract(...) |
| 29 | flagged: GdUnitStackTrace |
| 28 | flagged: is_failure() |
| 27 | flagged: GdUnitSignals |
| 27 | flagged: GdDiffTool |
| 24 | flagged: GdUnitStackTraceElement |
| 23 | flagged: Fuzzers |
| 22 | flagged: GdUnitInspectorTreeMainPanel |
| 20 | flagged: GdUnitTestSuiteScanner |
| 17 | flagged: assert_func() |
| 15 | flagged: GdUnit4Version |

## dimensionfall `326d270` (GUT tests): migrated suite vs original

gdtest 0.2.17, generated 2026-12-05 08:36 UTC. Each test GUT ran in the dimensionfall project, after `gdtest migrate gut` and a run with gdtest.

| Bucket | Tests | Meaning |
| --- | ---: | --- |
| Migrated and pass | 64 | no migrator warning, passes in gdtest |
| **Behaviour regressions** | 38 | no migrator warning, passes in GUT, fails or does not run in gdtest (38 in files that do not load) |
| Flagged | 0 | migrator asked for a manual follow-up (0 pass anyway) |
| Not convertible | 0 | blocked pattern, or file not migrated |
| Not passing in GUT | 0 | failed, skipped or pending upstream: not compared |
| Total | 102 | |

Of the tests migrated without a warning, 62.7% behave the same.

Migrator: 37 files (37 clean, 0 with follow-ups), 0 blocked patterns, 0 manual follow-ups.

### Regressions in files that do not load

The migrated file still calls something gdtest does not have, and the migrator did not warn about it. One line usually fails a whole file.

| Tests | Files | Reason |
| ---: | ---: | --- |
| 22 | 6 | parse error: Function "add_child()" not found in base self. |
| 9 | 7 | parse error: Invalid argument for "new()" function: argument N should be "Node" but is "<path> |
| 4 | 2 | parse error: Function "autoqfree()" not found in base self. |
| 3 | 1 | parse error: Invalid argument for "assert_true()" function: argument N should be "bool" but is "null". |

### Regressions by file

| Tests | File |
| ---: | --- |
| 6 | `Tests/Unit/test_player.gd` |
| 6 | `Tests/Unit/test_runtime_cleanup.gd` |
| 4 | `Tests/Unit/test_chunk_slope_rotation.gd` |
| 4 | `Tests/Unit/test_mob.gd` |
| 3 | `Tests/Unit/test_chunk.gd` |
| 3 | `Tests/Unit/test_item_manager.gd` |
| 2 | `Tests/Unit/test_field_farmland_navigation.gd` |
| 2 | `Tests/Unit/test_pine_hollow_outpost_navigation.gd` |
| 1 | `Tests/Unit/test_chunk_road_navigation.gd` |
| 1 | `Tests/Unit/test_chunk_slope_navigation.gd` |
| 1 | `Tests/Unit/test_crater_research_camp_navigation.gd` |
| 1 | `Tests/Unit/test_levelgenerator_unload_loop.gd` |
| 1 | `Tests/Unit/test_multi_level_building_navigation.gd` |
| 1 | `Tests/Unit/test_reload_proximity_magazine.gd` |
| 1 | `Tests/Unit/test_semantic_single_storey_navigation.gd` |
| 1 | `Tests/Unit/test_semantic_two_storey_navigation.gd` |

## friendslop-template `0688903` (GUT tests): migrated suite vs original

gdtest 0.2.17, generated 2026-12-05 08:35 UTC. Each test GUT ran in the friendslop-template project, after `gdtest migrate gut` and a run with gdtest.

| Bucket | Tests | Meaning |
| --- | ---: | --- |
| Migrated and pass | 15 | no migrator warning, passes in gdtest |
| **Behaviour regressions** | 10 | no migrator warning, passes in GUT, fails or does not run in gdtest (10 in files that do not load) |
| Flagged | 1 | migrator asked for a manual follow-up (0 pass anyway) |
| Not convertible | 6 | blocked pattern, or file not migrated |
| Not passing in GUT | 75 | failed, skipped or pending upstream: not compared |
| Total | 107 | |

Of the tests migrated without a warning, 60.0% behave the same.

Migrator: 9 files (6 clean, 3 with follow-ups), 0 blocked patterns, 4 manual follow-ups.

### Regressions in files that do not load

The migrated file still calls something gdtest does not have, and the migrator did not warn about it. One line usually fails a whole file.

| Tests | Files | Reason |
| ---: | ---: | --- |
| 5 | 1 | parse error: Function "assert_typeof()" not found in base self. |
| 5 | 1 | parse error: Function "wait_physics_seconds()" not found in base self. |

### Regressions by file

| Tests | File |
| ---: | --- |
| 5 | `test/input/test_action_router.gd` |
| 5 | `test/multiplayer/test_lobby_player.gd` |

### Why tests are flagged or not convertible

| Tests | Migrator issue |
| ---: | --- |
| 6 | file not migrated (not recognised as a GUT test file) |
| 1 | flagged: assert_typeof() |

## beehave `fe58915` (gdUnit4 tests): migrated suite vs original

gdtest 0.2.17, generated 2026-12-05 08:35 UTC. Each test gdUnit4 ran in the beehave project, after `gdtest migrate gdunit4` and a run with gdtest.

| Bucket | Tests | Meaning |
| --- | ---: | --- |
| Migrated and pass | 100 | no migrator warning, passes in gdtest |
| **Behaviour regressions** | 34 | no migrator warning, passes in gdUnit4, fails or does not run in gdtest (0 in files that do not load) |
| Flagged | 32 | migrator asked for a manual follow-up (0 pass anyway) |
| Not convertible | 0 | blocked pattern, or file not migrated |
| Not passing in gdUnit4 | 0 | failed, skipped or pending upstream: not compared |
| Total | 166 | |

Of the tests migrated without a warning, 74.6% behave the same.

Migrator: 29 files (23 clean, 6 with follow-ups), 0 blocked patterns, 6 manual follow-ups.

### Regressions in tests that run and fail

| Tests | Files | Reason |
| ---: | ---: | --- |
| 15 | 5 | error: script error: Trying to assign value of type 'Node2D' to a variable of type 'PackedScene'. (<path> in scene_runner) \| Invalid call. Nonexistent function  |
| 7 | 1 | error: script error: Trying to assign value of type 'Node2D' to a variable of type 'PackedScene'. (<path> in scene_runner) \| Invalid assignment of property or k |
| 3 | 1 | expected N == N at <path>   N \| assert_that(blackboard_set.tick(actor, blackboard)).is_equal(BeehaveNode.FAILURE) script error: Trying to assign value of type ' |
| 2 | 2 | error: script error: Trying to assign value of type 'Node2D' to a variable of type 'PackedScene'. (<path> in scene_runner) \| Cannot call method 'set' on a null  |
| 1 | 1 | expected null == Object(Node2D,"unique_name_in_owner":false,"process_mode":N,"process_priority":N,"process_physics_priority":N,"process_thread_group":N,"physics |
| 1 | 1 | error: script error: Trying to assign value of type 'Node2D' to a variable of type 'PackedScene'. (<path> in scene_runner) (stderr: SCRIPT ERROR: Trying to assi |
| 1 | 1 | error: `test_max_count` takes N argument(s) and has no `get_test_max_count_cases` to provide them |
| 1 | 1 | error: `test_repetitions` takes N argument(s) and has no `get_test_repetitions_cases` to provide them |
| 1 | 1 | expected null == N at <path>   N \| assert_that(blackboard.get_value(KEY)).is_equal(blackboard.get_value(KEY2))  # properly copy values from one key to another s |
| 1 | 1 | expected true, got false at <path>   N \| assert_bool(blackboard.has_value(KEY)).is_true() expected null == N at <path>   N \| assert_that(blackboard.get_value(KE |
| 1 | 1 | expected true, got false at <path>   N \| assert_bool(blackboard.has_value(KEY)).is_true() expected null == Vector3(N, N, N) at <path>   N \| assert_that(blackboa |

### Regressions by file

| Tests | File |
| ---: | --- |
| 15 | `test/beehave_tree_test.gd` |
| 6 | `test/nodes/leaves/actions/blackboard_set_test.gd` |
| 4 | `test/randomized_composites/runtime_changes/runtime_changes_test.gd` |
| 3 | `test/blackboard/blackboard_test.gd` |
| 1 | `test/debug/debugger_test.gd` |
| 1 | `test/e2e_test.gd` |
| 1 | `test/nodes/decorators/limiter_test.gd` |
| 1 | `test/nodes/decorators/repeater_test.gd` |
| 1 | `test/randomized_composites/weighted_sampling/selector_random/selector_random_weights_test.gd` |
| 1 | `test/randomized_composites/weighted_sampling/sequence_random_weights/sequence_random_weights_test.gd` |

### Why tests are flagged or not convertible

| Tests | Migrator issue |
| ---: | --- |
| 32 | flagged: GdUnitSceneRunner |

## health-hitbox-hurtbox `c9d2185` (gdUnit4 tests): migrated suite vs original

gdtest 0.2.17, generated 2026-12-05 08:40 UTC. Each test gdUnit4 ran in the health-hitbox-hurtbox project, after `gdtest migrate gdunit4` and a run with gdtest.

| Bucket | Tests | Meaning |
| --- | ---: | --- |
| Migrated and pass | 34 | no migrator warning, passes in gdtest |
| **Behaviour regressions** | 77 | no migrator warning, passes in gdUnit4, fails or does not run in gdtest (28 in files that do not load) |
| Flagged | 2 | migrator asked for a manual follow-up (0 pass anyway) |
| Not convertible | 0 | blocked pattern, or file not migrated |
| Not passing in gdUnit4 | 0 | failed, skipped or pending upstream: not compared |
| Total | 113 | |

Of the tests migrated without a warning, 30.6% behave the same.

Migrator: 16 files (14 clean, 2 with follow-ups), 0 blocked patterns, 2 manual follow-ups.

### Regressions in files that do not load

The migrated file still calls something gdtest does not have, and the migrator did not warn about it. One line usually fails a whole file.

| Tests | Files | Reason |
| ---: | ---: | --- |
| 24 | 6 | not run by gdtest |
| 4 | 1 | parse error: Function "assert_error()" not found in base self. |

### Regressions in tests that run and fail

| Tests | Files | Reason |
| ---: | ---: | --- |
| 14 | 6 | expected Object(Resource,"resource_local_to_scene":false,"resource_name":"","script":Resource("uid://hrwhd52e5mkq", "<path>  == Object(RefCounted,"script":Resou |
| 11 | 3 | expected Object(Resource,"resource_local_to_scene":false,"resource_name":"","script":Resource("uid://cobp4qehnuq77", "<path>  == Object(RefCounted,"script":Reso |
| 7 | 1 | expected signal 'damaged' with [[TestCharacter:<CharacterBody2D#N>, N, N, N, N, N]] to be emitted within N ms expected signal 'action_applied' with [[<RefCounte |
| 6 | 1 | error: timed out after 5000ms, the limit for a test (--timeout) |
| 2 | 1 | expected signal 'healed' with [[TestCharacter:<CharacterBody2D#N>, N, N, N, N, N]] to be emitted within N ms expected signal 'action_applied' with [[<RefCounted |
| 2 | 2 | expected apply_all_actions([]) to be called N time(s), got N at gdscript://-N.gd:N expected signal 'hurt_box_entered' with [[<Area2D#N>]] to be emitted within N |
| 1 | 1 | expected signal 'already_dead' with [[TestCharacter:<CharacterBody2D#N>]] to be emitted within N ms script error: Invalid operands 'Object' and 'Array' in opera |
| 1 | 1 | expected signal 'not_damageable' with [[TestCharacter:<CharacterBody2D#N>]] to be emitted within N ms script error: Invalid operands 'Object' and 'Array' in ope |
| 1 | 1 | expected signal 'already_full' with [[TestCharacter:<CharacterBody2D#N>]] to be emitted within N ms script error: Invalid operands 'Object' and 'Array' in opera |
| 1 | 1 | expected signal 'not_healable' with [[TestCharacter:<CharacterBody2D#N>]] to be emitted within N ms script error: Invalid operands 'Object' and 'Array' in opera |
| 1 | 1 | expected signal 'not_revivable' with [[TestCharacter:<CharacterBody2D#N>]] to be emitted within N ms script error: Invalid operands 'Object' and 'Array' in oper |
| 1 | 1 | expected signal 'unknown_area_entered' with [[<Area2D#N>]] to be emitted within N ms script error: Invalid operands 'Object' and 'Array' in operator '!='. (<pat |
| 1 | 1 | expected apply_all_actions([]) to be called N time(s), got N at gdscript://-N.gd:N script error: Assertion failed: `_to_string()` Is not implemented! (<path> in |

### Regressions by file

| Tests | File |
| ---: | --- |
| 27 | `test/health_test.gd` |
| 5 | `test/basic_hurt_box_2d_test.gd` |
| 5 | `test/basic_hurt_box_3d_test.gd` |
| 5 | `test/hit_scan_2d_test.gd` |
| 4 | `test/hit_box_2d_test.gd` |
| 4 | `test/hit_box_3d_test.gd` |
| 4 | `test/hit_scan_3d_test.gd` |
| 4 | `test/hurt_box_2d_test.gd` |
| 4 | `test/hurt_box_3d_test.gd` |
| 3 | `test/basic_hit_box_2d_test.gd` |
| 3 | `test/basic_hit_box_3d_test.gd` |
| 3 | `test/basic_hit_scan_2d_test.gd` |
| 3 | `test/basic_hit_scan_3d_test.gd` |
| 1 | `test/health_action_test.gd` |
| 1 | `test/health_modified_action_test.gd` |
| 1 | `test/health_modifier_test.gd` |

### Why tests are flagged or not convertible

| Tests | Migrator issue |
| ---: | --- |
| 2 | flagged: assert_error() |
