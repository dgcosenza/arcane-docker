# syntax=docker/dockerfile:1.7

ARG VITE_PLUS_BASE=ghcr.io/voidzero-dev/vite-plus:1.12.0@sha256:3f8cc3c3c4e1ae9f506a369ac9552774e8bb51c32546f35a5dd2d41f6a49be2a
ARG GO_BASE=golang:1.27.5-trixie@sha256:9e90ede802d84ae4c908cea5ebd9751386bd5c925d94e51c45b38844341e4e50
ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG ARCANE_VERSION=3.5.1
ARG ARCANE_COMMIT=ace4bf68bd9f45a0ed74ac42b66199d40ca27c4c

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/arcane-docker"

# ---- Stage 1: fetch and verify pinned getarcaneapp/arcane source -----------
FROM ${GO_BASE} AS source

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG ARCANE_VERSION
ARG ARCANE_COMMIT=""

WORKDIR /src

RUN set -eux; \
    git clone --depth 1 --branch "v${ARCANE_VERSION}" https://github.com/getarcaneapp/arcane.git /src; \
    ACTUAL_COMMIT="$(git -C /src rev-parse HEAD)"; \
    if [ -n "${ARCANE_COMMIT}" ]; then \
        test "${ACTUAL_COMMIT}" = "${ARCANE_COMMIT}"; \
    fi; \
    printf '%s\n' "${ACTUAL_COMMIT}" > /src/.resolved-commit; \
    rm -rf /src/.git; \
    mkdir -p /src/packages /src-manifests; \
    cp /src/package.json /src/pnpm-lock.yaml /src/pnpm-workspace.yaml /src-manifests/; \
    for pkg in /src/frontend/package.json /src/tests/package.json /src/packages/*/package.json; do \
        [ -f "${pkg}" ] || continue; \
        rel="${pkg#/src/}"; \
        install -d "/src-manifests/$(dirname "${rel}")"; \
        cp "${pkg}" "/src-manifests/${rel}"; \
    done

# ---- Stage 2: compile SvelteKit frontend assets ----------------------------
FROM ${VITE_PLUS_BASE} AS frontend-builder

ENV CI=true
WORKDIR /app

COPY --from=source --chown=vp:vp /src-manifests/ ./

RUN set -eu; \
    set -- --filter ./frontend; \
    for pkg in ./packages/*/package.json; do \
        [ -f "${pkg}" ] || continue; \
        set -- "$@" --filter "${pkg%/package.json}"; \
    done; \
    vp install --frozen-lockfile "$@"; \
    printf 'NODE_VERSION=%s\nSVELTEKIT_VERSION=v%s\n' \
        "$(vp node --version)" \
        "$(vp -C frontend node -p 'require("@sveltejs/kit/package.json").version')" \
        > /tmp/arcane-frontend-build.env

COPY --from=source --chown=vp:vp /src/packages ./packages
COPY --from=source --chown=vp:vp /src/frontend ./frontend

ENV BUILD_PATH=dist \
    NODE_OPTIONS="--max-old-space-size=4096"

RUN vp -C frontend run build

# ---- Stage 3: compile static Go backend with embedded frontend -------------
FROM ${GO_BASE} AS backend-builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG ARCANE_VERSION
ARG ARCANE_COMMIT=""
ARG IMAGE_CREATED=""
ARG TARGETOS=linux
ARG TARGETARCH

WORKDIR /src

COPY --from=source /src/ ./
COPY --from=frontend-builder /app/frontend/dist ./backend/frontend/dist
COPY --from=frontend-builder /tmp/arcane-frontend-build.env /tmp/arcane-frontend-build.env

WORKDIR /src/backend

RUN set -eux; \
    # shellcheck disable=SC1091
    . /tmp/arcane-frontend-build.env; \
    REV="${ARCANE_COMMIT}"; \
    if [ -z "${REV}" ]; then REV="$(cat /src/.resolved-commit)"; fi; \
    BUILD_TIME="${IMAGE_CREATED}"; \
    if [ -z "${BUILD_TIME}" ]; then BUILD_TIME="$(date -u +%Y-%m-%dT%H:%M:%SZ)"; fi; \
    GOTOOLCHAIN=local CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath \
            -ldflags="-s -w -X getarcane.dev/arcane/v3/internal/config.Version=${ARCANE_VERSION} -X getarcane.dev/arcane/v3/internal/config.Revision=${REV} -X getarcane.dev/arcane/v3/internal/config.BuildTime=${BUILD_TIME} -X getarcane.dev/arcane/v3/internal/config.NodeVersion=${NODE_VERSION} -X getarcane.dev/arcane/v3/internal/config.SvelteKitVersion=${SVELTEKIT_VERSION}" \
            -o /out/arcane \
            ./cmd/main.go; \
    install -d /opt/notices; \
    install -m 0644 /src/LICENSE /opt/notices/LICENSE

# ---- Stage 4: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /usr/share/man/* /usr/share/info/*; \
    groupadd --gid 10001 arcane; \
    useradd --uid 10001 --gid 10001 --home-dir /app/data --no-create-home --shell /usr/sbin/nologin arcane; \
    install -d -m 0755 -o 10001 -g 10001 /app /app/data /builds

COPY --from=backend-builder /out/arcane /usr/local/bin/arcane
COPY --from=backend-builder /opt/notices/ /usr/share/doc/arcane-notices/

RUN set -eux; \
    /usr/local/bin/arcane version

# ---- Stage 5: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG ARCANE_VERSION
ARG ARCANE_COMMIT=""
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    HOME=/app/data \
    TZ=Etc/UTC \
    ARCANE_ENVIRONMENT=production \
    ARCANE_IN_CONTAINER=true \
    ARCANE_PORT=3552 \
    ARCANE_DATABASE_URL="file:/app/data/arcane.db?_pragma=journal_mode(WAL)&_pragma=busy_timeout(10000)&_txlock=immediate" \
    ARCANE_GIT_WORK_DIR=/app/data/git \
    DOCKER_CONFIG=/app/data/.docker

WORKDIR /app/data
VOLUME ["/app/data"]
EXPOSE 3552/tcp

USER 10001:10001

HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/arcane", "health", "--timeout", "3s"]

ENTRYPOINT ["/usr/local/bin/arcane"]

LABEL org.opencontainers.image.title="Arcane (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Arcane Docker management UI compiled from official source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/arcane" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${ARCANE_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT AND BSD-3-Clause" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      com.getarcaneapp.arcane="true" \
      io.github.dgcosenza.arcane.upstream_version="${ARCANE_VERSION}" \
      io.github.dgcosenza.arcane.upstream_commit="${ARCANE_COMMIT}"
