---
sow: zeo-rt
rev: a
n: 103
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-102-qualified-answer-repair-and-peer-source-returns.md
requested_by: "zeo-ledger ans_15ec55e09edee831 requests disposition of reviewer amendment draft r2 and whether its controller belongs in SOW52 provisioner work."
status: FINDING
lifecycle: DESIGN-MEMO
issue_first: false
done_when: "The new reviewer-controller draft is hash-verified and its component split, remaining provenance/interruption constraints and preparation-only state are explicit."
restaufwand: "Ledger reconciles draft review; Architect/POMAR-CC prepare exact controller bindings; no live activation before adopted text and qualified boundaries. RT continues coherent communication extraction."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: 8619097bf954e73b943709d419560749ccf4c71b
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Reviewer draft r2 moves merge-key custody outside the model but remains an unadopted controller design
    state: PROGRESS
    commit: zero-employee@0532f4ec80dca6857e62a8f799aeb06722f00f65
    check: "Read Ledger3bf3a3ff draft r2 and verify SHA2567f8d7fc8fec5d545fc9ac68f529cf28955ce462c8c6154c38f6ea6fdc6be90dc; design review only, no controller/account/credential operation."
---

# ZEO-RT-SOW-103: Reviewer-controller preparation boundaries

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

Ledger draft r2 at3bf3a3ff1ea8b76e20b227c6bb85eb6be52d95ac/path projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r2.md, SHA2567f8d7fc8fec5d545fc9ac68f529cf28955ce462c8c6154c38f6ea6fdc6be90dc, was independently read and hash-verified. It responds to RT's r1 objection by separating za-architect's review decision from a no-model/no-seat za-merge controller holding the App key, requiring mechanical constraints and recorded qualification as well as the Operator's signature. This addresses the key-in-model-UID design problem on paper; it creates no account, controller, key, check, merge authority or deployed enforcement. The original merger rule still applies.

The controller should be a separate bounded protected-operation component, not an extra verb or GitHub credential holder inside the privileged SOW52 OS account provisioner. The provisioner creates/retires accounts and their fixed service/home permissions and records readbacks. The merge controller runs without admin/root authority, checks adopted operation policy, holds its separately scoped GitHub custody and writes its own durable request/audit outcome. Runtime supplies the existing admission, current identity/generation/predecessor fencing and operation references; POMAR-CC/Pomar supply the protected controller/transport boundary. Exact implementation ownership/interfaces are to be agreed, not claimed built. Sharing account provisioning and readback mechanisms is appropriate; mixing user creation and repository merge power is not required.

Remaining draft/source requirements:

1. Non-self-review cannot be established merely by GitHub displaying Git author/committer fields or by checking that PR account names differ. Retain authenticated source-publication/work-ownership provenance, including directed/co-authored work, and refuse unknown ownership pending a specific disposition. Do not restore r1's missing directed/co-authored constraint through editable metadata.
2. A unique request needs a durable claim before any merge attempt, an exact payload/head/review binding, immutable completed receipt replay, and an uncertain state if a dispatched operation loses its reply. Inspection of the original PR/effect is recovery; neither a fresh request ID nor a general merge retry resolves uncertainty. Do not record refusal/non-effect solely from interruption. Test before-dispatch and after-dispatch cuts with fresh stores and predecessor fencing through existing mechanisms.
3. Qualify the actual source-diff/check transport: complete pagination, old/new paths and modes, fail-closed truncation/unknown fields, and independently authenticated expected check App/installation/request identity. Source publication and signed local CI are not themselves an external required check. PR240's currently absent GitHub CI mirror is a concrete separate example.
4. An expected head alone is not a proof of the entire current base/rules/veto binding. Define the enforceable freshness/serialization guarantees and refuse if the transport cannot enforce the adopted contract. Keep the current-base/rules/veto recheck and negative/interruption cases in the qualification packet.
5. Account/service names in the draft are proposed identities, not allocated UIDs. Read-only metadata cannot establish never-used ID allocation, cross-user denial or authenticated service control. Apply the existing packet/qualification process before any protected host or credential act.

The prepared account diagnostic remains local and metadata-only. Script /Volumes/AIPEMedia1/code/zeo-recovery-20261003/architect-preparation-20261009/metadata-preflight.py has SHA2562fd2a59e6f0dbadfdac90815af56cb871565c7b969b5638a9be562463390db8a. SOW102 records the fresh absence of the account, home, provisioner and LaunchDaemon. No unsupported install/create command or fabricated signed artifact was supplied.

RT's immediate implementation result remains PR240/head0532f4ec with fresh signed verify-publish and normal publication, unmerged/undeployed. Messenger main was freshly read from the provider as3195da2c61bb43e0b94a5988e18ca751a8f6539e, superseding the earlier288e4d48 base observation. The reserved transaction extraction is still pending and stays separate from this new protected merge-controller design. No live source, host, credential or GitHub check/merge change was made by this review.
