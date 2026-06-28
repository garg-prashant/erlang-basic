%% 03: Recursion and lists. Erlang has no for/while loops — recursion
%% (often via the lists module) is how you iterate.
-module(recursion_lists).
-export([main/0, sum/1, length_/1, my_map/2, my_filter/2]).

main() ->
    Numbers = [1, 2, 3, 4, 5],

    io:format("sum(~p) = ~p~n", [Numbers, sum(Numbers)]),
    io:format("length_(~p) = ~p~n", [Numbers, length_(Numbers)]),

    Doubled = my_map(fun(N) -> N * 2 end, Numbers),
    io:format("doubled = ~p~n", [Doubled]),

    Evens = my_filter(fun(N) -> N rem 2 =:= 0 end, Numbers),
    io:format("evens = ~p~n", [Evens]),

    %% List comprehension: a compact way to map + filter at once.
    Squares = [N * N || N <- Numbers, N rem 2 =:= 1],
    io:format("squares of odds = ~p~n", [Squares]),

    %% The standard library versions you'd actually use day to day.
    io:format("lists:sum = ~p~n", [lists:sum(Numbers)]),
    io:format("lists:map = ~p~n", [lists:map(fun(N) -> N * 2 end, Numbers)]),
    ok.

%% Base case: empty list. Recursive case: head + recurse on tail.
sum([]) -> 0;
sum([Head | Tail]) -> Head + sum(Tail).

length_([]) -> 0;
length_([_ | Tail]) -> 1 + length_(Tail).

my_map(_Fun, []) -> [];
my_map(Fun, [Head | Tail]) -> [Fun(Head) | my_map(Fun, Tail)].

my_filter(_Pred, []) -> [];
my_filter(Pred, [Head | Tail]) ->
    case Pred(Head) of
        true -> [Head | my_filter(Pred, Tail)];
        false -> my_filter(Pred, Tail)
    end.
