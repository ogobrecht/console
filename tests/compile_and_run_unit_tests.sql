set define off

@tests/unit_tests/console_test_helpers.pks
@tests/unit_tests/console_test_helpers.pkb
@tests/unit_tests/console_test.pks
@tests/unit_tests/console_test.pkb
@tests/unit_tests/console_parameter_test.pks
@tests/unit_tests/console_parameter_test.pkb
@tests/unit_tests/console_config_test.pks
@tests/unit_tests/console_config_test.pkb
@tests/unit_tests/console_utils_test.pks
@tests/unit_tests/console_utils_test.pkb
@tests/unit_tests/console_timers_counters_test.pks
@tests/unit_tests/console_timers_counters_test.pkb
@tests/unit_tests/console_purge_test.pks
@tests/unit_tests/console_purge_test.pkb

set serverout on

exec ut.run(a_color_console=>true);