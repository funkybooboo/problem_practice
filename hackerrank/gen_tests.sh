#!/usr/bin/env bash
# Author fixtures for a new HackerRank SQL problem, then verify them
# against the docker MySQL runner.
#
# An AI coding assistant (opencode, DeepSeek V4.1 Flash Free by
# default; override with GEN_MODEL=opencode/<model-id>) reads the
# statement (problem.md, including any linked table images) and
# solution.sql, then writes setup.sql (schema + sample data) and
# expected.txt. The problem then runs for
# real: the docker MySQL container stands up,
# loads setup.sql, executes solution.sql, displays the output, and asserts
# it matches expected.txt. On mismatch the diff is displayed -- reconcile
# it (fix setup.sql or expected.txt) and re-run.
#
# Usage:
#   mise run hackerrank-gen-tests hackerrank/sql/aggregation/new_problem
#   hackerrank/gen_tests.sh hackerrank/sql/aggregation/new_problem

set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ $# -ne 1 ]; then
    echo "Usage: $0 <problem_dir>" >&2
    echo "Example: $0 hackerrank/sql/aggregation/average_population" >&2
    exit 1
fi

PROBLEM_DIR=$1
if [[ "$PROBLEM_DIR" != /* ]]; then
    PROBLEM_DIR="$PWD/$PROBLEM_DIR"
fi
if [ ! -d "$PROBLEM_DIR" ]; then
    echo "Error: Directory $PROBLEM_DIR does not exist" >&2
    exit 1
fi

if [ ! -f "$PROBLEM_DIR/solution.sql" ]; then
    echo "Error: solution.sql not found in $PROBLEM_DIR" >&2
    exit 1
fi
if [ ! -f "$PROBLEM_DIR/problem.md" ]; then
    echo "Error: problem.md (the statement) not found in $PROBLEM_DIR" >&2
    exit 1
fi
if [ -f "$PROBLEM_DIR/setup.sql" ] || [ -f "$PROBLEM_DIR/expected.txt" ]; then
    echo "Error: fixtures already exist in $PROBLEM_DIR" >&2
    echo "Delete setup.sql and expected.txt first if you want to regenerate." >&2
    exit 1
fi

PROMPT="Read problem.md (the problem statement; any linked table-*.png images contain schema/sample tables) and solution.sql. Write two files:

1. setup.sql -- CREATE TABLE statements matching the statement's schema, then INSERT statements with the statement's SAMPLE data. If the statement has no sample data, invent a small realistic dataset that exercises the solution's logic. Table names must match the casing used in solution.sql (MySQL on Linux is case-sensitive). Use DECIMAL for lat/long style values.

2. expected.txt -- the exact output the solution produces against that data: one row per line, columns separated by TAB characters, no column headers, values exactly as mysql --batch prints them. Derive it from the statement's sample output when present; otherwise reason it out step by step and double-check the arithmetic. If the solution has no ORDER BY, make the first line exactly '# unordered' so the runner compares rows as a sorted multiset. For NULL results write the literal text NULL.

Write both files into the current directory. ASCII only."

MODEL="${GEN_MODEL:-opencode/deepseek-v4.1-flash-free}"

cd "$PROBLEM_DIR"
opencode run --auto --archived \
    --model "$MODEL" \
    --file problem.md --file solution.sql \
    "$PROMPT"

echo "Fixtures written; verifying against the docker MySQL runner..."
exec "$HERE/test_problem.sh" "$PROBLEM_DIR"
