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
    # must be RUNNING: a stopped leftover passes docker inspect and then
    # breaks every probe with "no such container"
    [ "$(docker inspect -f '{{.State.Status}}' "$CONTAINER" 2>/dev/null)" = "running" ]
}

case "${1:-}" in
    up)
        started=""
        if ! is_up; then
            # clear any stopped leftover first
            docker rm "$CONTAINER" >/dev/null 2>&1 || true
            docker run -d --rm --name "$CONTAINER" \
                -e MYSQL_ROOT_PASSWORD="$ROOT_PW" "$IMAGE" >/dev/null
            started=1
        fi
        if [ -z "$started" ]; then
            # Already running: one probe is enough (whoever started it
            # already established stability). Probes cost ~1.5s under
            # podman, so skip the dance.
            docker exec "$CONTAINER" \
                mysql -uroot -p"$ROOT_PW" -e 'SELECT 1' >/dev/null 2>&1 \
                || { echo "Error: $CONTAINER is up but not answering" >&2; exit 1; }
        else
            # Fresh container: wait until mysql answers real authenticated
            # queries -- and keeps answering. A single probe is not
            # enough: the image's entrypoint restarts mysqld once after
            # init (temp server shutdown -> final server start), and a
            # probe can land in that gap. mysqladmin ping is even worse:
            # it reports success before the password is applied.
            i=0
            while :; do
                if docker exec "$CONTAINER" \
                        mysql -uroot -p"$ROOT_PW" -e 'SELECT 1' >/dev/null 2>&1; then
                    stable=1
                    for _ in 1 2 3; do
                        sleep 1
                        if ! docker exec "$CONTAINER" \
                                mysql -uroot -p"$ROOT_PW" -e 'SELECT 1' >/dev/null 2>&1; then
                            stable=0
                            break
                        fi
                    done
                    [ "$stable" -eq 1 ] && break
                fi
                i=$((i + 1))
                if [ "$i" -gt 120 ]; then
                    echo "Error: $CONTAINER never became ready" >&2
                    exit 1
                fi
                sleep 1
            done
        fi
        [ -n "$started" ] && echo "STARTED"
        ;;
    down)
        # kill first: docker rm -f gives mysqld a 10s SIGTERM window on
        # every teardown; a stateless container doesn't need it
        if is_up; then
            docker kill "$CONTAINER" >/dev/null 2>&1 || true
            docker rm "$CONTAINER" >/dev/null 2>&1 || true
        fi
        ;;
    exec)
        shift
        # MYSQL_PWD instead of -p<password>: the client prints a warning
        # to stderr for CLI passwords, which would pollute captured output
        docker exec -i -e MYSQL_PWD="$ROOT_PW" "$CONTAINER" mysql -uroot "$@"
        ;;
    *)
        echo "Usage: $0 {up|down|exec [mysql args...]}" >&2
        exit 2
        ;;
esac
