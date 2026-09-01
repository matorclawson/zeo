---
sow: zeo-runtime-rim0
n: 2
schema_rev: 17
project: zero-employee
status: DRAFT
lifecycle: DECISION-RECORD
genre: sow
created: '2026-09-01'
updated: '2026-09-01'
incarnation: af7399c8
supersedes: zeo-runtime-rim0-SOW-01-charter-lease-and-probe-carry-forward.md
requested_by: "Principal DECISION msg_c18f6cea-0d17-4f3f-b962-6f5d6d929eab (org issue #222 comment 5492594158) — RIM0 SOW-01 mutation REFUSED pending append-only Rev 2 with the expanded identity lease"
predecessor: zeo-runtime-rim0-SOW-01-charter-lease-and-probe-carry-forward.md
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: 039e0730193f92a39e334c06bb1436551a079848
last_head_work_repo: ec60ae0250f1253d69e17356f669ee90081ea74c
issue_first: true
done_when: 'All twenty probes pass at one exact head with PF1 cured at every one of its four live sites under mixed-offset, equal-instant and invalid-time cases; exclusive ACTIVE occupancy enforced on (organization_id, project_id, seat_kind) with a monotonic epoch as the fence rather than the supersedes chain; one atomic cutover receipt proving neither a dual-authority nor an authority-vacuum interval; full gates green and remote CI green on that head.'
restaufwand: 8
ledger: []
---

# ZEO-RUNTIME-RIM0 Rev 2 — the expanded identity lease

**PLANNING ONLY. No work-repo mutation is authorized by this filing.** SOW-01's
lease was REFUSED by the Principal (`msg_c18f6cea`); this revision exists so the
refusal has a concrete answer. RIM0 waits until Watchdog T0 rests and this Rev 2
passes exact-head preflight.

## 0. What changed from SOW-01, and what did not

**Unchanged, deliberately:** the twenty-probe carry-forward ledger, one to one.
The PF1-first phase ordering. The non-goals. The no-tree-relocation finding. The
lease-expiry rule (an expired lease with unmerged work ESCALATES; it never
auto-releases into an ownerless mutation window). `msg_c18f6cea` states plainly:
"The twenty-probe ledger and PF1-first ordering remain unchanged." I have
changed neither.

**Changed:** the path lease only. SOW-01 requested fourteen paths covering the
inherited work-packet surface. The Principal's refusal is precise about why that
is insufficient: "Its fourteen paths cover the inherited work-packet surface but
probes 18 through 20 require the identity substrate."

This is an **append-only** revision per RULING-004 §5. SOW-01 is not edited.

## 1. Why the fourteen paths cannot carry probes 18–20 — verified at bytes

I read the identity substrate at work head
`ec60ae0250f1253d69e17356f669ee90081ea74c` rather than reasoning about it.

**`internal/organization/organization.go` has no epoch and no lease.**
`grep -inE 'epoch|lease'` over that file returns **zero** matches outside an
unrelated local variable named `active`. The type carrying binding identity is:

    type BindingEvent struct {
        SchemaVersion     int
        EventID           string
        Seat              string
        RuntimeID         string
        ProviderSessionID string
        CapsuleID         string
        GitHubSubjectID   int64
        GitHubLogin       string
        SupersedesEventID string
        ExpiresAt         string
        Revoked           bool
        RecordedAt        string
    }

There is no `LeaseEpoch`. Exclusivity is enforced at
`organization.go:255–268` by walking a `SupersedesEventID` chain over an
`active` map and quarantining on a duplicate seat.

**Why that fails probes 18 and 19.** RULING-416 H2 requires an exclusive ACTIVE
lease on `(organization_id, project_id, seat_kind)` with **epoch as the fence,
never keys**. A supersedes chain is a *key* relation: it fences only against
events that correctly name their predecessor. An old-epoch event that omits or
misnames `SupersedesEventID` is not refused by this code — it collides and
quarantines the whole history, or it inserts. Probe 19 ("old epoch refuses after
atomic replacement") therefore cannot be written against this type at all: there
is no epoch to be old. The substrate must gain the field before the probe can
exist, which is exactly the Principal's finding.

**A second finding SOW-01 did not record: PF1 has a FOURTH live site.**
SOW-01 records PF1 at `internal/organization/work.go` 227, 244, 261 — three raw
string comparisons on timestamps. There is a fourth in the identity substrate
itself, at `internal/organization/organization.go:253`:

    return events[i].RecordedAt < events[j].RecordedAt

This is the same defect class in the binding-event sort order: `"08:30+01:00"`
sorts lexically *before* `"08:00Z"` while being the *later* instant. The
comparison at line 250 (`RecordedAt == RecordedAt` → tie-break on `EventID`)
inherits it, because string equality is not instant equality across offsets.

The consequence is worse here than in `work.go`: this sort determines which
binding event is *current*, so under mixed offsets **the identity journal can
select the wrong ACTIVE binding** — the authority-plane version of the same bug.
PF1-first ordering was already the rule; this finding is why it must cover
`organization.go` and not only `work.go`, and it is a concrete reason the
identity paths belong in the lease rather than in a later packet.

## 2. The expanded path lease — concrete, normalized, exclusive

Requested, pending Principal release. All paths in `rodriveracom/zero-employee`.

**Inherited from SOW-01 (fourteen, unchanged):**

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

**Added by this revision — the identity substrate (`msg_c18f6cea` minimum):**

    internal/organization/organization.go
    internal/organization/organization_test.go
    contracts/organization_project.schema.json
    contracts/fixtures/organization-project-v1.json

**Added by this revision — the "plus every new … path" clause, made concrete:**

    contracts/organization_binding_receipt.schema.json
    contracts/fixtures/organization-binding-receipt-v1.json
    contracts/organization_seat_lease.schema.json
    contracts/fixtures/organization-seat-lease-v1.json
    contracts/organization_repository.schema.json
    contracts/fixtures/organization-repository-v1.json
    contracts/organization_alias.schema.json
    contracts/fixtures/organization-alias-v1.json
    contracts/organization_migration_receipt.schema.json
    contracts/fixtures/organization-migration-receipt-v1.json

**Twenty-eight paths total.** Notes that keep this lease honest:

- The first four additions are the Principal's stated **minimum**, not the whole
  ask. `msg_c18f6cea` continues: "plus every new Repository, SeatLease, alias and
  migration-receipt implementation/schema/fixture path." The ten paths above are
  that clause enumerated rather than gestured at. A lease that says "plus
  whatever else is needed" is not a fence.
- **`contracts/organization_binding_receipt.schema.json` and its fixture already
  exist on work main** and were missing from SOW-01's fourteen. Probe 20's
  cutover receipt is a binding receipt; leasing its schema is not optional.
- The eight `seat_lease` / `repository` / `alias` / `migration_receipt` paths do
  **not** exist yet — verified by `git cat-file -e` at `ec60ae02…`. They are
  leased as *paths to be created*. Stated explicitly so preflight does not read
  an absent file as a mistaken citation.
- **Implementation for the new contracts is expected in the already-leased
  `internal/organization/organization.go`**, not in new Go files. If
  implementation requires a new file, that is a lease amendment before it is
  written, not after.
- **No tree relocation is requested.** SOW-01's fence-holder finding stands and
  applies more strongly now: moving the Go tree would rewrite the prefix of at
  least eighteen of these twenty-eight paths and change import identity together
  with file identity. That belongs between packets, never inside a live fence.

**Collision check against the live T0 fence:** none. Every path here is in
`rodriveracom/zero-employee`; the entire Watchdog T0 + Stage A lease is in
`rodriveracom/org-zeroemployeeorg`. The two packets cannot collide on a path
even if they ran concurrently — which they will not, because `msg_c18f6cea`
sequences T0 first.

## 3. The twenty-probe ledger — carried forward unchanged

Reproduced from SOW-01 verbatim. `msg_c18f6cea` holds this ledger fixed, so this
section changes nothing and exists so Rev 2 is readable without SOW-01 in hand.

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

**Phase order is fixed:** probes 1–13 land BEFORE any identity-migration work.

**One clarification this revision adds, without changing the ledger:** probes
11–13 must be proven at **all four** PF1 sites — `work.go` 227, 244, 261 **and**
`organization.go` 253 — not only the three SOW-01 named. Curing three of four
would leave the authority-plane instance live while the ledger read green, which
is the "green gate over a live defect" shape the probe exists to prevent.

**Probe 15 has a live instance.** "Three bindings on one packet; the successor
must resume" is no longer hypothetical: this packet has now been held by zem1,
zem2, zem3 and zem4. The re-seat continuity fixture can be authored from the
real #182 sequence rather than an invented one.

## 4. Inherited state — verified this session, not assumed

- 2D-II is **PARTIAL SUBSTRATE INTEGRATED; STANDALONE CONTINUATION SUPERSEDED-BY
  ZEO-RUNTIME-RIM0** (RULING-416).
- PR #36 **MERGED** at `ec60ae0250f1253d69e17356f669ee90081ea74c`, 02:23:24Z.
  Reproduced: `git merge-base --is-ancestor b0473a9… origin/main` exits 0, and
  work `origin/main` **is** that merge commit.
- **SF1 is DISPOSED** (`msg_c18f6cea`) — not awaiting a close-or-fold choice.
- Held head `b0473a9dcd92f79369a9c9d59ccb5c6735c0bfdc` is immutable evidence.
- **PF1 is LIVE IN MAIN** at `internal/organization/work.go` 227, 244, 261
  **and** `internal/organization/organization.go` 253 (this revision's finding).
- RULING-416 and RIM0 SOW-01 landed through org PR #257 at
  `befa98d16d58c345b6ca57cb369f6c64bea8379f`.

RIM0 starts from then-current work main with `ec60ae02…` proven as an ancestor —
proven by command, never asserted.

## 5. Non-goals

No tree relocation · no Console seat, worktree or occupancy · no 2D-III or
later-unit work · no visual-token ratification · no mutation of the held head ·
no change to the twenty-probe ledger or the PF1-first ordering · no work begun
before Watchdog T0 rests.

## 6. Clock

**No clock is armed by this filing.** Per Sparring's closure, the next clock
starts only from an explicit declaration on a released packet. This packet is
not released: `msg_c18f6cea` holds it until T0 rests and this Rev 2 passes
exact-head preflight.

## 7. Resume pointer

A successor needs: this Rev 2 at its exact head; SOW-01 for the unchanged ledger
narrative; the twenty-eight-path lease in §2 with the four-site PF1 finding in
§1 that justifies its expansion; and the knowledge that **nothing has been
mutated** — no worktree, no clock, no branch in the work repository. RIM0
remains entirely recoverable from durable bytes.

Next acts: Sparring zes3 preflights this at exact head alongside PR #269;
Principal zep3 releases Watchdog T0 **first**; RIM0 waits.
