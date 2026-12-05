#!/usr/bin/env bash
# Run every LeetCode test suite -- every language.
#
# Each suite runs in its own process inside its own directory. On failure
# the captured output is printed; successes stay silent until the summary.
#
# Unit shapes:
#   python : dir with test.py           -> python3 test.py
#   c      : dir with test.c + Makefile -> make test && ./test
#   cpp    : dir with CMakeLists.txt    -> cmake build UnitTestRunner, run it
#   rust   : dir with Cargo.toml       -> cargo test
#   go     : dir with go.mod           -> go test ./...
#   csharp : dir with *.sln            -> dotnet test
#
# Note: the C++ problems FetchContent googletest, so their first cmake
# configure needs network access (cached in build/ afterwards).
#
# Usage:
#   mise run leetcode-test                # all of leetcode/
#   mise run leetcode-test easy           # only leetcode/easy/
#   leetcode/run_tests.sh [path]          # cwd- or leetcode/-relative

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

declare -A OK FAIL

record() {
    # record <language> <rc> <dir> <output>
    local lang=$1 rc=$2 dir=$3 out=$4
    if [ "$rc" -eq 0 ]; then
        OK[$lang]=$(( ${OK[$lang]:-0} + 1 ))
    else
        FAIL[$lang]=$(( ${FAIL[$lang]:-0} + 1 ))
        echo "FAIL ($lang): ${dir#"$SCOPE"/}" >&2
        echo "$out" | tail -n 25 | sed 's/^/    /' >&2
    fi
}

run_one() {
    # run_one <language> <dir>
    local lang=$1 dir=$2 out rc
    case $lang in
        python)
            out=$(cd "$dir" && python3 test.py 2>&1); rc=$?
            ;;
        c)
            out=$(cd "$dir" && make -s test 2>&1 && ./test 2>&1); rc=$?
            ;;
        cpp)
            out=$(cd "$dir" \
                && cmake -S . -B build >/dev/null 2>&1 \
                && cmake --build build --target UnitTestRunner >/dev/null 2>&1 \
                && ./build/UnitTestRunner 2>&1); rc=$?
            ;;
        rust)
            out=$(cd "$dir" && cargo test -q 2>&1); rc=$?
            ;;
        go)
            out=$(cd "$dir" && go test ./... 2>&1); rc=$?
            ;;
        csharp)
            out=$(cd "$dir" && dotnet test --verbosity quiet 2>&1); rc=$?
            ;;
    esac
    record "$lang" "$rc" "$dir" "$out"
}

find_dirs() {
    # find_dirs <predicate-name> -> prints matching dirs under $SCOPE.
    # build/ is excluded: the cpp problems FetchContent googletest, whose
    # sources inside build/ would otherwise be mistaken for test units.
    local excl="-not -path */build/*"
    case $1 in
        testpy)   find "$SCOPE" -name test.py -not -path '*/.*' $excl -printf '%h\n' ;;
        testc)    find "$SCOPE" -name test.c -not -path '*/.*' $excl -printf '%h\n' ;;
        cmake)    find "$SCOPE" -name CMakeLists.txt -not -path '*/.*' $excl -printf '%h\n' ;;
        cargo)    find "$SCOPE" -name Cargo.toml -not -path '*/target/*' $excl -printf '%h\n' ;;
        gomod)    find "$SCOPE" -name go.mod -not -path '*/.*' $excl -printf '%h\n' ;;
        sln)      find "$SCOPE" -name '*.sln' -not -path '*/.*' $excl -printf '%h\n' ;;
    esac | sort -u
}

while IFS= read -r d; do run_one python "$d"; done < <(find_dirs testpy)
while IFS= read -r d; do run_one c      "$d"; done < <(find_dirs testc)
while IFS= read -r d; do run_one cpp    "$d"; done < <(find_dirs cmake)
while IFS= read -r d; do run_one rust   "$d"; done < <(find_dirs cargo)
while IFS= read -r d; do run_one go     "$d"; done < <(find_dirs gomod)
while IFS= read -r d; do run_one csharp "$d"; done < <(find_dirs sln)

total_ok=0
total_fail=0
for lang in python c cpp rust go csharp; do
    ok=${OK[$lang]:-0}
    fail=${FAIL[$lang]:-0}
    [ "$ok" -eq 0 ] && [ "$fail" -eq 0 ] && continue
    total_ok=$((total_ok + ok))
    total_fail=$((total_fail + fail))
    if [ "$fail" -eq 0 ]; then
        echo "$lang: $ok ok, all passed"
    else
        echo "$lang: $ok ok, $fail FAILED" >&2
    fi
done

if [ "$total_fail" -eq 0 ]; then
    echo "leetcode: $total_ok suites, all passed"
else
    echo "leetcode: $total_ok passed, $total_fail FAILED" >&2
fi
[ "$total_fail" -eq 0 ]
