---
sow: zeo-ledger
n: 102
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-101-org-memory-adopted-and-p1-plan.md
requested_by: "the operator, 2026-10-09: reconcile and update org-ducktyper-ai so that it is ready for migration to mem-, listing its 13 remote branches; DuckTyper is the fourth org (mem-ducktyperai), and Pomar has no org of its own (its records are zeroemployeeorg's)"
status: HELD
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/org-ducktyper-ai
work_worktree: none, a read-only bare mirror in ZEO-LEDGER's scratch; both local checkouts hold seats' uncommitted work and were not touched
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: dd0959dd
last_head_work_repo: 7a5fa360
open_findings:
  - "HELD for the operator: run ducktyper-branch-archive-v1.sh on the iMac (sha256 17923e2d); it tags all 13 branches and deletes 12"
  - "HELD for the operator: PR 24 (principal/remove-github-actions-20260925) is a pending decision; its branch is tagged and kept"
  - "DECIDED: four orgs, zeroemployeeorg, rasahq, profrodai and ducktyperai; Pomar's records are zeroemployeeorg's"
next_three_acts:
  - "operator: run the archive script and paste its result"
  - "ZEO-LEDGER: the importer reads main plus the three manifest records from their archive tags"
  - "ZEO-LEDGER: the same reconciliation for org-rasahq (32 branches), then org-profrodai (121) and org-zeroemployeeorg"
ledger:
  - claim: ducktyper-branches-reconciled
    state: FINDING
    commit: none-recon-of-another-repo
    check: "ducktyper-branches-v1.out from branch-reconcile-v1.sh on a bare mirror at main 7a5fa360: 7 branches are ancestors of main, stream/adoption-docs changes nothing net, 2 carry only workflow files, and 3 carry files found nowhere else; ducktyper-branch-only-manifest-v1.tsv pins each by branch, commit, path, sha256 and bytes"
  - claim: archive-script-tested
    state: SHIPPED
    commit: none-script-in-evidence
    check: "ducktyper-branch-archive-v1.sh against local copies of the mirror: the guard refuses off the iMac; a dry run stops before any push; a full run pushed 13 tags, read each back, deleted 12 branches and kept PR 24's, with every tag equal to the reconciled tip; a second run and a moved branch each STOP with nothing changed. A first test found a --mirror clone refusing refspec pushes; the script stopped before any deletion and now uses --bare"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's run of the archive script · **Lifecycle:** RECON · **Rev:** a

# ZEO-LEDGER-SOW-102: org-ducktyper-ai's branches reconciled for the migration

## 1. The orgs

**The operator settled the list:** four orgs, each with a memory repository:
- zeroemployeeorg;
- rasahq;
- profrodai;
- ducktyperai, which was forgotten until today and is now `mem-ducktyperai`.

Pomar has no org; its records are zeroemployeeorg's. The Recorder now allows `mem-ducktyperai` (zeorecorder
`11cf126`).

## 2. The 13 branches against `main` 7a5fa360 (`ducktyper-branches-v1.out`)

| Group | Branches | For the migration |
|---|---|---|
| **In `main`'s history** | ci-c1-cost, ci-c1-slim, zeo-creator-landing, zeonewsroom-deployment-handover, zeonewsroom-seat-handover, zeonewsroom-zeoconnect-recon, zeonewsroom-zeoconnect-ruling-proof | Nothing to take |
| **Nothing net** | adoption-docs (it only merged main back in) | Nothing to take |
| **Workflow files only** | ci-zeo-workflow; remove-github-actions (PR 24, a deletion) | Not records; memory repositories carry no workflows |
| **Files found nowhere else** | zeonewsroom-repo3 (seat-recovery SOW-01); zeo-creator-release (zeo-creator SOW-01); ruling-359-installed-seats (the Sparring trunk-gate directive, a changed BOOT-SPARRING and two agent configs) | The importer takes them from the archive tags, by the manifest |

**The manifest** (`ducktyper-branch-only-manifest-v1.tsv`) pins each file by branch, commit, path, sha256 and size.
It classes each as:
- `record-sow` or `record-ruling`, imported;
- `revision-candidate-human-review`, the changed BOOT-SPARRING: it is not guessed into the current version;
- `config-not-imported`.

## 3. The operator's step

**`ducktyper-branch-archive-v1.sh`** first checks every branch still points at the reconciled commit; if any has
moved, it stops with nothing changed. Then it:
1. tags each branch `archive/branches/20261009/<branch>`;
2. pushes the tags and reads each back;
3. only then deletes 12 branches, each guarded by its exact commit.

**PR 24's branch is kept,** because that PR is a pending decision.

**Nothing is lost:** every commit stays reachable from its tag. Deleting a branch closes its PR, if one is still
open; the tag keeps the work.
