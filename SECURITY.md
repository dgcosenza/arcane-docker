# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest`, current `<major>`, and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade`, the latest stable Go toolchain on Debian 13, and the latest stable release of `getarcaneapp/arcane`.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/arcane-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, healthcheck, smoke tests, CI workflow, and published tags. Vulnerabilities in Arcane itself should be reported privately to upstream via <https://github.com/getarcaneapp/arcane/security/advisories/new>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and Go modules. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Least-privilege runtime:** runs as `arcane` (`10001:10001`), verified with `--read-only`, `--cap-drop ALL`, and `--security-opt no-new-privileges:true`, with Node.js, pnpm, Go compiler, and source trees excluded from the final image.

## Hardening recommendations

* Pin CI/CD and production references by `@sha256:<digest>`.
* Prefer connecting Arcane to a least-privilege Docker socket proxy (`DOCKER_HOST=tcp://docker-socket-proxy:2375`) rather than mounting `/var/run/docker.sock` directly.
* When mounting `/var/run/docker.sock` directly, keep the container rootless (`USER 10001:10001`) and pass `--group-add "$(stat -c '%g' /var/run/docker.sock)"`.
* Supply `ARCANE_ENCRYPTION_KEY` via Docker secret files (`ARCANE_ENCRYPTION_KEY_FILE=/run/secrets/arcane_encryption_key` mounted read-only) or a secret manager, and place Arcane behind a TLS-terminating reverse proxy with explicit `ARCANE_TRUSTED_PROXIES`.
