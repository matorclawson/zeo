---
sow: production-verification-census
project: ducktyper
n: 1
rev: a
schema_rev: 17
created: 2026-08-29
updated: 2026-08-29
requested_by: "RULING-396 sampled-descent amendment"
status: HELD
lifecycle: SELF-CORRECTION
work_repo: ducktyper
resolved_by: "ruling: RULING-396"
---

# RULING-396 verification census — host-port noise observation held

## Exact observation

The successful Node 24 `make verify` receipt for DuckTyper commit
`2f2de9e47d5f52004af45ad78b80ba14641c72aa` is
`/tmp/ducktyper-2f2de9e4-verify-node24-G0cH6g/output.log` (SHA-256
`ef3eca1c9b7145442bc809299a1f66c47e23153fda142a8ab546e4fa86f4b05b`).

Its full test log contains two `WebSocket server error: Port 24678 is already
in use` diagnostics from `apps/preview` palette-session-server tests. The
enclosing test file passed 5/5. The same log also contains a deliberate
`ffmpeg exited 1` diagnostic in the passing extractor-failure test. Neither is
an unclassified gate failure; both must be enumerated by the future canonical
verification manifest rather than erased by a marker-only summary.

## Disposition

This is a RULING-396 verification-census input, not a fix authorization.
RULING-383 remains first: Fixture 994 evidence and explicit operator
acceptance, then Episode 004 evidence and explicit operator acceptance. Port
allocation, stderr classification, and manifest implementation remain HELD
until that sequence closes.
