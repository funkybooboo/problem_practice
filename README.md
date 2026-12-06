# Problem Practice

My practice space for solving problems of any kind: algorithm and
data-structure problems (LeetCode, NeetCode), SQL (HackerRank), coding
exercises (Exercism), and reinforcement-learning environments (Gymnasium).
One self-contained directory per problem, each with the statement, the
solution, and a test suite that runs standalone.

The point of this repo is deliberate practice: re-attempting problems, often
in a different language, and keeping every attempt with its tests.

## Layout

```
.
|-- README.md        this file
|-- LICENSE          GPL-3.0
|-- mise.toml        pinned python + task entry points (wraps platform scripts)
|-- leetcode/        LeetCode problems by difficulty (the bulk of the repo)
|-- neetcode/        neetcode.io curriculum practice (same unit shape)
|-- exercism/        Exercism track exercises (C, C++, Rust, Zig)
|-- hackerrank/      HackerRank SQL problems by official skill category
`-- gymnasium/       Gymnasium (RL) environment practice
```

Each platform owns its tooling: leetcode's scripts live in `leetcode/`
and are reachable as mise tasks. Other platforms run per-problem
(`cd <problem-dir> && python test.py`) until they grow their own scripts.

**Every directory level carries a README** explaining what it is -- what
the platform is, what the section is, where the problems come from --
so the repo can be navigated top-down by anyone. Problem directories
carry `problem.md` (the statement) instead. The one exception:
`exercism/`, whose file layout is owned by the exercism CLI (its
statements are `README.md`, re-created by `exercism download`).

## The problem unit

Every Python problem is one directory, runnable in isolation with nothing
but the standard library:

```
leetcode/medium/49_group_anagrams/
|-- problem.md    the problem statement (and my notes, when I have any)
|-- solution.py   the solution
|-- test.py       unittest suite -- runs standalone: python test.py
`-- main.py       optional CLI harness for manual runs (some problems only)
```

Conventions:

- Naming: `<problem-number>_<snake_case_name>` (e.g. `42_trapping_rain_water`).
- Grouping: by difficulty (`easy/`, `medium/`, `hard/`) under `leetcode/`.
- Premium problems: `premium_<n>_<name>` -- LeetCode paywalled problems,
  practiced via the NeetCode 150 list, `<n>` in the order I did them.
- Multiple attempts: the problem statement stays at the top level; each
  attempt lives in a directory named for its language (`python/`, `c/`,
  `cpp/`, `rust/`, `go/`). When the same language was attempted more than
  once, the attempts are numbered chronologically (`python-1/`,
  `python-2/`, ...). A problem with a single attempt keeps its code flat
  at the top level.
- Languages: Python is the default; some problems are (re)done in C, C++,
  Rust, Go, or C#. Each language keeps its native build shape (`Makefile`,
  `Cargo.toml`, `go.mod`, `.csproj`).
- No third-party dependencies anywhere except `gymnasium/`.
- Problem statements are plain markdown (schema/sample tables may be
  linked images); no binary documents in the repo.

## Running

[mise](https://mise.com) is the task runner and toolchain manager: `mise.toml`
pins every language this repo needs (python, go, rust, zig, dotnet) and
mise installs anything missing on first use. System prerequisites that mise
cannot pin: `gcc`, `g++`, `make`, `cmake`, and `docker` (or podman's
docker-compatible CLI, for the hackerrank runner).

Every platform owns its scripts and tests; mise tasks are the entry
points. `mise tasks` lists them all.

```
mise run leetcode-test                                    # every leetcode suite, every language
mise run leetcode-test easy                                # ...only leetcode/easy/
mise run leetcode-new medium "496. Next Greater Element I"  # scaffold a problem
mise run leetcode-gen-tests leetcode/medium/49_group_anagrams  # pi-agent writes tests

mise run neetcode-test                                     # every neetcode suite
mise run neetcode-gen-tests neetcode/easy/two_sum

mise run exercism-test                                      # every exercism suite, every track
mise run exercism-gen-tests exercism/c/acronym              # restore canonical tests

mise run hackerrank-test                                    # every sql problem vs docker mysql
mise run hackerrank-gen-tests hackerrank/sql/aggregation/foo  # pi-agent authors fixtures
```

What the test runs do, per platform:

- leetcode: python `test.py` suites, c `make test && ./test`, C++ CMake
  `UnitTestRunner` (gtest via FetchContent: first configure needs network),
  rust `cargo test`, go `go test`, C# `dotnet test` -- each suite in its
  own process in its own directory, so identical module names across
  hundreds of dirs never collide.
- neetcode: python suites (same shape as leetcode).
- exercism: the platform's own harnesses (`make test`, cmake+Catch2,
  `cargo test`, `zig test`).
- hackerrank: every `solution.sql` runs against an ephemeral, stateless
  docker `mysql:8.0` container, loaded with the problem's `setup.sql`
  fixture; output is displayed and asserted against `expected.txt`.
- gymnasium: no tests (per design), just runnable environment scripts.

Non-test execution runs with the native toolchain from a problem
directory: C/C++ `make` / cmake, rust `cargo run`, go `go run`, C#
`dotnet run`, exercism per its harness.

Non-Python problems run with their native toolchain from their own
directory:

- C / C++: `make` (each attempt dir has its own Makefile or CMakeLists)
- Rust: `cargo test`
- Go: `go test`
- Exercism: each exercise uses the Exercism harness (`exercism test`)
- HackerRank SQL: no local runner; solutions are verified on the site
- Gymnasium: `python3 -m venv .venv && .venv/bin/pip install -e .` in
  `gymnasium/`, then run the environment scripts

## Adding a new problem

```
mise run leetcode-new medium "496. Next Greater Element I"
# paste the statement into leetcode/medium/496_next_greater_element_i/problem.md
# solve in solution.py, then:
mise run leetcode-gen-tests leetcode/medium/496_next_greater_element_i
mise run leetcode-test leetcode/medium/496_next_greater_element_i
```

Solved it again later, in another language? Move the existing code into a
directory named for its language and start fresh, e.g.
`leetcode/easy/1_two_sum/python-1/`, `python-2/`, ...

## Conventions

- Solutions are stdlib-only; the value is in the algorithm, not the imports.
- Every problem ships with tests; a solution without tests is unfinished.
- Commit messages: `<platform>: <problem> (<detail>)`,
  e.g. `leetcode: 49 group anagrams (python, hashmap)`.
- History preserves everything, including earlier attempts -- the numbered
  language dirs are the record of how the thinking evolved.

## License

GPL-3.0 -- see [LICENSE](LICENSE).
