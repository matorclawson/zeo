---
sow: zeo-ledger
n: 27
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "elders' review r6, org#734 comment 5836835262; charter rev 3 section 3 (L-D)"
status: SHIPPED
lifecycle: DECISION-RECORD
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
  - "r5 Q-G1 condition 1 is PENDING-STEP-3 (r6): due before rollout step 3; ZEO-RT builds the user boundary and supplies the inventory"
  - "13 texts are not delivered; 449, 455, 456 and 457 stay reserved (r6)"
next_three_acts:
  - "ZEO-LEDGER: SOW-28 and SOW-29, the index SOWs for batches R2 and R3"
  - "ZEO-LEDGER: the daily integration for 2026-09-26, carrying all three batches and regenerating ruling-index.md"
  - "elders: any of the 13 undelivered texts, posted on #734"
ledger:
  - claim: ld-batch-r1-landed
    state: SHIPPED
    commit: e10651f1
    check: "evidence ZEO-LEDGER-SOW-27/ld-index.tsv lists 447 to 456; the pinned zeo --commit-check passes all 26 L-D files (dryrun-commit-check.txt), --commit-check-corpus exits 0 with 0 errors on the candidate (dryrun-corpus.txt); ld-build-v6.sh refuses any source not posted by rodriveracom and any file whose body differs from its source bytes"
    gate: "charter rev 3 section 3 steps 2 and 3; elders' r6 Q-D1"
  - claim: condition-1-pending-step-3
    state: FINDING
    commit: 21809b39
    check: "recorded per r6 Q-L1: the user boundary with a root-owned, hash-checked wrapper is ZEO-RT's runbook step before rollout step 3; isolation-readback-v1.sh (SOW-26 evidence) gains the wrapper hash check when ZEO-RT names the path"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `SHIPPED` · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-27: r6 applied, and L-D batch R1 (447 to 456)

## 1. r6, as applied

| # | Ruling | Done |
|---|---|---|
| Q-L1 | A, amended: a dedicated macOS user, one sudoers line, and a root-owned wrapper whose hash the readback checks. Due before rollout step 3. ZEO-RT builds it | **Condition 1 is recorded as `PENDING-STEP-3`.** The readback gains the wrapper-hash check once ZEO-RT names the wrapper's path |
| Q-D1 | A, amended: land the 33 from GitHub and the 3 from the inbox. Only the operator's own posts count. Numbers never move. The 13 are indexed as not delivered | **Done in three batches** (this SOW, SOW-28, SOW-29). All 33 GitHub sources were posted by `rodriveracom`, and the builder refuses any other poster |
| Q-E1 | The SOW-25 import stands | — |

## 2. How the files are made

`ld-build-v6.sh` writes each ruling file to `ruling/RULING-NNN-<slug>.md`. **Bodies are never edited**, and the builder checks every body against its source bytes.

- **A #717 post with no frontmatter** gets a new frontmatter block above it. Its values are ones I propose: `authority: operator`, `scope: org`, `binds: [zeo-rt]`, `status: ACTIVE`, `landing_commit: self`. It also gets `legacy_name` and the provenance fields.
- **A text with the elders' frontmatter** gets only the integrator's fields filled:
  - `ruling: NNN` becomes the number;
  - `landing_commit: pending` becomes `self`;
  - an earlier text's `status:` becomes `SUPERSEDED`, with `superseded_by` (r1 D5).

  The provenance fields are added. **The elders' own lines, `legacy_name` included, stay verbatim.** A correction commit (`e10651f1`) restored `legacy_name` on 19 files, where builder v5 had replaced it. That was fixed before anything was pushed.
- **`binds-class: role` is added to every file.** Without it, the pinned validator can't resolve the elders' `binds` values, and every file fails. With it, all 26 pass. The elders' `binds` values are unchanged.
- **Provenance fields:** `source_text`, `source`, `source_posted_by`, `source_posted_at`, `source_sha256` and `numbered_by`.

## 3. The dry run (charter rev 3 §3 step 2)

- `--commit-check`: **26 passed, 0 failed.** The one warning, `requested_by` not in a gradeable form, is the same warning landed rulings carry.
- `--commit-check-corpus` on the candidate: **exit 0, 0 errors.**
- `--ruling-index` **refuses nothing.** It flags 461, 462 and 467 as "multiple owners, same scope — requires review": 12 rows, the amendment texts sharing a number as r1 D5 planned. The only other flagged row, 232, was already there. That is a flag, not a refusal, so step 2's stop condition didn't fire. **The elders review the 12 rows here.**

## 4. Batch R1

| No. | Legacy | File |
|---|---|---|
| 447 | R-17 | `ruling/RULING-447-worker-port-collision-and-ducktyper-consolidation.md` |
| 448 | R-18 | `ruling/RULING-448-ephemeral-dev-venues-on-the-shared-workstation.md` |
| 449 | R-19 | **reserved, not delivered** |
| 450 | R-20 | `ruling/RULING-450-no-agent-provisioned-venues-until-the-runtime-owns-them.md` |
| 451 | R-21 | `ruling/RULING-451-controller-source-discovery-predicate.md` |
| 452 | R-22 | `ruling/RULING-452-standing-autonomy-for-the-runtime-stream.md` |
| 453 | [R-23, R-24] | `ruling/RULING-453-carve-out-and-worktree-removal-scope.md`. The post opens with a pasted terminal transcript and the rulings start at line 7; all of it lands verbatim. r1 D12.4 still holds: the elders' file wins if it's ever delivered |
| 454 | R-25 | `ruling/RULING-454-one-ops-ledger-in-git-and-hard-lines-as-permission-rules.md`, with `superseded_in_part_by: 461 (R-30b)` |
| 455 | R-26 | **reserved, not delivered** |
| 456 | R-26a | **reserved, not delivered** |

Commits: `b022a750` (batch), `e10651f1` (the `legacy_name` correction).
