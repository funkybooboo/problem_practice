#!/usr/bin/env bash
# Scaffold a new LeetCode problem directory (problem + solution + test stubs).
#
# Usage:
#   mise run leetcode-new medium "496. Next Greater Element I"
#   leetcode/new_problem.sh medium "496. Next Greater Element I"
#
# Can be run from anywhere inside the repo; the directory is always created
# under leetcode/<difficulty>/.

set -euo pipefail

if [ $# -ne 2 ]; then
    echo "Usage: $0 <easy|medium|hard> \"<problem_number>. <Problem Name>\""
    echo "Example: $0 easy \"496. Next Greater Element I\""
    exit 1
fi

DIFFICULTY=$1
PROBLEM_FULL=$2

case "$DIFFICULTY" in
    easy|medium|hard) ;;
    *) echo "Error: difficulty must be easy, medium, or hard (got '$DIFFICULTY')" >&2; exit 1 ;;
esac

PLATFORM_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Extract problem number and name
PROBLEM_NUMBER=$(echo "$PROBLEM_FULL" | grep -oP '^\d+')
PROBLEM_NAME=$(echo "$PROBLEM_FULL" | sed -E 's/^[0-9]+\.\s*//')

# Convert problem name to folder format (lowercase, underscores)
FOLDER_NAME=$(echo "${PROBLEM_NUMBER}_${PROBLEM_NAME}" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/_/g' | sed 's/__*/_/g' | sed 's/_$//')

DIR_PATH="$PLATFORM_DIR/$DIFFICULTY/$FOLDER_NAME"

if [ -d "$DIR_PATH" ]; then
    echo "Error: Directory $DIR_PATH already exists" >&2
    exit 1
fi

echo "Creating problem directory: leetcode/$DIFFICULTY/$FOLDER_NAME"
mkdir -p "$DIR_PATH"

cat > "$DIR_PATH/problem.md" << 'EOF'
# Problem Description

Add problem description here.

EOF

cat > "$DIR_PATH/solution.py" << 'EOF'
from typing import List

class Solution:
    def solve(self):
        pass

EOF

cat > "$DIR_PATH/test.py" << 'EOF'
import unittest
from solution import Solution

class TestSolution(unittest.TestCase):
    def setUp(self):
        self.sol = Solution()

    def test_example_one(self):
        # Add test case
        pass

if __name__ == "__main__":
    unittest.main()

EOF

echo "Successfully created in $DIR_PATH:"
echo "  - problem.md (problem statement)"
echo "  - solution.py"
echo "  - test.py"
