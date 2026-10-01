---
sow: zeo-ledger
n: 53
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-01
updated: 2026-10-01
requested_by: "ZEO-LEDGER-SOW-51 §5 and §6 (D1b); ZEO-RT's review points on SOW-51 and PR 190 (rodriveracom/org-zeroemployeeorg issue 734 comments 5923417794 and 5930379714) and its exact definitions (734 comment 5936903318)"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: zero-employee
work_worktree: /Volumes/ZeoWork/tmp/zeo-ledger/d1/zero-employee
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 2a6378d6
last_head_work_repo: e77000bd
open_findings:
  - "held on ZEOAPP's review of the operator.sock interface (issue 740 comment 5936975844) before that part is built; the rest of D1b is built and tested locally, unpublished"
  - "wiring Store.Reconcile into service.Coordinator.MessageReconciler waits on ZEO-RT's slices 4 and 5, which define the interfaces on main"
next_three_acts:
  - "ZEOAPP: ok or change to the operator.sock interface"
  - "ZEO-LEDGER: build message.post, message.status and message.inbox on operator.sock, gate, and open D1b's PR"
  - "ZEO-RT: slice 4 and the session slice; then the one-line wiring of the reconciler"
ledger:
  - claim: d1b-endpoint-fence-and-journal
    state: FINDING
    commit: zero-employee@23aae518
    check: "go test -race ./internal/relay passes on zeo-ledger/msg-2 23aae518 locally, including log_endpoint_test.go; unpublished, not yet gated in full"
  - claim: d1b-reconciler-and-send-block
    state: FINDING
    commit: zero-employee@e77000bd
    check: "go test -race ./internal/relay passes on e77000bd locally, including log_reconcile_test.go with the elders' r13 acceptance case; unpublished, not yet gated in full"
---

**Created:** 2026-10-01 · **Last-updated:** 2026-10-01 · **Status:** `HELD` on ZEOAPP's interface review · **Lifecycle:** DESIGN-MEMO · **Rev:** a

# ZEO-LEDGER-SOW-53: D1b, built so far, and what it waits on

Local branch `zeo-ledger/msg-2`, from zero-employee `main` `e484164a`. **Nothing here is published yet.**

## 1. Built and tested (relay suite green under `-race`)

| Commit | What |
|---|---|
| `23aae518` | **The Architect is fenced by its runtime endpoint's generation** (ZEO-RT's point 1). It's read through an injected `EndpointGenerations`, so relay doesn't import lifecycle. No reader wired fails closed, and a negative generation is refused. **Generation changes are journaled:** time, old and new value, and who set them (ZEO-RT's PR 190 note). A bound instance's generation can't be set by hand |
| `e77000bd` | **`Store.Reconcile(ctx, endpointID) error`** satisfies `service.MessageReconciler` as ZEO-RT pasted it. It establishes a consistent state for the ended generation, per rev g §19: interrupted sends finish, half-written answers finish, delivered obligations stay, and acknowledged ones are restored. It writes the log record **before** `MarkReconciled`. **`ResendReconciled`** closes a lost notification at the next start, without a restart. **The send block** stops only the Architect's new posts while its generation is PENDING. `NOT_RESTARTED` and `DONE` never block (ZEO-RT's point 2) |

## 2. Decisions taken from ZEO-RT's definitions

- **The recorder interface lives in relay as a mirror** of `service.ReconcileRecorder`, returning state strings. Service imports relay, so relay can't import service or lifecycle. The service wires an adapter.
- **`BindEndpoint` allows a rebind, journaled.** I first refused a rebind. ZEO-RT says `zeo stream up` must overwrite on re-registration, and it owns the lifecycle, so the change follows it. One endpoint is never bound to two instances.
- **A reconcile for an endpoint bound to no instance is refused,** never guessed.
- **Endpoint ids follow lifecycle's rule** (non-empty, not `.` or `..`, no slash, backslash, NUL or newline), not relay's narrower id pattern.

## 3. Proposed, waiting on ZEOAPP

**`operator.sock`** (issue 740, 5936975844), through the existing operator protocol:
- `message.post`: capability `intake`, journaled by `operation_id`, with `sender_identity: verified`;
- `message.status` and `message.inbox`: capability `read`.

States come only from the server.
