---
genre: principal-recon-amendment
project: zero-employee
scope: "runtime:actor-control; safety:ambiguous-provider-dispatch; delivery:review-head-correction"
created: 2026-09-04
updated: 2026-09-04
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 adversarial correction to Briefs 78 and 79. It narrows crash claims and advances the exact review head. It performs no integration, endpoint enrollment, rotation, release, termination, or provider effect."
correlation_id: corr_runtime_injected_actor_lifecycle
amends:
  - projects/zero-employee/briefs/78-principal-managed-actor-lifecycle-lca-implementation-receipt-2026-09-04.md
  - projects/zero-employee/briefs/79-principal-managed-actor-lifecycle-lca-review-head-correction-2026-09-04.md
org_provider_main: 82e3768fa0c06d3f087e7a06bc8601a8130a516b
work_provider_main: df65d83fce9963d8e9d32fb9e6f77a3a569ef74e
superseded_review_head: f3fd4c0b0e5e55940e8c11bb5caa6e15bb52d3b0
corrected_review_head: f3717e9fa95bc4172f4932b9707ff739fdfd285a
work_pull_request: https://github.com/rodriveracom/zero-employee/pull/51
---

# Principal correction — ambiguous provider dispatch fails closed

**Created:** 2026-09-04 · **Last-updated:** 2026-09-04 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

Review zero-employee PR #51 at exact head
`f3717e9fa95bc4172f4932b9707ff739fdfd285a`.

Brief 78 overstates one crash property. Record-before-inject does not by itself permit safe replay:
a provider can accept a turn and lose the response before ZEO persists its injection receipt. A
blind retry could create two lifecycle turns. The implementation now records
`CONTROL_DISPATCHING` immediately before the provider call.

Within the same process, a proven provider acceptance advances normally to `CONTROL_INJECTED`.
An ambiguous provider error or daemon restart that discovers an unresolved dispatch advances to
`HELD` and refuses duplicate injection. Follow-up turns use the same boundary. Recovery requires a
future provider-history reconciliation proof; it does not guess that the first turn failed.

Therefore replace Brief 78's statement that record-before-inject safely replays with:

> Record-before-dispatch preserves intent. An unresolved dispatch is held without retry until the
> provider can prove whether the turn exists.

Two regression probes construct the paid cases:

1. a recovered `CONTROL_DISPATCHING` command produces zero new provider injections and `HELD`; and
2. a connection loss after the write produces `HELD` rather than a supervisor retry loop.

All implementation tests and `make verify-go` remain green. The pre-push suite again reported
`1077 passed, 1 skipped`; the skip remains the explicitly named missing sibling-org digest helper.

The safe reduction in automation is intentional. Automatic reconciliation can be added when the
Codex and Claude adapters can prove command presence from provider history. Until then, a held
uncertain command is preferable to two actors receiving the same lifecycle transition.

**RESTING STATE: `LC-A_REMOTE_PRESERVED / AMBIGUOUS_DISPATCH_FAILS_CLOSED /
PR_51_EXACT_HEAD_REVIEW_REQUESTED / NO_LIVE_ENDPOINT_ENROLLED / NO_SEAT_ROTATED`.**
