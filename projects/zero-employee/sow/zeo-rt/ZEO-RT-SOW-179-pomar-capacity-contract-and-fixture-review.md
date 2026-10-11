---
sow: zeo-rt
project: zero-employee
n: 179
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 178
requested_by: "operator directive 2026-10-11 distributed operation and parallel CI; Pomar SOW53 review requests"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: principal/rt-observed-liveness-20261011
last_host: matormini
last_head_sow_repo: cf603e2881c74cbd032e334eec626f7567145f90
last_head_work_repo: a7b22d8079e5ee11f899f17d53b5cd4bc5a7e818
next_three_acts:
  - "Receive Pomar's corrected observation contract; qualify a bounded Runtime projection against the adopted bytes"
  - "Continue retained receiver-clock liveness and cross-host observation work without renewing execution leases"
  - "File staged SOW178 rev-c and this successor after the frozen records input is integrated"
ledger:
  - claim: pomar-capacity-queue-documentary-review
    state: DESIGN
    check: "Exact SOW53 and both supplied JSON SHA256 values verified; eleven synthetic consistency checks passed; no live schema, scheduler or endpoint qualification"
---

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 · **Status:** HELD

# Pomar capacity contract and fixture review

This is a locally staged successor, awaiting canonical filing after frozen org PR833 at cf603e28 is integrated. It is not a published record_ref. SOW178 rev-c remains unchanged at SHA256 5c6364467d6bd02f819dbd98e36900e7611619ecedc458fc56054b2859247b57, approved by Architect ans_ecb0165c91b3dd66 for documentary before-build review only. This review adds no host act, placement authority or parallel execution claim.

## Exact inputs and checks

Pomar returned SOW53 in msg-pomar-msg-pomar-sow53-corrected-fulltext-zeo-rt-20261011-v1 and separate synthetic fixtures in msg-pomar-msg-pomar-versioned-capacity-queue-fixtures-zeo-rt-20261011-v1. Their actual BODY bytes were retained under parallel-admission-20261011/peer-sow53-v1 and independently verified:

- SOW53: 27,769 bytes, SHA256 beb3d7f3d12dfab0a942d7448f1f3ed936873dac36901e76d1dda5ce29bf7ea7.
- capacity-v2-proposal.fixture.json: 2,432 bytes, SHA256 30cfe87d4bbaade53e439a097ed4314ba37e9a31134c856d4fb1bc9b6c1b5239.
- queue-v1-proposal.fixture.json: 3,715 bytes, SHA256 74dc3da26f82a6c656b242fdd9f80850b4364454b154bdebc14523be96afa228.

Eleven documentary consistency checks passed, retained in fixture-consistency.json: each of three reserved-vector components equals the two listed running ENG jobs; each free component equals managed total minus reserved; both documents share the synthetic cut; partial host coverage and unknown retained vectors remain explicit; the proposed action is unavailable; and the uncertainty example reaches its 900-second escalation interval. The running totals are 6000 millicores, 15,661,531,136 memory bytes and 33,285,996,544 disk bytes. These checks validate example arithmetic only. They do not establish complete production accounting, concurrency, freshness or authenticated authority.

## Documentary disposition

The custody and fencing design is acceptable as a before-build proposal: one Pomar placement authority; durable reservation before acknowledgement; durable dispatch intent; ambiguity remains charged UNKNOWN; definite no-effect proof precedes re-placement; restart reconciliation includes preparation and old epochs cannot grant new effects. Pomar produces M3 escalation after 15 minutes without releasing the original allocation. Runtime receives metadata and cannot place, stop or retry a job. R5/R8 remain open and these fixtures do not close them.

DISK_FLOOR, NATIVE_COVERAGE_UNKNOWN and METADATA_STORAGE are accepted additions to the proposed observation vocabulary. METADATA_STORAGE means the placement authority cannot safely append its required durable metadata, so new placements wait; it is distinct from a host's DISK_BUDGET or DISK_FLOOR. Existing observation/reconciliation consumes its separately reserved capacity. Storage exhaustion cannot imply release or replay. A live reader must consume an adopted version, not infer enum authority from an example.

The 256-MiB journal plan explicitly checks actual bytes and worst-case future event reserves. Its source tests must demonstrate that the bounded active set can retain unresolved claims and required release/reconciliation events without dropping identities, including archive failure and checkpoint crash. The 8-MiB emergency region by itself does not prove coverage of 2048 maximum-size events; reservation accounting, rather than that arithmetic shortcut, must establish the invariant.

The interim 8-CPU/28-GiB native/system envelope is an allocation policy, not a measurement of native demand. SOW53 calls it explicitly adopted; the adoption reference should accompany the first implementation. Unknown fine-grained native telemetry remains visible and does not manufacture the withdrawn no-VM/global-idle rule. G1 still requires a bounded native workload and real mixed-load qualification; a compiler worker count or low instantaneous pressure is insufficient.

## Observation corrections before Runtime binds the live contract

C1. Define the authenticated exporter/current-manager/policy binding and sequence scope, including restart and retained historical allocations. Freshness belongs to Runtime's retained receiver observation, never the producer's received_utc. Replayed identical sequence must not renew contact or progress; changed bytes at the same sequence conflict; an older sequence cannot replace current evidence. Separate per-host sample age from receipt time. Producer-supplied limits cannot relax locally admitted bounds.

C2. Bind capacity, queue and all pages to one authority, observer scope, policy and snapshot cut. A matching string alone is insufficient. Define cursor/completion semantics and row identity uniqueness. Queue membership completeness and per-host resource coverage are separate: the complete fixture job list does not turn matormini's null retained vector into zero. The UNKNOWN allocation remains counted as an uncertain job with unknown charged resources. No fresh global free total follows from partial host coverage.

C3. Complete job fixtures with eligible/considered-host coverage and exact current versus historical manager/policy linkage. A wait reason is not a complete eligibility list. Preserve occurrence identity and the origin clock for since across repeated observations/restarts; re-reading must not reset it. Bind the M3 origin/deadline and persisted RECONCILIATION_REQUIRED substate, retaining UNKNOWN and PROPOSED_NOT_AVAILABLE until a real packet exists. Include a METADATA_STORAGE example and partial-page/replay/predecessor-epoch cases.

These are requirements for the smallest typed observation contract, not permission to build an additional scheduler or a blocker on Pomar's reviewed local accounting increment. Runtime can implement a pure, bounded projection once Pomar adopts exact observation semantics, before its endpoint is installed; live collection remains separately bound and qualified. Both chart formats must share one accepted snapshot. Actor responsiveness/progress and queue state remain separate.

## Carry-forward and resume

Runtime source a7b remains qualified by its retained original receipts; PR244's merge is not an independent execution receipt. Frozen records PR833 remains at cf603. No new heavy reservation, service restart, privileged configuration change or peer checkout edit occurred in this review. Preserve the exact SOW52/SOW53 examples and previous SOW178 revisions. Send the precise disposition to Pomar through zmsg and an informational return to Architect; receive the corrected contract without reopening courtesy threads. Continue the retained liveness/collector work and file this record when integration sequencing permits it.
