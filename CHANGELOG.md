# Changelog

All notable changes to `dgcosenza/arcane` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [3.5.0] - 2026-12-27

### Automated Daily Build
- Verified components: Arcane `3.5.0`, Arcane Commit `ef5eaf74fad7`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/arcane@sha256:9356f97088b7c1fb2290a5940790a9cffd1b9823dc2d386773282e54558c57ee` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [3.5.0] - 2026-12-27

### Initial Hardened Multi-Arch Release
- Added hardened, source-built, rootless multi-arch (`linux/amd64`, `linux/arm64`) Arcane (`3.5.0`) image on Debian 13 (`trixie-slim`).
- Built SvelteKit frontend assets and compiled the static Go backend (`CGO_ENABLED=0`, `-trimpath`, `-ldflags="-s -w"`) from pinned `getarcaneapp/arcane` source, paired with minimal Debian 13 runtime packages (`ca-certificates`, `tzdata`), native `USER 10001:10001` (`arcane`), `WORKDIR /app/data`, `VOLUME ["/app/data"]`, `EXPOSE 3552/tcp`, bundled BSD-3-Clause license notice, built-in `arcane health` check, and flattened `FROM scratch` final stage for 100% Dive efficiency.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
