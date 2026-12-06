---
sow: zeo-ledger
n: 243
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-12-04
updated: 2026-12-04
supersedes: 242
requested_by: "Reviewer finding M1 on candidate v120 and the follow-up request for full v121 receipts, under Architect finding 17856343"
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: false
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: main
last_host: Mac-mini
last_head_sow_repo: cbb0f9c01ab5098269df50892a8e1fc6d8fe706c
last_head_work_repo: cbb0f9c01ab5098269df50892a8e1fc6d8fe706c
done_when: "records check v121 is reviewed and signed, the pinned check is switched to it, and its hash is recorded"
restaufwand: "paired review of these receipts, signature, and the switch of the pinned check"
open_findings:
  - "candidate v120 of SOW-242 could print none and pass when its scratch file was not written; it is replaced by v121"
  - "the lane section of v119, still in use, prints none without refusing when a step collecting the list fails, as shown by the section test"
  - "v121 is not signed and not in use"
next_three_acts:
  - "ask the reviewers to read these receipts"
  - "ask the Architect for the signature after review, target 6 December 2026 18:00 UTC"
  - "switch the pinned check only after the signature and record its hash"
ledger:
  - claim: v121-full-known-pass-and-known-refuse
    state: PROGRESS
    commit: "none - candidate held outside git"
    check: "bash projects/zero-employee/evidence/zeo-ledger/d2-v121-lane-section-20261204/run-full-eng-uk-v2.sh <stage> <candidate> <label> <head> <main>, then read the result and lane sections of the two receipts"
---

# zeo-ledger SOW-243: candidate v121 and its full receipts

## Change from SOW-242

Candidate v120 is not to be signed. Candidate v121 is /Volumes/ZeoWorkCS/zeo-evidence/zeo-ledger/D2-V121-CANDIDATE-20261204/d2-check-v121-CANDIDATE.sh, sha256 a9e53cf0b2c9a9b87395103fa91188d87ade40f365f4f2a2369074ad3ed5d7ab. It differs from v119 by one header comment and one line, in projects/zero-employee/evidence/zeo-ledger/d2-v121-lane-section-20261204/v119-to-v121.diff. The line writes no scratch file. It prints the paths outside the lane or the word none, and prints REFUSED when any step collecting the list fails.

## Section test

On ENG-UK, with stub filters, v121 passes 11 of 11 cases. v120 passes 6 and v119 passes 3. Output is in projects/zero-employee/evidence/zeo-ledger/d2-v121-lane-section-20261204/RESULTS-v3.txt.

## Full runs on ENG-UK, main cbb0f9c01ab5098269df50892a8e1fc6d8fe706c

Known pass, head 468ff17d29c7c8f4c7c3b3d5748f31dc5d102a75: v121 exit 0, result PASS, lane outside none, governance 2868 passed and 0 failed. The receipt is byte identical to the v119 receipt for the same head.

Known refusal, head 17e09f65bdfe8aa1229e09d4d067316394686125: v121 exit 1, result REFUSE, governance 2868 passed and 0 failed. The receipt lists the two paths outside the lane. It differs from the v119 receipt for the same head only by those two added lines. The v119 receipts of both runs are byte identical to the ones made earlier the same day on the Mac mini.

The files are in projects/zero-employee/evidence/zeo-ledger/d2-v121-lane-section-20261204/full-receipts. The helper tools and pinned lists were copied from the Mac mini into a scratch home on ENG-UK for these runs. These runs do not make a collection step fail inside the full check; only the section test does that.
