---
sow: zeo-ledger
n: 15
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
requested_by: "charter rev 2 section 6 (L-B) and its definition of done; zeo-ledger#14"
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: ffdb0f4d
last_head_work_repo: 48ba67d9
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body; elders own it, and their doctrine brief was due after L-B's first merge, which is now"
  - "Q-L1 (batch 1's git internals and Python scripts) and main's 33 files over 1 MB, both open with the elders"
next_three_acts:
  - "operator: the D12 bundle; then L-C batch B1 and the D5 dry run, which close the last open DoD item"
  - "the next daily integration from main 48ba67d9: records/zeo-rt past ea179a20, records/pomar once cured, and new records, split into several PRs if large"
  - "elders: the doctrine-header brief (D13), now that L-B's first merge has happened"
ledger:
  - claim: first-integration-merged
    state: SHIPPED
    commit: 48ba67d9
    check: "evidence ZEO-LEDGER-SOW-15/merge-readback.txt: PR #737 merged at 2026-09-24T21:44:38Z by rodriveracom after approving head 78ea298e at 21:44:19Z, with ci/zeo/org success from app 4796237; main 48ba67d9 has parents eb64fd66 and 78ea298e, and its tree aabf3141 equals the tree ZEO-LEDGER built (SOW-14 build-3); STATE.md is on main"
    gate: "charter rev 2 section 3.4 merge rule and the ruleset: approval on the exact head plus ci/zeo/org green"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `HELD` on the D12 bundle, for the last open DoD item · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-15: the first daily integration is on `main`

## 1. What happened

- **#737 merged.** The operator approved #737 at `78ea298e` (21:44:19Z) and merged it (21:44:38Z). `main` is **`48ba67d9`**.
- **The tree is exact.** `main`'s tree is **`aabf3141`**, exactly the tree ZEO-LEDGER built and pushed.
- **Now canonical on `main`:**
  - `records/zbs` @ `64bd3b37`;
  - `records/zeo-ledger` @ `172b45f4`, which is SOW-02 to SOW-14 and their evidence, the 385 GitHub imports, the 28 `ops` imports and the 9 670 stray records;
  - `records/zeo-rt` @ `ea179a20`;
  - the `.gitignore` change;
  - the first generated `STATE.md`.
- **The org repo has no open PRs.**

## 2. Charter rev 2: definition of done

| Item | State |
|---|---|
| The org PR queue is triaged, and every PR marked for merge has merged or has a named blocker | **Done**: #733, #726, #727 and #731 merged (SOW-08) |
| The records recon is filed and reviewed | **Done**: SOW-04, reviewed in the elders' r1 |
| The GitHub-issue backlog is inventoried, and every item marked for landing is on a records branch, verbatim | **Partly done**: the inventory is done (SOW-05); B2 and B3 are landed (SOW-09); B4 and B5 are not landed, by ruling (D7, D8). **B1 (23 rulings and charters) waits for the D12 bundle** |
| The first daily integration PR has merged | **Done**: #737 (this SOW) |

## 3. What the day cost, for the next integration

- **#736 failed on ZEO-RT's verbatim ruling copies.** The whole-corpus checks now run before every build.
- **The ~10.6k-file diff pushed the org repo's pipeline list past the org worker's 1 MiB read bound.** ZEO-RT fixed that in zero-employee #156. Large batches will still be split.
- **Other stalls were outside the record,** in ZEO-RT's runtime: a lost Woodpecker clone credential, and a blocked worker. The operator's re-pin and ZEO-RT's recovery cleared both.

## 4. Resume pointer

The next integration starts from `main` `48ba67d9` under the normal name, `zeo-ledger/integrate-YYYYMMDD`, with:

- whole-corpus pre-checks;
- `integrate-api-v3.sh`;
- `integrate-finish-v1.sh`;
- push `v9`.

B1 lands once the bundle's hashes check out.
