#!/usr/bin/env bash
# Assert one HackerRank SQL problem against the docker MySQL runner.
#
# Stands up (or reuses) the throwaway MySQL container, loads the problem's
# setup.sql into a fresh scratch database, runs solution.sql, displays the
# output, and asserts it matches expected.txt (tab-separated, one row per
# line, no column headers -- mysql --batch --raw --skip-column-names).
#
# The scratch database is named after the problem and dropped at the START
# of each run, so no cleanup pass is needed afterwards.
#
# Usage:
#   hackerrank/test_problem.sh <problem_dir>
#
# The problem dir must hold: setup.sql, solution.sql, expected.txt.

set -u

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ $# -ne 1 ]; then
    echo "Usage: $0 <problem_dir>" >&2
    exit 2
fi

PROBLEM_DIR=$1
if [[ "$PROBLEM_DIR" != /* ]]; then
    PROBLEM_DIR="$PWD/$PROBLEM_DIR"
fi
if [ ! -d "$PROBLEM_DIR" ]; then
    echo "Error: no such directory: $PROBLEM_DIR" >&2
    exit 2
fi

for f in setup.sql solution.sql expected.txt; do
    if [ ! -f "$PROBLEM_DIR/$f" ]; then
        echo "Error: $f not found in $PROBLEM_DIR" >&2
        exit 2
    fi
done

started="$("$HERE/mysql_container.sh" up)"
trap '[ -n "$started" ] && "$HERE/mysql_container.sh" down' EXIT

DB="t_$(basename "$PROBLEM_DIR" | tr -c 'a-zA-Z0-9' '_')"

# One exec for the whole setup: drop, create, and seed. The scratch
# database name is per-problem, so the DROP doubles as cleanup of the
# previous run -- nothing to tear down afterwards.
if ! { echo "DROP DATABASE IF EXISTS $DB; CREATE DATABASE $DB; USE $DB;"
       cat "$PROBLEM_DIR/setup.sql"; } \
       | "$HERE/mysql_container.sh" exec >/dev/null 2>&1; then
    echo "FAIL (setup): ${PROBLEM_DIR##*/} -- setup.sql errored" >&2
    { echo "DROP DATABASE IF EXISTS $DB; CREATE DATABASE $DB; USE $DB;"
      cat "$PROBLEM_DIR/setup.sql"; } \
      | "$HERE/mysql_container.sh" exec 2>&1 | tail -n 5 | sed 's/^/    /' >&2
    exit 1
fi

actual="$("$HERE/mysql_container.sh" exec "$DB" --batch --raw --skip-column-names \
    < "$PROBLEM_DIR/solution.sql" 2>&1)"
expected="$(cat "$PROBLEM_DIR/expected.txt")"

# A first line of "# unordered" (for solutions with no ORDER BY, whose
# row order MySQL does not guarantee) compares rows as a sorted multiset.
unordered=0
if [ "$(printf '%s\n' "$expected" | head -n 1)" = "# unordered" ]; then
    unordered=1
    expected="$(printf '%s\n' "$expected" | tail -n +2)"
fi

# Normalize: trailing whitespace and blank lines
actual_norm="$(printf '%s\n' "$actual" | sed -e 's/[[:space:]]*$//' | grep -v '^$' || true)"
expected_norm="$(printf '%s\n' "$expected" | sed -e 's/[[:space:]]*$//' | grep -v '^$' || true)"

if [ "$unordered" -eq 1 ]; then
    actual_norm="$(printf '%s\n' "$actual_norm" | sort)"
    expected_norm="$(printf '%s\n' "$expected_norm" | sort)"
fi

if [ "$actual_norm" = "$expected_norm" ]; then
    echo "PASS: ${PROBLEM_DIR##*/}"
    if [ -n "$actual_norm" ]; then
        printf '%s\n' "$actual_norm" | sed 's/^/    /'
    fi
    exit 0
else
    echo "FAIL: ${PROBLEM_DIR##*/}" >&2
    diff <(printf '%s\n' "$expected_norm") <(printf '%s\n' "$actual_norm") \
        | sed 's/^/    /' >&2
    exit 1
fi
