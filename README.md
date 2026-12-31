# Arcane for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/arcane-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/arcane-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/arcane-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/arcane-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/arcane-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/arcane-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/arcane-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/arcane-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/arcane-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/arcane-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/arcane-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/arcane-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18826/badge)](https://www.bestpractices.dev/projects/18826)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Farcane%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/arcane-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Farcane%2Fsupply-chain.json)](https://github.com/dgcosenza/arcane-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Farcane%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/arcane-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/arcane-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/arcane-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/arcane-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/arcane-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/arcane-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/arcane-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/arcane-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/arcane-docker?label=version&logo=github)](https://github.com/dgcosenza/arcane-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/arcane-docker?label=released&logo=github)](https://github.com/dgcosenza/arcane-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/arcane-docker?logo=github)](https://github.com/dgcosenza/arcane-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/arcane?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/arcane)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/arcane/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/arcane)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/arcane-docker/pkgs/container/arcane)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/arcane-docker/blob/main/LICENSE)
[![Upstream License: BSD-3-Clause](https://img.shields.io/badge/upstream-BSD--3--Clause-green?logo=opensourceinitiative&logoColor=white)](https://github.com/getarcaneapp/arcane/blob/main/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/arcane-docker?logo=github)](https://github.com/dgcosenza/arcane-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

A hardened, source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [Arcane](https://github.com/getarcaneapp/arcane), the modern self-hosted Docker management UI for containers, Compose stacks, images, volumes, networks, GitOps syncs, and remote agents. Built natively from official `getarcaneapp/arcane` frontend and Go backend source as a single static binary (`CGO_ENABLED=0`) with embedded SvelteKit assets and copied into a minimal flattened runtime stage. Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/arcane`](https://hub.docker.com/r/dgcosenza/arcane)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/arcane`](https://github.com/dgcosenza/arcane-docker/pkgs/container/arcane) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/arcane`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Packaging Repository:** [`dgcosenza/arcane-docker`](https://github.com/dgcosenza/arcane-docker)
- **Upstream Application:** [`getarcaneapp/arcane`](https://github.com/getarcaneapp/arcane) (`BSD-3-Clause`)

---

## Overview

`dgcosenza/arcane` compiles official releases of `getarcaneapp/arcane` from verified source commits on `linux/amd64` and `linux/arm64`:

- **Single embedded binary:** Compiles the SvelteKit web UI and embeds all static frontend assets directly into a pure-Go (`CGO_ENABLED=0`, pure-Go SQLite) `/usr/local/bin/arcane` binary. No Node.js, pnpm, or Go compiler ships in the runtime image.
- **Rootless & read-only rootfs ready:** Runs strictly as `USER 10001:10001` (`arcane`) by default with `WORKDIR /app/data`, `VOLUME ["/app/data"]`, and `EXPOSE 3552/tcp`, verified under `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Lean flattened runtime:** Keeps only updated Debian 13 `ca-certificates`, `tzdata`, upstream BSD-3-Clause license notice (`/usr/share/doc/arcane-notices/LICENSE`), and `/usr/local/bin/arcane` in a single flattened `FROM scratch` layer (`100%` Dive efficiency).
- **Native healthcheck:** Uses Arcane's built-in `/usr/local/bin/arcane health` subcommand probing `/api/health` on port `3552` without requiring `curl` or `wget` inside the container.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Arcane | `3.6.0` |
| Arcane Commit | `124d55d9036b` |
| Go | `1.27.5` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 90.7 MB, arm64: 87.6 MB` |
| Last verified build (UTC) | `2026-12-31` |
| Published multi-arch digest | `dgcosenza/arcane@sha256:17c5655fe116c5b7ea339b95d86f9e914e2c187a586e0936765e8796f934bdf3` |
| GHCR mirror | `ghcr.io/dgcosenza/arcane@sha256:17c5655fe116c5b7ea339b95d86f9e914e2c187a586e0936765e8796f934bdf3` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/arcane@sha256:17c5655fe116c5b7ea339b95d86f9e914e2c187a586e0936765e8796f934bdf3` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (17 upstream-unfixed) |

**Recent upstream changes:**
- > [!NOTE]
- > This release adds SFTP and Google Drive backup destinations, Bitwarden Secrets Manager as a built-in secret provider, an interactive agent installer, authenticator app two-factor
- **Backups, secrets, and GitOps**
- Add SFTP and Google Drive backup destinations (#6049, @kmendell)
- Add Bitwarden Secrets Manager as a built-in secret provider (#6055, @kmendell)

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-146838`, `CVE-2026-154739`, `CVE-2026-154740`, `CVE-2026-159452`, `CVE-2026-16742` (+7 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/arcane`), **GHCR** (`ghcr.io/dgcosenza/arcane`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/arcane`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/arcane-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `3.5.0-20261227`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `3.5.0`) | Moving | Latest Debian 13 rebuild of that Arcane release. |
| `<major>` (e.g. `3`) | Moving | Latest verified release in the major track. |
| `latest` | Moving | Latest verified Arcane build. |

**Retention policy:** Floating tags (`latest`, `<major>`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays. See [`RETENTION.md`](https://github.com/dgcosenza/arcane-docker/blob/main/RETENTION.md) and the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/arcane:3.5.0@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/arcane:3.5.0@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/arcane:3.5.0@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `arcane version`, `arcane --help`, BSD-3-Clause notice, live HTTP `/api/health`, `/api/health/ready`, `/`, and `HEALTHCHECK` under `--read-only --cap-drop ALL --security-opt no-new-privileges:true`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `arcane version`, `arcane --help`, BSD-3-Clause notice, live HTTP `/api/health`, `/api/health/ready`, `/`, and `HEALTHCHECK` under `--read-only --cap-drop ALL --security-opt no-new-privileges:true`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

Generate a 32-byte encryption key before starting Arcane:

```bash
export ARCANE_ENCRYPTION_KEY="$(openssl rand -base64 32)"
```

### Recommended: Docker Socket Proxy (Rootless, No Direct Socket Mount)

Using a Docker socket proxy avoids exposing `/var/run/docker.sock` directly to the web UI container and requires no extra group membership. See [`docker-compose.yml`](https://github.com/dgcosenza/arcane-docker/blob/main/docker-compose.yml):

```bash
ARCANE_ENCRYPTION_KEY="$(openssl rand -base64 32)" docker compose up -d
```

### Direct Docker Socket with `--group-add` (Rootless `10001:10001`)

Because this image runs strictly rootless as `USER 10001:10001` (`arcane`), pass the host's Docker socket group ID with `--group-add` so UID `10001` can talk to `/var/run/docker.sock` without running as root:

```bash
DOCKER_GID="$(stat -c '%g' /var/run/docker.sock)"

docker run -d \
  --name arcane \
  --restart unless-stopped \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --group-add "${DOCKER_GID}" \
  --tmpfs /tmp:rw,noexec,nosuid,size=32m \
  -p 127.0.0.1:3552:3552 \
  -v arcane-data:/app/data \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -e ARCANE_ENCRYPTION_KEY="${ARCANE_ENCRYPTION_KEY}" \
  -e TZ=UTC \
  dgcosenza/arcane:latest
```

Make sure the persistent volume or bind-mounted `/app/data` directory is writable by UID/GID `10001:10001` (for a host bind mount, run `chown 10001:10001 /path/to/arcane-data`).

---

## Configuration

### Paths, Ports & Environment

| Resource | Default | Purpose |
| --- | --- | --- |
| `/app/data` | `WORKDIR` & `VOLUME`, owner `arcane:arcane` (`10001:10001`) | Persistent SQLite database, Git workspaces, and Docker config |
| `/builds` | Owner `arcane:arcane` (`10001:10001`) | Optional mount point for manual image build workspaces |
| `3552/tcp` | Exposed HTTP port | Arcane web UI, REST API, and health endpoints |
| `ARCANE_ENCRYPTION_KEY` | Required in production | 32-char or base64/hex 32-byte key (also supports `ARCANE_ENCRYPTION_KEY_FILE`) |
| `ARCANE_DATABASE_URL` | `file:/app/data/arcane.db?_pragma=journal_mode(WAL)&_pragma=busy_timeout(10000)&_txlock=immediate` | SQLite DSN or external PostgreSQL URL |
| `ARCANE_GIT_WORK_DIR` | `/app/data/git` | GitOps repository workspace directory |
| `ARCANE_PORT` | `3552` | HTTP listening port |
| `ARCANE_APP_URL` | `""` | External base URL when deployed behind a reverse proxy |
| `ARCANE_TRUSTED_PROXIES` | `""` | Comma-separated reverse proxy CIDRs for `X-Forwarded-*` headers |
| `DOCKER_HOST` | `unix:///var/run/docker.sock` | Local Docker socket or remote/proxy TCP endpoint (e.g. `tcp://docker-socket-proxy:2375`) |
| `ARCANE_LOCAL_DOCKER_ENABLED` | `true` | Set `false` for manager-only nodes controlling remote agents |
| `TZ` | `Etc/UTC` | Container timezone for cron schedules and logs |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD ["/usr/local/bin/arcane", "health", "--timeout", "3s"]
```

`/usr/local/bin/arcane health` sends a `HEAD` probe to `http://127.0.0.1:${ARCANE_PORT}/api/health` (automatically adapting for TLS and agent mode). For Kubernetes readiness probes, pair `GET /api/health` (liveness) with `GET /api/health/ready` (readiness, verifying both database and Docker connectivity).

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/arcane-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/arcane:latest

gh attestation verify oci://ghcr.io/dgcosenza/arcane:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/arcane-docker/blob/main/SECURITY.md) for vulnerability reporting and [`docs/TROUBLESHOOTING.md`](https://github.com/dgcosenza/arcane-docker/blob/main/docs/TROUBLESHOOTING.md) for operational guidance.

---

## Build Locally

See [`docs/BUILD.md`](https://github.com/dgcosenza/arcane-docker/blob/main/docs/BUILD.md) for all build arguments and multi-stage details:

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

---

## Support

See [`SUPPORT.md`](https://github.com/dgcosenza/arcane-docker/blob/main/SUPPORT.md) for community support channels and voluntary maintenance donations.

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/arcane-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application:** Arcane (`BSD-3-Clause`) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/arcane-docker/blob/main/THIRD-PARTY-NOTICES.md) and [Arcane upstream license](https://github.com/getarcaneapp/arcane/blob/main/LICENSE).
