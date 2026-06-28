%% 02: Pattern matching, guards, and multi-clause functions.
-module(pattern_matching).
-export([main/0, describe/1, classify/1, area/1]).

main() ->
    io:format("~s~n", [describe({ok, 5})]),
    io:format("~s~n", [describe({error, not_found})]),
    io:format("~s~n", [describe(unexpected)]),

    io:format("classify(4)  = ~p~n", [classify(4)]),
    io:format("classify(7)  = ~p~n", [classify(7)]),
    io:format("classify(-1) = ~p~n", [classify(-1)]),

    io:format("area(circle, 2.0)     = ~p~n", [area({circle, 2.0})]),
    io:format("area(rectangle, 3, 4) = ~p~n", [area({rectangle, 3, 4})]),
    ok.

%% Pattern matching on tuple shape, not just type.
describe({ok, Value}) ->
    io_lib_fmt("Got ok with value ~p", [Value]);
describe({error, Reason}) ->
    io_lib_fmt("Got error: ~p", [Reason]);
describe(Other) ->
    io_lib_fmt("Unrecognized: ~p", [Other]).

%% Guards (the `when` clauses) add conditions beyond shape-matching.
classify(N) when N rem 2 =:= 0, N >= 0 -> even;
classify(N) when N rem 2 =:= 1, N >= 0 -> odd;
classify(_N) -> negative.

%% Different tuple "shapes" act like different cases / types.
area({circle, R}) -> 3.14159 * R * R;
area({rectangle, W, H}) -> W * H.

%% Small helper since io:format returns ok, not a string.
io_lib_fmt(Format, Args) ->
    lists:flatten(io_lib:format(Format, Args)).
