#!/usr/bin/env bash
# Regenerate the test suite for a problem using an LLM (opencode + Claude).
# Reads the problem README and current solution, rewrites test.py with
# comprehensive coverage: README examples, edge cases, boundaries.
#
# Usage:
#   mise run leetcode-gen-tests leetcode/medium/49_group_anagrams
#   leetcode/gen_tests.sh leetcode/medium/49_group_anagrams

set -euo pipefail

if [ $# -ne 1 ]; then
    echo "Usage: $0 <problem_directory>"
    echo "Example: $0 leetcode/medium/49_group_anagrams"
    exit 1
fi

PROBLEM_DIR=$1

# Resolve relative paths against the caller's cwd
# (mise tasks always run from the repo root)
if [[ "$PROBLEM_DIR" != /* ]]; then
    PROBLEM_DIR="$PWD/$PROBLEM_DIR"
fi

if [ ! -d "$PROBLEM_DIR" ]; then
    echo "Error: Directory $PROBLEM_DIR does not exist" >&2
    exit 1
fi

# Verify required files exist
README="$PROBLEM_DIR/README.md"
SOLUTION="$PROBLEM_DIR/solution.py"
TEST="$PROBLEM_DIR/test.py"

for f in "$README" "$SOLUTION" "$TEST"; do
    if [ ! -f "$f" ]; then
        echo "Error: $(basename "$f") not found in $PROBLEM_DIR" >&2
        exit 1
    fi
done

PROMPT="Read README.md and solution.py. Edit test.py to replace it with comprehensive unittest tests covering: examples from README, edge cases (empty/single/min/max values), boundaries, and domain-specific cases. Use descriptive test names and add comments for complex cases. Keep unittest structure (TestSolution class, setUp if needed)."

cd "$PROBLEM_DIR"
opencode run --model anthropic/claude-sonnet-4-5 --file README.md --file solution.py --file test.py -- "$PROMPT"
