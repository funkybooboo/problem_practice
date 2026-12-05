#!/usr/bin/env bash
# Run every LeetCode Python test suite, each inside its own problem directory.
# A suite fails if its exit code is nonzero; only failures are printed.
#
# Why one process per suite: every problem dir has its own solution.py / test.py
# with identical module names, so they cannot be imported into a single pytest
# run. Each suite is already self-contained ("python test.py" works from its
# own dir), so we just run them all that way.
#
# Usage:
#   mise run leetcode-test               # all of leetcode/
#   mise run leetcode-test easy          # only leetcode/easy/
#   leetcode/run_tests.sh [path]         # path may be cwd-relative or
#                                        # leetcode/-relative

set -u

PLATFORM_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCOPE="${1:-$PLATFORM_DIR}"

if [ ! -d "$SCOPE" ]; then
    # allow paths relative to the platform dir (mise runs tasks from repo root)
    if [ -d "$PLATFORM_DIR/$SCOPE" ]; then
        SCOPE="$PLATFORM_DIR/$SCOPE"
    else
        echo "Error: no such directory: $SCOPE" >&2
        exit 2
    fi
fi
SCOPE="$(cd "$SCOPE" && pwd)"

count=0
failures=0

while IFS= read -r -d '' f; do
    count=$((count + 1))
    if (cd "$(dirname "$f")" && python3 test.py >/dev/null 2>&1); then
        :
    else
        echo "FAIL: ${f#"$SCOPE"/}" >&2
        failures=$((failures + 1))
    fi
done < <(find "$SCOPE" -name test.py -not -path '*/.*' -print0)

if [ "$failures" -eq 0 ]; then
    echo "$count suites: all passed"
else
    echo "$count suites: $((count - failures)) passed, $failures FAILED"
fi
[ "$failures" -eq 0 ]
