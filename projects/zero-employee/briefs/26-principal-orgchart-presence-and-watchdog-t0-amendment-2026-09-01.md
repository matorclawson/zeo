---
genre: principal-disposition
project: zero-employee
scope: program:actor-liveness-watchdog; orgchart diagnostic presence projection; actor-arrival bootstrap
document_id: "26"
created: 2026-09-01
updated: 2026-09-01
status: ACTIVE
priority: P0
authority: "Principal execution-owner decision and additive amendment after Operator required organization-visible availability and vacancy."
amends: "25-principal-accountability-watchdog-transition-2026-09-01.md sections 2, 3, 8, 9 and 10"
requested_by: "Operator direction 2026-09-01; Sparring request msg_4c6b8a20-1e9d-4f57-b2c8-7a3f5d90e1b6"
correlation_id: corr_actor_liveness_watchdog
org_base: b7abadb5e237707a64bd776a427ba01b54874d68
executing_master_binding: master-zeroemployee-zem3-20260831-1941
predecessor_commit: 496c9452e5c4f2f0149cd814073b1545c342ff5d
predecessor_sha256: 2a807c6733295ae7f625021065487667ea019e428722d237019988b1c0cd2668
---

# Principal amendment — organization-visible seat occupancy and actor availability

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** `ACTIVE`

## 0. Outcome

File 25 adopts the complete watchdog architecture. This amendment narrows the urgent first
packet to an org-only transitional implementation, explicitly names the executing Master,
and adds the missing organization-visible presence projection.

The org chart must answer four different questions without collapsing them:

1. Does this project define the seat?
2. Is the seat vacant or occupied by a current binding?
3. If occupied, is its actor available, working, blocked, unresponsive or unknown?
4. When was liveness, accountable contact and material progress last observed?

“Actor available” and “seat vacant” are not synonyms. An AVAILABLE actor occupies its seat
and may accept a packet. A VACANT seat has no current accepted occupant. An unresponsive
actor remains the occupant until governed release or replacement; silence cannot grant the
seat to someone else.

## 1. Executing owner and lane extension

The current `Master (zero-employee)` binding
`master-zeroemployee-zem3-20260831-1941` is assigned the urgent Watchdog T0 packet.

This is an explicit extension beyond zem3's RIM0 planning lane. It is not inferred from the
existing occupancy. The extension is bounded as follows:

- zem3 may finish and preserve its already-filed RULING-416/RIM0 planning delivery at org
  PR #257;
- no RIM0 work-repository lease or mutation is released by this amendment;
- Watchdog T0 is the next execution packet after its SOW, concrete org path lease and
  Sparring preflight;
- T0 touches the org corpus only and may proceed while RIM0 work-repository mutation remains
  held;
- after T0 exact-head verdict, Principal separately decides T0 integration and the return to
  RIM0.

No new Master instance is created. One canonical seat owns one bounded packet and one clock.
zem3 must declare before starting and must not interleave undocumented RIM0 work.

## 2. T0 versus native T1

Where file 25 anticipated a work-repository implementation in the same transition, this
amendment splits the work:

### Watchdog T0 — released for chartering now

Org-only transitional bootstrap:

```text
roles/                         boot and org-chart fixed-name instructions
tools/seat-watchdog/           append-only launchd/poller/watchdog scripts and fixtures
tools/seat-registry/           diagnostic presence projection integration
.github/workflows/             narrowly scoped offline fixture gate if required
projects/zero-employee/sow/    Master SOW and evidence chain
```

T0 provides a standing LaunchAgent, durable polling cursor, deterministic liveness records,
typed StatusReceipt guidance, dry-run clock evaluation, organization-visible diagnostic
presence and boot self-verification. It performs no provider wake, auto-reseat, cleanup,
merge or work-repository mutation.

### Watchdog T1 — separately chartered later

Product/runtime packaging, native coordinator integration, Codex/Claude wake adapters and
accepted Stage-B lease/journal authority remain a separate zero-employee work-repository
packet. File 25 remains its architecture floor. T0 evidence informs T1; T0 does not claim T1.

This split incorporates Sparring's finding that the urgent bootstrap can remain off the
RIM0/2D work-repository fence.

## 3. Presence object split

The diagnostic projection consumes five conceptual objects without merging their authority:

| Object | Question answered | Transitional source |
|---|---|---|
| `SeatDefinition` | Does the seat exist and is it exclusive? | versioned desired-topology fixture |
| `ActorInstance` | Which runtime incarnation is being observed? | claim/registration evidence |
| `SeatOccupancy` | Is the seat vacant or occupied, and by which current tuple? | claim/release evidence, `LEGACY_UNLEASED` in T0 |
| `ActorAvailability` | Can the occupant accept or continue accountable work? | latest valid typed StatusReceipt |
| `ActivityClocks` | How fresh are liveness, contact and progress separately? | watcher journal plus durable evidence references |

Issue #182 remains transport and diagnostic provider evidence. T0 does not upgrade mutable
comments into an accepted journal, lease or authority plane. Every remote projection carries
`authority_class: LEGACY_UNLEASED` until Stage B replaces it with accepted events.

## 4. Controlled state vocabularies

### 4.1 Seat occupancy

```text
UNDEFINED   no SeatDefinition at the projection cutoff
VACANT      a defined seat has no current accepted/diagnostic live occupancy
OCCUPIED    exactly one current occupancy observation exists
AMBIGUOUS   multiple current observations claim one exclusive seat
UNKNOWN     provider failure or insufficient evidence prevents determination
```

In T0, `VACANT` means no live `LEGACY_UNLEASED` observation at the cutoff. It is a diagnostic
result, not permission to bind. `AMBIGUOUS` refuses exit 0 and preserves every claimant.

A timeout, missing heartbeat or `UNRESPONSIVE` incident never changes `OCCUPIED` to `VACANT`.
Only a governed release/end/replacement transition changes occupancy. This prevents a dead
watchdog or partition from silently granting an exclusive seat.

### 4.2 Actor availability

For an occupied seat:

```text
AVAILABLE       valid current receipt; no active obligation; actor may accept a packet
WORKING         valid current receipt; active bounded action or packet
WAITING         valid current receipt; external wait and next wake recorded
BLOCKED         valid current receipt; blocker owner/evidence/next wake complete
READY_TO_DELIVER valid current receipt; delivery action due
UNRESPONSIVE    response deadline missed under current tuple
UNKNOWN         no current qualifying receipt or evidence is stale/contradictory
ENDED           retained historical actor; never a current occupant
```

`AVAILABLE` is explicit accountable state, not inferred from process liveness or lack of a
packet. A runtime PONG alone yields liveness and availability `UNKNOWN`.

### 4.3 Binding health

```text
LIVE          current-epoch heartbeat within policy
STALE         heartbeat overdue but response deadline not yet disposed
UNRESPONSIVE response-or-recorded-failure threshold crossed
UNKNOWN       no trustworthy heartbeat evidence
ENDED         binding retired or replaced
```

Health describes the actor instance, not seat authority and not work completion.

## 5. No singular “last active” field

The human view may lead with a concise freshness summary, but the machine projection and
details always expose:

```text
last_runtime_heartbeat_at
last_accountable_contact_at
last_material_progress_at
last_occupancy_change_at
next_update_due_at
projection_cutoff
```

Each timestamp carries its evidence reference and source classification. Server-recorded or
coordinator-observed time governs; sender-claimed time is displayed only as advisory.

If a compact UI says “last active,” it must label which clock it means. The org chart must
never make a recent PONG look like recent progress, or an old commit make a dead process look
live.

## 6. Organization-visible row contract

The minimum human row is:

```text
Project | Seat | Occupancy | Handle | Actor availability | Binding health |
Last contact | Last progress | Active packet | Next update | Findings
```

Required examples:

```text
zero-employee | Master | OCCUPIED | zem3 | AVAILABLE | LIVE | 2m | 18m | none | on assignment | none
zero-employee | Sparring | OCCUPIED | zes3 | WORKING | LIVE | 1m | 7m | review-123 | 10:45Z | none
zeo-console | Master | VACANT | — | — | — | — | — | — | — | no current occupant
ducktyper | Sparring | AMBIGUOUS | dts2,dts3 | UNKNOWN | UNKNOWN | — | — | — | — | refusal
```

The JSON projection includes exact timestamps and refs rather than relative time only.
Relative age is presentation derived from the declared cutoff.

Minimum shape:

```json
{
  "schema_version": 1,
  "source": {
    "cutoff": "<RFC3339>",
    "digest": "sha256:<hex>",
    "authority_class": "LEGACY_UNLEASED"
  },
  "seats": [
    {
      "project_id": "zero-employee",
      "seat_kind": "Master",
      "occupancy": "OCCUPIED",
      "occupant": {
        "handle": "zem3",
        "instance_id": "master-zeroemployee-zem3-20260831-1941",
        "lease_epoch": null,
        "availability": "AVAILABLE",
        "binding_health": "LIVE"
      },
      "clocks": {
        "last_runtime_heartbeat_at": "<RFC3339|null>",
        "last_accountable_contact_at": "<RFC3339|null>",
        "last_material_progress_at": "<RFC3339|null>",
        "last_occupancy_change_at": "<RFC3339|null>",
        "next_update_due_at": "<RFC3339|null>"
      },
      "active_packet_id": null,
      "evidence_refs": [],
      "findings": []
    }
  ]
}
```

Null epoch in a legacy observation is explicit. The renderer never invents one.

## 7. Cross-host communication without heartbeat spam

The host supervisor records 30/60-second polling and liveness locally. It does not create a
GitHub comment per tick. Organization-visible transport is emitted only on a meaningful
transition or bounded accountable receipt:

- occupancy claimed, released or replaced;
- availability changes;
- a scheduled StatusReceipt is accepted;
- binding health becomes STALE, UNRESPONSIVE, LIVE-after-incident or ENDED;
- active packet or next-update commitment changes;
- a coalesced incident opens or closes.

T0 mirrors those transitions as canonical envelopes with stable IDs into the registry/status
thread consumed by the diagnostic resolver. Identical occurrence and bytes are idempotent.
Healthy unchanged liveness remains silent. This makes “who is available?” visible across
hosts without turning every heartbeat into ceremony or Git history.

The mirrored event is evidence, not authority. T0's projection can refuse and display; it
cannot grant, release or re-seat. The accepted Stage-B journal later becomes the authoritative
source without changing the row vocabulary.

## 8. T0 boot instructions

All five fixed-name boot documents receive one `SESSION LIVENESS` section that routes to one
canonical runbook. It must teach:

1. verify the standing LaunchAgent and current enrollment instead of starting a session loop;
2. if absent, the actor's idempotent ensure command installs/reconciles it without Operator
   action;
3. force a poll at boot and before clock-relevant filings;
4. heartbeat proves only runtime liveness;
5. a StatusProbe requires the typed StatusReceipt within 10 minutes after idle-safe delivery;
6. `NO_MATERIAL_CHANGE` is legitimate only with reason and next update, and is not progress;
7. `AVAILABLE` is an explicit receipt state for an occupied actor with no active obligation;
8. no heartbeat, receipt or projection grants authority;
9. failed ensure leaves the actor `BLOCKED-BOOTSTRAP` and arms no clock;
10. never ask the Operator to maintain the poller or heartbeat.

Fixed-name docs update in place with dated revision headers. Scripts remain append-only and
receive unique versioned names.

## 9. Consolidation with Org-chart Stage A

Watchdog T0 and the accepted Org-chart Stage A both require changes beneath `roles/` and
`tools/seat-registry/`. They must not run as concurrent overlapping packets.

Master has two valid options in its SOW:

1. one consolidated org-only packet with separate checkpoint commits for strict resolver,
   watchdog, presence projection and boot resync; or
2. Stage A first, then Watchdog T0 from Stage A's integrated exact head.

The recommended and released planning choice is one consolidated packet because the Operator
has made availability/vacancy part of the org-chart outcome and one resync pass avoids
contradictory boot text. Sparring may strike this consolidation only with a concrete path or
review-independence defect. It may not permit simultaneous overlapping leases.

The consolidated packet remains diagnostic-only. It does not implement Stage-B coordinator
leases, accepted membership events, authoritative vacancy or automatic takeover.

## 10. Additional acceptance probes

Add to file 25 probes 24–35:

36. Defined seat with no current occupancy renders `VACANT`; no actor fields are fabricated.
37. Occupied actor with a valid AVAILABLE receipt renders `OCCUPIED + AVAILABLE`, never
    `VACANT`.
38. Heartbeat expires; binding health becomes STALE/UNRESPONSIVE while occupancy remains
    OCCUPIED until explicit release/replacement.
39. PONG arrives without StatusReceipt; liveness advances, contact/progress do not, and
    availability remains UNKNOWN.
40. `NO_MATERIAL_CHANGE` advances contact only; progress age continues.
41. Commit/evidence advances progress but not runtime liveness.
42. Two exclusive occupants render AMBIGUOUS and exit 2; neither is selected by freshness.
43. Late old-epoch heartbeat/receipt remains historical evidence and cannot change current
    row or vacancy.
44. Cross-host meaningful transition appears once; unchanged 60-second liveness produces no
    transport spam.
45. Provider/auth failure renders UNKNOWN or AUTH_REQUIRED with cutoff/findings; never
    VACANT, AVAILABLE or healthy by default.
46. Every displayed freshness value traces to an exact evidence ref and clock class.
47. Renderer output cannot grant/release/re-seat, and downstream authority ignores it.

Probes 3, 18 and 19 from the Sparring ruling remain the minimum exact-head review floor, not
the full acceptance set.

## 11. Required next acts

### Master zem3

1. Finish no more than the current PR #257 planning delivery; do not begin RIM0 mutation.
2. File one Watchdog T0 plus Org-chart Stage A SOW with exact org head, concrete path lease,
   checkpoint sequence and probes 1–47.
3. Declare the packet before creating a worktree or clock.
4. Make no org mutation until Sparring preflight and Principal release.

### Sparring zes3

1. Review the SOW, consolidation choice, concrete lease and boot-doc diff at exact heads.
2. Attack vacancy-versus-unresponsive, AVAILABLE-versus-live, cross-host transport spam and
   the projection's inability to grant.
3. Preserve dry-run-first and probes 3, 18 and 19 as the floor.

### Principal zep3

1. Release or refuse the concrete lease after Sparring preflight.
2. Hold RIM0 work-repository mutation until the P0 sequencing decision is revisited.
3. Accept T0 only on exact-head behavioral and real LaunchAgent evidence.

### Operator

No routine action. The packet exists to remove the Operator from polling, heartbeat chasing,
presence reporting and vacancy inference.

## 12. Non-effects

This amendment does not:

- vacate a seat because its actor is stale or unresponsive;
- equate AVAILABLE with VACANT;
- treat issue comments or the projection as accepted authority;
- add work-repository scope to T0;
- release RIM0 mutation;
- start a second Master instance;
- allow heartbeat transport spam;
- infer progress from liveness;
- enable auto-reseat, cleanup, merge or authority transfer; or
- waive dry-run-first because the request is urgent.

Where file 25 and this amendment differ on T0 path scope or sequencing, this amendment
governs. File 25 remains the architecture floor for later T1.
