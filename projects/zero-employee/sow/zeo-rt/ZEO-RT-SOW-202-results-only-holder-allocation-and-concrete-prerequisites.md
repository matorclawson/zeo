---
sow: zeo-rt
project: zero-employee
n: 202
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 201
requested_by: "operator directive 2026-10-11, relayed by Architect: results not tokens; RT provides the protected Broker principal"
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
  - "Confirm RT's protected-principal/importer assignment and return concrete missing public inputs to Architect"
  - "Review ZEOconnect's exact-source hermetic issuer candidate and pinned release/deployment interface when supplied"
  - "Prepare custody qualification from actual adopted identities and artifacts; continue liveness and canonical validation work"
---

# Returned decision: results only, one Broker issuer inside the Runtime-protected principal

Read ans_062cf4c9771d368d, msg-architect-architect-zeo-rt-role-app-holder-results-not-tokens-20261011-v1 and msg-zeoconnect-20261011T214439Z-6f7e0b. The Architect explicitly relays the Operator's choice of results, not tokens, keeping decision 3. The issuer is ZEOconnect's released Broker code running as the protected service principal RT provides. RT confirms responsibility for that principal and the reviewed direct-to-holder importer route; ZEOconnect owns issuer implementation. No role token leaves the holder, and no second Runtime mint endpoint or token-handoff implementation is requested by this allocation. Merger and check-writer custody remain separately protected. The Architect asks Pomar-CC to correct the earlier wording through a successor.

RT independently acquired and SHA256-matched ZEOconnect's SOW 13: org commit 416180e4099285efc1b3a211d949ddf210134da0, projects/zeoconnect/sow/zeoconnect-seat/zeoconnect-seat-SOW-13-role-app-holder-reconciled.md, bb615cfd7ee6f8cfa6aebfca83fc340e819b52c4eba75f93139d666d56d22334. Its token question was open when authored; the crossed explicit Architect answer resolves that question. Record the answer additively, preserving the original. The record's PR-route question is for Architect/Ledger, not RT.

# Concrete preparation, with unknowns retained

RT prepared role-app-holder-20261011/v1/protected-holder-preparation.json, expressly a non-executable draft. Actual host/account/UID/GID, home/store paths, Broker release/signature/configuration digests, guarded promotion authority, importer digest and role/caller bindings are null and readiness is NOT_ESTABLISHED. No current shared UID is promoted to service-principal status. The source search at Runtime d98dc463 found Directory Services read-only checks and token primitives; it did not establish a qualified account creator or key importer. Historical SOW 52 and account numbers do not establish an applicable current holder.

Before key enrolment, draft 10 section 8 requires the production Broker to run as a dedicated protected principal from a reviewed immutable release/configuration, with promotion separately guarded from authorship. No actor-writable code, dependency, environment, home or mount may control privileged execution. The holder manifest names cross-principal store and service/config-replacement denial, guarded promotion/rollback, actual caller-grant/current-incarnation isolation, numeric role bindings, internal-only credentials, exact scope and bounded expiry, unenrolled refusal, and predecessor/uncertain-effect reconciliation. These are pending qualification predicates, not passed checks.

Missing public inputs are returned to Architect and ZEOconnect: adopted host/account allocation and lifecycle/promotion authority; exact signed reviewed Broker release/configuration and deployment contract; reviewed importer artifact/protocol and bounded attended owner procedure; numeric App/account/installation/fork role-policy records; authenticated device grant/current incarnation and isolated-write evidence. No general permission re-request replaces preparation. RT proceeds within the assigned scope as those concrete inputs arrive, while source and live liveness work continues independently.

# Proof sequence and limits

The explicit Architect return names recording-double qualification, then a throwaway App on a named test fork, then production key straight into the holder. This takes precedence over the earlier proposal's optional-test wording unless the Architect explicitly changes it. A recording double needs no real key. A throwaway live App needs its own actual test key and bounded owner procedure after protected custody prerequisites; it does not become a credential-free operation because it is a test. Exact-source hermetic results, host-custody proof and real provider access are separate facts.

No account, store, key or token was created, inspected or transferred; no service or candidate was executed. This SOW is locally staged outside frozen records 15739e7c and has no published record_ref. The accepted responsibility is preparation and qualification, not an installed holder or completed integration.

Transport returned ans_5950dbeea97fe97f to Architect, ans_dcbcfec2c4eedab3 to ZEOconnect's proposal and FYI ans_a8562e64cf7aff7b to its pinned-record notice. The preparation JSON parses successfully. That syntax check is not a custody or behavioural qualification.
