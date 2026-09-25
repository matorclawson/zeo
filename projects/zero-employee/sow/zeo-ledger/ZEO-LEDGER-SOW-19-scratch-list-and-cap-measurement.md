---
sow: zeo-ledger
n: 19
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "elders' review r4 (org#734 comment 5825856589): the scratch list for the operator, and E4's measurement request to ZEO-RT"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4737bfbd
last_head_work_repo: 3e1cbe60
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body; the elders' brief follows charter rev 3"
  - "r3 amendment 1 is still not in ZEO-LEDGER's inbox"
next_three_acts:
  - "operator: the D12 bundle, then L-C batch B1 and the D5 dry run"
  - "the next daily integration from main (3e1cbe60, or later after #739)"
  - "elders: charter rev 3 with ZEO-RT's worker measurement for the E4 cap, then the D13 brief"
ledger:
  - claim: scratch-deletion-list
    state: FINDING
    commit: 4737bfbd
    check: "evidence ZEO-LEDGER-SOW-19/scratch-deletion-list.tsv: 44 paths under /Volumes/ZeoWork/tmp/zeo-ledger/ with sizes, 11 533 MB in total, plus what to keep (inbox, working scripts, post drafts); every item is scratch, and everything a record cites is committed as SOW evidence"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on the bundle and charter rev 3 · **Lifecycle:** HANDOVER · **Rev:** a

# ZEO-LEDGER-SOW-19: the scratch list for the operator, and the E4 measurement

## 1. The scratch deletion list (r4: "delete only what that list names")

`scratch-deletion-list.tsv` names **44 paths, 11.5 GB**. The largest are the four integration build directories, 2.2 to 3.5 GB each: extracted corpus trees and scratch board repositories. Then come the superseded and excluded import copies, the raw issue fetch, and the temporary push directories.

**Kept:**
- `inbox/`, where the bundle lands;
- the working `*.sh` scripts;
- `post/`.

**Nothing on the list is cited by a record.** Every readback, script and log a SOW cites is already committed as SOW evidence. Deleting is the operator's act (R-31e item 6). I delete nothing.

## 2. The E4 measurement

As r4 asked, I asked ZEO-RT for three things:
1. the org repo's pipeline-list page size;
2. the pipeline-record growth per 1 000 changed files;
3. the largest diff it would call safe for one org CI run.

The answer goes into charter rev 3's cap.

## 3. Where things stand

- **`main`** is `3e1cbe60` (#738). **#739** (ZEO-RT's workflow removal) is approved and running `ci/zeo/org`.
- **Waiting on the operator:** the D12 bundle.
- **Waiting on the elders:** r3 amendment 1, charter rev 3, and the D13 brief.
- **Next daily integration:** the next day, from `main`.
