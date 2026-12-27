#!/usr/bin/env bash
# Smoke test for dgcosenza/arcane.
# Verifies rootless + read-only + cap_drop ALL execution (uid/gid 10001):
#   1. Non-root UID/GID 10001, WORKDIR /app/data, arcane version matching
#      EXPECTED_VERSION, arcane --help succeeding, and bundled BSD-3-Clause
#      license under /usr/share/doc/arcane-notices/LICENSE.
#   2. Built-in Docker HEALTHCHECK configuration probing /api/health via
#      /usr/local/bin/arcane health.
#   3. Live Arcane HTTP server under --read-only --cap-drop ALL
#      --security-opt no-new-privileges:true with writable tmpfs /app/data
#      and /tmp and an ephemeral random ARCANE_ENCRYPTION_KEY:
#      - Docker HEALTHCHECK reaches healthy status;
#      - GET /api/health returns HTTP 200 (UP);
#      - GET /api/health/ready returns HTTP 200 (ready);
#      - GET / returns HTTP 200 with HTML content.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/arcane:latest}}"
EXPECTED_VERSION="${EXPECTED_VERSION:-}"
NAME="${NAME:-arcane-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Verify rootless UID/GID 10001, WORKDIR, arcane version/help, and bundled license"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /app/data:rw,noexec,nosuid,uid=10001,gid=10001,mode=0755,size=64m \
  --tmpfs /tmp:rw,noexec,nosuid,mode=1777,size=32m \
  -e EXPECTED_VERSION="$EXPECTED_VERSION" \
  --entrypoint bash \
  "$IMAGE" -euxc '
    test "$(id -u)" = "10001"
    test "$(id -g)" = "10001"
    test "$(pwd)" = "/app/data"

    ARCANE_VER="$(/usr/local/bin/arcane version)"
    echo "$ARCANE_VER"
    if [ -n "${EXPECTED_VERSION}" ]; then
      printf "%s\n" "$ARCANE_VER" | grep -qF "${EXPECTED_VERSION#v}"
    else
      printf "%s\n" "$ARCANE_VER" | grep -qE "[0-9]+\.[0-9]+\.[0-9]+"
    fi

    HELP_OUT="$(/usr/local/bin/arcane --help)"
    printf "%s\n" "$HELP_OUT" | grep -qF "arcane"
    printf "%s\n" "$HELP_OUT" | grep -qF "health"
    printf "%s\n" "$HELP_OUT" | grep -qF "version"

    test -r /usr/share/doc/arcane-notices/LICENSE
    grep -qF "BSD 3-Clause License" /usr/share/doc/arcane-notices/LICENSE
  '

echo "== 2. Verify image HEALTHCHECK metadata"
HC_TEST="$(docker image inspect --format='{{json .Config.Healthcheck.Test}}' "$IMAGE")"
echo "Configured HEALTHCHECK: ${HC_TEST}"
grep -qF '"/usr/local/bin/arcane","health"' <<< "$HC_TEST"

echo "== 3. Start Arcane server under hardened flags and verify HTTP endpoints + HEALTHCHECK"
EPHEMERAL_ENC_KEY="$(python3 -c 'import base64, secrets; print(base64.b64encode(secrets.token_bytes(32)).decode())')"

docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /app/data:rw,noexec,nosuid,uid=10001,gid=10001,mode=0755,size=64m \
  --tmpfs /tmp:rw,noexec,nosuid,mode=1777,size=32m \
  -p 127.0.0.1::3552 \
  -e ARCANE_ENCRYPTION_KEY="$EPHEMERAL_ENC_KEY" \
  -e ARCANE_LOCAL_DOCKER_ENABLED=false \
  -e ARCANE_ANALYTICS_ENABLED=false \
  -e ARCANE_UPDATE_CHECK_ENABLED=false \
  --health-interval=2s \
  --health-start-period=2s \
  --health-timeout=5s \
  --health-retries=5 \
  "$IMAGE" >/dev/null

unset EPHEMERAL_ENC_KEY

for _ in $(seq 1 30); do
  running="$(docker inspect -f '{{.State.Running}}' "$NAME")"
  if [ "$running" != "true" ]; then
    echo "ERROR: Arcane container exited prematurely." >&2
    docker logs "$NAME" >&2 || true
    exit 1
  fi
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && {
    docker inspect -f '{{json .State.Health}}' "$NAME" >&2 || true
    docker logs "$NAME" >&2 || true
    exit 1
  }
  sleep 2
done

if [ "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" != "healthy" ]; then
  echo "ERROR: Arcane container did not become healthy in time." >&2
  docker inspect -f '{{json .State.Health}}' "$NAME" >&2 || true
  docker logs "$NAME" >&2 || true
  exit 1
fi
test "$(docker inspect -f '{{.State.Running}}' "$NAME")" = "true"
test "$(docker exec "$NAME" id -u)" = "10001"
test "$(docker exec "$NAME" id -g)" = "10001"

HOST_PORT="$(docker port "$NAME" 3552/tcp | head -n 1 | awk -F: '{print $NF}')"
test -n "$HOST_PORT"
echo "Mapped host port: 127.0.0.1:${HOST_PORT}"

HEALTH_CODE="$(curl -sS -o /tmp/arcane-health.json -w '%{http_code}' "http://127.0.0.1:${HOST_PORT}/api/health")"
echo "GET /api/health -> HTTP ${HEALTH_CODE}: $(cat /tmp/arcane-health.json)"
test "$HEALTH_CODE" = "200"
grep -qF '"UP"' /tmp/arcane-health.json

READY_CODE="$(curl -sS -o /tmp/arcane-ready.json -w '%{http_code}' "http://127.0.0.1:${HOST_PORT}/api/health/ready")"
echo "GET /api/health/ready -> HTTP ${READY_CODE}: $(cat /tmp/arcane-ready.json)"
test "$READY_CODE" = "200"
grep -qF '"ready"' /tmp/arcane-ready.json

ROOT_CODE="$(curl -sS -o /tmp/arcane-root.html -w '%{http_code}' "http://127.0.0.1:${HOST_PORT}/")"
echo "GET / -> HTTP ${ROOT_CODE} ($(wc -c < /tmp/arcane-root.html | tr -d ' ') bytes)"
test "$ROOT_CODE" = "200"
grep -qiE '<!doctype html|<html' /tmp/arcane-root.html

docker exec "$NAME" /usr/local/bin/arcane health --timeout 3s
rm -f /tmp/arcane-health.json /tmp/arcane-ready.json /tmp/arcane-root.html

echo "Smoke test passed."
