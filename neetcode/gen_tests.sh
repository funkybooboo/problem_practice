#!/usr/bin/env bash
# Regenerate the test suite for a neetcode problem.
#
# An AI coding assistant (opencode, DeepSeek V4.1 Flash Free by
# default; override with GEN_MODEL=opencode/<model-id>) reads the
# statement and every solutionN.py in the directory, then writes test.py
# covering the examples, edge cases, and -- when there are multiple
# solution attempts -- exercising all of them. Review the generated suite
# and run it before keeping it.
#
# Usage:
#   mise run neetcode-gen-tests neetcode/easy/two_sum
#   neetcode/gen_tests.sh neetcode/easy/two_sum

set -euo pipefail

if [ $# -ne 1 ]; then
    echo "Usage: $0 <problem_dir>" >&2
    echo "Example: $0 neetcode/easy/two_sum" >&2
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

STATEMENT="$PROBLEM_DIR/problem.md"
if [ ! -f "$STATEMENT" ]; then
    echo "Error: problem.md not found in $PROBLEM_DIR" >&2
    exit 1
fi

solutions=( "$PROBLEM_DIR"/solution*.py )
[ -f "${solutions[0]}" ] || {
    echo "Error: no solution*.py found in $PROBLEM_DIR" >&2
    exit 1
}

attach=()
for s in "${solutions[@]}"; do
    attach+=( --file "${s##*/}" )
done

PROMPT="Read problem.md and every attached solution file. Write test.py (replace if present) with a full unittest suite covering the examples from problem.md, edge cases (empty/single/min/max), boundaries, and domain-specific cases. If multiple solution files are attached (solution1.py, solution2.py, ...), test them all in one unittest class using subTest. Use descriptive test names and add comments for complex cases. If the problem allows answers in any order, compare canonically (sorted) rather than exactly. Do not modify the solution files."

MODEL="${GEN_MODEL:-opencode/deepseek-v4.1-flash-free}"

cd "$PROBLEM_DIR"
opencode run --auto --archived \
    --model "$MODEL" \
    --file problem.md "${attach[@]}" \
    "$PROMPT"
