---
sow: zeo-operator-dogfood
n: 6
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: SELF-CORRECTION
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/zeo-operator-dogfood-implementation-20260906
branch: principal/zap3/zeo-operator-dogfood-implementation-20260906
last_host: matormini-01.local
last_head_work_repo: 612099ed7160c57892434e2397c17bddfd06a88f
requested_by: zeo-operator-dogfood#5
supersedes: 5
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: zero-employee PR 83 is remote-preserved at corrected exact head 612099ed7160c57892434e2397c17bddfd06a88f and awaits independent review; native app review, browser authorization, and live dogfood remain unimplemented
next_three_acts:
- review zero-employee PR 83 at exact remote head and integrate only after required checks and independent approval
- implement the native SwiftUI review surface plus runtime-initiated browser authorization without moving credentials into the app
- run one real meeting-derived document change through Zeo and reconcile its one pull-request receipt
ledger:
- claim: restart-reconstructable-private-review-material
  state: HELD
  commit: zero-employee@612099ed7160c57892434e2397c17bddfd06a88f
  check: make verify passed with 1156 Python tests, one documented skip, distribution verification, and all Go packages; restart and real UDS query tests reconstruct the exact immutable review bytes
---

# SOW-06: Restart reconstruction correction

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HANDOVER`

SOW-05 accurately recorded the first remote candidate but a subsequent restart audit found a
gap: the runtime persisted content digests, not the exact private baseline and proposed bytes.
The first candidate could validate bytes supplied again by a client, but it could not reconstruct
the review after Zeo or the runtime closed. That contradicted the chain's restart invariant.

The product candidate now stores `DocumentChangeMaterial` immutably under the private runtime
root. It binds the proposal, target baseline, and proposed content, verifies both content digests
on retrieval, and exposes the read-only `meeting.document-change.get` UDS method. A retry repairs
material missing after an interrupted first write; conflicting bytes under one proposal identity
fail closed. The schema and sanitized fixtures include the get request.

Tests now reopen the meeting store from disk and reconstruct the same proposed bytes. The real
UDS fixture queries them before authorization and submission. The full `make verify` gate passed
again at exact head `612099ed7160c57892434e2397c17bddfd06a88f` with 1,156 Python tests,
one documented skip, distribution verification, and all Go packages.

Product PR #83 contains a delta comment and a separate correction comment because the first
comment mistyped the expansion of short SHA `612099e`. The GitHub API-confirmed head above is
the only exact head this revision cites. Prior testimony is annotated, not erased.

The remaining gates and non-claims in SOW-05 stand unchanged: no native decision surface,
runtime-initiated browser authorization, packet attestation, independent approval, or live
meeting-derived GitHub effect exists yet.

Resume at zero-employee PR #83's exact head, not SOW-05's superseded head. Do not begin terminal
rendering or organizational navigation before the first proof closes.

All decisions, corrections, and ruling requests from this continuation are filed in the SOW
chain: yes.
