#!/usr/bin/env bash
# Manage the throwaway MySQL container used by the hackerrank test runner.
#
# The container is stateless (no volumes) and disposable; this helper is
# internal to hackerrank/ and used by test_problem.sh, run_tests.sh, and
# gen_tests.sh.
#
#   mysql_container.sh up      ensure the container is running; prints
#                              "STARTED" (and only that) if this call had to
#                              create it, so the caller knows it should
#                              bring it down when finished
#   mysql_container.sh down    remove the container
#   mysql_container.sh exec    docker exec -i <container> mysql ... (stdin
#                              and args pass through)
#
# Requires docker (or podman's docker-compatible CLI).

set -u

CONTAINER=problem-practice-mysql
# Fully qualified: this machine's podman-backed docker CLI has no
# unqualified-search-registries config, so short names like mysql:8.0 fail.
IMAGE=docker.io/library/mysql:8.0
ROOT_PW=root

is_up() {
    docker inspect "$CONTAINER" >/dev/null 2>&1
}

case "${1:-}" in
    up)
        started=""
        if ! is_up; then
            docker run -d --rm --name "$CONTAINER" \
                -e MYSQL_ROOT_PASSWORD="$ROOT_PW" "$IMAGE" >/dev/null
            started=1
        fi
        # Wait until mysql answers
        i=0
        until docker exec "$CONTAINER" \
                mysqladmin ping -uroot -p"$ROOT_PW" --silent >/dev/null 2>&1; do
            i=$((i + 1))
            if [ "$i" -gt 90 ]; then
                echo "Error: $CONTAINER never became ready" >&2
                exit 1
            fi
            sleep 1
        done
        [ -n "$started" ] && echo "STARTED"
        ;;
    down)
        if is_up; then
            docker rm -f "$CONTAINER" >/dev/null
        fi
        ;;
    exec)
        shift
        docker exec -i "$CONTAINER" mysql -uroot -p"$ROOT_PW" "$@"
        ;;
    *)
        echo "Usage: $0 {up|down|exec [mysql args...]}" >&2
        exit 2
        ;;
esac
