---
sow: zeo-runtime-rim0
n: 1
schema_rev: 17
project: zero-employee
status: DRAFT
lifecycle: DECISION-RECORD
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: "operator directive 2026-09-01 relayed as Principal DECISION msg_25d8b321-4d58-4c83-9a97-78fe233c23ae; holdings filed as RULING-416"
done_when: 'All twenty probes pass at one exact head with PF1 cured under mixed-offset, equal-instant and invalid-time cases; exclusive ACTIVE occupancy enforced on (organization_id, project_id, seat_kind) with epoch as fence; one atomic cutover receipt proving neither a dual-authority nor an authority-vacuum interval; full gates green and remote CI green on that head.'
restaufwand: 8
---

# ZEO-RUNTIME-RIM0 — charter, path lease, and the twenty-probe carry-forward

**PLANNING ONLY. No work-repo mutation is authorized by this filing.** The
Principal must explicitly release the lease first (msg_25d8b321). This SOW
exists so that release has something concrete to grant.

## Inherited state — verified, not assumed

- 2D-II is **PARTIAL SUBSTRATE INTEGRATED; STANDALONE CONTINUATION SUPERSEDED-BY
  ZEO-RUNTIME-RIM0** (RULING-416).
- PR #36 **MERGED** at `ec60ae0250f1253d69e17356f669ee90081ea74c`, 02:23:24Z.
  Verified: `ee4a8d4a…` is an ancestor of `origin/main`.
- Held head `b0473a9dcd92f79369a9c9d59ccb5c6735c0bfdc` is immutable evidence.
- **PF1 is LIVE IN MAIN** at `internal/organization/work.go` 227, 244, 261.

RIM0 starts from then-current main with `ec60ae02…` proven as an ancestor —
proven by command, never asserted.

## The twenty-probe carry-forward ledger, one to one

**INHERITED — 10 landed, to be REPRODUCED at RIM0's head (not re-credited on trust):**

| # | Probe | Mutation-tested |
|---|---|---|
| 1 | lifecycle exit-0 across six verbs | — |
| 2 | refusal exits 2 AND still writes its receipt | — |
| 3 | internal failure exits 1 with stdout EMPTY | yes |
| 4 | no-concurrent-ownership (second session refused) | — |
| 5 | recorded-over-claimed (work-status) | yes |
| 6 | projection rebuild deterministic after deletion | yes |
| 7 | BLOCKED interval reported uncharged | yes |
| 8 | recorded-over-claimed (occupancy clock) | yes |
| 9 | duplicate idempotent / conflict quarantined, original survives | yes |
| 10 | crash-after-append converges, and convergence is stable | yes |

**OUTSTANDING — 10, none started:**

| # | Probe | Why it exists |
|---|---|---|
| 11 | **PF1 mixed-offset** | `08:30+01:00` vs `08:00Z` — string order picks the older event |
| 12 | **PF1 equal-instant** | same instant, different offsets — must tie deterministically |
| 13 | **PF1 invalid-time** | unparseable `recorded_at` refuses; never silently sorts |
| 14 | provider-death recoverability | this packet died twice this way |
| 15 | re-seat continuity | three bindings on one packet; the successor must resume |
| 16 | duplicate/conflict quarantine at the SEAT layer | probe 9 is the event layer |
| 17 | layered status | packet/session/attempt/occupancy agree or refuse |
| 18 | **exclusive ACTIVE lease on the triple** | RULING-416 H2 |
| 19 | **old epoch refuses after atomic replacement** | RULING-416 H2 — epoch fences, never keys |
| 20 | **cutover receipt: no dual-authority AND no authority-vacuum** | RULING-416 H3 caveat 1 |

**Phase order is fixed:** probes 1–13 (reproduce ten, cure PF1) land BEFORE any
identity-migration work. A migration on top of a known-wrong time selector would
carry the defect into the new identity and make it harder to see.

## Path lease — concrete, normalized, exclusive

Requested, pending Principal release:

    internal/organization/work.go
    internal/organization/work_test.go
    cmd/zeo/organization.go
    cmd/zeo/organization_test.go
    contracts/organization_work_packet.schema.json
    contracts/organization_delivery_session.schema.json
    contracts/organization_attempt.schema.json
    contracts/organization_occupancy_event.schema.json
    contracts/fixtures/organization-work-packet-v1.json
    contracts/fixtures/organization-delivery-session-v1.json
    contracts/fixtures/organization-attempt-v1.json
    contracts/fixtures/organization-occupancy-event-v1.json
    contracts/contracts_test.go
    .release/go-unit2d-runtime-identity-migration.md

Thirteen inherited paths plus one new release fragment. **No tree relocation is
requested.** Per this seat's fence-holder finding, moving the Go tree rewrites
the prefix of at least eleven of these and changes import identity together with
file identity — that belongs between packets, never inside a live fence.

**Lease expiry (RULING-416, H7 caveat): an expired lease with unmerged work
ESCALATES. It never auto-releases into an ownerless mutation window.**

## Non-goals

No tree relocation · no Console seat, worktree or occupancy · no 2D-III or
later-unit work · no visual-token ratification · no mutation of the held head.

## Clock

No clock is armed by this filing. Per Sparring's closure, the next clock starts
only from an explicit declaration on a released packet.
