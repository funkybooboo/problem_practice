#!/usr/bin/env bash
# Run every NeetCode Python test suite, each inside its own problem directory.
# A suite fails if its exit code is nonzero; only failures are printed.
#
# Usage:
#   mise run neetcode-test             # all of neetcode/
#   mise run neetcode-test easy        # only neetcode/easy/
#   neetcode/run_tests.sh [path]       # cwd- or neetcode/-relative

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
    echo "$count suites: $((count - failures)) passed, $failures FAILED" >&2
fi
[ "$failures" -eq 0 ]
