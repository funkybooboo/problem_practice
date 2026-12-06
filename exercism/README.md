# Exercism

Exercism track exercises: `c/`, `cpp/`, `rust/`, `zig/`.

Exercism is the opposite of the other platforms in this repo: the
platform authors the test suites and you write the solutions until they
pass. This directory is the exercism CLI's configured workspace, so the
CLI (and `exercism submit`) work directly against it. The `.exercism/`
metadata directories stay committed for exactly that reason. Note: the
exercise statements keep the CLI's own `README.md` name -- the one
place in this repo where a statement is not `problem.md`.

Each exercise is self-contained and runs with its native harness:

- `c` -- `make test` (the track makefile builds and runs `tests.out`)
- `cpp` -- cmake + the vendored Catch2 runner (offline)
- `rust` -- `cargo test`
- `zig` -- `zig test test_<exercise>.zig`

Tooling in this directory:

- `run_tests.sh` -- run every exercise, every track (or scope with a
  path argument, e.g. `mise run exercism-test c`)
- `gen_tests.sh` -- restore an exercise's canonical test suite by
  re-fetching it with the exercism CLI (requires the CLI on PATH)
