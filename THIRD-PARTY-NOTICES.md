# Third-Party Notices

This repository's packaging, build scripts, and CI workflows are licensed under the **MIT License** by **Daniel G. Cosenza from FNX Labs** (see [`LICENSE`](LICENSE)).

The built OCI container image bundles and distributes the following open-source software under their respective licenses:

## Upstream Application

- **Arcane** (`getarcaneapp/arcane`)
  - Repository: https://github.com/getarcaneapp/arcane
  - License: `BSD-3-Clause` (Copyright (c) 2025, Kyle Mendell; https://github.com/getarcaneapp/arcane/blob/main/LICENSE)
  - In-image copy: `/usr/share/doc/arcane-notices/LICENSE`

## Base Operating System & Runtime Dependencies

- **Debian 13 (`trixie-slim`)** base packages (`ca-certificates`, `tzdata`, and core system runtime), embedded SvelteKit frontend assets, and statically linked Go modules (`github.com/labstack/echo/v5`, `github.com/danielgtaylor/huma/v2`, `github.com/moby/moby`, `github.com/docker/compose/v5`, `gorm.io/gorm`, `modernc.org/sqlite`, `github.com/spf13/cobra`, `go.opentelemetry.io/otel`, and transitive dependencies): Various open-source licenses (BSD-3-Clause, MIT, Apache-2.0, ISC, MPL-2.0, GPL, LGPL). Complete package inventory and license metadata are included in the published SPDX and CycloneDX SBOMs attached to every GitHub Release and OCI registry attestation.
