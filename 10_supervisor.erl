%% 10: OTP supervisor — supervises one or more child processes
%% (here, the counter_server from 09_gen_server.erl), restarting them
%% automatically if they crash. This is the machinery behind
%% "let it crash" from 05_error_handling.erl: processes don't need to
%% defend against every bad input — a supervisor brings them back up
%% in a known-good state.
-module(supervisor_demo).
-behaviour(supervisor).

-export([start_link/0, init/1, main/0]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% init/1 returns the supervision strategy and the list of children.
init([]) ->
    SupFlags = #{
        strategy => one_for_one,  % only the crashed child is restarted
        intensity => 5,           % allow up to 5 restarts...
        period => 10              % ...within any 10-second window
    },
    ChildSpec = #{
        id => counter_server,
        start => {counter_server, start_link, []},
        restart => permanent
    },
    {ok, {SupFlags, [ChildSpec]}}.

main() ->
    {ok, SupPid} = start_link(),
    io:format("Supervisor started at ~p~n", [SupPid]),

    [{counter_server, ChildPid, _, _}] = supervisor:which_children(?MODULE),
    io:format("Child counter_server running at ~p~n", [ChildPid]),

    counter_server:increment(ChildPid),
    counter_server:increment(ChildPid),
    io:format("Count before crash = ~p~n", [counter_server:get_count(ChildPid)]),

    %% Deliberately crash the child: handle_cast/2 in counter_server only
    %% matches the `increment` message, so this cast triggers a
    %% function_clause error and kills the process.
    io:format("Crashing the child on purpose...~n"),
    gen_server:cast(ChildPid, this_will_crash_it),
    timer:sleep(200),  % give the supervisor a moment to restart it

    [{counter_server, NewChildPid, _, _}] = supervisor:which_children(?MODULE),
    io:format("Child restarted as a fresh process: ~p (old was ~p)~n",
              [NewChildPid, ChildPid]),
    io:format("Count after restart = ~p (state reset, as expected)~n",
              [counter_server:get_count(NewChildPid)]),

    exit(SupPid, shutdown),
    ok.
