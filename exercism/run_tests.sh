#!/usr/bin/env bash
# Run every Exercism exercise's test suite -- every track.
#
# Each exercise runs with its native harness:
#   c    : make test            (the track makefile builds and runs tests.out)
#   cpp  : cmake + run binary   (vendored catch.hpp, offline)
#   rust : cargo test
#   zig  : zig test test_<exercise>.zig
#
# The test suites are authored by Exercism; this repo only holds solutions.
#
# Usage:
#   mise run exercism-test                # all tracks
#   mise run exercism-test c               # only the c track
#   exercism/run_tests.sh [path]           # cwd- or exercism/-relative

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
    local lang=$1 rc=$2 dir=$3 out=$4
    if [ "$rc" -eq 0 ]; then
        OK[$lang]=$(( ${OK[$lang]:-0} + 1 ))
    else
        FAIL[$lang]=$(( ${FAIL[$lang]:-0} + 1 ))
        echo "FAIL ($lang): ${dir#"$SCOPE"/}" >&2
        echo "$out" | tail -n 25 | sed 's/^/    /' >&2
    fi
}

run_c() {
    local dir=$1 out rc
    out=$(cd "$dir" && make -s test 2>&1); rc=$?
    record c "$rc" "$dir" "$out"
}

run_cpp() {
    local dir=$1 name out rc
    # The exercism CMakeLists names the executable after the directory
    # (dashes kept); it also runs the tests as part of the build.
    name=$(basename "$dir")
    out=$(cd "$dir" \
        && cmake -S . -B build >/dev/null 2>&1 \
        && cmake --build build >/dev/null 2>&1 \
        && "./build/$name" 2>&1); rc=$?
    record cpp "$rc" "$dir" "$out"
}

run_rust() {
    local dir=$1 out rc
    out=$(cd "$dir" && cargo test -q 2>&1); rc=$?
    record rust "$rc" "$dir" "$out"
}

run_zig() {
    local dir=$1 t out rc
    t=$(basename "$(find "$dir" -maxdepth 1 -name 'test_*.zig' | head -1)")
    out=$(cd "$dir" && zig test "$t" 2>&1); rc=$?
    record zig "$rc" "$dir" "$out"
}

# c exercises: dirs with a track makefile (lowercase, from the exercism CLI)
while IFS= read -r -d '' f; do
    run_c "$(dirname "$f")"
done < <(find "$SCOPE/c" -name makefile -not -path '*/.*' -print0 2>/dev/null)

# cpp exercises: dirs with CMakeLists.txt + a vendored test runner
while IFS= read -r -d '' f; do
    run_cpp "$(dirname "$f")"
done < <(find "$SCOPE/cpp" -name CMakeLists.txt -not -path '*/.*' -print0 2>/dev/null)

# rust exercises
while IFS= read -r -d '' f; do
    run_rust "$(dirname "$f")"
done < <(find "$SCOPE/rust" -name Cargo.toml -not -path '*/target/*' -not -path '*/.*' -print0 2>/dev/null)

# zig exercises: dirs with a test_*.zig file
while IFS= read -r -d '' f; do
    run_zig "$(dirname "$f")"
done < <(find "$SCOPE/zig" -name 'test_*.zig' -not -path '*/.*' -print0 2>/dev/null)

total_ok=0
total_fail=0
for lang in c cpp rust zig; do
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
    echo "exercism: $total_ok suites, all passed"
else
    echo "exercism: $total_ok passed, $total_fail FAILED" >&2
fi
[ "$total_fail" -eq 0 ]
