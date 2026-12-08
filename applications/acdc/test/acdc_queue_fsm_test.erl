%%%-----------------------------------------------------------------------------
%%% @copyright (C) 2026, OpenKazoo
%%% @doc
%%% @end
%%%-----------------------------------------------------------------------------
-module(acdc_queue_fsm_test).

-include_lib("eunit/include/eunit.hrl").

-include("../src/acdc_queue_fsm.hrl").

-spec ring_simultaneously_test_() -> list().
ring_simultaneously_test_() ->
    Empty = kz_json:new(),
    Zero = kz_json:from_list([{<<"ring_simultaneously">>, 0}]),
    Two = kz_json:from_list([{<<"ring_simultaneously">>, 2}]),
    [?_assertEqual(1, acdc_queue_fsm:ring_simultaneously(Empty))
    ,?_assertEqual(1, acdc_queue_fsm:ring_simultaneously(Zero))
    ,?_assertEqual(2, acdc_queue_fsm:ring_simultaneously(Two))
    ].

-spec limit_winners_test_() -> list().
limit_winners_test_() ->
    A = kz_json:from_list([{<<"Process-ID">>, <<"a">>}]),
    B = kz_json:from_list([{<<"Process-ID">>, <<"b">>}]),
    C = kz_json:from_list([{<<"Process-ID">>, <<"c">>}]),
    [?_assertEqual({[A, B], []}, acdc_queue_fsm:limit_winners([A, B], [], 2))
    ,?_assertEqual({[A, B], []}, acdc_queue_fsm:limit_winners([A, B], [], 5))
    ,?_assertEqual({[A], [B, C]}, acdc_queue_fsm:limit_winners([A, B], [C], 1))
    ].

-spec ring_one_agent_test() -> 'ok'.
ring_one_agent_test() ->
    A = kz_json:from_list([{<<"Process-ID">>, <<"a">>}]),
    B = kz_json:from_list([{<<"Process-ID">>, <<"b">>}]),
    C = kz_json:from_list([{<<"Process-ID">>, <<"c">>}]),
    Win = kz_json:set_value(<<"Agent-Process-IDs">>, [<<"a">>], A),
    meck:new([acdc_queue_manager, acdc_queue_listener], [passthrough]),
    try
        meck:expect(acdc_queue_manager, pick_winner, 3, {[A, B], [C]}),
        meck:expect(acdc_queue_listener, member_connect_win, 3, ok),

        State0 = #state{listener_proc=self(), ring_simultaneously=1},
        {'connecting', Next} = acdc_queue_fsm:maybe_pick_winner(State0),
        acdc_queue_fsm:maybe_stop_timer(Next#state.agent_ring_timer_ref),

        ?assertEqual([A], Next#state.member_call_winners),
        ?assertEqual([B, C], Next#state.connect_resps),
        ?assertEqual([Win], Next#state.connect_wins),
        ?assert(meck:called(acdc_queue_listener, member_connect_win, [self(), Win, '_'])),
        ?assertEqual(1, meck:num_calls(acdc_queue_listener, member_connect_win, 3))
    after
        meck:unload([acdc_queue_manager, acdc_queue_listener])
    end.
