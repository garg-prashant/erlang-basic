%% 01: Modules, functions, and the shell.
-module(shell_basics).
-export([main/0, add/2, greet/1]).

%% main/0 is the entry point we call from the shell or command line.
main() ->
    io:format("2 + 3 = ~p~n", [add(2, 3)]),
    io:format("~s~n", [greet("world")]),

    %% Variables bind once. This would fail if X were already bound
    %% to something else: X = 1, X = 2.
    X = 42,
    io:format("X = ~p~n", [X]),

    %% Atoms are constants that start lowercase (or are 'quoted').
    Status = ok,
    io:format("Status = ~p~n", [Status]),

    %% Tuples group fixed-size, heterogeneous data.
    Point = {point, 3, 4},
    io:format("Point = ~p~n", [Point]),

    ok.

add(A, B) -> A + B.

greet(Name) -> "Hello, " ++ Name ++ "!".
