---
sow: zeo-ledger
n: 158
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-11
updated: 2026-10-11
supersedes: none
requested_by: "the operator, 2026-10-11: 'ok, continue with the migration', after ZEO-LEDGER reported the 12 staged mem-, tools- and art- repositories and the three operator items that hold their push"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeorecorder
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeorecorder-sync
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 730cbf9e
last_head_work_repo: 0892f46d
open_findings:
  - "FOUND: a fresh re-import renumbers. import-write assigns IDs per kind in path order, so re-importing today's records gave 2714 of zeroemployeeorg's 7314 staged documents, 160 of profrodai's 1236 and 37 of rasahq's 522 a different ID"
  - "SHIPPED for review: zeorecorder PR 8, import-sync, which brings an imported mem- and tools- tree up to a later legacy commit keeping every ID"
  - "VERIFIED on real data: copies of the four staged orgs synced to today's legacy mains; 9607 documents, 0 byte mismatches against their legacy blobs, 0 IDs changed"
  - "SUPERSEDED, not for use: orgmem-r2, the fresh re-import rehearsal, which renumbered; kept as the evidence of the finding"
  - "UNCHANGED: the push of the staged repositories waits on the operator's three items"
next_three_acts:
  - "Architect: review zeorecorder PR 8; operator: merge it"
  - "ZEO-LEDGER: after the merge, sync the canonical staging in orgmem to the legacy mains of that day, one commit per repository"
  - "operator: sign the storage ruling r2, create the art- and tools- repositories with the wrapper's access, and choose the commit email"
ledger:
  - claim: import-sync-keeps-ids
    state: SHIPPED
    commit: zeorecorder@0892f46d
    gate: make verify
    check: "make verify green on zeo-ledger/import-sync; TestSyncMemKeepsIDs, TestSyncMemUnchangedWritesNoRevision, TestSyncMemRefusesMismatch and TestSyncTools"
  - claim: real-data-sync-verified
    state: FINDING
    commit: this-commit
    check: "orgmem-synctest synced with the PR 8 build: every alias's latest r*.md hashed with git hash-object equals the blob at the same path in the legacy tree at the synced commit, 9607 of 9607; join of first-staging and synced aliases shows 0 changed IDs"
---

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 · **Status:** `HELD` on the review of zeorecorder PR 8 and the operator's three items · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER-SOW-158: the import rehearsal, and a sync that keeps every ID

## 1. Where the staging stood

**The 12 staged repositories in `orgmem` were imported from the legacy mains of 2026-10-10.** Since then the legacy
repositories received more records:

| Org | Staged from | Legacy main today |
|---|---|---|
| zeroemployeeorg | b8d54998 | 9554e776, after super PRs 819, 820, 824 and 832 |
| profrodai | b05d3c47 | 2baa869e |
| rasahq | dd20c305 | 166db903 |
| ducktyperai | 7a5fa360 | 7a5fa360, unchanged |

## 2. The rehearsal, and what it found

**A fresh import of today's mains went into `orgmem-r2`.** Every one of its 9,607 documents equals its legacy blob.

**But it renumbered.** IDs are assigned per kind in path order, so a new legacy file that sorts early shifts every ID
after it:

| Org | Documents staged before | Same ID in the rehearsal | Renumbered |
|---|---|---|---|
| zeroemployeeorg | 7,314 | 4,600 | 2,714 |
| profrodai | 1,236 | 1,076 | 160 |
| rasahq | 522 | 485 | 37 |
| ducktyperai | 36 | 36 | 0 |

**Once the mem- repositories are pushed, an ID is permanent.** The legacy repositories keep receiving records until the
switch, so a re-import at a later commit must keep every ID it has already given. `orgmem-r2` is kept only as the
evidence of this finding and is not for use.

## 3. The fix: `import-sync`, zeorecorder PR 8

https://github.com/rodriveracom/zeorecorder/pull/8, at 0892f46d.

- **A known legacy path keeps its ID.** Changed bytes become the next revision beside the last; unchanged bytes write
  nothing.
- **A new legacy path gets the next sequence** of its kind.
- **A path that left the legacy tree is listed as gone,** and its document is kept.
- **Each sync writes `index/sync-<commit>.tsv`** and records `synced_from` in `state/sequences.json`.
- **tools-** gets new and changed files, with its manifest rewritten; gone files are kept.
- **It refuses** a dirty working tree, another org or prefix, a path whose kind changed, and a commit already imported or
  synced.

**Verified on real data.** Copies of the four staged orgs (`orgmem-synctest`) were synced to today's mains:

| Org | Added | Revised | Unchanged | IDs changed | Latest revision equals the legacy blob |
|---|---|---|---|---|---|
| zeroemployeeorg | 268 | 0 | 7,314 | 0 | 7,582 of 7,582 |
| profrodai | 230 | 0 | 1,236 | 0 | 1,466 of 1,466 |
| rasahq | 1 | 1 | 521 | 0 | 523 of 523 |
| ducktyperai | refused, already synced | | | 0 | 36 of 36 |

The one revised rasahq document is
`projects/rasa-community-benchmarks/sow/benchmark-programme/benchmark-programme-SOW-01-transfer-the-reproducible-voice-benchmark.md`,
edited in place in the legacy repository; its first revision stays as it was imported.

## 4. What comes next

1. **The Architect reviews zeorecorder PR 8, and the operator merges it.**
2. **ZEO-LEDGER syncs the canonical staging in `orgmem`** to that day's legacy mains, one commit per repository, and
   repeats the byte check.
3. **The push still waits on the operator's three items:** the storage ruling r2 signed, the art- and tools-
   repositories created with the wrapper's access, and the commit email chosen.
4. **Until the switch, each push is followed by a sync** to the legacy mains of that day, so mem- never falls behind and
   never renumbers.
