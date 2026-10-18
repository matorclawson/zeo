---
sow: zeo-rt
rev: a
n: 129
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-128-runtime-core-supervision-qualified.md
requested_by: "Architect exact-head supervision review and ZeoConnect bounded contract review; Operator's Runtime core focus remains active."
status: HELD
lifecycle: DECISION-RECORD
issue_first: false
done_when: "The generation-change recovery outcome is regression-tested and qualified at a fresh exact head; Broker review preserves existing refusal and observation semantics."
restaufwand: "Add the requested generation-change reopening regression and a named durable supervision hold; qualify any changed source head. ZeoConnect must narrow draft 2's precedence wording before RT clears it. Publication remains held on the operative App identity route."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-supervision-recovery-20261010
last_host: matormini
last_head_sow_repo: 9e3fea54d487c00c6e00a357dca77d85e6822cb5
last_head_work_repo: 639d127b417eda4f41317cb3069d8975d9bdbfb5
ledger:
  - claim: Persisted supervision intent with an ended generation currently returns an endpoint mismatch repeatedly
    state: FINDING
    commit: zero-employee@639d127b417eda4f41317cb3069d8975d9bdbfb5
    check: "Source review: Store.Endpoint layers GenerationEnded, durableCommand validates the immutable command against that endpoint, and both tick call sites return the validation error without s.hold. A focused reopening regression and fresh qualification remain pending."
  - claim: Broker draft 2 is not cleared while its new precedence list omits controls-unavailable and collapses stop shapes
    state: HELD
    commit: org-zeroemployeeorg@f9de174d
    check: "Read exact proposal bytes SHA256 dacf7ca4ae28ebe2da008a848f783236b0cd2989f1dba31021468a7792523e07 against independently verified 1.2.1 contract pin707bb91b/dc2e951f. No Broker execution or qualification by RT."
---

# ZEO-RT-SOW-129: generation recovery and bounded Broker review

The old Architect v6 wake is already answered. SOW127 remains the exact source-review decision for SHA256 `851a228b71f1eee61ff3476a3d662085eec87eb5b569744fa2fa5421cd39b052`; no repeated bootstrap review, account creation or admission follows from it.

Architect independently reviewed source head `639d127b` from the verified bundle and approved it, with one concrete question: whether ending an endpoint generation between persisted intent and reopening durably holds the supervision cycle. The source currently validates against the newly layered generation, returns `lifecycle.command_endpoint_mismatch`, and repeats that error on later ticks. It does not mint a successor command, but it also does not commit a named supervision hold. The requested regression will use the existing fenced `Store.EndGeneration` mechanism in principal and peer interruption cases. The intended small correction uses existing `s.hold` for an exact generation mismatch, preserves the original intent/command and refuses fresh provider effects. Other I/O and admission errors must retain their existing semantics. No changed-head passing claim is made here; SOW128's green receipts remain historical and exact to639d127b.

ZeoConnect draft 1 is superseded. Draft 2 at full commit `f9de174d` and path `projects/zeoconnect/design/contract-proposals/1.2.2-connection-binding-changed-code-draft-2.md` has SHA256 `dacf7ca4ae28ebe2da008a848f783236b0cd2989f1dba31021468a7792523e07`. RT accepts the code name `connection_binding_changed`, header-only negotiation, bounded error scope and the expanded fixture intent. RT has no consumer relying on the old unfenced changed-key/re-enrolment ordering, and agrees that a used key's request conflict precedes this new unrecorded400. This is neither a retry grant nor a new occurrence admission.

RT cannot clear the whole draft's new precedence list as written. Its item2 says only “A stop: the §9 403”, omitting the existing `controls_unavailable` precedence and §9's orchestrated `failed_safe` stop shape. Preserve those existing shapes and outage precedence explicitly, or state that this list is a delta governing only changed-request versus re-enrolment ordering, subordinate to unchanged §9/§6a.2.6 control rules. Preserve the existing recorded ambiguous-effect reconciliation semantics; this fresh-invocation400 must not be used to reinterpret an uncertain earlier effect. For the listed fixtures, assert no custody/provider call or new outcome for the400/conflict/422, preservation of the original used-key record, and exact replay without dispatch. Existing suitable fixtures may be cited or extended; no new runtime machinery is requested.

Runtime remains responsible for durable actor execution, exact generations and predecessor fencing, isolated supervision and real resource admission. Messenger and Broker implementation stay with their owners. Source and records publication remain held pending the operative App route; this is a local-only record for the existing importer, not a remotely available record_ref. No merge, deployment, restart, live actor input or runtime admission was performed. All decisions, findings and pending work are filed in the SOW chain: yes.
