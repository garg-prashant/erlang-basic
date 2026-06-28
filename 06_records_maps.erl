%% 06: Records and maps — two ways to model structured data.
%% Records are compile-time sugar over tuples (fast, fixed shape).
%% Maps are a runtime key-value type (flexible, dynamic).
-module(records_maps).
-export([main/0, describe_person/1, birthday/1]).

%% A record definition. Under the hood this is just a tagged tuple:
%% {person, Name, Age}. Field access/update is what records add.
-record(person, {name, age = 0}).

main() ->
    %% Construct with defaults — age defaults to 0 if omitted.
    Alice = #person{name = "Alice", age = 30},
    Bob = #person{name = "Bob"},

    io:format("~s~n", [describe_person(Alice)]),
    io:format("~s~n", [describe_person(Bob)]),

    OlderAlice = birthday(Alice),
    io:format("After birthday: ~s~n", [describe_person(OlderAlice)]),

    %% Maps: #{Key => Value, ...}. Keys/values can be any term.
    Map1 = #{name => "Carol", age => 25, city => "NYC"},
    io:format("Map1 = ~p~n", [Map1]),

    %% Update an existing key with `:=`, or add/overwrite with `=>` via maps:put.
    Map2 = Map1#{age := 26},
    io:format("Map2 (after birthday) = ~p~n", [Map2]),

    Map3 = maps:put(country, "USA", Map2),
    io:format("Map3 (added country) = ~p~n", [Map3]),

    %% Pattern matching works on maps too — only the matched keys must exist.
    #{name := Name, city := City} = Map3,
    io:format("~s lives in ~s~n", [Name, City]),

    case maps:find(country, Map3) of
        {ok, Country} -> io:format("Country found: ~s~n", [Country]);
        error -> io:format("No country key~n")
    end,

    ok.

describe_person(#person{name = Name, age = Age}) ->
    lists:flatten(io_lib:format("~s is ~p years old", [Name, Age])).

%% Record update syntax: only the listed fields change.
birthday(Person = #person{age = Age}) ->
    Person#person{age = Age + 1}.
