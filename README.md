# Erlang Basics Tutorial

A hands-on introduction to Erlang, built around small runnable modules.
Work through them in order — each one builds on the last.

## Setup

You need Erlang/OTP installed. Check with:

```sh
erl -version
```

If missing, install via Homebrew: `brew install erlang`

## Files

| File | Topic |
|---|---|
| [01_shell_basics.erl](01_shell_basics.erl) | Modules, functions, the shell |
| [02_pattern_matching.erl](02_pattern_matching.erl) | Pattern matching, guards, tuples |
| [03_recursion_lists.erl](03_recursion_lists.erl) | Recursion, lists, higher-order functions |
| [04_processes.erl](04_processes.erl) | Concurrency: spawn, send, receive |
| [05_error_handling.erl](05_error_handling.erl) | try/catch, let-it-crash, supervision basics |
| [06_records_maps.erl](06_records_maps.erl) | Records vs. maps for structured data |
| [07_strings_binaries.erl](07_strings_binaries.erl) | Strings as char lists, binaries, conversions |
| [08_higher_order_funs.erl](08_higher_order_funs.erl) | Closures, `fun` values, fold/compose/sort |
| [09_gen_server.erl](09_gen_server.erl) | OTP: gen_server behaviour (replaces 04's hand-rolled loop) |
| [10_supervisor.erl](10_supervisor.erl) | OTP: supervisor restarting a crashed gen_server |

## Running the examples

Start an Erlang shell in this directory:

```sh
erl
```

Inside the shell, compile and run a module:

```erlang
1> c(01_shell_basics).
{ok, '01_shell_basics'}
2> '01_shell_basics':main().
```

Note: filenames starting with a digit aren't valid module names, so each
file's `-module(...)` attribute uses a name without the leading number
(e.g. `shell_basics`). Compile and call it like this instead:

```erlang
1> c("01_shell_basics.erl").
{ok, shell_basics}
2> shell_basics:main().
```

Or run a file directly from the command line without entering the shell:

```sh
erl -noshell -s shell_basics main -s init stop
```

## Core ideas, in short

- **Everything is immutable.** Once a variable is bound, it can't change.
  `X = 1, X = 2.` fails — the second line is a pattern match, not a reassignment.
- **Pattern matching is the primary control-flow tool.** Function clauses,
  `case`, and `=` all match patterns against values.
- **Concurrency is cheap.** Processes are lightweight (not OS threads),
  isolated, and communicate only via message passing — no shared memory.
- **"Let it crash."** Instead of defensive checks everywhere, processes are
  expected to fail on bad input; supervisors restart them. See `05_error_handling.erl`.

## Suggested order

1. Read and run `01_shell_basics.erl` to get comfortable with the shell.
2. Work through `02_pattern_matching.erl` — this is the Erlang mindset shift.
3. `03_recursion_lists.erl` — Erlang has no loops; recursion is how you iterate.
4. `04_processes.erl` — the actor-model concurrency Erlang is famous for.
5. `05_error_handling.erl` — how errors are handled idiomatically.
6. `06_records_maps.erl` — structuring data with records and maps.
7. `07_strings_binaries.erl` — text and bytes, and why binaries matter.
8. `08_higher_order_funs.erl` — functions as values and closures.
9. `09_gen_server.erl` — OTP's standard stateful-process behaviour, the
   production replacement for the receive-loop in `04_processes.erl`.
10. `10_supervisor.erl` — supervising and auto-restarting that gen_server,
    the machinery behind "let it crash" from `05_error_handling.erl`.

`09` and `10` depend on each other: `10_supervisor.erl` starts and
restarts the `counter_server` module defined in `09_gen_server.erl`, so
compile both before running `10`:

```erlang
1> c("09_gen_server.erl").
2> c("10_supervisor.erl").
3> supervisor_demo:main().
```

This covers the core language plus a first taste of OTP. Beyond this,
natural next topics are `gen_statem`, ETS tables, and release/packaging
with `rebar3` — ask if you want a follow-up on those.
