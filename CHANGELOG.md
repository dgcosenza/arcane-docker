# Changelog

All notable changes to `dgcosenza/arcane` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [3.6.0] - 2027-01-01

### Automated Daily Build
- Verified components: Arcane `3.6.0`, Arcane Commit `124d55d9036b`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (17 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/arcane@sha256:73c17ac1154ca5ad81e52c5afc862c08f341f36e970b13c3c113d8bf483a178b` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [3.6.0] - 2026-12-31

### Automated Daily Build
- Verified components: Arcane `3.6.0`, Arcane Commit `124d55d9036b`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream changes:
  - > [!NOTE]
  - > This release adds SFTP and Google Drive backup destinations, Bitwarden Secrets Manager as a built-in secret provider, an interactive agent installer, authenticator app two-factor
  - **Backups, secrets, and GitOps**
  - Add SFTP and Google Drive backup destinations (#6049, @kmendell)
  - Add Bitwarden Secrets Manager as a built-in secret provider (#6055, @kmendell)
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (17 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/arcane@sha256:17c5655fe116c5b7ea339b95d86f9e914e2c187a586e0936765e8796f934bdf3` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [3.5.1] - 2026-12-30

### Automated Daily Build
- Verified components: Arcane `3.5.1`, Arcane Commit `ace4bf68bd9f`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/arcane@sha256:a304a94b67013758ddf558ca7ddac9a90773a2653652986f370331c0f9b9b19f` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [3.5.1] - 2026-12-29

### Automated Daily Build
- Verified components: Arcane `3.5.1`, Arcane Commit `ace4bf68bd9f`, Go `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/arcane@sha256:215885048d3a3337d15de276c90c66c0df7939b078f9ccd630c064160bbe58fb` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).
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
