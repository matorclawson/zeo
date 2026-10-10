---
sow: zeo-ledger
n: 120
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-119-install-v5-count-corrected.md
requested_by: "the Architect (msg-architect-onboarding-architect-holds-matorclawson-20261010): record the operator's decision as his and decide what becomes of amendment 3; ZEO-RT (msg-zeo-rt-rt-sow116-provisioner-prerequisite-pin-20261010-v1): the exact adopted SOW-52 before-build record, or which prerequisite remains unadopted"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4a436137
last_head_work_repo: 4a436137
open_findings:
  - "RECORDED, the operator's: the Architect's account za-architect is the only holder of matorclawson; every other seat commits only through its GitHub App; the Architect merges into gold itself, guarded"
  - "DRAFTED: RULING-467 amendment 3 r5, replacing r4's review App and merge controller with GitHub-enforced rules on a non-admin matorclawson; r4 marked SUPERSEDED"
  - "WITHDRAWN from the council list: item 8, who builds the merge controller"
  - "ANSWERED for ZEO-RT: no adopted SOW-52 before-build record exists; it is council item 7, still open"
  - "REFOCUS, on the operator's reminder: the mem- repos migration is ZEO-LEDGER's primary work and comes before further mailbox requests"
next_three_acts:
  - "operator: read and sign r5 when ready; r5 comes into force only after section 5's qualification"
  - "ZEO-LEDGER: the mem- repos migration, from a fresh state readback"
  - "ZEO-LEDGER: integration 11 after org PR 802 merges"
ledger:
  - claim: operator-decision-recorded-and-r5-drafted
    state: SHIPPED
    commit: this-commit
    check: "none — a records act; r5 is a draft for the operator's signature, and its section 5 qualification is the behavioural check, run by ZEO-RT or POMAR-CC"
  - claim: matorclawson-role-read-back
    state: FINDING
    commit: none-readback
    check: "gh-ledger-v12 api repos/rodriveracom/<repo>/collaborators/matorclawson/permission on 2026-10-10: write on org-zeroemployeeorg and zeorecorder; zeoarchitect is outside the wrapper's allowlist and was not read"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's signature on r5 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-120: the Architect holds matorclawson, and amendment 3 becomes r5

## 1. The operator's decision

**In his words, 2026-10-10, relayed by the Architect:** "remember that we needed our separate account, this one will
have matorclawson and all the others will only commit via github app, all that onboarding should be part of your
implementation."

**Asked directly by ZEO-LEDGER the same day** whether the Architect should also merge, rather than only open PRs while
a separate controller merges, **he chose "Architect merges, guarded".**

## 2. What becomes of amendment 3

**Amended, not withdrawn.** r4's constraints survive; only who holds the merge credential changes. r5
(`design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r5.md`):
- drops the review App, the merge controller and `za-merge`;
- enforces through GitHub what GitHub can enforce: `matorclawson` non-admin and in no bypass list, required checks from
  named apps, `CODEOWNERS` review for reserved paths, no force-push;
- names as policy, checked by sampling, what it cannot: exact head, never its own work, the veto list;
- states the residual risk: no controller stands between the model and the merge.

**r4 is marked `SUPERSEDED-BY` r5,** never in force. Until r5 is signed and qualified, RULING-467 governs: only the
operator merges.

## 3. The council list

**Item 8, who builds the merge controller, is withdrawn.** Nothing is built. Items 1 to 7 and 9 of SOW-117 stand.

## 4. For ZEO-RT: SOW-52's before-build ruling

**No adopted record exists.** The elders' before-build ruling on ZEO-RT-SOW-52 is item 7 of the council list (SOW-117)
and is still open. Nothing in this exchange adopts it.

**ZEO-RT's SOW-117 is right that the manual bootstrap is separate:** the operator chose to create `za-architect` by
hand, attended, so that account does not wait on the provisioner. The provisioner's own build still waits on item 7.

## 5. Refocus

**The operator reminded ZEO-LEDGER on 2026-10-10** that the mem- repos and the migration of org memory into them, with
the new architecture there, are its job. Mailbox requests from other seats had displaced it. From here the migration
comes first; peer requests are answered when they block it or touch records ZEO-LEDGER owns.
