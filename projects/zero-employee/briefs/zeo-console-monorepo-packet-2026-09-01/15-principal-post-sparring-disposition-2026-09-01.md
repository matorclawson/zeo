---
genre: principal-disposition
project: zero-employee
scope: repository:zero-employee; projects:zeo-runtime,zeo-console
packet_id: planning_53bae14c-7f05-45a6-bfc0-667b07104b8c
document_id: "15"
created: 2026-09-01
updated: 2026-09-01
status: ACTIVE
authority: "Principal adoption and sequencing after independent Sparring review; formal rulings remain Master-authored and require their own landing receipts."
supersedes_in_part: "13-principal-grounded-disposition-2026-09-01.md H2 and section 4 sequencing only"
org_review_base: 0772cc1d38d87de11745082d1be245f9f883b17b
work_repo_original_base: 185e3dda74bbdc3bac7c99d6fcd5020883cc3454
unit2d_held_head: b0473a9dcd92f79369a9c9d59ccb5c6735c0bfdc
unit2d_merge_commit: ec60ae0250f1253d69e17356f669ee90081ea74c
sparring_verdict: msg_2a7e5f38-6c19-4d84-b3f0-9e21c7a6d5e2
---

# Principal post-Sparring disposition — corrected occupancy identity and Unit 2D carry-forward

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** `ACTIVE`

## 0. Outcome

The Principal adopts H1–H12 from file 13 subject to the binding corrections and
sequencing in this disposition. Sparring independently cosigned eleven holdings and
cosigned H2 with one amendment in
`msg_2a7e5f38-6c19-4d84-b3f0-9e21c7a6d5e2`.

The H2 amendment is adopted exactly: active occupancy is exclusive on the seat triple;
epoch is a fence, not identity. The sequencing finding SF1 is also upheld. A later
Operator integration event changes the safe implementation of Sparring's proposed option
(b), but not the finding:

- at `2026-09-01T02:21:24Z`, Sparring correctly observed Unit 2D-II as HELD at
  `b0473a9dcd92f79369a9c9d59ccb5c6735c0bfdc`;
- at `2026-09-01T02:23:24Z`, the Operator merged PR #36 as
  `ec60ae0250f1253d69e17356f669ee90081ea74c`;
- those bytes contain only the recorded 10/20 probe state and retain PF1;
- therefore Unit 2D-II is not `UNIT_2D_CLOSED`, but its landed subset cannot be called
  void as though it never integrated.

The honest state is **partial substrate integrated; standalone continuation superseded**.
Every unfulfilled Unit 2D-II obligation and PF1 transfers into the successor runtime
identity-migration packet described below. No obligation receives completion credit merely
because its partial code reached `main`.

This document closes the adversarial design round. It does not itself close G0's formal
ruling-filing subgate, release G1 code mutation, create a Console seat or start a clock.

## 1. H2 correction — exclusive occupancy triple and monotonic fence

File 13 section H2 is superseded only where it put `epoch` inside the uniqueness key.
The adopted rule is:

```text
ACTIVE occupancy exclusivity key:
  (organization_id, project_id, seat_kind)

successive-lease fence:
  epoch, monotonically increasing within that triple
```

`packet_id`, `repository_id`, branch, worktree and epoch are not dimensions that permit a
second ACTIVE occupant of the same seat. Epoch orders successive leases and makes an old
binding refuse with `LEASE_FENCE_STALE`; it never disambiguates concurrent authority.

Required behavioral refusal:

1. accept an ACTIVE lease for `(org_zeroemployee, zeo-runtime, Master)` at epoch `n`;
2. attempt a second ACTIVE lease for the same triple at epoch `n+1` without ending or
   atomically replacing the first;
3. refuse or quarantine the attempt; never project two ACTIVE Masters;
4. after an accepted atomic replacement, prove the epoch-`n` binding cannot authorize an
   effect and the epoch-`n+1` binding can.

The same probe must be parameterized over every exclusive project seat. A packet ID change
must not alter its outcome.

## 2. Incorporated Sparring caveats

The following sharpenings are adopted with the holdings they qualify:

### 2.1 Repository identity

`repo_zero_employee` remains the immutable repository identity even after the project
becomes `zeo-runtime`. Its legacy-flavored spelling is deliberate. The migration receipt
must say this so a future cleanup does not accidentally replace stable identity with the
current provider locator.

### 2.2 Atomic project-identity cutover

The `zero-employee` to `zeo-runtime` transition has neither:

- an interval in which both project IDs authorize the same effect; nor
- an interval in which neither authorizes while a packet remains live.

The accepting journal event is the cutoff. Historical aliases are read compatibility only.
The receipt identifies the last legacy-authorized event and first successor-authorized
event, and fresh seat claims bind to `zeo-runtime`; display relabeling is not authority.

### 2.3 Shared-path observation

Every `REPOSITORY_SHARED` change still names one coordinating project and every affected
compatibility reviewer. Between changes, `Steward (zeo-runtime)` is the standing observer
for root gate, CI and manifest drift because Runtime remains the semantic owner of the
repository substrate. Observation grants no mutation or merge authority. Until that Steward
binding exists in the substrate, Principal records the gap explicitly in each shared-change
packet rather than pretending an owner exists.

### 2.4 Lease expiry

An expired path lease with unmerged work escalates. It never auto-releases into a second
writer's packet. Release requires an explicit terminal receipt that records integration,
supersession, abandonment or preserved recovery state.

### 2.5 Console spike decisions

C0 compares reply-capable `WKScriptMessageHandlerWithReply` in an isolated content world
against the threat model and uses a custom URL scheme only for allow-listed resources. It
also measures the supervised bundled helper against an XPC wrapper. This comparison does
not authorize arbitrary localhost, background continuation after quit or runtime-downloaded
executable code.

## 3. SF1 disposition after the Operator merge

### 3.1 State of the old packet

PR #36 changed exactly these fourteen paths:

```text
.release/go-unit2d-work-packet-substrate.md
cmd/zeo/organization.go
cmd/zeo/organization_test.go
contracts/contracts_test.go
contracts/fixtures/organization-attempt-v1.json
contracts/fixtures/organization-delivery-session-v1.json
contracts/fixtures/organization-occupancy-event-v1.json
contracts/fixtures/organization-work-packet-v1.json
contracts/organization_attempt.schema.json
contracts/organization_delivery_session.schema.json
contracts/organization_occupancy_event.schema.json
contracts/organization_work_packet.schema.json
internal/organization/work.go
internal/organization/work_test.go
```

The accepted resume record names ten landed probes:

1. lifecycle exit 0;
2. refusal exit 2 with receipt;
3. internal failure exit 1 with no partial JSON;
4. no concurrent ownership;
5. recorded-over-claimed status;
6. projection determinism;
7. blocked time not charged;
8. recorded-over-claimed clock;
9. duplicate idempotence versus conflict quarantine;
10. crash-after-append convergence.

It also names unfinished work: PF1, provider-death recoverability, re-seat continuity,
layered status, the remaining probes toward twenty and the complete evidence map. The old
packet never claimed completion.

After merge commit `ec60ae0250f1253d69e17356f669ee90081ea74c`:

- the PR branch and held head remain immutable evidence;
- the fourteen-path PR mutation fence has no continuing writer;
- Unit 2D-II's standalone continuation is `SUPERSEDED-BY ZEO-RUNTIME-RIM0`;
- the integrated ten-probe subset remains inherited substrate, not discarded work;
- the unfulfilled obligations remain live debts in `ZEO-RUNTIME-RIM0`.

This is the post-integration equivalent of Sparring's option (b). `VOIDED` is rejected
because it would misdescribe landed bytes. `UNIT_2D_CLOSED` is rejected because ten probes
and PF1 remain outstanding.

### 3.2 PF1 remains present at the integrated head

At merge commit `ec60ae0250f1253d69e17356f669ee90081ea74c`,
`internal/organization/work.go` compares RFC3339 timestamps lexically in the session,
attempt and occupancy selectors. A value such as `08:30:00+01:00` is lexically later than
`08:00:00Z` but chronologically earlier. The sibling occupancy clock parses time correctly.

`ZEO-RUNTIME-RIM0` must cure PF1 before claiming any identity cutover proof that depends on
current work status:

- parse each recorded timestamp to an instant;
- compare instants, with a separately specified deterministic tie-break;
- include mixed-offset, equal-instant/different-spelling and invalid-timestamp cases;
- mutation-test the offset fixture so restoring lexical comparison makes the probe fail.

Invalid timestamp handling must be explicit. Silent fallback to lexical comparison is
forbidden.

## 4. Successor packet charter floor — `ZEO-RUNTIME-RIM0`

Master must file a new, lint-clean SOW and exact concrete path lease before mutation. The
packet begins from the then-current `zero-employee/main`, with
`ec60ae0250f1253d69e17356f669ee90081ea74c` proven as an ancestor. It records the actual
starting head rather than assuming `main` stopped moving.

The SOW carries, by exact reference:

- PR #36 base `185e3dda74bbdc3bac7c99d6fcd5020883cc3454`;
- held head `b0473a9dcd92f79369a9c9d59ccb5c6735c0bfdc`;
- integration commit `ec60ae0250f1253d69e17356f669ee90081ea74c`;
- Master resume evidence `msg_b19b13a3-7cd3-4805-a85e-f51392101920`;
- Sparring acceptance `msg_9f1a6e42-8c35-4d07-b6e9-3d52a8c1f074`;
- this disposition and its committed org SHA;
- the exact prior fourteen-path list;
- a one-to-one ledger of all twenty probes, marking ten inherited and ten outstanding;
- PF1 reproduction and its required cure.

The packet executes in four reviewable phases, without separate concurrent writers:

1. **Carry-forward proof:** reproduce the ten inherited probes at the new starting head and
   cure PF1 with the adversarial timestamp cases.
2. **Unit 2D completion:** implement and mutation-test the ten outstanding probes, including
   provider-death recovery, re-seat continuity, layered status and the evidence map.
3. **Identity substrate:** represent Repository and multiple Projects; implement active-seat
   exclusivity on the triple with monotonic epoch fencing; implement read-only legacy aliases.
4. **Atomic cutover receipt:** prove no dual-authority and no authority-vacuum interval,
   refuse a legacy-ID effect after cutoff, file fresh runtime seat claims and bind all evidence
   to exact heads.

Phase boundaries are checkpoint commits inside one declared packet. They do not create four
independent authorities. A red inherited probe stops later phases.

The exact lease is proposed by Master after recon and must cover every path it will mutate.
At minimum, it must account for the inherited fourteen paths and the existing identity
substrate under `internal/organization/` and `contracts/`. An omitted generated fixture,
release fragment, root gate or command adapter is outside authority until the lease is
amended before mutation.

### 4.1 Acceptance floor

`ZEO-RUNTIME-RIM0` is review-ready only when:

- the repository-wide `make verify` gate passes at the exact head;
- all twenty Unit 2D-II probes pass and the evidence map binds each probe to behavior;
- PF1's mixed-offset mutation test passes;
- two ACTIVE occupants of one `(organization_id, project_id, seat_kind)` refuse even at
  different epochs;
- stale-epoch authorization refuses after atomic replacement;
- `zero-employee` authorizes historical reads but cannot authorize a new effect after cutoff;
- `zeo-runtime` authorizes at the same journal cutoff with no live-packet authority vacuum;
- `repo_zero_employee` remains stable while its locator is separately represented;
- fresh Master and Sparring occupancy claims bind to `zeo-runtime`;
- existing ten-probe behavior has not regressed;
- Sparring reviews the exact head and the Operator accepts the cutoff receipt.

Merge alone cannot confer any of these acceptance states.

## 5. Gate status and execution order

The corrected sequence is:

| Gate | State after this disposition | Required next artifact |
|---|---|---|
| G0A — adversarial holdings review | `CLOSED` | This disposition adopts the verdict and amendments. |
| G0B — binding corpus filing | `OPEN` | Master files the org/project rulings at their canonical homes; Sparring records incorporation. |
| RIM0 declaration | `OPEN` | Master files lint-clean SOW, concrete lease and carry-forward ledger; Principal releases mutation. |
| G1 — project identity cutover | `BLOCKED-ON-RIM0` | Exact-head receipt satisfying section 4.1. |
| G2 — Console seating | `BLOCKED-ON-G1` | Operator seats Console Sparring first, then Console Master without a worktree. |
| M0 — additive monorepo topology | `BLOCKED-ON-G1` | Separately declared shared-path packet after the identity cutover. |

This split preserves file 13's real G0 condition. A Principal brief does not impersonate a
Master-authored ruling, and a Sparring verdict does not land one. G0 as a whole closes only
when G0A and G0B are both closed.

After G1, G2 precedes M0 review participation so Console has a real Sparring seat for the
shared-path verdict. Console Master remains orientation-only until M0 closes and C0 receives
its own lease.

## 6. Exact next actions

### Master (current zero-employee seat)

1. File the canonical rulings required by G0B, incorporating H1–H12 plus every amendment in
   this disposition. Do not edit the predecessor packet in place.
2. File `ZEO-RUNTIME-RIM0` as a new SOW with the concrete lease and complete twenty-probe
   carry-forward ledger. This act is planning only; declare no clock and mutate no work-repo
   path before Principal release.
3. Keep PR #36's branch/head immutable. Build the successor from fresh current `main`.
4. Keep the surface-language brief 24 and RSL-1 through RSL-6 debt on its existing distinct
   record. Do not silently drop it or smuggle it into RIM0.

### Sparring (current zero-employee seat)

1. Verify that G0B's filed rulings contain the H2 triple/epoch correction and the adopted
   caveats.
2. Review RIM0's declared lease and carry-forward ledger before mutation release.
3. At review-ready, attack PF1, all twenty probes, active-seat exclusivity and both sides of
   the atomic cutover at the exact head.

### Principal

1. Verify and explicitly release the RIM0 lease after Master files it and Sparring checks its
   completeness.
2. Accept or refuse the exact-head migration receipt; only acceptance advances G1.
3. Release G2 and M0 separately. No implicit Console clock follows from this planning packet.

### Operator

No immediate action. The Operator is required at the exact-cutoff acceptance and later seats
Console Sparring before Console Master.

## 7. Non-effects

This disposition does not:

- claim Unit 2D-II complete;
- erase or rewrite the merged partial substrate;
- permit two packets to mutate the old fence concurrently;
- move the Go module or runtime paths;
- create `Repository Master`, `Swift Master` or another seat kind;
- authorize a project manifest to grant occupancy;
- authorize Console implementation, a worktree or a clock;
- count a GitHub merge as proof of behavioral completion;
- absorb the separate surface-language ruling debt into RIM0.

The next durable fact must be Master's binding filing and successor SOW, not code.
