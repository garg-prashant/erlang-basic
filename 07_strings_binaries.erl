%% 07: Strings and binaries.
%% A "string" in Erlang is really just a list of integers (char codes) —
%% there's no dedicated string type. Binaries are the efficient, immutable
%% byte-buffer type you reach for instead, especially for I/O and parsing.
-module(strings_binaries).
-export([main/0]).

main() ->
    %% A double-quoted literal is sugar for a list of codepoints.
    Greeting = "Hello",
    io:format("Greeting = ~p~n", [Greeting]),
    io:format("As a list it really is ~p~n", [Greeting == [72, 101, 108, 108, 111]]),

    %% string module functions operate on these lists.
    io:format("upper: ~s~n", [string:uppercase(Greeting)]),
    io:format("concat: ~s~n", [Greeting ++ ", world!"]),
    io:format("split: ~p~n", [string:split("a,b,c", ",", all)]),

    %% Binaries: written <<"...">> or <<Bytes>>. More memory-efficient
    %% and the norm for network/file I/O.
    Bin = <<"Hello">>,
    io:format("Bin = ~p~n", [Bin]),
    io:format("Bin size = ~p bytes~n", [byte_size(Bin)]),

    %% Conversions between the two.
    BinFromList = list_to_binary(Greeting),
    ListFromBin = binary_to_list(Bin),
    io:format("list_to_binary(~p) = ~p~n", [Greeting, BinFromList]),
    io:format("binary_to_list(~p) = ~p~n", [Bin, ListFromBin]),

    %% Binary pattern matching — a very common parsing technique.
    <<First:8, Rest/binary>> = Bin,
    io:format("First byte = ~p ($~c), Rest = ~p~n", [First, First, Rest]),

    %% Binary string literals are usually nicer with the ~s format and
    %% the `binary` module, or modern unicode-aware `string` functions.
    Name = <<"Erlang">>,
    Message = <<"Hi, ", Name/binary, "!">>,
    io:format("Message = ~s~n", [Message]),

    ok.
