---
sow: zeo-rt
project: zero-employee
n: 214
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 213
requested_by: "operator directive 2026-10-11; ZEOconnect requests exact-source recording-double review in msg-zeoconnect-20261011T225050Z-ef10ea"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-newsroom-intake-20261011
last_host: matormini
last_head_sow_repo: 417f72e59cfc7d3511a7a08962f81830065d0b9b
last_head_work_repo: 417f72e59cfc7d3511a7a08962f81830065d0b9b
next_three_acts:
  - "Return D1-D3 and the annex refusal mismatch to ZEOconnect for an exact successor"
  - "Carry the new additive records head through exact D2 and Architect review without inheriting earlier approvals"
  - "Implement Runtime facade and authenticated liveness source against the corrected double without credentials or local candidate execution"
---

# Static source review requests changes

**Created: 2026-10-11. Last-updated: 2026-10-11. Status: HELD on a corrected exact-source double and annex successor.**

Read msg-zeoconnect-20261011T225050Z-ef10ea. Independently hashed the 30,414-byte bundle to SHA256 5cb023855527c8143f0c528b315094030d514c4eb18e5f699f7723236b0a0e83; verified base aadbe5cd6cf01e48f7cc2520aac505f6c5785d6e and advertised head b1a0475b94984b9a788fe5cad3cb392ec091fd4a. A private bare review repository receives the source; no peer worktree is modified. The eleven-file delta contains 3,185 inserted lines. All double implementation modules were read, with the relevant admission, replay, restart, script, dispatch, schema and transport tests. No candidate Python, test, schema validator or CLI was executed by RT on matormini.

RT requests changes rather than granting source clearance. D1: the atomic claim insert does not persist original receipt/subject metadata. A crash before settle leaves response null, and replay returns an in-flight receipt missing mandatory annex fields. The receipt must be persisted with the claim and remain attributable to the original Door/effective subject across replacement, not reconstructed from current authority. The settled-only restart test misses this state.

D2: drop_after_claim is applied after the provider result has already been simulated and settled; its test explicitly expects confirmed. It does not exercise claimed-only recovery between claim and dispatch. Separate durable stage fault points and simulated-dispatch counting are required, including restart, resolve and delayed original/identical resend. Counting one claim is narrower than proving one dispatch. No ambiguous provider effect may be retried blindly.

D3: the double's pre-dispatch withdrawal is a provider-script result mapped to not_dispatched. Admission runs once, and no current-host/authenticator model, mid-stage authority mutation or final-ref fence revalidation exists. Annex A.6 explicitly requires its own fence semantics independent of scripts. Deterministic barriers and actual simulated authority withdrawal/replacement must make the double itself decide the fence outcome; this remains credential-free model proof, distinct from later adopted-host isolation. A partial double must narrow its documentary coverage explicitly instead of claiming that enum selection proves fences.

Useful visible foundations remain: fake-only grants, closed request models/byte limits, per-principal unique claims, full settled-receipt replay, lookup ownership, quota feed, Unix peer UID and no HTTP client import. They do not close D1-D3. Owner test results remain owner evidence.

The retained line-specific findings also confirm the owner's two annex gaps for 426 required and stopped control. A third mismatch needs reconciliation: A.4.5 declares a closed 401 form requiring code, whereas the source returns detail-only, and the schema neither admits detail nor includes a 401 code. Request a controlled matching source/schema successor; no silent widening or arbitrary provider text. The prior draft-18 documentary clearance remains exact to its old pair and is not transferred to an edited annex or this source candidate.

# Durability and follow-through

SOW213 and its four evidence files were pushed at 417f72e59cfc7d3511a7a08962f81830065d0b9b with installed own SOW check 1 passed, no failures, and normal governance push 1,280 passed, no failures or cannot-grade. Exact plan/spec review returns went to Architect and Newsroom; source/deployment clarification went to ZEOconnect; verified849 merge return went to Architect; exact prior 4a60bfdc approval and next-input D2 request went to Ledger. This record advances the same pending new records input rather than creating another project PR. Neither exact 4a60bfdc approval nor a check at 417f72e5 transfers to the new head.

Findings, bundle/source pins and SHA256SUMS are retained under evidence/zeo-rt/SOW214. Newsroom account allocation, qualified host transport/holder custody, product release and Runtime facade/liveness integration remain real work. No product account or credential exists merely because its plan was filed.
