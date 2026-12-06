#!/usr/bin/env bash
# Generate a comprehensive test suite for a leetcode problem using pi-agent.
#
# pi reads the problem statement and the current solution, then rewrites
# test.py with coverage of the problem.md.s examples, edge cases, boundaries,
# and domain-specific cases.
#
# Usage:
#   mise run leetcode-gen-tests leetcode/medium/49_group_anagrams
#   leetcode/gen_tests.sh leetcode/medium/49_group_anagrams

set -euo pipefail

if [ $# -ne 1 ]; then
    echo "Usage: $0 <problem_dir>" >&2
    echo "Example: $0 leetcode/medium/49_group_anagrams" >&2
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
SOLUTION="$PROBLEM_DIR/solution.py"
TEST="$PROBLEM_DIR/test.py"

for f in "$STATEMENT" "$SOLUTION"; do
    if [ ! -f "$f" ]; then
        echo "Error: $(basename "$f") not found in $PROBLEM_DIR" >&2
        exit 1
    fi
done

PROMPT="Read problem.md and solution.py. Edit test.py (create it if missing) to replace it with comprehensive unittest tests covering: examples from problem.md, edge cases (empty/single/min/max values), boundaries, and domain-specific cases. Use descriptive test names and add comments for complex cases. Keep unittest structure (a TestSolution class, setUp if needed). Do not modify solution.py."

cd "$PROBLEM_DIR"
pi -p -- "$PROMPT" @problem.md @solution.py
