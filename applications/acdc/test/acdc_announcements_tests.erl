-module(acdc_announcements_tests).

-spec test() -> ok.
-include_lib("eunit/include/eunit.hrl").

-spec first_position_delay_test_() -> list().
first_position_delay_test_() ->
    Position = [{<<"position_announcements_enabled">>, true}],
    WaitOnly = [{<<"wait_time_announcements_enabled">>, true}],
    [?_assertEqual(0, first_delay(Position))
    ,?_assertEqual(0, first_delay([{<<"delay">>, 0} | Position]))
    ,?_assertEqual(5, first_delay([{<<"delay">>, 5} | Position]))
    ,?_assertEqual(60, first_delay([{<<"delay">>, 60} | Position]))
    ,?_assertEqual(0, first_delay([{<<"delay">>, 5} | WaitOnly]))
    ].

first_delay(Props) ->
    maps:get(first_position_delay, acdc_announcements:get_config(Props)).
