---
sow: zeo-rt
rev: a
n: 119
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-RT-SOW-118-architect-readback-error-propagation-review.md
requested_by: "Architect ans_c8b9a881ad232c77 requests a yes or no review of manual account runbook v3 before Operator execution."
status: FINDING
lifecycle: DECISION-RECORD
issue_first: false
done_when: "Exact v3 is read and its outstanding safety and readback gaps are returned as a bounded source review."
restaufwand: "Architect corrects the packet and returns its exact hash; Operator executes only the attended packet he chooses. RT does not create accounts or install credentials."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-interrupted-answer-20261009
last_host: matormini
last_head_sow_repo: 650882a5eb93803f02c33fcc4b61f66cc3ac3b38
last_head_work_repo: 0532f4ec80dca6857e62a8f799aeb06722f00f65
ledger:
  - claim: Manual runbook v3 remains unsuitable for clearance because error handling and allocation home and isolation readbacks are incomplete
    state: FINDING
    commit: org-zeroemployeeorg@650882a5eb93803f02c33fcc4b61f66cc3ac3b38
    check: "Read all 81 lines of exact v3; SHA256 db90025d1b76806531d7b4a46f8bb8259b95191b30bedceb590b6cef78756dab matches before and after read. Shell source reasoning only; no command from the runbook executed."
---

# ZEO-RT-SOW-119: Manual Architect runbook v3 disposition

Answer to the requested yes/no is **no for this exact v3**. Its changes address much of SOW117, but source inspection still finds the following concrete gaps. This does not withdraw Rod's manual bootstrap choice or demand a qualified automatic provisioner. The review concerns only this proposed attended packet.

Exact file /Volumes/ZeoWork/zeo-evidence/architect/fixtures/za-architect-runbook-v3.md, SHA256db90025d1b76806531d7b4a46f8bb8259b95191b30bedceb590b6cef78756dab, stable before/after.

1. Allocation step0 uses dscl-to-awk pipelines and a grep "no output" expectation without validating each read exit. Failed DS queries can therefore look unused; failed grep can look unconsumed. Assert actual host/admin first, use absolute tools and explicit success checks, parse validated output, and distinguish grep no-match from read failure. Assert both proposed user/group names and numeric IDs absent. The retained journal must be a positively verified root-owned regular file in a root-owned private directory, not a symlink or a silently re-owned pre-existing path. Create it exclusively if new; check existing records rather than repairing their owner blindly. Bind a unique operation ID, actual host and stage. Serialise the reservation check/append or expressly establish exclusive allocation custody across that operation. Only a successful append with readback may proceed. Do not erase consumed records on failure.
2. Home step5's ls -ld does not show emptiness, provenance or resolve a symlink. Sysadminctl may already create the home. Require absence before creating the user, then positively bind any newly created real directory to this operation, check its contents/provenance and reject symlink/unexpected content before recursive chown. A generic "empty and just created" expectation is not that check. Validate exact DS UID/GID/home/shell after creation, not only PrimaryGroupID.
3. Each privileged step needs explicit success/readback handling. The staff command currently hides stderr and forces success with true; preserve the result and handle only a verified already-absent case. The volume-owner pipeline must first obtain a successful single GeneratedUID and successful APFS query, then examine the full matching record rather than grep -A2: truncated or failed output is not a negative proof. Unknown secure-token/owner state must halt before credentials. No token-policy mutation is authorised to RT.
4. The packet still omits SOW117's scoped denial checks for access to other-seat homes, the protected Runtime boundary and sudo authority as za-architect. Define the protected paths and metadata-only probes with their actual owner; do not substitute broad permissions changes or guessed sensitive paths. These are prerequisites to credential placement, alongside positive private-home and account metadata. Successful id alone proves identity, not those denials.
5. Step6 says custody is NOT_APPLICABLE before credentials. At PR3 the account's existence enables custody regardless of token creation; there is no credential-enrolment state input. Treat this pre-credential observation as unestablished, and correct the expectation rather than weaken the final check. SOW118's error propagation fixes remain relevant before onboarding output supports cutover. For step7, non-secret identity/config readback should be explicitly selected; do not pass every line containing "Token" into a report. Token contents/scopes and private prompts are not requested.

The network-only Messenger route and retention of the current session/publication path are correctly scoped. No account, journal, permissions, credential, login policy or service was changed. RT returns this exact disposition to Architect, which owns revising its packet and qualification. All findings in this round are filed in the SOW chain: yes.
