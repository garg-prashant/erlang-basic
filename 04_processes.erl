%% 04: Concurrency. Erlang processes are lightweight and isolated;
%% they talk only via message passing (the actor model).
-module(processes).
-export([main/0, counter_loop/1]).

main() ->
    %% spawn/1 starts a new process running the given fun, concurrently
    %% with the caller. It returns a Pid immediately.
    Pid = spawn(fun() ->
        receive
            {greet, From} ->
                From ! {reply, "Hello from another process!"}
        end
    end),

    Pid ! {greet, self()},
    receive
        {reply, Msg} -> io:format("Received: ~s~n", [Msg])
    after 1000 ->
        io:format("Timed out waiting for reply~n")
    end,

    %% A small stateful process: a counter that responds to messages.
    CounterPid = spawn(?MODULE, counter_loop, [0]),
    CounterPid ! increment,
    CounterPid ! increment,
    CounterPid ! increment,
    CounterPid ! {get, self()},
    receive
        {count, N} -> io:format("Counter is now ~p~n", [N])
    end,
    CounterPid ! stop,

    ok.

%% Recursive loop = the process's state machine. Each clause matches a
%% message and recurses with (possibly updated) state — this *is* the
%% process's mutable state, threaded through recursive calls.
counter_loop(N) ->
    receive
        increment ->
            counter_loop(N + 1);
        {get, From} ->
            From ! {count, N},
            counter_loop(N);
        stop ->
            ok
    end.
