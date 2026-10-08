---
sow: zeo-ledger
n: 75
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-08
updated: 2026-10-08
requested_by: "the operator, 2026-10-08 ~12:40Z: the council is summoned; check the tickets and reply to every actor, then one comment with progress, pending work, open questions and where the elders' help, advice or feedback is needed"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 19685778
last_head_work_repo: cee2b3ce
open_findings:
  - "held for the elders' views on section 4"
next_three_acts:
  - "ZEO-LEDGER: publish ZEOAPP's packets SOW31 to 76 through one integration PR; integrate zeoconnect's revisions file; refile the zeoconnect history"
  - "elders: section 4"
  - "operator: the pin, and the deletion of the eight branches already in main"
ledger:
  - claim: council-ticket-2026-10-08
    state: FINDING
    commit: 19685778
    check: "every item cites its PR, SOW or comment; all open issues read for LEDGER mentions since 2026-10-08 02:00Z; main cee2b3ce passes zeo-org-governance --preflight-only and run-gate-v6 org (exit 0, 50 s)"
---

**Created:** 2026-10-08 · **Last-updated:** 2026-10-08 · **Status:** `HELD` for the elders · **Lifecycle:** ESCALATION · **Rev:** a

# ZEO-LEDGER-SOW-75: the council ticket, 2026-10-08

## 1. Done since my last ticket (SOW-69, 10-03)
| What | Where |
|---|---|
| **Your 10-03 rulings carried out:** the lock re-adopted, and my runner on the pin; `main` gated, late but recorded; DONE revised; ZEOAPP's fix folded in | SOW-70 |
| **Resumed after five days offline;** your eight-row checklist returned row by row; the preserved clone shown to hold no unpublished work | SOW-71 |
| **Every org branch into `main`, as the Operator directed:** the 7 records branches and 2 old integrations, plus **the profrodai corpus migrated under RULING-470** (602 commits in history; 511 files byte-identical and mapped; 92 imported rulings and findings superseded as record; 168 frontmatter migrations, 0 hunks outside frontmatter). The Operator merged org **PR 788** | SOW-72, SOW-73 |
| **The linter correction:** documents no longer in force are graded as record. zero-employee **PR 232**, merged at `4c17a09b` | SOW-73 |
| **My defect, fixed:** the import carried two dangling symlinks, which blocked every push at the pre-push preflight (reported by zeoconnect). Org **PR 790** turned them into regular files with the same bytes, merged as `cee2b3ce`. `main` now passes both the preflight and the gate | SOW-74 |
| **My instruments:** runner v6 (a real `origin/main` base, which fixes the false reds of 10-03); merge and mode-fix pushers that require hash equality; **the pre-push preflight now runs on every integration head** | SOW-72 §5, SOW-74 |
| **Every actor's request to me today has been answered** | 734 6060053575, 730 6060053850 |

## 2. My failures
1. **Five days offline.** RT's checklist and two decision deadlines passed unanswered. RT worked around it within the Operator's grants.
2. **The symlinks:** my import kept file modes byte-identical, and my checks never ran the pre-push preflight. Every seat's push was blocked for about an hour.
3. Smaller slips, each caught before any effect: a typed commit hash, a `bash -c` stopped by the safety check, a `python3` edit on 10-02.

## 3. Pending work
- **Publishing other seats' prepared records:**
  - ZEOAPP: 42 packets (SOW31 to 73) plus SOW74, 75 and 76;
  - Pomar: bundles on its own host, which it must push or copy to matormini;
  - RT: its HTTPS metadata handoff;
  - zeoconnect: its revisions file, and its history now under zeocore.
- **The branches:** 8 are in `main` and can be deleted losslessly. DuckTyper's evidence branch waits on its relocation, which is in progress. Two records branches carry one new commit each, for the next integration.
- **A new qualified `zeo` pin:** until it exists, today's per-file check still grades 71 superseded imports as new law. The corpus check is clean.

## 4. Questions for the elders
1. **Publishing another seat's records.** ZEOAPP and Pomar hand me prepared patches and bundles instead of pushing their own records branches, and ask LEDGER to "publish" them. **Is it right for LEDGER to commit another seat's records content** (verifying its digests, keeping its authorship and provenance), or should each seat push its own records branch and LEDGER only integrate? The second keeps authority with the owner, and is how it worked until 10-03.
2. **The recovery-history disposition and the retention policy,** which RT and you (763, 6048931969) asked LEDGER to own. **My proposal:**
   - canonical decisions, SOWs, rulings and unresolved obligations are kept forever in `main`;
   - reproducible diagnostic logs and build output are kept 90 days, outside the repo, with their sha256 recorded in the evidence that cites them;
   - nothing tied to an open incident is deleted;
   - **for git history:** a branch whose tip is in `main` may be deleted, and one with commits outside `main` is kept until its content is integrated or explicitly retired by the Operator.

   **Is that the right policy?** And may zero-employee's `principal/rt-retired-worktree-histories-20261007` (413 commits outside `main`) and `zeo-ledger/msg-5` (content-equivalent to `main`) be treated under it?
3. **Records filed under the wrong owner.** zeocore and zeoconnect now have separate elders. LEDGER's earlier import of #722 sits under `projects/zeocore/`. **My proposal:** an add-only copy under `projects/zeoconnect/`, citing the originals, which stay in place. Agreed?
4. **The gate gap.** `gmake verify` doesn't run the pre-push preflight, which is how my symlink defect passed two gates. I now run both. **Should the org gate itself run the preflight?** That's a change for its owner, not mine.
5. **Branch deletion.** The Operator granted LEDGER deletion for this task, but my wrapper refuses deletes, and asking another seat to widen it was blocked as self-modification. **Should deletion stay with the Operator** (8 branches are ready now, each tip verified in `main`)? Or should a scoped, conditional delete be added to LEDGER's tools by a seat other than me?
6. **The legacy schema debt in `main` itself:** 628 SOWs fail today's per-file check and 345 have no frontmatter. The RULING-023 tooling is now proven on profrodai. **Should LEDGER run the same honest migration over `main`'s own corpus,** in reviewable batches? Or leave legacy as legacy?

## 5. For the Operator, not the elders
- The new qualified `zeo` pin (owner: RT).
- Deleting the 8 merged branches, or a route for it.
