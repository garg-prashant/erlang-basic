%% 05: Error handling. Erlang favors "let it crash" over defensive
%% checks: a process that hits bad input just dies, and a supervisor
%% (not shown here — that's an OTP topic) restarts it cleanly.
-module(error_handling).
-export([main/0, safe_divide/2]).

main() ->
    %% try/catch handles exceptions inline when you do need to recover.
    Result = try
        1 / 0
    catch
        error:badarith ->
            io:format("Caught a math error~n"),
            undefined
    end,
    io:format("Result = ~p~n", [Result]),

    io:format("safe_divide(10, 2) = ~p~n", [safe_divide(10, 2)]),
    io:format("safe_divide(10, 0) = ~p~n", [safe_divide(10, 0)]),

    %% Demonstrate a process crashing and the caller observing it via
    %% a monitor, instead of a defensive check inside the process.
    {Pid, Ref} = spawn_monitor(fun() -> 1 = 2 end),
    receive
        {'DOWN', Ref, process, Pid, Reason} ->
            io:format("Monitored process crashed: ~p~n", [Reason])
    after 1000 ->
        io:format("No crash observed~n")
    end,

    ok.

%% Returning {ok, Value} / {error, Reason} tuples is the idiomatic way
%% to signal expected failure (as opposed to crashing on unexpected bugs).
safe_divide(_A, 0) -> {error, division_by_zero};
safe_divide(A, B) -> {ok, A / B}.
