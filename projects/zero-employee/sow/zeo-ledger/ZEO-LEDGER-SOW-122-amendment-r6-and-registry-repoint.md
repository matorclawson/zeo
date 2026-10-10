---
sow: zeo-ledger
n: 122
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-121-migration-frontmatter-reader.md
requested_by: "the Architect (ans_69652ec0cdb69167): close r5's gaps 1 to 3 or say why not; the Architect (msg-architect-open-prs-list-for-architect-zeo-ledger): list open PRs with exact heads; zeoconnect (msg-zeoconnect-zc-docs-out-registry-20261010): re-point zeo.ac registry links to the org record"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 45db97bb
last_head_work_repo: 45db97bb
open_findings:
  - "DRAFTED: RULING-467 amendment 3 r6, closing all four of the Architect's gaps in r5 and its stale-head test; r5 marked SUPERSEDED"
  - "ANSWERED: open PRs are zeorecorder PR 2 (head ab84a8f4) and PR 3 (head 19d1241d, stacked on PR 2), both base main"
  - "RE-POINTED: zeoconnect's zeo.ac name registry is the org record projects/zeoconnect/operator/zeo-ac-names.md on main, minted by org PR 802 at b8d54998; SOW-103 section 4's pointer to the repo copy is historical"
  - "UNBLOCKED: org PR 802 is merged at b8d54998, so integration 11 can be built from main"
next_three_acts:
  - "operator: read r6, with the Architect's findings, before signing"
  - "ZEO-LEDGER: the importer's dry run on org-rasahq"
  - "ZEO-LEDGER: integration 11, now that org PR 802 is merged"
ledger:
  - claim: amendment-r6-drafted
    state: SHIPPED
    commit: this-commit
    check: "none — a ruling draft for the operator's signature; its section 5 qualification is the behavioural check"
  - claim: pr-802-merged
    state: FINDING
    commit: none-readback
    check: "gh-ledger-v12 api repos/rodriveracom/org-zeroemployeeorg/pulls/802 on 2026-10-10: closed, merged=true, merge commit b8d549984dfb7e99f2a8486fa1aee82807e36028"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's signature on r6 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-122: amendment 3 r6, open PRs, and the registry pointer

## 1. r6, on the Architect's review of r5

**The Architect declared its conflict first:** r5 gives it power, so it looked for where r5 gives it too much. All four
findings are accepted. Each closes with a setting GitHub enforces, or by naming the limit honestly:

| Finding | r6 |
|---|---|
| A seat App could be a required check's source and turn its own PR green | Each required check is bound to its source app's integration id. None may be a seat's role App or an app `matorclawson` controls (item 2) |
| A push after the operator's reserved-path approval could be merged | Code-owner review with stale-approval dismissal and most-recent-push approval. The operator is the only owner of reserved paths, and `matorclawson` is never one (item 3) |
| The veto list had no home | `operator/veto-list.md` on `org-zeroemployeeorg` main, a reserved path. Not a label, which any write account can remove (item 7) |
| "Work it directed" is not observable | Listed in section 4 as trust, checked only by sampling |

**The qualification also exercises** a stale head and a push after approval.

## 2. Open PRs, for the Architect

- **zeorecorder PR 2**, https://github.com/rodriveracom/zeorecorder/pull/2: head `ab84a8f4`, base `main`.
- **zeorecorder PR 3**, https://github.com/rodriveracom/zeorecorder/pull/3: head `19d1241d`, base `main`, stacked on
  PR 2. Its own change is the last commit.

## 3. The registry pointer

**zeoconnect's zeo.ac name registry is now the org record** `projects/zeoconnect/operator/zeo-ac-names.md`, minted by
org PR 802 at `b8d54998`. zeoconnect PR 69 deletes the repo copy. SOW-103 section 4's pointer to the repo copy is
historical and stays as written.

## 4. Integration 11

**Org PR 802 is merged,** at `b8d54998`, so integration 11 can be built from main. ZEONEWSROOM-SOW-07
(`records/zeonewsroom` at `f2084702`) joins the queue.
