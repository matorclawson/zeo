---
sow: hosted-readiness-zeoconnect-alpha
n: 9
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: a154f77a
supersedes: hosted-readiness-zeoconnect-alpha-SOW-08-pr1-ready-for-review.md
done_when: 'ZEOconnect is deployed from clean main to dedicated Supabase and Vercel projects; then the browser, paired-device, and connection-bearing example journeys pass the SOW-01 acceptance matrix before credential admission.'
restaufwand: 3
issue_first: true
resume_cost: 1
requested_by: 'observed GitHub lifecycle transition after the Operator directed PR 1 ready for review'
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-zeocore-zeoconnect-commission-20260905
work_repo: rodriveracom/zeoconnect
work_worktree: /private/tmp/zeoconnect-zcp1-hosted-alpha-20260905
branch: principal/zcp1/hosted-alpha-20260905
last_host: rodbot
last_head_sow_repo: bedc95f782c76af49775e905dd4ba6da0982438d
last_head_work_repo: b9f8c52cf4843567789dea3a2ff4008f1f8e1afd
next_three_acts: ['create a fresh implementation branch from merged ZEOconnect main for the remaining member-alpha surfaces', 'complete browser identity, pairing, PostgreSQL execution-store and approval paths before credential admission', 'run the one-command Supabase and Vercel production deployment only from clean current main after the deployed slice is accepted']
ledger:
  - claim: zeoconnect-foundation-pr1-is-merged
    state: VERIFIED
    commit: zeoconnect@b9f8c52c
    check: 'After PR 1 was marked ready at unchanged approved head 8ce77bbd8431d37e1075009478742238d4b85461, GitHub merged it as b9f8c52cf4843567789dea3a2ff4008f1f8e1afd at 2026-09-05T18:39:59Z under rodriveracom. Origin main contains the reviewed head.'
    gate: 'gh pr view 1 mergedAt, mergedBy and mergeCommit; git fetch origin main; git branch -r --contains reviewed head'
  - claim: merge-does-not-complete-or-deploy-the-member-alpha
    state: HELD
    commit: zeoconnect@b9f8c52c
    check: 'The merged PR description and code bound the scope to the deployment and custody foundation. Credential admission remains false by default and the browser, pairing, hosted execution-store, confirmation and live example journeys remain absent. No production deployment receipt or customer credential exists.'
    gate: 'merged PR body; app/config.py default; absence of production deployment and credential-admission receipts'
---

# SOW-09: ZEOconnect foundation merged

## Outcome

ZEOconnect PR 1 became mergeable when its draft flag was removed because an exact-head approval already existed. GitHub then merged reviewed head `8ce77bbd8431d37e1075009478742238d4b85461` into main as `b9f8c52cf4843567789dea3a2ff4008f1f8e1afd` under the Operator identity.

The merge lands the Supabase, Vault, Vercel and one-command deployment foundation. It does not complete the member alpha and does not authorize customer credentials. Subsequent implementation starts from fresh merged main; the old PR branch is historical containment only.
