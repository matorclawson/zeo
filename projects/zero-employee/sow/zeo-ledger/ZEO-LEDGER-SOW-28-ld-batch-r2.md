---
sow: zeo-ledger
n: 28
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "charter rev 3 section 3 step 3 (batches of at most 10 numbers, each with an index SOW); elders' review r6 Q-D1, org#734 comment 5836835262"
status: SHIPPED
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
  - "457 (R-26b) reserved; R-30 original and amendment 2, and R-35 original, not delivered"
next_three_acts:
  - "ZEO-LEDGER: SOW-29, batch R3"
  - "ZEO-LEDGER: the daily integration for 2026-09-26"
  - "elders: the review of the shared-number rows (SOW-27 section 3)"
ledger:
  - claim: ld-batch-r2-landed
    state: SHIPPED
    commit: e10651f1
    check: "evidence ZEO-LEDGER-SOW-27/ld-index.tsv rows 457 to 466; the pinned zeo --commit-check passes all 15 files of this batch; R-31 amendments 4 and 5 and R-32 are byte-equal to the files already delivered (SOW-26 channel-proof.txt)"
    gate: "charter rev 3 section 3 step 3"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `SHIPPED` · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-28: L-D batch R2 (457 to 466)

These files are made exactly as SOW-27 §2 describes. The latest complete text of each ruling is the ruling. Earlier texts land beside it as `SUPERSEDED` (r1 D5).

| No. | Legacy | Ruling text | Beside it (`SUPERSEDED`) |
|---|---|---|---|
| 457 | R-26b | **reserved, not delivered** | |
| 458 | R-27 | `RULING-458-ci-never-waits-forever.md` | |
| 459 | R-28 | `RULING-459-a-github-blip-never-needs-a-human-to-restart-ci.md` | |
| 460 | R-29 | `RULING-460-a-held-controller-stays-alive.md` | |
| 461 | R-30 | amendment 3, from the inbox (`d0a1122b`, the hash on record): `RULING-461-records-have-one-home.md` | amendment 1, the #729 issue body (r1 D12.3). **Not delivered:** the original and amendment 2 |
| 462 | R-31 | amendment 5 (#729 5803300862): `RULING-462-runtime-keeps-itself-running.md` | the original and amendments 1 to 4, all from #729 |
| 463 | R-32 | #729 5801129067 | |
| 464 | R-33 | from the inbox (`a00415ce`, the hash on record) | |
| 465 | R-34 | #729 5806345918 | |
| 466 | R-35 | amendment 1 (#729 5807947313) | **Not delivered:** the original |

All files are under `ruling/`. Commits: `b1e8e4d2` (batch), `e10651f1` (the `legacy_name` correction).
