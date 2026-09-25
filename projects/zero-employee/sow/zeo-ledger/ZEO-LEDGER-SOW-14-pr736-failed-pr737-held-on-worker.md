---
sow: zeo-ledger
n: 14
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-24
updated: 2026-09-24
requested_by: "zeo-ledger#13; operator 2026-09-24: rebuild under the one-time name zeo-ledger/integrate-20260924-3 after #736 failed"
status: BLOCKED
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: e8070190
last_head_work_repo: 78ea298e
open_findings:
  - "D13: claude-md/CLAUDE.md header reads Rev 17 over a Rev 18 body; elders own it"
  - "a ~10.6k-file integration diff pushed the org repo's first pipeline page past the worker's 1 MiB read bound (section 3)"
next_three_acts:
  - "operator (ZEO-RT's SOW-32, org#729 comment 5815244286): cancel pipeline 140 and set FREEZE, merge zero-employee #155, run org-worker-repin-1.sh"
  - "then: ci/zeo/org runs on #737 78ea298e; merge on the operator's approval of that exact head"
  - "future integrations split large record batches across several PRs"
ledger:
  - claim: pr736-failure-diagnosed
    state: FINDING
    commit: e8070190
    check: "evidence ZEO-LEDGER-SOW-14/pr736-failure/gate-step-log.txt: make verify stopped at verify-identity with six ERROR [ruling-collision], all ZEO-RT verbatim ruling copies; local-corpus-check-pr736-tree.txt reproduces them with zeo 54800dd4; local-corpus-check-without-zeo-rt.txt shows 0 errors"
  - claim: pr737-opened
    state: SHIPPED
    commit: 78ea298e
    check: "evidence build-3/: integrate log with merges 553b9866 (zbs 64bd3b37), 13f71ea2 (zeo-ledger 172b45f4), 8f2c38f1 (zeo-rt ea179a20), each two-parent with the expected tree; corpus-candidate.txt 0 errors, brief and doctrine checks pass on the exact candidate; finish.log pushes 4a3a0731 and 78ea298e with every SHA equal; pr.txt #737"
    gate: "REQ-02 answer 2 build rules plus the whole-corpus pre-check"
---

**Created:** 2026-09-24 · **Last-updated:** 2026-09-24 · **Status:** `BLOCKED` on the org CI worker, which needs operator acts · **Lifecycle:** ESCALATION · **Rev:** a

# ZEO-LEDGER-SOW-14: #736 failed CI, #737 replaces it, and #737 waits on a blocked worker

## 1. #736 failed, and why my checks missed it

- **What failed.** `ci/zeo/org` failed on #736 at 12:28:21Z. The gate step `corpus-full-go-gate` ran `make verify`, and `verify-identity` (`zeo --commit-check-corpus`) reported six `ERROR [ruling-collision]`.
- **The cause.** All six are verbatim ruling copies on `records/zeo-rt`: R-31 amendments 2, 3 and 5, R-33, R-30 amendment 3, and R-34. Each starts with `genre: ruling` / `ruling: NNN`. I reproduced this locally with `zeo` 54800dd4. Without `records/zeo-rt`, the whole corpus shows 0 errors.
- **Why my checks missed it.** My pre-checks ran `--commit-check` on each new SOW, not the gate's whole-corpus check. **The whole-corpus checks (`--commit-check-corpus`, `brief-check`, `doctrine-check`) on the exact merge candidate are now part of the build.**
- **What ZEO-RT did.** It renamed the six copies to `.txt` (head `ea179a20`), which keeps the bytes. I verified the result.

## 2. #737 (`zeo-ledger/integrate-20260924-3`, the operator's one-time name)

- **Built** from `main` `eb64fd66` with zbs `64bd3b37`, zeo-ledger `172b45f4` and zeo-rt `ea179a20`, plus `.gitignore` `4a3a0731` and the board `78ea298e`.
- **The whole-corpus checks on the candidate:** 0 errors; brief-check and doctrine-check pass.
- **POMAR is left out.** Its schema failures are unchanged.
- **#736 is closed** with a comment naming #737. Its branch is kept.
- **Build note.** A ref read right after a merge returned the old tip, and the script stopped as designed. Re-reads confirmed the tip, and the last merge was completed with the same checks. One response-parse slip happened in zsh; the merge was verified from the API instead.

## 3. #737 waits on the org CI worker (ZEO-RT's runtime)

`ci/zeo/org` has been `in_progress` since 12:59:43Z. The server holds the candidate `WAITING` (`ci.server_execution_pending`, pipeline 61). The org worker is `BLOCKED` with `ci.worker_prior_execution_requires_reconciliation`. ZEO-RT's diagnosis (its SOW-32, org#729 comment 5815244286) finds two causes:

1. **A pipeline that looks active.** A self-deploy at 12:28Z switched the worker one second after zero-employee #152's pipeline 140 was dispatched to it. 140 still reads "running", so the worker will not reconcile.
2. **A read bound, partly caused by me.** The worker's quiescence check reads each repo's pipeline list under a 1 MiB bound. The org repo's first page is now 1 096 416 bytes, and #737's pipeline 61 is 329 KB on its own.
   - **My share:** my ~10.6k-file integration diffs are most of that.
   - **The fix:** zero-employee #155 raises the bound to 32 MiB for those reads.

**The operator's path,** already posted by ZEO-RT on #729:

1. cancel pipeline 140 and set FREEZE;
2. merge #155 without its check, a ruleset bypass;
3. run `org-worker-repin-1.sh`.

I touch nothing in the runtime (R-20), and I will not retrigger #737.

## 4. What changes in my procedure

- **Whole-corpus checks** run on the exact merge candidate before every build.
- **Large record batches are split** across several integration PRs, so that no single CI run carries around 10 000 files.
- **Commit lists and loop words are passed by file or under bash,** never as unquoted zsh variables: word-splitting slips caused three safe failures today.
