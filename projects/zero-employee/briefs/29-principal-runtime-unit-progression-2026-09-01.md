---
genre: principal-disposition
project: zero-employee
scope: program:zeo-runtime; unit progression; Console dependency gates
document_id: "29"
created: 2026-09-01
updated: 2026-09-01
status: ACTIVE
priority: P0
authority: "Principal correction of the live unit ledger, release gates, and next packet order from current provider and repository bytes."
requested_by: "Operator direction 2026-09-01: continue moving forward on the various units"
org_base: b6bbee8d241247877b0a2e9331ebd3c1135e23c0
work_repo_main: ec60ae0250f1253d69e17356f669ee90081ea74c
unit2d_ii_held_head: b0473a9dcd92f79369a9c9d59ccb5c6735c0bfdc
unit2d_ii_merge_commit: ec60ae0250f1253d69e17356f669ee90081ea74c
rim0_ruling_merge: befa98d16d58c345b6ca57cb369f6c64bea8379f
rim0_planning_head: 0f0b241831f5cf41b7819ae2874970080063d115
correlation_id: corr_zeo_runtime_unit_progression
---

# Principal runtime-unit progression — corrected frontier and next releases

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** `ACTIVE`

## 0. Outcome

The runtime-unit report relayed by the Operator contains one material stale-state error and
one resulting stale fork:

- PR #36 is not open. The Operator merged it at
  `ec60ae0250f1253d69e17356f669ee90081ea74c` on 2026-09-01T02:23:24Z.
- SF1 is no longer awaiting a close-or-fold choice. Principal chose carry-forward after the
  merge: partial substrate integrated; standalone continuation superseded by RIM0.

The integrated code remains incomplete and PF1 remains live. That does not turn the merge
back into an open PR; it makes the unfinished obligations the RIM0 ledger.

RULING-416 and the first RIM0 SOW landed through org PR #257 at merge
`befa98d16d58c345b6ca57cb369f6c64bea8379f`. G0B is therefore filed and closed. No
work-repository lease is released because the landed RIM0 path request cannot implement its
own identity-migration probes as written.

The progression order is now explicit:

```text
Watchdog T0 + Org-chart Stage A      org-only P0 bootstrap
                ↓
RIM0 / carried Unit 2D-II           PF1 + 20 probes + identity cutover
                ↓
Unit 2D-III                         native messages, handover, resume
                ↓
Unit 2D-IV                          reconciliation and stranded-risk
                ↓
UNIT 2D CLOSED                      complete Unit 2 gate
                ↓
Unit 3 → Unit 4 → Unit 5 → Units 6/7 → Unit 8 → Unit 9 → Unit 10 → Unit 11
```

Console has a separate branch after RIM0/G1: seat Console Sparring, then Console Master;
execute M0; then C0 and R0 may begin on disjoint leases. Console does not imply Unit 2D-III
or 2D-IV closed.

## 1. Corrected unit ledger

| Unit | Current state | Exact meaning |
|---|---|---|
| Unit 1 | `LANDED` | Service/launchd foundation and gates exist on runtime main. |
| Unit 2D-I | `LANDED` | Project/seat binding substrate from PR #35 is integrated, but still single-project/four-seat shaped. |
| Unit 2D-II | `PARTIAL-INTEGRATED; CONTINUATION-SUPERSEDED-BY-RIM0` | PR #36 merged; 10/20 probes landed; PF1 and ten obligations remain. Not HELD at an open PR, not CLOSED. |
| RIM0 | `CHARTER-LANDED; LEASE-REFUSED-PENDING-REV2` | RULING-416 and SOW-01 landed; mutation not released because path scope is incomplete. |
| Unit 2D-III | `NOT-STARTED; BLOCKED-ON-RIM0` | Native messages, handover and resume begin only after carried 2D-II obligations close. |
| Unit 2D-IV | `NOT-STARTED; BLOCKED-ON-2D-III` | Reconciliation and stranded-risk follow native continuity. |
| Unit 3 | `NOT-STARTED; BLOCKED-ON-UNIT-2-CLOSED` | Design exists; implementation cannot skip 2D-III/IV. |
| Units 4–11 | `NOT-STARTED; DESIGNED` | Their reviewed design bytes remain inputs, not implementation credit. |

Watchdog T0 is transitional Unit 4/5-compatible bootstrap work, not Unit 5 closure. It is
org-only and deliberately does not alter this runtime-unit accounting.

## 2. Why RIM0 SOW-01 cannot be released

The landed SOW requests fourteen paths: the inherited Unit 2D-II work-packet surface plus a
new release fragment. Its probes 18–20 require behavior in a different substrate:

- probe 18: exclusive ACTIVE occupancy on
  `(organization_id, project_id, seat_kind)`;
- probe 19: old epoch refuses after atomic replacement;
- probe 20: atomic project-ID cutover with neither dual authority nor authority vacuum.

At runtime main, those behaviors live or must be introduced through the Unit 2D-I identity
surface:

```text
internal/organization/organization.go
internal/organization/organization_test.go
contracts/organization_project.schema.json
contracts/fixtures/organization-project-v1.json
```

`organization.go` currently contains one `Project`, exactly four canonical seats, no
Repository object, no organization/project-qualified lease key and no epoch field. The
project schema likewise requires one `project_id` and exactly four seats. None of those four
paths appears in the requested lease.

The identity migration also needs explicit receipt/schema representation. If Master adds new
repository, seat-lease, alias or migration-receipt contracts, every new schema, fixture,
command adapter, generator and release path must be named in the lease before mutation.
“Probe listed in the SOW” is not write authority over an undeclared file.

Therefore release is refused without prejudice. The design is accepted; the concrete lease
must be revised.

## 3. Required RIM0 Rev 2

Master files a new append-only SOW revision; it does not rewrite SOW-01. Rev 2 must:

1. cite SOW-01 and state that it corrects an under-scoped path lease;
2. bind current runtime main with
   `ec60ae0250f1253d69e17356f669ee90081ea74c` proven as an ancestor;
3. retain the one-to-one twenty-probe ledger and fixed PF1-first phase order;
4. add the four existing identity-substrate paths above;
5. declare every proposed new Repository, SeatLease, compatibility-alias and
   ProjectIdentityMigrationReceipt schema/fixture/implementation path;
6. show the expanded lease remains disjoint from Watchdog T0's org-only lease;
7. state the atomic journal cutoff and fresh runtime occupancy-claim evidence;
8. keep tree relocation, Console implementation, 2D-III and later units out of scope;
9. carry a resting status while awaiting release; and
10. receive exact-head Sparring preflight before Principal release.

Sparring also audits landed RULING-416 at exact bytes for H2's triple/epoch correction and
the adopted H3/H6/H7 caveats. PR #257 merged without a GitHub review object; merge is not the
missing independent verdict.

## 4. Immediate parallel planning, serialized mutation

One Master seat may file planning artifacts for both lanes, but it may not interleave two
mutating packets or clocks.

### Lane A — P0 Watchdog T0 plus Org-chart Stage A

Master zem3 files the consolidated org-only SOW requested by Principal messages
`msg_f9f7362c-ea43-44e8-a420-f824df96610e` and
`msg_dafa39c9-ddcb-4ddd-89a1-0d09560a791c`, including probes 1–50. Sparring preflights the
exact lease. Principal releases this lane first.

### Lane B — RIM0 correction

Master files RIM0 SOW Rev 2 as planning only. Sparring preflights its exact expanded lease
and ledger. Principal does not release RIM0 mutation while Watchdog T0 owns an active clock,
even though the repositories are disjoint; one occupied Master is not two executor instances.

After Watchdog T0 exact-head acceptance and integration, Principal either releases RIM0 to
zem3 or orders a governed handover/re-seat. No implicit continuation follows from SOW filing.

## 5. RIM0 execution phases after release

RIM0 retains four checkpoint phases:

1. **PF1 and inherited proof:** reproduce probes 1–10; cure mixed-offset, equal-instant and
   invalid-time cases; a red inherited probe stops the packet.
2. **Unit 2D-II completion:** provider-death recovery, re-seat continuity, layered status and
   the complete evidence map; finish the twenty-probe ledger.
3. **Identity substrate:** Repository/Project split, active-seat exclusivity on the triple,
   monotonic epoch fence and read-only historical alias.
4. **Atomic G1 cutover:** exact journal cutoff, no dual-authority interval, no
   authority-vacuum interval, legacy write refusal and fresh zeo-runtime seat claims.

Review-ready requires `make verify`, every behavioral probe, exact-head Sparring verdict and
Operator acceptance of the identity cutoff. The Operator is a judgment endpoint for the
cutoff, not a poller, scheduler or relay.

## 6. What opens after RIM0

RIM0 acceptance closes the carried Unit 2D-II and G1. It then permits two separately
controlled progressions:

### Runtime progression

1. refresh and charter Unit 2D-III against the actual RIM0 head;
2. implement native message delivery, handover and resume;
3. exact-head acceptance and integration;
4. charter Unit 2D-IV against the 2D-III head;
5. implement reconciliation and stranded-risk;
6. close the complete Unit 2D gate;
7. only then charter Unit 3 implementation.

Design/recon for 2D-III may be refreshed before RIM0 closes, but no mutation lease or clock
starts early.

### Console progression

1. G2: Operator seats `Sparring (zeo-console)` first and `Master (zeo-console)` second for
   orientation without a worktree;
2. M0: additive monorepo topology and real gates;
3. C0 and R0 may run concurrently on disjoint leases;
4. R0's protocol kernel includes the canonical future `SeatPresence` projection;
5. C1 waits for both C0 and R0.

The Console path does not create a shortcut around runtime authority or Unit 2D closure.

## 7. Downstream unit release law

For Units 3–11, design existence is not release. Each unit receives:

- refreshed ground at the exact predecessor integration head;
- one Master SOW and concrete lease;
- Sparring preflight on scope, refusals and dependencies;
- Principal mutation release;
- one declared clock and checkpoint policy;
- full behavioral gate and exact-head review;
- governed integration and post-merge proof;
- Principal closure that names which downstream gate opened.

No unit receives speculative scaffolding merely to appear concurrent. Work that can proceed
early is documentation, threat-model refresh, fixture design and dependency review; it cannot
claim implementation.

## 8. Required next actions

### Master zem3

1. File the consolidated Watchdog T0/Org-chart Stage A SOW and lease.
2. File RIM0 SOW Rev 2 correcting the under-scoped identity lease.
3. Declare no mutation or clock in either lane.

### Sparring zes3

1. Correct the unit-status projection: PR #36 is merged and SF1 disposed.
2. Audit RULING-416 and RIM0 Rev 2 at exact bytes.
3. Preflight the Watchdog T0 consolidated SOW and its probes 1–50.

### Principal zep3

1. Release Watchdog T0 first after preflight.
2. Hold RIM0 until T0 rests and the expanded RIM0 lease passes preflight.
3. After RIM0 acceptance, charter 2D-III; do not jump to Unit 3.

### Operator

No immediate action. Operator acceptance is later required at the G1 identity cutoff and
Console G2 seating, not for routine planning, polling or heartbeat.

## 9. Non-effects

This disposition does not:

- reopen PR #36;
- revive the SF1 close-or-fold decision;
- release RIM0's current incomplete lease;
- call Unit 2D-II or complete Unit 2 closed;
- allow Unit 3 to skip 2D-III/IV;
- arm two Master clocks;
- authorize Console seating before G1; or
- convert designed Units 3–11 into implementation credit.

The next durable artifacts are two Master planning filings and two exact-head Sparring
preflights. The first mutation release is Watchdog T0.
