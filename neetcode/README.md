# NeetCode

Practice for the [neetcode.io](https://neetcode.io) curriculum.

- `easy/` -- problems from the easy section
- `design/` -- the hand-rolled data-structure problems (dynamic array,
  singly linked list, BST, deque)

Each directory holds `problem.md` (the statement as served by neetcode.io),
one or more `solution*.py` attempts, and `test.py` where tests were written.

Tooling lives here:

- `run_tests.sh` -- run every neetcode test suite
- `gen_tests.sh` -- pi-agent generates tests from the statement, covering
  every `solution*.py` attempt in the directory

Many of these problems also exist under `leetcode/` -- that is deliberate:
the same problem solved twice, once while following the curriculum and once
on its own, is the practice this repo exists for.
