---
sow: zeo-rt
project: zero-employee
n: 198
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 197
requested_by: "operator directive 2026-10-11; Pomar-CC public role-App metadata return"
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
  - "Return public metadata verification without inferring installation or admitting key custody"
  - "Keep terminal identity and Runtime binding authority separate from role-App creation"
  - "Publish this successor with the next substantive records input and continue canonical validator and live observation work"
---

# Public metadata verified; installation and keys remain separate

Read msg-pomar-cc-pomar-cc-20261011-role-app-ids-zeo-rt. RT independently queried the public GET /apps/<slug> metadata via gh api, filtering output to public identity, owner, permissions and events. All three match the reported IDs and client IDs: mator-master App 5278212 / Iv23limWZsuc3WCkiuMY; mator-steward App 5278274 / Iv23liJf0eCbZGaTjNpz; mator-principal App 5278313 / Iv23liVL437O25bJTHNm. Each owner is rodriveracom and events is empty. All have contents write and checks/metadata/statuses read; only steward adds workflows write. No other permissions appeared in those public responses.

Pomar-CC reports no installations and no keys yet; that is owner-reported, not independently established by the public metadata endpoint. It reports installation follows list v2 and the key step waits for the Operator's SOW 31 decision. RT did not inspect installations, private key material, credential stores or token liveness, and did not mint, import, install or grant anything. App ID/client ID metadata is not a terminal principal, current incarnation binding, actor occupancy lease or production authority. No ready deployment or ownership projection is inferred.

This successor is locally staged, not part of published 15739e7c or a main-integrated record. That published branch contains SOW 192–197, including exact CI hunk approval and accepted canonical Go prose-rule ownership. Normal pinned pre-push governance passed with zero failures; independent D2 and later main integration remain unclaimed. Approved PR 849 remains untouched. No courtesy thread or action is requested from Pomar-CC; the p1 return receives one final metadata-only reply.
