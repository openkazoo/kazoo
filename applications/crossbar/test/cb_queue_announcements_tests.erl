-module(cb_queue_announcements_tests).

-spec test() -> ok.
-include_lib("eunit/include/eunit.hrl").

-spec announcement_delay_test_() -> list().
announcement_delay_test_() ->
    Queue = kz_json:new(),
    [?_assertEqual(0, kzd_queues:announcements_delay(Queue))
    ,?_assertEqual(60, kzd_queues:announcements_delay(kzd_queues:set_announcements_delay(Queue, 60)))
    ,?_assertMatch({ok, _}, validate_delay(0))
    ,?_assertMatch({ok, _}, validate_delay(5))
    ,?_assertMatch({ok, _}, validate_delay(60))
    ,?_assertMatch({error, _}, validate_delay(-1))
    ,?_assertMatch({error, _}, validate_delay(61))
    ,?_assertMatch({error, _}, validate_delay(1.5))
    ,?_assertMatch({error, _}, validate_delay(<<"5">>))
    ].

validate_delay(Delay) ->
    {ok, Schema} = kz_json_schema:fload(<<"queues">>),
    Queue = kz_json:from_list([{<<"name">>, <<"Support">>}]),
    kz_json_schema:validate(Schema, kz_json:set_value([<<"announcements">>, <<"delay">>], Delay, Queue)).
