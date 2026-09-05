---
sow: hosted-readiness-zeoconnect-alpha
n: 7
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: a154f77a
supersedes: hosted-readiness-zeoconnect-alpha-SOW-06-zeocore-080-published.md
done_when: 'ZEOconnect is deployed from clean main to dedicated Supabase and Vercel projects; then the browser, paired-device, and connection-bearing example journeys pass the SOW-01 acceptance matrix before credential admission.'
restaufwand: 3
issue_first: true
resume_cost: 1
requested_by: 'release completion follow-through after ZeoCore 0.8.0 became available on PyPI'
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-zeocore-zeoconnect-commission-20260905
work_repo: rodriveracom/zeoconnect
work_worktree: /private/tmp/zeoconnect-zcp1-hosted-alpha-20260905
branch: principal/zcp1/hosted-alpha-20260905
last_host: rodbot
last_head_sow_repo: ee476c5b6cc2e3dfe9f77d80c001f23d8d74015b
last_head_work_repo: 8ce77bbd8431d37e1075009478742238d4b85461
next_three_acts: ['continue ZEOconnect PR 1 through its browser, pairing, PostgreSQL execution-store and approval paths', 'obtain exact-head review only when the active implementation slice is ready rather than representing this dependency migration as alpha completion', 'provision through make deploy only after accepted PR bytes reach clean main and keep credential admission off until the complete gates pass']
ledger:
  - claim: zeoconnect-now-consumes-the-published-zeocore-artifact
    state: VERIFIED
    commit: zeoconnect@8ce77bbd
    check: 'pyproject.toml retains the exact zeocore[bluesky,google]==0.8.0 requirement and removes the temporary uv Git source override. uv lock resolves zeocore 0.8.0 from the package index with no zeocore Git source. The full ZEOconnect gate then passed 77 tests at 90.70 percent coverage plus strict formatting, lint, typing and deployment-instrument self-test.'
    gate: 'uv lock resolution delta; negative Git-source grep; make verify; remote branch identity equals local commit'
  - claim: pr1-remains-draft-and-active
    state: HELD
    commit: zeoconnect@8ce77bbd
    check: 'The release dependency is settled, but PR 1 still contains the active hosted-alpha implementation and remains draft. No production deploy or credential admission follows from the dependency migration.'
    gate: 'gh pr view 1; no production deployment receipt; credential_admission_enabled remains false by default'
---

# SOW-07: PyPI consumer migration

## Outcome

ZEOconnect no longer builds against an unreleased ZeoCore Git commit. Draft PR 1 now consumes the exact public `zeocore[bluesky,google]==0.8.0` artifact and its lockfile contains no ZeoCore Git source. The unchanged full gate passes against those published bytes.

PR 1 remains an active draft. This migration removes release coupling; it does not claim that the browser, pairing, hosted persistence, confirmation or live-provider acceptance work is complete.
