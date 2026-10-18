---
sow: zeo-ledger
n: 33
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-26
updated: 2026-09-26
requested_by: "the operator's direction of 2026-09-26 in ZEO-LEDGER's session: every branch reconciled into main, and only main on the remote once a branch is merged and clean"
status: HELD
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: fd1abc95
last_head_work_repo: 8e4a66b5
open_findings:
  - "ZEO-LEDGER cannot delete branches: its wrapper refuses DELETE and R-36f keeps gold writes of that kind with the operator; the deletion is his act, by the script below"
  - "ops is held by r1 D6 (leave it); its 17 files not in main are now imported, so only a revision of D6 stands between it and deletion"
  - "11 DuckTyper branches are DuckTyper's steward's (R-9)"
next_three_acts:
  - "operator: merge #745, then run the deletion script (623 branches)"
  - "ZEO-LEDGER: the integration that carries the branch imports, then the second deletion manifest"
  - "elders: Q-B1 and Q-B2"
ledger:
  - claim: branches-inventoried
    state: FINDING
    commit: 7fe32614
    check: "evidence ZEO-LEDGER-SOW-33/inventory.tsv: all 673 branches against main 8e4a66b5, each with ahead/behind from the compare API and, for local heads, a file-by-file blob comparison with main; 582 merged, 39 content-in-main, 52 not contained"
  - claim: uncontained-heads-bundled
    state: SHIPPED
    commit: 7fe32614
    check: "bundle.txt: 89 heads (every branch not fully merged, records/* included) in uncontained-branches.bundle on ZeoWork, sha256 1f67ac93, verified by git bundle verify, prerequisite main 8e4a66b5"
    gate: "nothing is lost by a remote deletion"
  - claim: branch-records-imported
    state: SHIPPED
    commit: 1e49c76d
    check: "each of the 22 manifests under imported/branches/ and imported/ops/zeo-rt/ops-branch/ lists every file the branch holds and main lacks, with sha256 and disposition; every landed file re-hashed equal to its blob; worktree result byte-equal to the dry run (113 files); corpus check 0 errors and 0 warnings from the imports; the ruling index takes no import"
    gate: "operator direction: everything in main; import lane r1 D6, r4 E5"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` on the operator's deletion run and Q-B1/Q-B2 · **Lifecycle:** RECON · **Rev:** a

# ZEO-LEDGER-SOW-33: every branch against `main`

The operator saw branches ahead of `main` and asked for everything to be reconciled. His goal: only `main` on the remote.

## 1. What is on the remote

There are **673 branches** besides `main`. Each was compared with `main` `8e4a66b5` (`inventory.tsv`).

| State | Branches | Meaning |
|---|---|---|
| **merged** | 582 | Every commit is already in `main` |
| **content-in-main** | 39 | The commits aren't in `main`, but every file they change is identical on `main` |
| **not contained** | 52 | They hold something `main` lacks (below) |

**Nothing can be lost.** Every branch that isn't fully merged (89 heads) is in a verified git bundle on ZeoWork, sha256 `1f67ac93` (`bundle.txt`).

## 2. Delete now: 623 branches (operator)

The 621 contained branches, plus two of my own old integration branches: `zeo-ledger/integrate-20260924` and `-2`. What they hold beyond `main` was deliberately left out, namely the E1 deletions and ZEO-RT's renamed copies. The list is `delete-manifest.tsv`, each branch with its exact head.

I can't delete a branch: my wrapper refuses it, and R-36f keeps writes of this kind on gold with the operator. `delete-contained-branches-v1.sh` runs under the operator's own login:

- it deletes a branch only if its head still equals the manifest's;
- it never touches `main`, `records/*` or `ops`;
- it logs every result;
- without `--run`, it only prints what it would do.

## 3. The 52 that aren't contained (`uncontained-dispositions.tsv`)

| Kind | Branches | Disposition |
|---|---|---|
| `records/*` | 5 | **Kept.** They are the streams' write channels (R-30d). Each integration brings them to `main`, and #745 brings three of them now. At R-36 step 6 they move to the records fork, and gold then holds only `main` |
| Record files from retired seats, and `principal/runtime-woodpecker` | 21 | **Imported now** (`1e49c76d`): byte-identical under `imported/branches/<branch>/`, with a manifest each. SOW and ruling copies land as `.txt`, so no validator reads them as live. Code and config are withheld and stay in the bundle. **They can be deleted once the import is on `main`** (`delete-manifest-2-pending.tsv`) |
| `ops` | 1 | **Imported now:** its 17 files not in `main` land under `imported/ops/zeo-rt/ops-branch/`, and its 28 logs were already there. r1 D6 still says to leave it: **Q-B1** |
| Code, config, generated file or old snapshot; one unrelated profrodai history | 11 | **Not records** (R-30e). Merging them would undo later decisions, for example workflows R-36a removed. They are in the bundle: **Q-B2** |
| DuckTyper | 11 | **DuckTyper's steward's** (R-9). Listed only |
| Mine, superseded | 2 | In the delete-now list |
| `records/pomar` | (1 of the 5) | Its head isn't on matormini, so it can't be compared file by file |

**Q-B1. `ops`.** A: revise r1 D6. Every file of `ops` is now on my branch (28 logs since 09-24, and 17 files today), so after the next integration it can be deleted · B: keep it. **Recommend A.**

**Q-B2. The 11 non-record branches.** A: delete; the bundle keeps them · B: keep. **Recommend A.**
