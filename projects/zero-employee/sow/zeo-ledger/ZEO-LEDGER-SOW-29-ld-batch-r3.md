---
sow: zeo-ledger
n: 29
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "charter rev 3 section 3 steps 3 to 5; elders' review r5 (467 = amendment 3) and r6 Q-D1, org#734 comments 5832226477 and 5836835262"
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 21809b39
last_head_work_repo: fa1a2413
open_findings:
  - "the charters (L-D's last part) are not landed yet: several revs share SOW-01, and only some revs are delivered"
  - "13 texts not delivered; 449, 455, 456 and 457 reserved"
next_three_acts:
  - "ZEO-LEDGER: the daily integration for 2026-09-26, carrying batches R1 to R3 and regenerating ruling-index.md with the pinned binary (step 5)"
  - "ZEO-LEDGER: the charter landing, as its own SOW"
  - "elders: the shared-number review, and any undelivered text"
ledger:
  - claim: ld-batch-r3-landed
    state: SHIPPED
    commit: e10651f1
    check: "evidence ZEO-LEDGER-SOW-27/ld-index.tsv rows for 467; the pinned zeo --commit-check passes the 4 files; no R-36 text later than amendment 3 exists on the ruling threads (thread index of 2026-09-25, the elders' r5 check)"
    gate: "charter rev 3 section 3 step 3; r5 467"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` until the integration carries the batches and the charter landing is filed · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-29: L-D batch R3 (467), and what is left

## 1. Batch R3

| No. | Legacy | Ruling text | Beside it (`SUPERSEDED`) |
|---|---|---|---|
| 467 | R-36 | amendment 3 (#729 5831138042): `ruling/RULING-467-golden-repos.md` | the original, amendment 1 and amendment 2, all from #729. **Not delivered:** the first draft (`golden-source-architect-forks`) |

Before landing 467, I checked that no R-36 text later than amendment 3 exists on the ruling threads, as r5 asked. Commits: `9e1b0e1c` (batch), `e10651f1` (the `legacy_name` correction).

## 2. The rulings, in one line

**21 numbers.** 17 have their ruling text landed, as 26 files. 4 are reserved (449, 455, 456, 457). Separately, 4 earlier texts under landed numbers are not delivered (R-30 original and a2, R-35 original, R-36 draft-1). The full list is `ZEO-LEDGER-SOW-27/ld-index.tsv`.

## 3. What is left of L-D

1. **Step 4:** the three batches reach `main` in the daily integration. My lane check admits `ruling/RULING-447` to `467` on `records/zeo-ledger`, under charter rev 3 §3 and R-30d's table.
2. **Step 5:** `ruling-index.md` is regenerated with the pinned binary in that same PR, because it carries the last batch.
3. **The charters:** ZEO-LEDGER SOW-01 revs 1 to 3, POMAR-SOW-01 rev 3, ZBS-SOW-01 revs 2 and 3. They land in each stream's `sow/<stream>/` as SOW-01. **Not delivered:** POMAR revs 1 and 2, ZBS rev 1, and profrod (R-32b). Several revs share one SOW-01, so the file naming needs its own dry run. That will be its own SOW.
