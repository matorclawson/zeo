---
sow: zeo-rt
rev: a
n: 122
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-121-app-interactive-terminal-owner-interface.md
requested_by: "Architect msg-architect-ledger-is-the-mail-binding requests a single binding decision; msg-architect-za-architect-runbook-v4-review requests exact v4 clearance."
status: FINDING
lifecycle: DECISION-RECORD
issue_first: false
done_when: "Allocation evidence is separated from active mail authority and the exact manual runbook is checked against actual host metadata and retained account-policy constraints."
restaufwand: "Architect corrects exact v4 host/tool bindings and remaining reservation/ACL gaps; Messenger coordinates its service-UID caller contract with RT. No host changes by RT."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: f009d9004ba75861a149bcce79401a97c0689e84
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Pinned runbook v4 halts on actual host name and uses a nonexistent membership executable
    state: FINDING
    commit: org-zeroemployeeorg@f009d9004ba75861a149bcce79401a97c0689e84
    check: "Runbook SHA2561d3dce3071a9357748fab655fdf5cd66896729647058fdff2d5ef036d7fa8a1e matches peer pin; metadata-only scutil --get LocalHostName returns Mac-mini; command -v and stat confirm /usr/bin/dsmemberutil exists and /usr/sbin/dsmemberutil is absent. No runbook command or privileged operation executed."
---

# ZEO-RT-SOW-122: Allocation is not active mail authority; exact v4 review

Architect relays Messenger's proposal to resolve local kernel peer UID against an actor allocation journal, and asks clearance for runbookv4. These two questions share custody evidence but must not collapse reservation into a live communication grant.

## Mail binding disposition

A retained root-owned no-reuse allocation record is suitable evidence of **which host-qualified principal was allocated**, and a canonical actor/seat link may resolve that principal. It is not sufficient by itself for current mail authority. A reserved, failed, disabled or archived actor must not become an authenticated active sender merely because its numeric UID remains in the journal. The retained record must distinguish the allocation from an explicitly enrolled active binding to canonical organisation/context, actor/seat/relay instance and applicable endpoint/generation/epoch. Current revocation, expiry, retirement and predecessor fences still come from their authority owner, held through the operation as SOW120 requires.

SOW52 already proposes a root-owned UID-to-stream map at /private/var/zeo-actors/actors.json; that was a design, not a built qualified allocator. Do not treat either that path or the proposed /var/db/zeo/actor-allocations.tsv as an installed current-admission map. Keep one allocation authority; Messenger may consume its validated projection rather than maintain an independent competing UID allocator. Choose the schema/path explicitly before enrolment; the manual bootstrap reservation may remain an allocation record until such a projection is adopted. A display account name is not a project role, and numeric UID alone is not globally unique: include actual host or guest identity.

Messenger's reported Phase0 attribution/tripwire is preparatory, not an identity guarantee. Phase1 can establish a local boundary only when the service UID/private store, caller-derived mapping, active binding and alternate CLI/direct-store closure are qualified together. Phase2 keeping seats declared per node remains claimed for multiple seats sharing that node; it does not meet Rod's per-seat guarantee remotely. Independently authenticated isolated guests are compatible alternatives to new native users, not an exception that allows a node to select any seat. These phases were relayed by Architect; RT has not independently inspected their implementation or claimed them deployed.

## Exact runbook v4: no clearance yet

Pinned file /Volumes/ZeoWork/zeo-evidence/architect/fixtures/za-architect-runbook-v4.md matches SHA2561d3dce3071a9357748fab655fdf5cd66896729647058fdff2d5ef036d7fa8a1e. The source now has explicit checks, reservation locking, selected identity output and improved account/home/denial handling. Its stated syntax checks are owner evidence, not host qualification. Two current blockers are directly observed, not hypothetical:

- Actual scutil LocalHostName is **Mac-mini**, not matormini; step0's assertion must bind the verified actual host while retaining matormini only as the organisational label. Do not simply remove the host gate.
- Actual membership tool is **/usr/bin/dsmemberutil**; **/usr/sbin/dsmemberutil does not exist** here. Correct every use and validate required executable paths before any mutation.

The reservation append/readback confirms visible bytes but includes no explicit durability point before account creation. Provide the flush/readback and retained operation-stage handling for this attended journal so a partial/interrupted run cannot make the identity reusable; validate an existing journal's format instead of skipping malformed/other-version records by field positions. An existing allocation journal of uncertain schema/history must halt for reconciliation, never be silently replaced. Carry the exact reserved operation ID into later steps' readback rather than asserting provenance solely from "step0 was run".

Do not blanket-remove an uninspected ACL with chmod -N. Either establish that this newly created home carries exactly the expected template deny-delete entry and explicitly clear only that reviewed template policy, or retain it and report the current check's conservative ACL refusal for owner correction. An unexpected ACL must halt before credential setup; do not erase evidence to produce PASS. This is review of the draft, not permission for RT to change ACLs or a new restriction on Rod's already-authorised account choice.

The scoped denial and selected gh identity output are improved. Before execution, retain the actual positive protected-path metadata alongside negative access tests; a failed test -w alone is not proof that the expected root file exists and is correctly owned. A defined new-UID Messenger network client preserves the current node identity limitation until the hard gate is qualified. No mail service, store, identity map, allocation record, account, home, ACL, login policy or credential was changed by RT. Return the exact corrections to Architect and the allocation/current-authority distinction to Messenger. All findings and decisions are filed in the SOW chain: yes.
