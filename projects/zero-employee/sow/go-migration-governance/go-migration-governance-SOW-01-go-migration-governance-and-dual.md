---
sow: go-migration-governance
n: 1
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: ESCALATION
created: '2026-08-25'
updated: '2026-08-25'
genre: sow
done_when: 'Sparring reviews or adopts the Go migration governance boundary, and future Zero Employee Go work can cite a durable rule that Python 0.10.x remains canonical until parity, dual-run comparison, release gates, docs migration, rollback and state compatibility are proven.'
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/zero-employee
requested_by: operator:Rod
---

# SOW-01: Go migration governance and dual run boundary

## Problem

`zeroemployeeorg/zero-employee` has landed Go Unit 1 on `origin/main` through PR #25. The work is
substantial: a Go module, coordinator substrate, launchd integration, local API contracts, store
and recovery tests now exist beside the Python package.

That does not mean Go is the product replacement. The landed Go docs themselves say Python 0.10.0
keeps the installed `zeo` entry point, Go builds to `bin/zeo`, Unit 1 does not parse or mutate
real corpora, and semantic compatibility against Python is deferred.

Without a durable governance record, future agents can misread the presence of Go as permission
to move user-facing behavior, docs, release gates or RULING-378 provisioning work into an
incomplete substrate.

## Desired invariant

Go may progress unit-by-unit, but Python 0.10.x remains the canonical product until a separate
explicit ruling authorizes a switch. No product-facing replacement happens before behavioral
parity against real Python corpora, dual-run comparison, release gates, documentation migration,
rollback and state compatibility are proven.

Go must not silently acquire provisioning-bundle work that RULING-378 assigns first to Python
`zeo seat launch`.

## Approach

File and route the design:

`projects/zero-employee/design/go-migration-governance-DESIGN-01-dual-run-boundary.md`

The design recommends a dual-run boundary:

- Python `zeo` remains canonical and user-facing.
- Go is a landed experimental substrate.
- Go docs must not imply replacement before a switch ruling.
- Any switch needs Sparring ruling plus PR review.
- Provisioning bundles remain targeted at Python guarded launch per RULING-378.

## Done when

Sparring reviews or adopts the design boundary. A successor Go implementation or release stream
can cite this SOW/design before changing CLI, docs, release gates, state files or provisioning
ownership.
