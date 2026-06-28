%% 09: OTP gen_server — the standard pattern for a stateful server
%% process. It replaces the hand-rolled receive-loop from
%% 04_processes.erl with a behaviour that handles the message-loop
%% boilerplate, naming, and error semantics for you.
-module(counter_server).
-behaviour(gen_server).

%% Public API — what callers use. Hides the message-passing details.
-export([start_link/0, increment/1, get_count/1, stop/1]).

%% gen_server callbacks — invoked by the gen_server framework, not by callers.
-export([init/1, handle_call/3, handle_cast/2]).

-export([main/0]).

%%% --- Public API ---

start_link() ->
    %% Starts a new process running this module's callbacks, supervised
    %% by the calling process via a link.
    gen_server:start_link(?MODULE, 0, []).

increment(Pid) ->
    %% cast = fire-and-forget, no reply expected.
    gen_server:cast(Pid, increment).

get_count(Pid) ->
    %% call = synchronous, blocks until handle_call replies.
    gen_server:call(Pid, get_count).

stop(Pid) ->
    gen_server:stop(Pid).

%%% --- gen_server callbacks ---

%% init/1 receives the third argument passed to start_link/3 (here, 0)
%% and returns the initial state.
init(InitialCount) ->
    {ok, InitialCount}.

%% handle_call/3: synchronous requests. Must reply.
handle_call(get_count, _From, Count) ->
    {reply, Count, Count}.

%% handle_cast/2: asynchronous requests. No reply.
handle_cast(increment, Count) ->
    {noreply, Count + 1}.

%%% --- Demo ---

main() ->
    {ok, Pid} = start_link(),
    io:format("Started counter_server at ~p~n", [Pid]),

    increment(Pid),
    increment(Pid),
    increment(Pid),

    Count = get_count(Pid),
    io:format("Count = ~p~n", [Count]),

    stop(Pid),
    io:format("Stopped~n"),
    ok.
