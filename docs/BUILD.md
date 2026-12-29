# Building from source

Maintained by **Daniel G. Cosenza from FNX Labs**. Back to the [README](https://github.com/dgcosenza/arcane-docker#readme).

```bash
git clone https://github.com/dgcosenza/arcane-docker.git
cd arcane-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/arcane:local \
  .

./tests/smoke.sh dgcosenza/arcane:local
```

| Build Arg | Default | Purpose |
| --- | --- | --- |
| `VITE_PLUS_BASE` | `ghcr.io/voidzero-dev/vite-plus:1.12.0@sha256:<digest>` (pinned in `Dockerfile`) | Official Vite+ / Node.js / pnpm frontend builder image. |
| `GO_BASE` | `golang:1.27.5-trixie@sha256:<digest>` (pinned in `Dockerfile`) | Official Go builder base on Debian 13. |
| `DEBIAN_BASE` | `debian:trixie-slim@sha256:<digest>` (pinned in `Dockerfile`) | Official Debian 13 slim runtime base. |
| `ARCANE_VERSION` | `3.5.1` | Upstream `getarcaneapp/arcane` release version (tag `v${ARCANE_VERSION}`). |
| `ARCANE_COMMIT` | `ace4bf68bd9f45a0ed74ac42b66199d40ca27c4c` | Pinned upstream commit SHA verified after shallow tag clone. |
| `IMAGE_CREATED` | `""` | RFC 3339 UTC build timestamp. |
| `IMAGE_REVISION` | `""` | Packaging repository Git SHA. |
| `IMAGE_SOURCE` | `https://github.com/dgcosenza/arcane-docker` | Source URL for OCI labels. |

**Multi-stage build:** (1) `source` clones `https://github.com/getarcaneapp/arcane.git` at `v${ARCANE_VERSION}`, verifies `ARCANE_COMMIT` when provided, strips `.git`, and stages root and workspace `package.json` manifests; (2) `frontend-builder` installs frozen frontend and workspace package dependencies (`./frontend` and `./packages/*`) with `vp install --frozen-lockfile` and compiles the SvelteKit static bundle into `frontend/dist`; (3) `backend-builder` copies the compiled frontend bundle into `backend/frontend/dist`, compiles a static Go binary (`CGO_ENABLED=0`, `-trimpath`, `-ldflags="-s -w"`) with embedded frontend assets and pure-Go SQLite, and stages the upstream BSD-3-Clause `LICENSE`; (4) `os-base` upgrades Debian 13 (`apt-get upgrade`), installs `ca-certificates` and `tzdata`, strips apt lists and man/info pages (preserving Debian copyright notices), creates rootless user `arcane` (`10001:10001`), pre-creates `/app/data` and `/builds`, copies `/usr/local/bin/arcane` and `/usr/share/doc/arcane-notices/LICENSE`, and verifies `/usr/local/bin/arcane version`; (5) final `FROM scratch` stage flattens the rootfs for 100% Dive efficiency (`0 B` waste) and runs as `USER 10001:10001`.
