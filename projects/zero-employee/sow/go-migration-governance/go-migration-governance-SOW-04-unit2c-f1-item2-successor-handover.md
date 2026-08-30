---
sow: go-migration-governance
n: 4
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: HANDOVER
created: '2026-08-29'
updated: '2026-08-29'
genre: sow
done_when: 'PR #33 contains the complete F1 item-2 provider-list regression matrix and refusal-no-effect proof; focused gates and inherited-environment pre-push pass; Sparring independently reviews a later coherent exact head.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zeroemployeeorg/zero-employee
requested_by: principal-reseat:2026-08-29-unit2c-f1-item2
---

# SOW-04: Unit 2C F1 item-2 successor handover

## Status

Master active occupancy ended after a sustained evidence-cadence breach. This
handover is the sole successor packet. Do not resume Unit 2C certification,
CLI, Unit 2D, Unit 3, roadmap filing, or relay work before this packet has a
pushed checkpoint.

## Exact recovery point

- Work repository PR: `https://github.com/zeroemployeeorg/zero-employee/pull/33`
- Branch: `master/unit2c-review-recurrence-20260829`
- Remote recoverable head: `8c8924410e3247e5ae3b5a8b3bfbf5b2c210f3b8`
- Base: `9308f55` on `origin/main`; verified ancestor of the recovery head.
- PR state: draft and non-reviewable.
- Local status at handover: clean; no uncommitted or unpushed implementation bytes.

## Sole scope

Complete Unit 2C F1 item 2 at the provider derivation boundary. A caller must
not select a historical approval. Derive the reviewer’s latest substantive
review from all provider pages, ordered by `submitted_at` and then review ID
only for identical timestamps. Comment-only reviews are not substantive.

## Required evidence matrix

- Same-head `APPROVED -> CHANGES_REQUESTED` refuses with `review.not_approved`.
- Same-head `CHANGES_REQUESTED -> APPROVED` authorizes when every other gate passes.
- `APPROVED -> COMMENTED` preserves the approval.
- `APPROVED -> DISMISSED` refuses.
- A lower-ID refusal submitted later than a higher-ID approval wins.
- A decisive substantive review after the first 100 entries is considered.
- Malformed or ambiguous recency evidence fails closed.
- Authorization evidence/digest binds selected review ID, state, timestamp,
  reviewer, and reviewed head.
- Every resulting refusal creates neither authorization nor prepare authority
  state.
- Provider failures remain stable, redacted, and fail closed.

## Current implementation ground

At the recovery head, `internal/governance/github.go` has begun paginated
review-list traversal and recency selection. It is not yet adequately tested:
the pushed tests do not establish the required provider-list matrix or
refusal-no-effect proof. Treat item 2 as incomplete.

## Boundaries

- Unit 2D remains an operative required gate before Unit 3.
- PR #33 stays draft; do not request review until this packet is coherent.
- Keep normal inherited identity; do not clear ZEO variables or bypass hooks.
- Preserve the declared Python skip in final evidence:
  `tests/test_digest_item4.py:167` because the sibling org hook is absent.

## Successor verification and cadence

1. Start from a clean worktree rooted in fresh `origin/main` plus PR #33 head.
2. Push remotely recoverable WIP evidence within the active cadence; do not
   retain valuable bytes only locally for presentation neatness.
3. Before declaring item 2 complete, run focused governance/contracts tests and
   the normal inherited-environment pre-push suite.
4. Report exact head, PR number, focused test result, mutation/no-effect proof,
   remaining work, and whether review is requested. It is not requested by this
   handover.

## Non-goals

- No Unit 2D operator control-plane implementation.
- No Unit 3 work.
- No Python retirement, seat launch, relay registration, or provisioning work.
- No review or merge of PR #33 from this packet.
