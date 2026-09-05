---
sow: hosted-readiness-zeoconnect-alpha
n: 8
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: a154f77a
supersedes: hosted-readiness-zeoconnect-alpha-SOW-07-pypi-consumer-migration.md
done_when: 'ZEOconnect is deployed from clean main to dedicated Supabase and Vercel projects; then the browser, paired-device, and connection-bearing example journeys pass the SOW-01 acceptance matrix before credential admission.'
restaufwand: 3
issue_first: true
resume_cost: 1
requested_by: 'operator direction on 2026-09-05 to move ZEOconnect PR 1 from draft to ready for review'
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-zeocore-zeoconnect-commission-20260905
work_repo: rodriveracom/zeoconnect
work_worktree: /private/tmp/zeoconnect-zcp1-hosted-alpha-20260905
branch: principal/zcp1/hosted-alpha-20260905
last_host: rodbot
last_head_sow_repo: d169c4445cf2e3dfe9f77d80c001f23d8d74015b
last_head_work_repo: 8ce77bbd8431d37e1075009478742238d4b85461
next_three_acts: ['receive or re-confirm exact-head review of PR 1 without moving its approved head', 'merge the bounded foundation through normal branch protection when authorized', 'continue the remaining member-alpha slices from fresh main and keep credential admission disabled until their acceptance proofs pass']
ledger:
  - claim: zeoconnect-pr1-is-ready-for-review-at-the-proven-head
    state: VERIFIED
    commit: zeoconnect@8ce77bbd
    check: 'GitHub records PR 1 as non-draft, OPEN, CLEAN and APPROVED at exact head 8ce77bbd8431d37e1075009478742238d4b85461. Local and remote branch identities match and the worktree is clean. The PR description names this exact head and the 77-test 90.70-percent gate.'
    gate: 'git fetch and local versus remote rev-parse; git status; gh pr ready 1; gh pr view 1 read-back'
  - claim: review-surface-states-the-bounded-foundation-not-a-complete-alpha
    state: VERIFIED
    commit: zeoconnect@8ce77bbd
    check: 'The PR body explicitly says it is ready as the deployment and custody foundation and does not represent the complete member alpha. It preserves credential admission disabled and names the remaining browser, entitlement, Picker, device, confirmation, PostgreSQL execution-store and example work. GitHub read-back reports 2418 body bytes and contains both the exact head and honest-boundary sentence.'
    gate: 'gh pr view body byte count and exact substring assertions'
  - claim: empty-pr-body-failure-was-caught-and-repaired-before-handoff
    state: VERIFIED
    commit: zeoconnect@8ce77bbd
    check: 'The first gh pr edit expanded an unset shell variable and GitHub accepted an empty body. Immediate read-back showed body empty. A literal shell-quoted payload restored the complete description; the second read-back proved its byte count and load-bearing strings. The code head and approval never moved.'
    gate: 'first gh pr view returned empty body; corrected gh pr view returned 2418 bytes, exact head true, honest boundary true'
---

# SOW-08: PR 1 ready for review

## Outcome

ZEOconnect PR 1 is no longer a draft. It is ready for review at unchanged head `8ce77bbd8431d37e1075009478742238d4b85461`, and GitHub currently reports the PR `CLEAN` and `APPROVED`.

The ready state applies to the bounded deployment and custody foundation. The PR description does not claim a completed or deployed member alpha, and it keeps credential admission disabled while naming the remaining product slices.

## Paid failure

The first description update passed an unset variable to the CLI and temporarily erased the PR body. The immediate read-back caught the empty value before handoff. The body was restored using a literal quoted payload and re-read from GitHub with exact-head and honest-boundary assertions. No commit or review binding moved.

## Remaining boundary

Review and merge of PR 1 do not authorize customer credentials. Browser sign-in, entitlement, Google enrollment and Picker, device pairing, exact confirmation, hosted durable execution and live example journeys remain separately verifiable work after this foundation lands.
