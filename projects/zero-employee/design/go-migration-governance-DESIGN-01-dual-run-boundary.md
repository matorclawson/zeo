---
design: go-migration-governance
sow: go-migration-governance
project: zero-employee
genre: design
created: '2026-08-25'
updated: '2026-08-25'
status: OPEN
requested_by: operator:Rod
---

# DESIGN-01 — Go migration governance and dual-run boundary

QUESTION: how should Zero Employee govern the landed Go substrate while Python 0.10.x remains
the canonical product?

APPROACHES:

- name: "A — Treat Go as the immediate product replacement"
  evidence: "zeroemployeeorg/zero-employee origin/main now contains Go Unit 1 via PR #25, including `go.mod`, `cmd/zeo/main.go`, coordinator files, local API contracts and Go verification targets."
  tradeoff: "Rejected. Unit 1 explicitly does not parse or mutate real corpora, later units carry semantic compatibility and provider recovery, and replacing Python now would create a half-product with false authority."

- name: "B — Dual-run substrate with Python canonical until parity is proven"
  evidence: "The landed decision docs state Python 0.10.0 keeps the installed `zeo` entry point, Go builds to `bin/zeo`, Unit 1 is a coordinator substrate, and semantic compatibility against real Python 0.10 corpora is deferred to Unit 2."
  tradeoff: "Recommended. This permits Go development to continue while preventing docs, release gates, provisioning work or operator workflows from silently switching to incomplete Go behavior."

- name: "C — Freeze Go until the Python product stops changing"
  evidence: "Freezing would reduce migration drift while Python receives provisioning-bundle work, media execution work and beginner DX improvements."
  tradeoff: "Rejected as too conservative. Go can progress safely if its scope is unit-gated, compared against Python behavior, and blocked from product-facing replacement without an explicit ruling."

## Ground

`zeroemployeeorg/zero-employee` `origin/main` advanced to PR #25:

- commit `a48f5b4` — `Merge pull request #25 from zeroemployeeorg/cursor/go-unit1-substrate`;
- Go files now include `go.mod`, `cmd/zeo/main.go`, `internal/service/*`, `internal/store/*`,
  `contracts/*` and launchd-specific service tests;
- `Makefile` now defines `make verify` as Python plus Go, with `verify-go`, `build-go` and
  `go-unit1-gate-macos`;
- `docs/decisions/go-unit1-substrate.md` says Unit 1 deliberately does not parse or mutate a
  corpus and carries semantic compatibility to Unit 2;
- `docs/rulings/go-organizational-coordinator.md` authorizes a resident Go coordinator for the
  Go product line while explicitly preserving Python foreground behavior; and
- `.release/go-unit1-substrate.md` labels the Go work as an isolated Go 1.27 product tree while
  Python `zeo` remains canonical during the dual-run period.

## Recommended boundary

Adopt Approach B.

The Go substrate is landed experimental infrastructure. Python 0.10.x remains the canonical
product and user-facing CLI until a later explicit ruling changes that fact.

Binding invariants:

1. no product-facing replacement before behavioral parity against real Python 0.10 corpora;
2. every migration unit must state which Python behavior it claims to preserve, compare or
   intentionally not implement;
3. dual-run comparison, release gates, documentation migration, rollback and state compatibility
   must be proven before any operator-facing switch;
4. Go documentation must not imply that `bin/zeo` has replaced installed Python `zeo`;
5. Go must not silently acquire provisioning-bundle work assigned by RULING-378 to Python
   `zeo seat launch`;
6. RULING-378 remains the implementation target for provisioning bundles unless a later ruling
   explicitly changes it;
7. any Go service state must be compatible with, or safely isolated from, current Python `.zeo`
   state;
8. rollback must be executable: an operator can return to Python-only behavior without state
   corruption; and
9. any switch from Python-canonical to Go-canonical requires a separate explicit Sparring ruling
   and PR review.

## Required proof before a switch ruling

The switch ruling request must carry, at minimum:

1. a real-corpus behavioral parity matrix against Python 0.10.x;
2. dual-run comparison output for board, triage, relay/session state and provisioning launch
   surfaces;
3. release gates that run both Python and Go without hiding either failure class;
4. documentation proving beginner and ultra-beginner commands still point to the canonical
   product;
5. state migration or state isolation proof for `.zeo` records, receipts, relay registries and
   session files;
6. rollback proof from Go-enabled state to Python-only operation;
7. packaging proof that Python wheels/sdists do not accidentally ship Go internals unless
   intentionally authorized;
8. install/upgrade proof for macOS service lifecycle where Go coordinator behavior is in scope;
9. failure-mode proof for interrupted Go coordinator operations; and
10. explicit non-goals for any Python feature not yet in Go.

## Coordination with provisioning bundles

RULING-378 assigns the first provisioning-bundle implementation target to guarded Python
`zeo seat launch`. The Go coordinator may later observe or interoperate with provisioning
receipts only after Python behavior is implemented and a separate design/ruling decides the
interop boundary.

Go must not become a detour that absorbs `.env`/runtime-file provisioning work before Python
launch provides the operator-safe path already ruled.

NOT DECIDING HERE:

This design does not approve a Python-to-Go product switch, define the Go unit roadmap, authorize
Go to own provisioning bundles, choose packaging distribution for Go binaries, or change the
Python 0.10.x release line.
