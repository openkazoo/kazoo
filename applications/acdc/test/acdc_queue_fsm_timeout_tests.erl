-module(acdc_queue_fsm_timeout_tests).

-spec test() -> ok.
-include_lib("eunit/include/eunit.hrl").
-include("../src/acdc_queue_fsm.hrl").

-spec end_ringing_call_test_() -> tuple().
end_ringing_call_test_() ->
    {setup
    ,fun() -> meck:new([acdc_stats, webseq], [stub_all]) end
    ,fun(_) -> meck:unload([acdc_stats, webseq]) end
    ,[fun caller_hangs_up/0
     ,fun ignores_hangup_for_another_call/0
     ,fun registers_callback_while_agents_ring/0
     ,fun queue_times_out/0
     ,fun no_ringing_agents/0
     ]
    }.

caller_hangs_up() ->
    [A, B] = ringing_agents(),
    Hangup = kz_json:from_list([{<<"Call-ID">>, <<"call">>}]),
    State = ringing_call([A, B]),
    ?assertMatch({next_state, ready, _, hibernate}, acdc_queue_fsm:connecting(cast, {member_hungup, Hangup}, State)),
    ?assertEqual([{timeout_agent, A}, {timeout_agent, B}, {cancel_member_call, Hangup}], listener_commands()).

ignores_hangup_for_another_call() ->
    State = ringing_call(ringing_agents()),
    Hangup = kz_json:from_list([{<<"Call-ID">>, <<"previous-call">>}]),
    Result = acdc_queue_fsm:connecting(cast, {member_hungup, Hangup}, State),
    ?assertEqual([], listener_commands()),
    ?assertEqual({next_state, connecting, State}, Result).

registers_callback_while_agents_ring() ->
    [A, B] = ringing_agents(),
    State = ringing_call([A, B]),
    Callback = kz_json:from_list([{<<"Call-ID">>, <<"call">>}]),
    Result = acdc_queue_fsm:connecting(cast, {register_callback, Callback}, State),
    ?assertEqual([{timeout_agent, A}, {timeout_agent, B}], listener_commands()),
    Expected = State#state{connection_timer_ref=undefined, agent_ring_timer_ref=undefined, member_call_winners=undefined},
    ?assertEqual({next_state, connect_req, Expected}, Result),
    ?assert(receive {timeout, undefined, collect_timer_expired} -> true after 0 -> false end).

queue_times_out() ->
    [A, B] = ringing_agents(),
    ?assertEqual([{timeout_agent, A}, {timeout_agent, B}, {timeout_member_call}], expire_call([A, B])).

no_ringing_agents() ->
    ?assertEqual([{timeout_member_call}], expire_call(undefined)),
    ?assertEqual([{timeout_member_call}], expire_call([])).

expire_call(Winners) ->
    State = ringing_call(Winners),
    Event = {timeout, State#state.connection_timer_ref, connection_timer_expired},
    ?assertMatch({next_state, ready, _, hibernate}, acdc_queue_fsm:connecting(info, Event, State)),
    listener_commands().

ringing_call(Winners) ->
    Call = kapps_call:set_call_id(<<"call">>, kapps_call:new()),
    kapps_call:put_callid(Call),
    #state{listener_proc=self()
          ,member_call=Call
          ,member_call_winners=Winners
          ,connection_timer_ref=make_ref()
          ,agent_ring_timer_ref=make_ref()
          }.

ringing_agents() ->
    [kz_json:from_list([{<<"Agent-ID">>, <<"a">>}]), kz_json:from_list([{<<"Agent-ID">>, <<"b">>}])].

listener_commands() ->
    receive
        {'$gen_cast', {'$client_cast', Command}} -> [Command | listener_commands()]
    after 0 -> []
    end.
