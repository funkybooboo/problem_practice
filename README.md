# Problem Practice

My solutions to coding problems from [LeetCode](leetcode/README.md),
[NeetCode](neetcode/README.md), [HackerRank](hackerrank/README.md), and
[Exercism](exercism/README.md), plus open-ended practice with
[Gymnasium](gymnasium/README.md) reinforcement-learning environments.
One self-contained directory per problem -- statement, solution, tests --
and every attempt is kept: re-solving a problem later, often in a
different language, is the point of the repo.

## The platforms

| Directory | What it is | Problems | Run the tests |
|-----------|------------|---------:|---------------|
| [leetcode/](leetcode/README.md) | leetcode.com algorithm problems, grouped easy / medium / hard | 233 | `mise run leetcode-test` |
| [neetcode/](neetcode/README.md) | the neetcode.io practice curriculum | 9 | `mise run neetcode-test` |
| [exercism/](exercism/README.md) | exercism.org track exercises (C, C++, Rust, Zig) -- the platform authors the tests | 17 | `mise run exercism-test` |
| [hackerrank/](hackerrank/README.md) | HackerRank SQL certification problems, run against a docker MySQL | 58 | `mise run hackerrank-test` |
| [gymnasium/](gymnasium/README.md) | Gymnasium RL environments (no tests, by design) | 1 | -- |

All 347 test suites pass, across Python, C, C++, Rust, Go, C#, Zig, and
SQL.

## Layout

```
.
|-- README.md        this file
|-- LICENSE          GPL-3.0
|-- mise.toml        pinned languages (mise installs them) + task entry points
|-- leetcode/        easy/ medium/ hard/
|-- neetcode/        easy/ design/
|-- exercism/        c/ cpp/ rust/ zig/
|-- hackerrank/      sql/<official-category>/
`-- gymnasium/       one directory per environment
```

Each platform owns its scripts -- they live next to the problems they
serve -- and mise tasks are just entry points. Every directory level
carries a README explaining what it is and where the problems come from,
so the repo reads top-down; problem directories carry `problem.md` (the
statement) instead. The one exception is `exercism/`: its layout belongs
to the exercism CLI, so its statements stay `README.md`.

## The problem unit

Every problem is one directory, runnable in isolation with nothing but
the standard library:

```
leetcode/medium/49_group_anagrams/
|-- problem.md    the statement (and my notes, when I have any)
|-- solution.py   the solution
|-- test.py       unittest suite -- runs standalone: python test.py
`-- main.py       optional CLI harness for manual runs (some problems)
```

- Naming: `<number>_<snake_case>` (e.g. `42_trapping_rain_water`).
  LeetCode-paywalled problems are `premium_<n>_<name>`, practiced via
  the NeetCode 150 list.
- A single attempt keeps its code flat next to `problem.md`.
- Multiple attempts: one directory per language -- `python/`, `c/`,
  `cpp/`, `rust/`, `go/` -- with same-language retries numbered
  chronologically (`python-1/`, `python-2/`). Non-Python attempts keep
  their native build files (`Makefile`, `Cargo.toml`, `go.mod`).
- SQL problems carry `solution.sql` plus fixtures (`setup.sql`,
  `expected.txt`) instead of `test.py`; see
  [hackerrank/README.md](hackerrank/README.md).
- Statements are plain markdown; schema or sample tables may be linked
  images. No binary documents in the repo.

## Running

[mise](https://mise.com) manages the toolchain: `mise.toml` pins python,
go, rust, zig, and dotnet, and mise installs anything missing on first
use. The system also needs `gcc`, `g++`, `make`, `cmake`, and `docker`
(podman's docker-compatible CLI works) for the hackerrank runner.
`mise tasks` lists every task; a path argument scopes any `-test` task
to one section.

```
mise run leetcode-test                                          # every suite, every language
mise run leetcode-test easy                                     # only leetcode/easy/
mise run leetcode-new medium "496. Next Greater Element I"      # scaffold a problem
mise run leetcode-gen-tests leetcode/medium/49_group_anagrams    # generate the test suite
```

What the runners do, per platform:

- **leetcode**: python `test.py`, C `make test && ./test`, C++ CMake +
  gtest (the first configure downloads googletest), rust `cargo test`,
  go `go test`, C# `dotnet test` -- each suite in its own process in
  its own directory, so identically-named modules never collide.
- **neetcode**: python suites, same shape as leetcode.
- **exercism**: the platform's own harnesses (`make test`, cmake +
  Catch2, `cargo test`, `zig test`).
- **hackerrank**: every solution runs against an ephemeral, stateless
  docker `mysql:8.0` container loaded with the problem's fixtures;
  the output is displayed and asserted against `expected.txt`.
- **gymnasium**: no tests; run the environment scripts (see
  [gymnasium/README.md](gymnasium/README.md)).

## Adding a new problem

```
mise run leetcode-new medium "496. Next Greater Element I"
# paste the statement into leetcode/medium/496_next_greater_element_i/problem.md
# solve in solution.py, then:
mise run leetcode-gen-tests leetcode/medium/496_next_greater_element_i
mise run leetcode-test leetcode/medium/496_next_greater_element_i
```

Re-solved a problem in another language? Move the existing attempt into
a language directory and start fresh (`python-1/`, `python-2/`, ...).

## Conventions

- Solutions are stdlib-only -- the algorithm is the point, not the
  imports. `gymnasium/` is the only directory with dependencies.
- A solution without tests is unfinished.
- Tests are the one place I lean on AI: each suite is generated from the
  problem statement and my solution, then reviewed and run. Everything
  else in the repo -- the solutions, the statements, the tooling -- I
  wrote by hand.
- History preserves everything, including earlier attempts: the
  numbered language directories are the record of how the thinking
  evolved.
- Commit messages: `<platform>: <problem> (<detail>)`, e.g.
  `leetcode: 49 group anagrams (python, hashmap)`.

## License

GPL-3.0 -- see [LICENSE](LICENSE).
