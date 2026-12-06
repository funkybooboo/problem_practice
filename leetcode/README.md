# LeetCode

One directory per problem, grouped by difficulty (each has its own
README): [`easy/`](easy/README.md) (85), [`medium/`](medium/README.md) (126),
[`hard/`](hard/README.md) (22).

- Naming: `<problem-number>_<snake_case_name>` (e.g. `11_container_with_most_water`).
- Premium problems (paywalled on leetcode.com, practiced via the NeetCode 150
  list) are named `premium_<n>_<name>`, `<n>` in the order I did them. They sit
  under the difficulty NeetCode assigns them.
- The standard unit is described in the root README: `problem.md` (statement)
  + `solution.py` + `test.py` (+ optional `main.py` CLI harness), flat at the
  problem level for a single attempt.
- Multiple attempts: one directory per language (`python/`, `c/`, `cpp/`,
  `rust/`, `go/`); same-language attempts numbered chronologically
  (`python-1/`, `python-2/`). Non-Python attempts keep their native build
  files (`Makefile`, `Cargo.toml`, `go.mod`); run them from inside their own
  directory.
- No build tooling for Python problems: solutions are stdlib-only and tests
  run standalone (`python test.py`).

Tooling lives here, next to the problems it serves:

- `new_problem.sh` -- scaffold a new problem directory
- `gen_tests.sh` -- regenerate the unittest suite from the statement and solution
- `run_tests.sh` -- run every leetcode test suite, every language
  (python, c, cpp, rust, go, csharp)

Scaffold a new problem from the repo root:

```
mise run leetcode-new medium "496. Next Greater Element I"
```
