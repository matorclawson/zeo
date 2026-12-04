---
sow: zeo-ledger
n: 242
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-12-04
updated: 2026-12-04
supersedes: 237
requested_by: "Architect finding 17856343 of 4 December, relayed by zeoarchitect-maintainer"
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
done_when: "a reviewed and signed successor of records check v119 prints the offending paths or the word none under lane outside on stdout, and the lane section test passes both cases against it"
restaufwand: "paired review of the candidate, signature, and the switch of the pinned check"
open_findings:
  - "v119 leaves the lane outside section of its receipt blank when paths are outside the lane and writes them only to stderr; a reviewer read the blank section as empty on PR 2488"
  - "candidate v120 is written and its section test passes; it is not signed and not in use"
next_three_acts:
  - "ask for paired review of the candidate by 5 December 2026"
  - "ask the Architect for the signature after review, target 6 December 2026 18:00 UTC"
  - "switch the pinned check only after the signature and record its hash"
ledger:
  - claim: v120-lane-section-prints-paths-or-none
    state: PROGRESS
    commit: "none - candidate held outside git"
    check: "bash projects/zero-employee/evidence/zeo-ledger/d2-v120-lane-section-20261204/d2-v120-lane-section-test-v1.sh <candidate script>"
---

# zeo-ledger SOW-242: the records check shows lane refusals in its receipt

## Finding

In records check v119 the section headed lane outside piped the offending paths through tee to stderr and only counted them. With paths present the receipt showed an empty section. With none it showed the word none.

## Candidate

File /Volumes/ZeoWorkCS/zeo-evidence/zeo-ledger/D2-V120-CANDIDATE-20261204/d2-check-v120-CANDIDATE.sh, sha256 f577ed86ed3204353e67d730f9d0c50c68afeb8d2362acbeafca943b984926d6. It differs from v119 by one header comment and one line; the diff is in projects/zero-employee/evidence/zeo-ledger/d2-v120-lane-section-20261204/v119-to-v120.diff. The filters and the pass or refuse result are unchanged. The paths still go to stderr as well.

## Test

The test runs only that line, with pass-through filters, on ENG-UK. Against v120 the three cases pass: none outside, one outside, two outside. Against v119, as the control, both outside cases fail with an empty stdout section. Output is in projects/zero-employee/evidence/zeo-ledger/d2-v120-lane-section-20261204/RESULTS-v1.txt.

This test does not run the whole check. The v88 and v118 filters are replaced in it, and no full receipt was produced with v120.
