%% 08: Higher-order functions and closures.
%% Functions are values: they can be stored, passed around, and they
%% capture (close over) variables from their defining scope.
-module(higher_order_funs).
-export([main/0, make_adder/1, compose/2]).

main() ->
    Numbers = [1, 2, 3, 4, 5],

    %% lists:foldl/3 reduces a list to a single value, left to right.
    Sum = lists:foldl(fun(N, Acc) -> N + Acc end, 0, Numbers),
    io:format("foldl sum = ~p~n", [Sum]),

    Product = lists:foldl(fun(N, Acc) -> N * Acc end, 1, Numbers),
    io:format("foldl product = ~p~n", [Product]),

    %% A closure: Add5 "remembers" the value 5 from when it was created.
    Add5 = make_adder(5),
    io:format("Add5(10) = ~p~n", [Add5(10)]),

    Add100 = make_adder(100),
    io:format("Add100(1) = ~p, Add5(1) = ~p (independent closures)~n",
              [Add100(1), Add5(1)]),

    %% Composing functions: build a new function out of two others.
    Square = fun(N) -> N * N end,
    SquareThenAdd5 = compose(Add5, Square),
    io:format("SquareThenAdd5(3) = ~p~n", [SquareThenAdd5(3)]),

    %% Named (module-qualified) functions can be used as values too,
    %% via fun Module:Function/Arity.
    PrintFun = fun io:format/2,
    PrintFun("Called via a fun reference: ~p~n", [ok]),

    %% Sorting with a custom comparator fun.
    Words = ["banana", "fig", "apple", "kiwi"],
    ByLength = lists:sort(fun(A, B) -> length(A) =< length(B) end, Words),
    io:format("Sorted by length: ~p~n", [ByLength]),

    ok.

%% Returns a fun that closes over N.
make_adder(N) ->
    fun(X) -> X + N end.

%% Returns a new fun: F(G(X)).
compose(F, G) ->
    fun(X) -> F(G(X)) end.
