#!/usr/bin/env bash
# Assert one HackerRank SQL problem against the docker MySQL runner.
#
# Stands up (or reuses) the throwaway MySQL container, then runs ONE mysql
# invocation that drops/creates the scratch database, loads setup.sql, and
# executes solution.sql -- capturing its output. Display the output and
# assert it matches expected.txt (tab-separated, one row per line, no
# column headers -- mysql --batch --raw --skip-column-names).
#
# The scratch database is named after the problem and dropped at the START
# of each run, so no cleanup pass is needed afterwards. mysql exits on the
# first error, so a broken setup.sql never reaches the solution.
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

# run_tests.sh upps the container once and sets this to skip the per-problem
# probe (each docker exec costs seconds under podman)
started=""
if [ "${HACKERRANK_SKIP_UP:-0}" != "1" ]; then
    started="$("$HERE/mysql_container.sh" up)"
fi
trap '[ -n "$started" ] && "$HERE/mysql_container.sh" down' EXIT

DB="t_$(basename "$PROBLEM_DIR" | tr -c 'a-zA-Z0-9' '_')"

actual="$(
    {
        echo "DROP DATABASE IF EXISTS $DB; CREATE DATABASE $DB; USE $DB;"
        cat "$PROBLEM_DIR/setup.sql"
        cat "$PROBLEM_DIR/solution.sql"
    } | "$HERE/mysql_container.sh" exec --batch --raw --skip-column-names 2>&1
)"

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
