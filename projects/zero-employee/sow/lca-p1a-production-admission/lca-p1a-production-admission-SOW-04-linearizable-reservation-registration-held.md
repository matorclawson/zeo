---
sow: lca-p1a-production-admission
n: 4
schema_rev: 17
project: zero-employee
incarnation: f6de4a0a
created: '2026-09-06'
updated: '2026-09-06'
supersedes: 3
predecessor: lca-p1a-production-admission-SOW-03-production-bypass-and-roster-forward-repair-held.md
requested_by: "Independent QA concurrency finding relayed by Principal zep5 under org issue #224 decision comment 5557115977 and acceptance comment 5557270886"
status: HELD
lifecycle: HANDOVER
standdown_cause: GATE-CLOSED
standdown_ground: "Reservation and generic registration are linearized at runtime f7ad850d1416ef75c4326d0cb20e826fbda47c2a; deterministic race tests and the full runtime gate are green, while independent review and production-effect authorization remain mandatory."
next_three_acts: ["independent reviewer delta-reviews runtime f7ad850d1416ef75c4326d0cb20e826fbda47c2a and this SOW-04", "production-facts authority prepares and independently reviews exact secret-free reservation and plan bytes", "only after separate explicit production-effect authorization, an authorized operator decides whether to perform any live effect"]
restaufwand: "independent exact-head review; delivery and reading of the unseen priority-one brief; exact production-facts and capsule review; explicit authorization for any live provider, admission, occupancy, supervision, or rotation effect"
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-lca-p1a-production-admission-sow-02
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-lca-p1a-production-admission
branch: stream/lca-p1a-production-admission/runtime-01
last_host: matormini-01
last_head_sow_repo: 9cbb19198153fd552163ecbb0bda4dedc29d33ca
last_head_work_repo: f7ad850d1416ef75c4326d0cb20e826fbda47c2a
done_when: "reservation creation and generic endpoint registration share one bounded durable fence so the first commit forces the colliding operation to refuse, provider calls never execute under the fence, focused race and full runtime gates pass, and production effects remain separately authorized"
ledger:
  - claim: production-reservation-and-generic-registration-are-linearizable
    state: HELD
    commit: f7ad850d1416ef75c4326d0cb20e826fbda47c2a
    check: "go test -race ./internal/service -run TestReservationAndGenericRegistrationAreLinearizedInBothOrders -count=10 -> GREEN; reservation-first refuses generic registration with zero provider effects, while generic-first durably commits before its blocked provider call so the colliding reservation refuses and the provider completes exactly once"
    gate: "independent exact-head review of in-process mutex plus runtime-root OS flock, collision derivation, commit ordering, and crash posture"
  - claim: final-race-and-runtime-gates-remain-green
    state: HELD
    commit: f7ad850d1416ef75c4326d0cb20e826fbda47c2a
    check: "go test -race ./internal/lifecycle ./internal/service ./cmd/zeo -> GREEN; make verify -> GREEN with 1092 Python passed, 1 explicit pre-existing sibling-org-hook skip, distribution green, and all Go packages green"
    gate: "org corpus has no Makefile, so no org make verify result is claimed"
---

# LCA-P1A SOW-04 — linearizable reservation and registration, held

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

## 1. Independent QA finding

Independent QA on runtime `7ad803b97ac2501414b66134b8fd0fb40690110b`
found a deterministic check-then-act race. Generic registration could pass its
production-reservation intersection check and persist/claim an endpoint. While
the provider starter was blocked, a concurrent reservation could commit the
colliding Master facts. The generic provider then completed once with nil
error. Both individual checks were correct, but their durable commits were not
linearized.

## 2. Forward repair

Runtime `f7ad850d1416ef75c4326d0cb20e826fbda47c2a` adds one bounded
store admission transaction shared by generic endpoint commit and production
reservation commit. The transaction combines an in-process mutex with an
exclusive runtime-root OS file lock, so distinct Store instances in the one
coordinator-owned runtime root observe the same ordering.

Generic registration performs normal endpoint and binding validation, then
under the admission transaction rechecks all durable reservation intersections
and immutably writes the endpoint. It releases the transaction before claiming
or starting the provider. Reservation creation, under the same transaction,
first replays an identical durable request or checks every existing endpoint
and state against the requested organization/project/seat, minted identities,
capsule source, and canonical worktree. A collision refuses before reservation
intent is written.

Therefore the first durable commit wins:

- reservation first: generic registration rechecks, refuses, and performs no
  endpoint or provider effect;
- generic endpoint first: the endpoint is already durable before provider
  startup, so a colliding reservation refuses even while that provider call is
  blocked or later fails.

No provider call, network operation, or other unbounded operation runs while
the admission transaction is held. A failed generic provider start leaves its
durable endpoint state visible to subsequent reservation checks rather than
silently reopening the collision window.

## 3. Deterministic behavioral proof

`TestReservationAndGenericRegistrationAreLinearizedInBothOrders` uses channel
barriers for both orderings. In the reservation-first case, the reservation
commit is held before its API response while the public generic registration is
attempted. In the generic-first case, the public registration goroutine reaches
a blocked injected provider starter only after endpoint persistence and run
claim; the concurrent reservation must refuse before the provider is released.

Exact repeated focused result:

```text
go test -race ./internal/service -run TestReservationAndGenericRegistrationAreLinearizedInBothOrders -count=10
ok internal/service 3.387s
```

Final gates after the same bytes:

```text
go test -race ./internal/lifecycle ./internal/service ./cmd/zeo
ok internal/lifecycle 7.113s
ok internal/service 14.268s
ok cmd/zeo 2.679s

make verify
1092 passed, 1 skipped in 42.51s
python-distribution: wheel/sdist isolated; installed zeo entry point works
make verify-go GREEN
make verify GREEN
```

The skip remains the pre-existing sibling-org digest-hook absence in
`tests/test_digest_item4.py`; it does not cover LCA-P1A. The org corpus has no
Makefile, so no org `make verify` exists or is claimed.

## 4. HELD boundary

SOW-02 and SOW-03 remain unchanged and carry the exact triad, bypass, and
visibility evidence. This SOW-04 is the append-only chain tail for the
concurrency repair.

No live provider, reservation, binding, endpoint, occupancy, supervision,
rotation, canary, or GitHub-setting effect was performed. Independent exact-head
review, the external undelivered priority-one brief, exact production facts and
capsule-byte review, and separate production-effect authorization remain HELD.

Resume from runtime `f7ad850d1416ef75c4326d0cb20e826fbda47c2a` and this
SOW-04. Do not infer enrollment from code presence or green tests.
