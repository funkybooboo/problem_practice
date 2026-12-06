# HackerRank

SQL problems from the HackerRank SQL skill certification tracks.

- `sql/<category>/<problem>/` -- categories are HackerRank's official ones
  (`basic_select`, `basic_join`, `aggregation`, `advanced_select`,
  `advanced_join`, `alternate_queries`)

Each problem directory holds:

- `problem.md` -- the statement, as plain markdown. Schema/sample tables are
  linked images (`table-N.png`). No binary documents in this repo.
- `solution.sql` -- the solution
- `setup.sql` -- test fixture: `CREATE TABLE` + `INSERT` statements with the
  statement's sample data (or a small realistic dataset when the statement
  has none)
- `expected.txt` -- the exact tab-separated output `solution.sql` produces
  against `setup.sql` (one row per line, no column headers). If the first
  line is `# unordered`, the solution has no `ORDER BY` and rows are compared
  as a sorted multiset.

Tooling in this directory:

- `run_tests.sh` -- run every problem against the docker MySQL runner:
  an ephemeral, stateless `mysql:8.0` container (requires docker, or
  podman's docker-compatible CLI) is stood up once per run; each problem
  then streams `DROP/CREATE/USE + setup.sql + solution.sql` through a
  single `mysql` invocation, displays the output, and asserts it matches
  `expected.txt`. The whole 58-problem suite runs in under a minute.
- `test_problem.sh` -- the same for a single problem (manages its own
  container when invoked standalone)
- `gen_tests.sh` -- fixtures for a NEW problem: pi-agent authors
  `setup.sql` + `expected.txt` from the statement, then the runner
  verifies them against real MySQL. Refuses to clobber existing fixtures.
- `mysql_container.sh` -- internal: container lifecycle for the above

Notes:

- Table names in `setup.sql` match the casing each solution uses (MySQL
  on Linux is case-sensitive); `DECIMAL` for lat/long-style values so
  arithmetic is exact.
- Solutions are graded against HackerRank's real data, so local fixtures
  validate query logic, not HackerRank's hidden datasets.
