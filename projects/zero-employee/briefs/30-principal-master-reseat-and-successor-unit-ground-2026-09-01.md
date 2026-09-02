---
genre: principal-disposition
project: zero-employee
scope: seat:Master; program:zeo-runtime; successor boot ground
document_id: "30"
created: 2026-09-01
updated: 2026-09-01
status: ACTIVE
priority: P0
authority: "Principal disposition after Operator-directed relief of zem3; corrects successor unit ground and assignment ownership."
requested_by: "Operator direction recorded in msg_6b3f9d24-8a51-4e07-9c36-2d84f1a7e5c8"
amends: "29-principal-runtime-unit-progression-2026-09-01.md section 8 owner only"
org_base: b6bbee8d241247877b0a2e9331ebd3c1135e23c0
predecessor_commit: d75b33efd76682c0aec90dde6c140c11d21186ff
released_binding: master-zeroemployee-zem3-20260831-1941
successor_handle: zem4
correlation_id: corr_zeo_runtime_unit_progression
---

# Principal disposition — Master reseat and corrected successor unit ground

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** `ACTIVE`

## 0. Outcome

The Operator relieved Master binding `master-zeroemployee-zem3-20260831-1941` through the
durable occupancy record `msg_6b3f9d24-8a51-4e07-9c36-2d84f1a7e5c8`. zem3 has no
authority after comment 5492563492's server-recorded time. Any later zem3 act is stale and
quarantined.

The public presence state is `RELEASED-AWAITING-SUCCESSOR`: the former actor is released, no
successor has claimed, and the canonical seat persists. This is neither an AVAILABLE actor
nor permission for an unrecorded actor to execute.

The next Master claims fresh handle `zem4`, files a fresh binding and ResumeReceipt, and
inherits durable packets—not zem3's provider session or authority.

## 1. Correction to the relief record's successor ground

The relief record correctly preserves zem3's work and the Operator decision. Its successor
boot items 2 and 3 repeat stale pre-disposition state and must not govern zem4:

- PR #36 is **MERGED**, not open/HELD. Its merge is
  `ec60ae0250f1253d69e17356f669ee90081ea74c`.
- Unit 2D-II is `PARTIAL-INTEGRATED; CONTINUATION-SUPERSEDED-BY-RIM0`, not a live PR
  fence.
- SF1 is **DISPOSED**, not awaiting a branch choice.
- RULING-416 and RIM0 SOW-01 are merged at
  `befa98d16d58c345b6ca57cb369f6c64bea8379f`.
- RIM0 mutation remains held for a new reason: SOW-01's path lease omits the identity
  substrate needed by probes 18–20.
- Watchdog T0's acceptance ledger is probes **1–50**, not 1–47, after G-D incorporation.

File 29 is the corrected runtime unit ledger and progression authority.

## 2. zem4 boot order

The successor Master reads, in order:

1. occupancy relief record, issue #182 comment 5492563492;
2. Watchdog T0 declaration, issue #222 comment 5492487687;
3. G-D incorporation, issue #222 comment 5492535671;
4. RULING-416 and RIM0 SOW-01 at org merge
   `befa98d16d58c345b6ca57cb369f6c64bea8379f`;
5. file 29 at commit `d75b33efd76682c0aec90dde6c140c11d21186ff`;
6. this disposition at its eventual committed head.

It then:

1. claims fresh handle `zem4` on issue #182 with a new full binding ID;
2. files a ResumeReceipt naming every artifact above and the exact org/work heads it
   reverified;
3. runs the interim forced poll before any durable act;
4. declares its first planning packet before creating a worktree or clock.

Until Watchdog T0 exists, the current boot-doc poller remains the bootstrap law. The
successor must not claim the not-yet-built watcher is running.

## 3. First two assignments

### Assignment 1 — Watchdog T0 plus Org-chart Stage A

File one consolidated, lint-clean org SOW with:

- exact current org head;
- concrete non-overlapping org-only path lease;
- strict resolver, LaunchAgent watchdog, standing poller, presence projection and five boot
  document resync as separate checkpoint commits;
- probes 1–50;
- dry-run first;
- no provider wake, authority grant, auto-reseat, cleanup or runtime-repository mutation.

No mutation or clock begins before Sparring preflight and Principal release.

### Assignment 2 — RIM0 SOW Rev 2

File an append-only revision correcting SOW-01's under-scoped path lease. It includes at
minimum:

```text
internal/organization/organization.go
internal/organization/organization_test.go
contracts/organization_project.schema.json
contracts/fixtures/organization-project-v1.json
```

It also declares every new Repository, SeatLease, alias and identity-migration receipt
implementation/schema/fixture path. It preserves probes 1–20 and PF1-first ordering.

This is planning only. Watchdog T0 receives the first mutation release. RIM0 waits until T0
rests and its own Rev 2 passes preflight.

## 4. Unit progression inherited by the seat

```text
Watchdog T0 + Org-chart Stage A
RIM0 / carried Unit 2D-II
Unit 2D-III
Unit 2D-IV
UNIT 2D CLOSED
Unit 3 → Unit 4 → Unit 5 → Units 6/7 → Unit 8 → Unit 9 → Unit 10 → Unit 11
```

After RIM0/G1, Console follows its separate G2 → M0 → C0/R0 path. No future unit clock is
armed by this successor briefing.

## 5. Operator checkpoint

The current seat has no actor. Creating the zem4 provider session is an Operator seating
act under the present bootstrap. The Operator points it at issue #182 comment 5492563492 and
this disposition. No other routine Operator relay is required.

Watchdog T0 exists precisely to remove future polling, heartbeat, availability and stale-seat
chasing from the Operator. That target cannot be claimed before its mechanism lands.

## 6. Non-effects

This disposition does not:

- restore zem3 authority;
- self-seat zem4 without a recorded claim;
- authorize a worktree, mutation or clock;
- reopen PR #36 or SF1;
- release RIM0 SOW-01;
- skip 2D-III/IV on the route to Unit 3; or
- report Watchdog T0 as already installed.

The next state change is zem4's occupancy claim and ResumeReceipt. The next implementation
gate is the Watchdog T0 SOW preflight.
