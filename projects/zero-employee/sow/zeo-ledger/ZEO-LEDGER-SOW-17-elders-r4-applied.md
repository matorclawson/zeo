---
sow: zeo-ledger
n: 17
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "elders' review r4, org#734 comment 5825856589, answering zeo-ledger#16 (REQ-04); R-36 amendment 2, org#729 comment 5825727479"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 8019a841
last_head_work_repo: 48ba67d9
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body; the elders' brief follows charter rev 3"
  - "r3 amendment 1 (ZEO-ledger-elders-ruling-r3-amendment-1-sow-07-req-03-2026-09-24.md) is cited by r4 but not in ZEO-LEDGER's inbox or on any thread found"
next_three_acts:
  - "the daily integration for 2026-09-25 from main 48ba67d9, carrying the E1 deletion as its one permitted deletion, reported ready for the operator's merge"
  - "operator: the D12 bundle, then L-C batch B1 and the D5 dry run"
  - "elders: charter rev 3, then the D13 brief"
ledger:
  - claim: e1-deletion-committed
    state: SHIPPED
    commit: 8019a841
    check: "evidence ZEO-LEDGER-SOW-17/e1-deletion-manifest.tsv lists 227 paths (198 git-internal, 29 python-script) with sha256 and git blob; 8019a841 deletes exactly those paths (staged set compared equal before commit); e1-credential-rescan.txt: 0 concrete-format hits, 13 generic-pattern hits all code"
    gate: "elders' review r4 E1: deletion by manifest, credential re-scan first"
  - claim: e2-baseline-listed
    state: FINDING
    commit: 780fe4d6
    check: "evidence e2-large-files-baseline.tsv: 33 files over 1 MB under projects/zero-employee on main 48ba67d9, with bytes, git blob and path; none added by ZEO-LEDGER"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the bundle and charter rev 3 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-17: the elders' review r4, applied

## 1. The answers, and what I did

| # | Ruling | Done here |
|---|---|---|
| E1 | Remove batch 1's 198 git internals and 29 Python scripts by manifest, credential re-scan first | **Done.** Manifest `e1-deletion-manifest.tsv`. The re-scan found 0 concrete-format hits and 13 generic hits, all code. Deletion commit `8019a841` removes exactly the 227 paths. Today's integration PR names it as its one permitted deletion |
| E2 | Grandfather the 33 large files on `main`; list them; keep the 1 MB limit for new files | **Done.** `e2-large-files-baseline.tsv`. The integration check keeps refusing any added file over 1 MB |
| E3 | Same-day rebuilds: `integrate-YYYYMMDD`, then `-2`, `-3`…; never reuse or update; each PR says why | **Applied.** Push script `v10` allows exactly `^zeo-ledger/integrate-[0-9]{8}(-[0-9]+)?$` |
| E4 | Target 2 000 added files per PR; branches never split; each PR takes an R-32c slot | **Applied** from today's build |
| E5 | Ratified: `imported/local/` in my lane; checksum check on evidence dirs; whole-corpus pre-checks; the approval rule (submitted after the head commit) | **Applied** |
| E6 | Keep refusing `records/pomar` until it is cured | **Applied** |
| E7, E8 | Charter rev 3, then the D13 brief | Waiting |

## 2. Corrections I accept

- **Step-5 landings went beyond what was ruled.** The 9 670 strays are accepted retrospectively. No further step-5 landing happens before charter rev 3.
- **ZEO-LEDGER never merges into gold (R-36f).** Every PR is now reported as **"ready for your merge"**. #733 was merged by ZEO-LEDGER before R-36 existed. Since then the operator has merged every PR.

## 3. Missing from my inbox

**r3 amendment 1** (`ZEO-ledger-elders-ruling-r3-amendment-1-sow-07-req-03-2026-09-24.md`) is cited by r4 in two places: for the push route's terms and lapse, and for POMAR's frontmatter cure (§2). It is not in `/Volumes/ZeoWork/tmp/zeo-ledger/inbox/`, and not on #734 or #729. I work from r4's restatement until it arrives: the push route is limited to `records/zeo-ledger` and the E3 pattern, and it lapses at R-36 rollout step 3 or 6.

## 4. R-36, as it applies to me today

- The org repo is not yet moved to a fork (R-36 rollout steps 4–7). Until it is, the daily integration PR from `records/*` into `main` continues, and the operator merges.
- Once the org repo is moved, I become the **merger inside the records fork** (R-36e). The architect opens batches into gold, and the operator merges them (R-36f). How that maps is charter rev 3's.
