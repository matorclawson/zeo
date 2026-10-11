---
sow: zeo-rt
project: zero-employee
n: 204
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 203
requested_by: "operator directive 2026-10-11; ZEOconnect requests review of Broker door contract draft 11"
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
  - "Return changes-requested draft 11 review with three bounded correction groups"
  - "Review the pinned successor and exact typed facade schemas when returned"
  - "Prepare the credential-free facade and host identity qualification without claiming installed custody"
---

# Exact draft reviewed; useful separation retained

Read msg-zeoconnect-20261011T214857Z-a53d03. Independently acquired projects/zeoconnect/design/contract-proposals/1.4-github-keymaster-draft-11.md at org 642f903a90a850837799b4a32670c7f4bf79d027. It is 64,522 bytes, SHA256 ea3dfd1cd8faad77ba0db681a497d24a30e307d40fc2ed8c161d038e41a7f44b, matching the request. The complete retained draft-10-to-11 diff and affected topology, claim, fence, outcome, isolation and fixture sections were inspected. The diff command's exit 1 means differences were found, not acquisition failure. Files are retained under role-app-holder-20261011/v1/draft11.

Verdict: CHANGES REQUESTED. Accepted design elements are separate door/holder OS principals, owner-adopted may_act_for, effective-seat role checks, internal-only token custody and the explicitly named compromise trust in the door. These are not passed host qualification. No live issuer, proxy or account is established by the reviewed text.

# Three correction groups

R1: draft sections 2.2 and 6 leave cross-host seat authentication unspecified. A colocated door-to-holder socket does not establish ENG-UK caller identity. The remote boundary must bind an authenticated adopted host, kernel-observed protected seat OS principal and current seat incarnation; forwarded UID/host/seat strings are not evidence. Numeric UIDs are host-scoped and reused accounts cannot inherit old incarnation authority. Missing remote proof must produce a named refusal. Qualification covers two hosts, same UID on different hosts, forged mappings, unavailable authenticators, stale account/host incarnation and retained shared-principal write refusal.

R2: sections 2.2 and 5.3 must retain both door and seat authority at the actual serialised effect fence. Current door/grant/incarnation, delegation policy revision/epoch, seat/incarnation/isolation evidence, role/binding and stops must contend with revocation/replacement. A stale predecessor cannot submit another effect. Fixture 12 currently calls membership removal not_dispatched without respecting stage: before dispatch that is appropriate; after objects but before ref submission, failed_safe/not_published; after a provider submission, preserve ambiguous and read-only reconciliation. No withdrawal retroactively proves a submitted effect did not occur. Include both race orderings across door, seat and isolation withdrawal for publish/PR/sync.

R3: section 2's old seat-held-grant isolation definition and sections 5.3/5.7's single-principal claim/receipt lists need explicit dual identities. Define the immutable request identity/digest and conflict refusal for the same door_request_id with a changed effective seat/body; cross-seat lookup must never disclose an old outcome or authorise a new operation. Current-authority read-only reconciliation after door replacement preserves the original operation. Topology and other reads need an effective-seat scope under may_act_for rather than the door's own roles. Invalid delegation fields need a controlled refusal. Add durable dual-subject receipt, payload conflict, cross-seat lookup denial, topology and replacement-reconciliation fixtures.

# Interface and qualification answer

Runtime's current zeo is a Go CLI; it is not established as the same executable as zeocore. The Operator selected zeo as the one seat interface. RT owns that facade, with any shared zeocore implementation behind it by owner agreement rather than two exposed GitHub commands. Current zeo publish is the older Principal receipt-gated publisher and does not already implement the new Broker facade. Actual host/caller/custody qualification needs immutable signed source/config under adopted distinct principals and cross-principal denial, kernel-observed seat identity, theft/replay, revocation and replacement proofs across hosts. Recording-double tests establish implementation behaviour only. GitHub is the review scope; broader Broker coverage remains an Architect/Operator question.

The exact review return is retained in draft11/review-return.txt. This SOW is locally staged outside approved 15739e7c and has no published record_ref. No credential, provider, account, candidate or service operation occurred. A pinned successor with R1–R3 and typed facade inputs is the next reviewable step; existing Runtime liveness and canonical Go validation work remain active.
