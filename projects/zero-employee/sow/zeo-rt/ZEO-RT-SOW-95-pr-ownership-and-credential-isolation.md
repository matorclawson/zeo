---
sow: zeo-rt
rev: a
n: 95
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-RT-SOW-94-architect-ownership-and-bootstrap-status.md
requested_by: "Operator asks who opens and merges PRs under the role-App rollout and how actors are prevented from hijacking the Architect account."
status: FINDING
lifecycle: RECON
issue_first: false
done_when: "Current ruling ownership and GitHub permission facts separated from proposed and unqualified credential isolation; rollout blockers and tests identified."
restaufwand: "RT role admission and isolated credential operations, Pomar protected transport and provider restrictions require qualification before rollout. Broker source review and interrupted-answer regression remain active."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-archive-salvage-20261009
last_host: matormini
last_head_sow_repo: 59481988bbdadb6a6a41ea34cce9477c6aec0fe6
last_head_work_repo: fde3836f1e8340d8c7bd5b835a25f3b12505a915
ledger:
  - claim: RULING-467 separates fork integration, Architect batch PR creation and Operator gold merge; role identity alone is not credential isolation
    state: PROGRESS
    commit: zero-employee@fde3836f1e8340d8c7bd5b835a25f3b12505a915
    check: "Read canonical RULING-467 clauses b,c,e,f,i,j, prior SOW81/84 and GitHub official App and PR permission documentation; no provider mutation, credential read or live negative test."
---

# ZEO-RT-SOW-95: PR ownership and credential isolation under role Apps

**Created:** 2026-10-09. **Last-updated:** 2026-10-09. **Status:** FINDING.

Rod asks who opens and merges pull requests and how actors cannot hijack that identity. This explains the current recorded policy, not a completed rollout or a new credential grant.

## Current adopted division

Canonical RULING-467, Git blob 2a2e9065e65b1cfbdaff88adb4a7fc22e7150c1e, SHA256 53eb2dbaf23e2e66eaaa3a28551a9bbfc4c54e47fd428dfa0c62702985783154, reserves these separate acts:

| Act | Identity and authority |
|---|---|
| Actor branch writes | Role App on its authorised matorclawson fork; records preserve project, seat and actor attribution |
| Integrate passed/reviewed work into fork/main | Project managing seat through its App; org records integrator is LEDGER |
| Open batch PR from fork to gold | Architect account matorclawson, through protected Runtime operations |
| Publish required check on gold | Separate status-only App, from CI system's own exact-commit fork/main record |
| Approve and merge gold | Rod as Operator; manual merge or GitHub auto-merge that Rod enables; merge commit and no bypass |

There are no PRs inside forks under R-36e. A singleton feature-branch batch remains a proposed exception to both R-36e and R-36i (SOW89), not an adopted permission. The ruling says one private App per role, scoped at mint to one fork and permitted work, rather than an independently proven per-project security boundary. Rod is Operator, not one of the four actor roles.

## GitHub facts and limits

GitHub installation-token activity is attributed to the App; user-token activity also acts on behalf of a user. Installation tokens expire after one hour and can be narrowed to selected repositories and permissions. Private keys have broader installation reach and must be protected. Official source: https://docs.github.com/en/apps/creating-github-apps/about-creating-github-apps/best-practices-for-creating-a-github-app .

Creating a PR accepts App installation tokens with pull_requests:write; merging requires contents:write. Thus an App identity alone is no guarantee against merging if it also has contents:write on that repository. Repository rules and separation of installations matter. Official source: https://docs.github.com/en/rest/pulls/pulls .

Commit author/email metadata is editable; setting the role bot author is attribution convention, not proof that only that role created the commit. Enforcement must authenticate the GitHub writer and validate trusted provenance against exact content. If an App-only commit-origin requirement is desired, it must be specified and tested separately from bot names or GitHub's generic Verified badge; historical imported commits and their authors remain historical evidence.

GitHub permits required checks to select an expected publishing App. Trust only that publisher and its authoritative exact-head CI evidence, never a role's self-reported green. Official source: https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches .

## Required protection and current unqualified work

Actor sessions must not carry the Architect's login, token, App private keys or Operator credentials. The credential-holding service must run outside actor-writable environments under an independently enforced OS/VM boundary; Keychain placement, a seat name and a mode0600 socket under the same UID do not prove that boundary. Its operation API must independently authenticate current actor/seat/generation, check adopted App/install/device/fork bindings and reject arbitrary account, repository, permissions or API requests. Token scope does not enforce branch/path restrictions by itself. A compromised actor must not obtain another role's token or submit arbitrary Architect GitHub operations.

Prefer keeping Architect GitHub calls inside this protected service, returning sanitised operation receipts rather than its credential. Fork batching must pin source head, target/base and policy, retain the gate and SOW references and recheck moving refs. Changed heads require fresh Operator approval. The independent status path must not accept forged fork statuses. Current private-gold account restrictions have a documented residual: a collaborator credential may technically merge an already Operator-approved, green batch; R-36a/f forbid it and R-36k detects it. Do not describe this as technically impossible without the venue proof or a strengthened adopted architecture.

Runtime owns role mint/admission and host helpers; Pomar owns protected controller/guest transport. SOW81/84 establish these responsibilities, with protected caller transport still a design gap and actual immutable App/install/device bindings not qualified here. Keep Operator hardware-key recovery independent of actors. Current source includes older delivery primitives and documents; their existence does not re-enable the superseded automated gold merge watcher.

Before asserting prevention, qualify refusal for stolen/stale generation, cross-role/fork mint, arbitrary credential proxy calls, actor attempts at gold writes/merge/settings, forged green, changed head after approval, and actor access to signer/account storage. Include actual provider ruleset tests required by R-36j. No such live negative test, key read, permission change, registration, rollout, merge, restart or admission occurred in this finding.

The Broker fa7c99c1 source review remains active, including mixed fenced/unfenced same-key claim ordering. The interrupted-answer regression and reserved coherent Messenger extraction remain Runtime implementation work. Messenger owner returned current main288e4d4887b16be243a0bc7131fb89fd781e92da and no overlapping messagelog writers in ans_a297e32853a9deb8; these are owner-return facts, not new test receipts. No own Runtime source change or fresh gate is claimed.
