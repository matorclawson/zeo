---
sow: zeo-rt
project: zero-employee
n: 205
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 204
requested_by: "operator directive 2026-10-11, Architect front-door scope and seat qualification; ZEOconnect annex A review"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-sow192-197-20261011
last_host: matormini
last_head_sow_repo: 15739e7c099acc069247472a24c4d2bdc3d1ef39
last_head_work_repo: 15739e7c099acc069247472a24c4d2bdc3d1ef39
next_three_acts:
  - "Return exact annex A findings and the concrete planned seat/door OS-principal qualification"
  - "Review one matching governing-draft/annex successor and implement the qualified GitHub facade first"
  - "Keep other Broker classes to later adopted drafts and real host qualification separate from hermetic source proof"
---

# Scope returned and exact annex acquired

Read Architect msg-architect-architect-zeo-rt-front-door-scope-one-command-20261011-v1 and ZEOconnect ans_b38eca5fc0af111b. Read FYI ans_b0c3db58ea9b9811 without reply. The Architect confirms one seat-facing zeo command with zeocore as its client library; the door ultimately covers all Broker operations, while the current draft/first proof remains GitHub-only. Shared-UID writes remain refused until actual per-seat OS-principal qualification. Later image/YouTube operations require their own contract stages, not inherited GitHub permission.

Independently acquired annex A at org 89a5a4437a656013960158007c6e0280d47f782a, projects/zeoconnect/design/contract-proposals/1.4-draft-11-annex-a-door-schemas.md. It is 16,364 bytes and SHA256 58bf7f96c4406967137c27455df22f6ae2f94f6990b323bea84b570568c4b3b2, matching the request. Governing draft 11 remains the exact candidate reviewed in SOW 204; neither candidate is frozen by this review. The proposed immutable origin, peer-UID plus door-grant check and absent credential fallback are useful design elements.

# Annex review: changes requested

A1: the claimed read-only same-key replay after timeout is not necessarily read-only when no claim was ever created. Define resolve-by-original-intent/key+digest lookup with no create/mint/dispatch, accessible before execution_id is known. Absent claim remains unresolved while the original invoke can still arrive. Persist the intent/key/body before dispatch and recover it after facade restart. Test loss before/after claim, delayed arrival, provider-dispatch uncertainty and zero write calls from resolution.

A2: closed per-operation outputs and status-dependent shapes are missing; result and arguments are generic objects despite the claim that every object is closed. Enforce selected argument schema and validate result/receipt operation, original request digest, subjects and intent. Reject unknown nested/secret fields and wrong attribution. A facade-generated ambiguous result without execution_id needs its own typed form, not a fabricated Broker receipt. Bound response size and validate protocol before parsing.

A3: governing draft section 2.2 includes door_request_id in the digest; annex A excludes it. Resolve that conflict in both documents. The immutable original operation identity and current-authority lookup must stay separate after door replacement; changed correlation/payload cannot rewrite attribution or expose another seat's outcome.

A4: document runnable recording-double inputs for peer UID, fake current door/grants/incarnations/delegation and original-intent lookup. Scripted answers cannot bypass durable claim/lookup/fence rules. Restart/lost-response proofs need retained double state, not just a consumed script. Synthetic fixtures and explicit fake grants are required; token-prefix scans are not proof of absence of arbitrary secrets. Reconcile a full 64 KiB PR body with the same-size total envelope limit and distinguish byte bounds from schema character counts. Add non-ASCII/boundary and withdrawn/non-current-door fixtures.

The governing draft R1–R3 findings remain open; its review return was delivered as ans_e2b40d9b78356b74. No candidate was built or run.

# Planned qualification, not a deployed gate

The concrete RT door/seat identity qualification v1 plan is retained in role-app-holder-20261011/v1/draft11/identity-qualification-plan.md. It binds actual adopted host/door/holder/seat principals, incarnations, grants and reviewed release/configuration digests. Required proofs are kernel-observed peer mapping, cross-seat impersonation/theft/replay denial, shared-UID write refusal, door-grant/holder-store denial, executable/config/socket replacement denial, both principals at the revocation/dispatch fence, and ENG-UK plus matormini through authenticated protected host-local seat mappings. Same numeric UID across hosts and UID reuse do not establish identity. Non-secret canaries establish access-denial behaviour without reading keys.

Hermetic recording-double success proves implementation behaviour only. Real host qualification needs actual protected principals and observed denials, then can supply isolation_evidence. No actual qualification, account allocation or deployment is asserted. This successor and the retained plans are locally staged outside approved 15739e7c and have no published record_ref. Existing Runtime liveness and canonical validation work remains active.

Transport returned ans_93e1d4d6fbbf43c5 for the annex findings and FYI ans_19c4edb81e977e7c for the Architect's qualification/scope request. Final inbox readback returned zero unread. These receipts establish sent replies, not candidate approval or passed qualification.
