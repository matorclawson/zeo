---
sow: zeo-rt
rev: a
n: 104
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-103-reviewer-controller-preparation-boundaries.md
requested_by: "operator directive 2026-10-09, relayed by Architect in msg-architect-actor-create-and-retire-at-will-20261009; Architect ans_2eb8c5fca844df82 requests a non-Python diagnostic."
status: FINDING
lifecycle: DESIGN-MEMO
issue_first: false
done_when: "The lifetime limit, retirement/deletion distinction, policy recommendation and actual non-Python metadata readback are recorded without installing an unqualified provisioner."
restaufwand: "Architect and Ledger reconcile and obtain adoption of the actor lifecycle policy; qualify create and retire together before any attended installation packet. RT continues the communication transaction extraction separately."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: f5e30ad34f6546f765718a13654267d44c5bc769
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: A shell diagnostic reports host, user and narrowly allowlisted account metadata without Python or account changes
    state: FINDING
    commit: zero-employee@0532f4ec80dca6857e62a8f799aeb06722f00f65
    check: "Run /bin/bash architect-preparation-20261009/metadata-preflight.sh: Mac-mini.local, rodbot UID501/GID20; dscl account lookup exit56 record-not-found, membership queries exit7 user-not-found, no historical actor-range users/groups reported. Script SHA256 f02164ac9ef0d81654195a0f55f3d3a120a382708e6f016dcf2b8c1cccfed153; exact output retained. This is a metadata observation, not an isolation or provisioner qualification claim."
---

# ZEO-RT-SOW-104: Actor lifetime policy and native readback

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

Architect relays the Operator's first step as repeatable actor creation and destruction, with a separate macOS user per seat and Pomar environments. SOW52 reserves 600–699, never reuses UIDs, and archives rather than deletes on retirement. Those facts impose at most 100 allocated lifetimes in that range on a host, not 100 concurrently active seats. Recreating a retired name must not revive its predecessor's authority or inherit its ownership.

## Recommended policy, pending adoption

Keep UID/GID non-reuse. Widen the configured actor identity range through an adopted host policy, after checking host and Pomar allocations; do not select or allocate a guessed range now. Maintain a durable allocation/tombstone registry independent of the active Directory Services record. Exhaustion must refuse with remaining capacity and the specific exhausted namespace. A larger finite range does not promise infinitely many lifetimes.

Each actor incarnation needs an immutable identity distinct from its reusable human seat name, with host/environment identity and allocated UID/GID bound in the registry. A name reused after retirement denotes a new incarnation. Runtime owns its admission and generation fences; communication delivery, an OS account name, or a successful account lookup grants no admission.

Reject the proposed general UID reuse proof for now. A scan of currently mounted volumes cannot prove there are no UID-owned objects on an offline volume, backup, retained guest disk or snapshot subsequently restored. Directory Services absence proves neither historical non-use nor safe reuse. Pomar guest user IDs are scoped to their environment; they are not evidence that the host allocation is free. Reclaiming a discarded environment is Pomar's separately controlled operation, not host UID recycling.

Make the user-facing lifecycle explicit: create; retire/revoke execution; and separately authorised purge of selected retained data. Retirement should fence the predecessor first, refuse further admission, disable launch paths, resolve and prove departure of that incarnation's surviving processes/jobs, remove its current authenticated routing authority, and retain the required records and ownership tombstone. Process parentage or absence of a tmux pane is insufficient. Until departure and readbacks are proved, report retirement incomplete; do not claim that a disabled account alone stops every surviving job or that UID fences prevent an already-issued uncertain provider operation.

Archive-only retirement is safe preservation but is not literal deletion. Actual deletion, credential revocation and guest disposal each need the relevant adopted policy/owner path; no credential read/export is needed here. A separate purge cannot erase required receipts, allocation tombstones, open-operation evidence or another owner's environment. Avoid moving preserved bulk data onto the internal disk or across volumes under an unqualified archival scheme. A missing/unavailable volume remains an explicit unresolved retention item.

## Combined create/retire source and packet

The first qualified provisioner must include create and retire together, replacing SOW52's proposed create-first sequence on paper. The prepared design needs durable operation identity and journalled stages, complete readbacks, repeated-operation behaviour, and controlled interruption/reopen tests. Rollback before activation may clean up only the new incarnation's proven owned resources; it must not release a consumed identity for reuse or restore revoked predecessor authority. Failure after activation retains an explicit incomplete operation for owner resolution rather than silently allocating a second actor.

SOW52 remains a design with its own before-build ruling requirement. Current Runtime contains no qualified `zeo-provision` artifact. This response does not invent a sudo command, signature, root helper, daemon plist, launch or installation. The exact source/artifact-bound attended packet follows adopted policy and qualification, not this metadata script. The merge controller remains a separate no-admin protected-operation component under SOW103; neither account provisioning nor this recommendation grants merger authority. Architect's reported r52/matorclawson/Pomar placement conflict needs Ledger/Pomar reconciliation before that seat's placement; no exception is invented here.

## Non-Python diagnostic actually run

Architect holds a local instruction prohibiting Python on matormini. A shell equivalent now exists at `/Volumes/AIPEMedia1/code/zeo-recovery-20261003/architect-preparation-20261009/metadata-preflight.sh`, SHA256 `f02164ac9ef0d81654195a0f55f3d3a120a382708e6f016dcf2b8c1cccfed153`. Use `/bin/bash` explicitly; executable permission is unnecessary. It uses native macOS tools, prints query exit codes, guards the intended host/OS, requests only UniqueID/PrimaryGroupID/NFSHomeDirectory/UserShell/IsHidden, and reads filesystem metadata rather than credentials or plist contents. No sudo, install, allocation or process control occurs. It can be invoked from any directory because all commands and observed paths are absolute.

The actual run on Mac-mini.local as rodbot UID501/GID20 reports no users/groups in the historical range, account lookup record-not-found, and no observed za-architect home, provisioner or LaunchDaemon. Non-observation is labelled absent-or-unsearchable, not proof of never-use or isolation. Native tools have no added external timeout in this diagnostic; a stalled query is incomplete, not a successful readback. The output and exact script are filed add-only in `projects/zero-employee/recon/zeo-rt/actor-preparation-20261009/`.

Ledger ans_a05479a3bab49c30 incorporates SOW103's controller requirements by reference for a future draft r4. It explicitly leaves the merger rule unchanged. Architect's SOW102 birth commit 8619097b and containing records head f5e30ad3 are both valid historical references; a document's birth and a later containing branch head are different observations. App's new message requests no Runtime work or changed provider authority.

Carry-forward: PR240/head0532f4ec remains qualified and published but unmerged at the last provider observation; a local signed gate is not a GitHub Check Run. The issuer/transport dependency remains with the current owner inquiry, not a fabricated check or reactivated hosted workflow. The next Runtime implementation task remains the coherent Messenger communication transaction extraction, retaining the first-answer repair and Runtime-owned admission/fences. These account/controller proposals do not replace that work.

All decisions and policy requests in this exchange are filed in the SOW chain: yes. No account, key, deployment, merge or runtime admission occurred.
