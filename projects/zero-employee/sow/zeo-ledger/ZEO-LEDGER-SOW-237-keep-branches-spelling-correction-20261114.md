---
sow: zeo-ledger
n: 237
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-11-14
updated: 2026-11-14
supersedes: 236
requested_by: "zeoreviewer finding LEDGER236-US-SPELLING-01 on org PR 2379, under the operator's standing American English ruling"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: Mac-mini
last_head_sow_repo: 309827b893
last_head_work_repo: 309827b893
done_when: "the Architect's delete line for the folded fork branches has run and the five keeper branches in SOW-236 still read back equal to its table"
restaufwand: "none beyond the delete line itself; this file only corrects one word of SOW-236 and records that SOW-236 is merged"
open_findings:
  - "SOW-236 is merged on org main (PR 2379, 2026-11-14T08:41:34Z) with one LOW: its prose used the British spelling labelled. Per the append-only rule that file stays as merged; this file states the correction."
next_three_acts:
  - "wait for the Architect's delete line and both readers; run nothing that deletes"
  - "after the operator runs it, read the five keeper branches back and compare the tips with the SOW-236 table"
  - "report any keeper that no longer matches before anything else"
ledger:
  - claim: sow-236-merged-and-spelling-finding-recorded
    state: FINDING
    commit: "none - command run"
    check: "gh pr view 2379 -R rodriveracom/org-zeroemployeeorg showed MERGED at 2026-11-14T08:41:34Z; zeoreviewer ans_a173ce6253d423b9 raised LEDGER236-US-SPELLING-01 on the word labelled in SOW-236; the word labeled is the American spelling"
---

# ZEO-LEDGER-SOW-237: spelling correction to SOW-236, 14 Nov 2026

Supersedes SOW-236 for this one point only. SOW-236 (keep-branches keeper record, merged in org PR 2379) is otherwise unchanged and remains the record of every keeper tip, bundle hash and plan hash.

## The correction

SOW-236 reads "Observed facts are labelled apart from what I was told." Under the standing American English ruling the word is **labeled**. The other British-looking string in SOW-236 is the real branch name `zeoapp-organisation-ae84e864-20261110` in the open-findings text, which is an identifier and stays as it is.

## State

**Observed:** SOW-236 merged at 08:41:34Z. **Not mine to do:** any delete. The Architect's hash-pinned delete line, both readers and the operator are still ahead; no timer is running and no wake is registered.
