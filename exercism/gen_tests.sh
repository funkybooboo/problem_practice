#!/usr/bin/env bash
# Restore an exercise's canonical test suite.
#
# Exercism is the opposite of the other platforms: the platform authors
# the tests and you write the solution. So "generating tests" here means
# re-fetching the exercise with the exercism CLI, which writes into its
# configured workspace -- which IS this repo's exercism/ directory. The
# CLI leaves your existing solution files alone.
#
# Usage:
#   mise run exercism-gen-tests exercism/c/acronym
#   exercism/gen_tests.sh exercism/c/acronym
#
# Requires the exercism CLI (https://exercism.org/cli) on PATH.

set -euo pipefail

if [ $# -ne 1 ]; then
    echo "Usage: $0 <track>/<exercise>   (relative to exercism/)" >&2
    echo "Example: $0 c/acronym" >&2
    exit 1
fi

EXERCISE_PATH=$1
if [[ "$EXERCISE_PATH" != /* ]]; then
    EXERCISE_PATH="$PWD/$EXERCISE_PATH"
fi
if [ ! -d "$EXERCISE_PATH" ]; then
    echo "Error: no such directory: $EXERCISE_PATH" >&2
    exit 1
fi

if ! command -v exercism >/dev/null 2>&1; then
    echo "Error: the exercism CLI is required (https://exercism.org/cli)" >&2
    exit 1
fi

TRACK=$(basename "$(dirname "$EXERCISE_PATH")")
EXERCISE=$(basename "$EXERCISE_PATH")

echo "Re-fetching exercise '$EXERCISE' (track '$TRACK') via the exercism CLI..."
exercism download --track="$TRACK" --exercise="$EXERCISE"
echo "Canonical test suite restored in $EXERCISE_PATH"
