# HackerRank SQL

SQL problems from the HackerRank SQL skill certification tracks. The six
subdirectories are HackerRank's own official skill categories, ordered
roughly by the certification progression from basic to advanced:

- [basic_select](basic_select/README.md) - 20 problems
- [basic_join](basic_join/README.md) - 8 problems
- [aggregation](aggregation/README.md) - 17 problems
- [advanced_select](advanced_select/README.md) - 5 problems
- [advanced_join](advanced_join/README.md) - 5 problems
- [alternate_queries](alternate_queries/README.md) - 3 problems

Every problem directory carries `problem.md` (statement), `solution.sql`,
and the `setup.sql` + `expected.txt` test fixtures; all 58 are verified
against the docker MySQL runner. See
[../README.md](../README.md) for the conventions.

Run the whole SQL suite (or scope to one category):

```
mise run hackerrank-test
mise run hackerrank-test sql/aggregation
```
