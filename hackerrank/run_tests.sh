#!/usr/bin/env bash
# Run every HackerRank SQL solution against the docker MySQL runner.
#
# Problems without fixtures (setup.sql + expected.txt) are counted and
# listed at the end -- they are not failures, just not yet testable.
#
# Usage:
#   mise run hackerrank-test               # all problems
#   mise run hackerrank-test sql/aggregation
#   hackerrank/run_tests.sh [path]        # cwd- or hackerrank/-relative

set -u

PLATFORM_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCOPE="${1:-$PLATFORM_DIR}"

if [ ! -d "$SCOPE" ]; then
    if [ -d "$PLATFORM_DIR/$SCOPE" ]; then
        SCOPE="$PLATFORM_DIR/$SCOPE"
    else
        echo "Error: no such directory: $SCOPE" >&2
        exit 2
    fi
fi
SCOPE="$(cd "$SCOPE" && pwd)"

# One container for the whole run; teardown only if this script started it.
if ! started="$("$PLATFORM_DIR/mysql_container.sh" up)"; then
    echo "Error: mysql container failed to come up" >&2
    exit 1
fi
trap '[ -n "$started" ] && "$PLATFORM_DIR/mysql_container.sh" down' EXIT

count=0
failures=0
unfixtured=0
unfixtured_list=""

while IFS= read -r -d '' f; do
    dir=$(dirname "$f")
    if [ ! -f "$dir/setup.sql" ] || [ ! -f "$dir/expected.txt" ]; then
        unfixtured=$((unfixtured + 1))
        unfixtured_list="$unfixtured_list${dir#"$SCOPE"/}\n"
        continue
    fi
    count=$((count + 1))
    out="$(HACKERRANK_SKIP_UP=1 "$PLATFORM_DIR/test_problem.sh" "$dir" 2>&1)"
    if [ $? -eq 0 ]; then
        :
    else
        echo "FAIL: ${dir#"$SCOPE"/}" >&2
        printf '%s\n' "$out" | tail -n 25 | sed 's/^/    /' >&2
        failures=$((failures + 1))
    fi
done < <(find "$SCOPE" -name solution.sql -not -path '*/.*' -print0 | sort -z)

if [ -n "$unfixtured_list" ]; then
    echo "no fixtures yet ($unfixtured problems):" >&2
    printf '%b' "$unfixtured_list" | sed 's/^/    /' >&2
fi

if [ "$failures" -eq 0 ]; then
    echo "hackerrank: $count fixtures, all passed ($unfixtured without fixtures)"
else
    echo "hackerrank: $((count - failures)) passed, $failures FAILED ($unfixtured without fixtures)" >&2
fi
[ "$failures" -eq 0 ]
