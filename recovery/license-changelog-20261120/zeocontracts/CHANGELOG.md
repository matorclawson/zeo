# Changelog

Notable changes are recorded here using Keep a Changelog categories. There
are no release tags in the verified history, so changes are grouped by month.
Individual contract-package versions are separate from repository releases.

## Status — 2026-11-20

This repository catalogs service interfaces and publishes versioned contract
schemas, behavior rules and fixtures. It helps consumers understand and test
an interface without importing the provider's implementation.

- **Activity:** Active. The repository began on 2026-11-05; the last verified
  meaningful merged change is dated 2026-11-09. Additional contract work is
  present on review branches through 2026-11-20.
- **Release:** No repository releases yet in the verified history. Contract
  packages are published at their merged commit and must be pinned explicitly.
  Current tags and release metadata were checked.
- **Works today:** The merged catalog describes 23 services and 463 interfaces.
  Published packages cover messaging record/history behavior and application
  snapshot and API formats, with synthetic fixtures.
- **Limits:** Catalog entries describe source at a stated revision; they do
  not establish that a service is installed or that a consumer conforms.
  Proposed packages on review branches are not published contracts.
- **Check it yourself:** With Python 3 and PyYAML, run
  `python3 tools/build-index.py` and inspect the generated Markdown diff.
  This checks catalog generation, not provider conformance. The verified
  baseline has no `make verify` target; package fixture documentation explains
  the checks a consumer or provider must implement.

## Unreleased

### Added

- Proposed organization-graph and resource-accounting contract packages remain
  under review; consumers must not treat them as published packages.
- Additional service-survey entries and regenerated views remain on review
  branches, separate from the recorded merged catalog.

## 2026-11

### Added

- Established the repository on 2026-11-05 and introduced a source-cited service
  catalog, with an interface format, dependency map and explicit gap reports.
  Users can discover existing interfaces before implementing another one.
- Added reproducible catalog generation from structured service descriptions
  so the index, dependency map and gap report can be reviewed together.
- Defined contract-package manifests, compatibility rules, schema conventions
  and a fixture format so consumers can pin interfaces independently of
  provider implementation code.
- Published messaging record-decoding and history-pagination contracts,
  including timestamp, ordering, cursor and bounded-page behavior, with
  positive and negative fixtures.
- Published application task, alert, session and API-output schemas with
  synthetic examples. Separate unavailable and retained-freshness states let
  consumers distinguish absent data from a current empty result.
- Recorded provenance for a reused interface schema instead of presenting it
  as an independent implementation.

### Changed

- Expanded the messaging package from 1.0.0 to 1.0.1 with byte-budget boundary
  fixtures. Consumers must explicitly update their pinned package to adopt
  the additional checks; existing pins do not change automatically.
- Separated provider snapshots from serialized API output and retained-alert
  freshness so each boundary has its own schema and interpretation.

### Fixed

- Replaced deployment-specific catalog examples with placeholders and
  corrected source citations, making the survey easier to reuse and audit.
