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
|-- mise.toml        pinned tools + task runner (mise run test | new | gen-tests)
|-- scripts/         helper scripts the mise tasks wrap
|-- leetcode/        LeetCode problems by difficulty (the bulk of the repo)
|-- neetcode/        neetcode.io curriculum practice (same unit shape)
|-- exercism/        Exercism track exercises (C, C++, Rust, Zig)
|-- hackerrank/      HackerRank SQL problems by official skill category
`-- gymnasium/       Gymnasium (RL) environment practice
```

## The problem unit

Every Python problem is one directory, runnable in isolation with nothing
but the standard library:

```
leetcode/medium/49_group_anagrams/
|-- README.md     the problem statement (and my notes, when I have any)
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

## Running

Everything is driven by [mise](https://mise.com) (see `mise.toml`, which
pins Python 3.15):

```
mise run test                           # run every Python test suite
mise run test leetcode/easy             # ...only under one path
mise run new medium "496. Next Greater Element I"   # scaffold a problem
mise run gen-tests leetcode/medium/49_group_anagrams # LLM-generate tests
```

Each suite runs in its own process inside its own directory, so identical
module names (`solution`, `test`) across hundreds of dirs never collide.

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
mise run new medium "496. Next Greater Element I"
# paste the statement into leetcode/medium/496_next_greater_element_i/README.md
# solve in solution.py, then:
mise run gen-tests leetcode/medium/496_next_greater_element_i
mise run test leetcode/medium/496_next_greater_element_i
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
