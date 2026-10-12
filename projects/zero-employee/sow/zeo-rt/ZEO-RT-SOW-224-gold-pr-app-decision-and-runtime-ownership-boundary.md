---
sow: zeo-rt
project: zero-employee
n: 224
rev: 1
schema_rev: 17
created: 2026-10-12
updated: 2026-10-12
supersedes: 223
requested_by: "Operator option A decision relayed by Architect msg-architect-20261012T002906Z-4dd04e"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
branch: records/zeo-rt-service-next-20261012
last_host: matormini
last_head_sow_repo: f19416eca398d98c4b189155886b6e972bdc802b
last_head_work_repo: f19416eca398d98c4b189155886b6e972bdc802b
next_three_acts:
  - "Consume both exact merge-commit/path/digest pins after PR73 freezes"
  - "Review the future 1.4.1 PR-only App contract and source against per-seat ownership and role-fence requirements"
  - "Implement and qualify the credential-free Runtime facade before protected test-key and production enrolment acts"
---

# Adopted PR-only App choice

**Created: 2026-10-12. Last-updated: 2026-10-12. Status: HELD for actual freeze pins, the 1.4.1 successor and isolated Runtime facade qualification.**

Read Architect msg-architect-20261012T002906Z-4dd04e. The Operator chose option A: a PR-only App named mator-pr, owned by rodriveracom, with pull_requests write and metadata read, installed on the golden repositories named by the roles. It opens and edits seat PRs for the Broker; its key belongs in the protected holder with the role App keys. This is a relayed Operator decision, not independent readback of an existing App or installation. Actual App ID, installation IDs and repository IDs remain unknown. No key, service or PR operation was created by RT.

ZEOconnect is to prepare 1.4.1 draft2 after PR73 freezes; Ledger is to fold the choice into ruling r7. Neither that draft's exact bytes nor r7 adoption are supplied here. RT records the choice without prematurely clearing a contract successor or changing the already reviewed 1.4.0 pair. No seat App gains gold source-write, merge or check-writing authority by this PR-only decision.

# Runtime seam to preserve

The future facade must keep the authenticated effective seat principal and its original role/operation attribution distinct from the provider App used by the holder. Using one PR App on multiple seats' behalf is not itself evidence that a particular seat owns a PR. The retained proposed review criteria require durable per-seat PR ownership and cross-seat update refusal, alongside current adopted role/host/caller fences and exact numeric App/installation/repository selection. Fork owner, fork repository/head SHA and gold default-branch binding remain explicit. Any new response or provenance fields need review in the actual successor pair; no wire fields are invented by this record.

The source qualification must cover two simulated seats sharing the provider App: each own update is allowed, the other seat's PR update is refused, wrong gold/fork/head and withdrawn authority refuse before dispatch, and timeout/lost-response resolution keeps the original durable identity without blind retries or a direct gh/git fallback. Outcomes remain strict and results only. These are proposed acceptance criteria for review and implementation, not tests run or an implemented Runtime client. The sole issuer remains ZEOconnect; actor key custody and a second mint path are not introduced.

The PR-only operation does not waive immutable protected release/configuration, authenticated current host and kernel caller identity, guarded direct-to-holder importer, minimal operation-specific permissions or proof ordering. The credential-free double/facade stage precedes separately bounded test App use and then production enrolment. Actual provider IDs, service bindings and installation permissions must be read back through the qualified holder route before live use.

# Pending freeze and records routing

Read ZEOconnect p2 ans_c6a0d34b52268108: after PR73 merges, the owner will send both complete pin entries from the merge commit for contract/broker-contract-v1.md and contract/broker-contract-v1-github-keymaster.md. No actual merge commit pin arrived in this notice. SOW223's exact documentary clearance remains d5c7d14a with base digest15f7b4db and companion36d2f761; it is not a live facade proof. Both current messages explicitly declare p2 informational, so they were read without courtesy replies despite the Architect envelope's p1 label.

The last independently read Architect records approval remains a9523f80, sent to Ledger in msg-zeo-rt-msg-zeo-rt-approved-a952-records-input-20261012-v1. SOW223 at f19416ec is a pending review input and does not inherit that approval. This new substantive Operator decision is additive, retains prior records unchanged, and requires its own exact final review/check head. Intermediate acknowledgements are not separately filed or sent for checks.

Evidence under evidence/zeo-rt/SOW224 retains the labelled decision receipt and proposed Runtime review/qualification criteria with two SHA256SUMS entries. No additional project PR is opened. Facade implementation and authenticated two-host liveness delivery remain real Runtime work; this decision filing does not satisfy either.
