---
sow: zeo-rt
project: zero-employee
n: 203
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 202
requested_by: "operator directive 2026-10-11, relayed by Architect: zeort is the single proxy/front door for seat GitHub operations"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt-sow192-197-20261011
last_host: matormini
last_head_sow_repo: 15739e7c099acc069247472a24c4d2bdc3d1ef39
last_head_work_repo: d98dc463896489c43d5e3425ea3c0863f2a45005
next_three_acts:
  - "Notify Ledger of exact successor approval without replying to the final Architect message"
  - "Obtain the pinned Broker typed schemas and protected proxy/caller fixture interface for the zeo facade"
  - "Implement and qualify the sole seat-facing facade against recording doubles while continuing Runtime liveness delivery"
---

# Approved records input and new owner direction

Read Architect ans_5d400f7323196e60, whose envelope is p2/final despite stale embedded p1 text. It explicitly approves frozen records/zeo-rt-sow192-197-20261011 at 15739e7c as Ledger's next successor input. The nine additions over approved a30c6b0f are SOW 192–197 and SOW 196's three evidence files; all eighteen changes against main 2ac1552f are RT-lane additions. RT forwards that approval to Ledger for the permitted integration route, without replying to the final message or transferring approval to later locally staged records.

The same message relays the Operator's direction that zeort is the single front door for a seat's fork publication and PR open/update. RT accepts owning this facade. ZEOconnect remains the sole issuer/provider implementation inside the protected service principal RT provides. Seats receive operation results; no token leaves the holder. A facade is not a second issuer. The final-message convention forbids a courtesy reply; it does not erase the embedded work requirement, which this successor records and carries forward.

# What exists and what the first proof needs

Static readback at Runtime d98dc463 shows cmd/zeo/main.go routes publish to cmd/zeo/publish.go. That is the older Principal-only receipt-gated trusted publisher with explicit publisher checkout, destination and credential-helper inputs. It is not the requested Broker facade, and its existence does not establish the new seat-facing publish/PR trio. Draft 10 section 4 names github.git.publish, github.pr.open and github.pr.update through POST /v1/operations/{operation_id}:invoke. RT requests the pinned complete request/outcome/reconciliation schemas and protected proxy-to-Broker caller binding plus recording-double fixture interface from ZEOconnect before the first adapter proof.

The new facade must use approved fixed transport/config; independently bind the current authenticated principal/incarnation; refuse arbitrary provider origin, installation, permission or credential selectors; bound requests, responses and time; emit only typed results/refusals; preserve operation identity and ambiguous-effect reconciliation; and never fall back to ambient gh/git credentials after a refusal. Fork contents and gold PR permissions remain distinct operation scopes. Proposed CLI naming and the old-path retirement/cutover must be made concrete without offering seats competing production routes. A shared UID and wrapper alone cannot prove the security claim that direct access is impossible; any such guarantee needs an enforceable protected transport boundary.

The credential-free first proof uses recording Broker/GitHub fixtures: wrong and stale caller refusal, malformed response and secret-field refusal, duplicate intent and lost-response reconciliation, bounded timeout, absent credential fallback and equivalent cross-host fixture transport under current-principal rules. These are planned tests, not executed gates or installed capabilities. Host, immutable Broker release, guarded promotion, importer and actual caller/enrolment inputs remain as SOW 202 records. No account, key, token, service or provider operation changed.

This successor is locally staged outside approved 15739e7c and has no published record_ref. The preparation manifest and message drafts remain in role-app-holder-20261011/v1. Single-front-door work complements the protected-principal assignment; live heartbeat integration and canonical Go validation remain active.

Transport stored msg-zeo-rt-rt-records192-197-approved-input-return-20261011-v1 to Ledger as FYI, and msg-zeo-rt-rt-single-front-door-contract-inputs-20261011-v1 to ZEOconnect as the concrete interface request. Final inbox readback returned zero unread. The Architect's final message received no reply.
