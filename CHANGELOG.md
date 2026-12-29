# Changelog

All notable changes to `dgcosenza/arcane` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [3.5.1] - 2026-12-29

### Automated Daily Build
- Verified components: Arcane `3.5.1`, Arcane Commit `ace4bf68bd9f`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream changes:
  - > [!NOTE]
  - > This release fixes slow database queries and page loads, makes the interface and forms consistent across the app, and expands the CLI to cover most Arcane features. Registry pass
  - Load only the active language in the frontend (#5890, @kmendell)
  - Compress live streams (#5889, @kmendell)
  - Cache static assets on first use (#5888, @kmendell)
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/arcane@sha256:e51ffd24754f1a41be213364f1ec42a98b3b5c116ad82ce5c9155157e90e9872` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [3.5.0] - 2026-12-27

### Automated Daily Build
- Verified components: Arcane `3.5.0`, Arcane Commit `ef5eaf74fad7`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/arcane@sha256:6d9c612e930b4342da811bcfb84acc45eac00ad16276d0fd09018782aad81220` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
## [3.5.0] - 2026-12-27

### Initial Hardened Multi-Arch Release
- Added hardened, source-built, rootless multi-arch (`linux/amd64`, `linux/arm64`) Arcane (`3.5.0`) image on Debian 13 (`trixie-slim`).
- Built SvelteKit frontend assets and compiled the static Go backend (`CGO_ENABLED=0`, `-trimpath`, `-ldflags="-s -w"`) from pinned `getarcaneapp/arcane` source, paired with minimal Debian 13 runtime packages (`ca-certificates`, `tzdata`), native `USER 10001:10001` (`arcane`), `WORKDIR /app/data`, `VOLUME ["/app/data"]`, `EXPOSE 3552/tcp`, bundled BSD-3-Clause license notice, built-in `arcane health` check, and flattened `FROM scratch` final stage for 100% Dive efficiency.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
