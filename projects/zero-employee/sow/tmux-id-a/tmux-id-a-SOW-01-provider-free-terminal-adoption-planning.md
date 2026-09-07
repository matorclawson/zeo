---
sow: tmux-id-a
n: 1
schema_rev: 17
project: zero-employee
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-09-07'
updated: '2026-09-07'
genre: sow
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: Principal TMUX-ID-A charter 2026-09-07
---

# SOW-01: Provider free terminal adoption planning increment closeout

## Problem

The inherited 16-team tmux topology has live processes that must be preserved, but the
runtime had no provider-free, read-only instrument that could turn tmux observations
into a durable adoption plan without accidentally claiming lifecycle, credentials, or
control. The bridge remains held: tagged metadata alone is not evidence that a live
process is runtime-managed.

## Desired invariant

Given caller-supplied tmux server/socket identity and a clean runtime release SHA, the
runtime can parse a read-only tmux inventory, persist a canonical immutable observation,
derive and persist a replay-safe adoption plan, and reject continuity loss or pane
identity reuse. Persisting either artifact creates no endpoint, run event, binding,
allocation, assignment, credential claim, control claim, provider action, or tmux
mutation.

## Approach

- Based the isolated runtime branch `stream/tmux-id-a/runtime-01` at exact local main
  `8fb65ba8b7750fe7b1114e7cdbc3ffdcce2f95ef` in
  `/private/tmp/runtime-tmux-id-a`.
- Added `internal/terminal` contracts, an injected-runner tmux inspector, strict
  unit-separator parsing that preserves trailing empty fields, canonical content IDs,
  immutable observation/plan journals, exact replay validation, and continuity checks.
- Bound every observation to canonical tmux socket/server identity and required
  caller-supplied `observing_runtime_release_sha`; the package never infers a Git
  revision from the live checkout.
- Bound observable panes to session/window/pane identity plus pane PID/start identity.
  `ADOPT`, `CREATE_REQUIRED`, `CONFLICT`, and `UNVERIFIABLE` remain planning
  dispositions only. Inherited credential and control states are always `UNKNOWN`.
- A missing desired pane in an initial observation is `CREATE_REQUIRED`. A pane present
  in a prior observation but absent from the next observation is deterministic
  continuity refusal; pane-ID reuse with changed process/start identity is also refused.
- Added matching JSON schemas and fixtures, contract/Go-shape parity checks, adversarial
  mutation tests, a 16-by-4 inventory test, duplicate/missing/extra-role tests,
  dead/stale tests, pane-reuse/loss tests, and journal idempotence/non-interference tests.
- Added minimal documentation and a release fragment. No CLI/coordinator wiring was
  necessary to exercise the pure package in this increment.

Runtime commits, both local-only:

- `a57ffeba825aa22d622a670348599819293069cc` — initial provider-free terminal
  observation and adoption planning increment.
- `3763fdcfb5b73a8021137a044411f338a47b6da8` — required runtime-release provenance
  and missing-prior-pane continuity refusal.

Verification at exact runtime head
`3763fdcfb5b73a8021137a044411f338a47b6da8`:

- `go test -race ./internal/terminal ./contracts` — PASS.
- `make verify` — PASS: format/lint/release checks; Python `1156 passed, 1 skipped`;
  isolated distribution/entry-point checks; all Go packages including race-enabled
  terminal and contract coverage.
- Base-to-head diff confirms no changes to `internal/lifecycle`,
  `internal/organization`, `src/zero_employee/seats.py`, or `cmd/zeo/main.go`.

No live tmux command, provider/network call, service/registry action, credential access,
process signal, restart, deletion, attach, push, PR, or merge occurred.

Blind spots and boundaries:

- The tmux runner is exercised only through deterministic fakes; no live tmux server was
  touched, by charter.
- Socket path, server PID, and runtime release SHA are trusted caller inputs and then
  validated/canonically bound. Pane PID/start values are tmux observations, not OS- or
  provider-level attestation.
- These records describe observed unmanaged processes. They confer no admission,
  lifecycle ownership, credentials, or control.
- CLI/coordinator consumption and any later live adoption transition are separate
  increments requiring their own authority.
- Runtime and SOW commits remain local-only because the current Principal process has
  the wrong GitHub seat identity; durability at origin is therefore explicitly blocked.

## Done when

This bounded increment is complete when the exact runtime head contains the immutable
observation/adoption-plan package and schemas, focused race tests and `make verify` pass,
forbidden lifecycle/organization/Python/CLI paths are unchanged, this closeout passes
the repository SOW doctor, and neither branch is pushed under the wrong GitHub identity.
