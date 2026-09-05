---
sow: hosted-readiness-zeoconnect-alpha
n: 11
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: a154f77a
supersedes: hosted-readiness-zeoconnect-alpha-SOW-10-postgres-broker-pr-open.md
done_when: 'ZEOconnect is deployed from clean main to dedicated Supabase and Vercel projects; then the browser, paired-device, and connection-bearing example journeys pass the SOW-01 acceptance matrix before credential admission.'
restaufwand: 2
issue_first: true
resume_cost: 1
requested_by: 'hard-byte discovery that ZEOconnect PR 2 had no remote verification context after the PostgreSQL adapter was opened for review'
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-zeocore-zeoconnect-commission-20260905
work_repo: rodriveracom/zeoconnect
work_worktree: /private/tmp/zeoconnect-zcp1-hosted-execution-store-20260905
branch: principal/zcp1/hosted-execution-store-20260905
last_host: rodbot
last_head_sow_repo: 2ee55add0915fe37a0346e3dc033f8a1db6990a7
last_head_work_repo: 0059f17c198165a4e6205b60068fbaaeb3d7edd5
next_three_acts: ['obtain independent exact-head review and merge ZEOconnect PR 2 without bypass', 'build the production composition root and browser identity, entitlement, device-approval and exact confirmation journeys from fresh merged main', 'run make deploy only from clean accepted main and keep credential admission false until the live acceptance matrix passes']
ledger:
  - claim: zeoconnect-now-has-a-remote-repository-gate
    state: VERIFIED
    commit: zeoconnect@0059f17c
    check: 'The first ZEOconnect GitHub Actions workflow installs locked Python and Node dependencies and runs the repository-owned make verify target on every pull request and main push. Run 33989016799 completed success in 53 seconds at the exact PR head.'
    gate: 'GitHub check-run verify conclusion SUCCESS; local make verify: 84 passed and 90.04 percent coverage'
  - claim: pr2-description-is-bound-to-the-actual-head
    state: VERIFIED
    commit: zeoconnect@0059f17c
    check: 'The first PR-body update transcribed an incorrect guessed suffix for the new commit. Immediate readback found the mismatch; the body was corrected before review. GitHub now reports identical 40-byte values for headRefOid and the body exact-head field.'
    gate: 'gh pr view 2 headRefOid and parsed body exact-head value both equal 0059f17c198165a4e6205b60068fbaaeb3d7edd5'
  - claim: zeoconnect-pr2-is-ready-and-green
    state: HELD
    commit: zeoconnect@0059f17c
    check: 'PR 2 is non-draft and its remote verify check is green. Branch protection still requires an independent review; this Principal does not self-approve or merge.'
    gate: 'gh pr view 2 isDraft false, headRefOid exact and verify SUCCESS; reviewDecision REVIEW_REQUIRED'
  - claim: credential-admission-and-live-alpha-remain-held
    state: HELD
    commit: zeoconnect@0059f17c
    check: 'CI makes the current storage slice reviewable; it does not create the still-absent production composition and browser journeys. No customer credential or live provider effect was admitted.'
    gate: 'app/main.py and README honest boundary; credential_admission_enabled default false'
---

# SOW-11: PostgreSQL broker PR remotely green

## Outcome

ZEOconnect PR 2 is ready for independent exact-head review at `0059f17c198165a4e6205b60068fbaaeb3d7edd5`. The repository now has a remote `verify` context that runs the same locked install and `make verify` contract used locally. Its first run passed.

This revision supersedes SOW-10 because adding the workflow necessarily moved the PR head. SOW-10 remains the evidence for the adapter and real-PostgreSQL verification at its earlier commit; SOW-11 records the remote gate and current review address.

## Correction

The initial PR description update named `0059f178...`, a guessed commit suffix, rather than reading the resulting commit's full bytes. An immediate comparison against `headRefOid` caught it and the public description was corrected to `0059f17c198165a4e6205b60068fbaaeb3d7edd5` before any review. This is recorded because an exact-head assertion generated from memory is not provenance.

## Boundary

Review and merge are the only remaining acts for this slice. Credential admission remains false and the next implementation branch must start from the eventual merged main, not from this review branch.
