---
sow: hosted-readiness-zeoconnect-alpha
n: 6
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: a154f77a
supersedes: hosted-readiness-zeoconnect-alpha-SOW-05-release-and-token-only-provisioning.md
done_when: 'ZEOconnect is deployed from clean main to dedicated Supabase and Vercel projects; then the browser, paired-device, and connection-bearing example journeys pass the SOW-01 acceptance matrix before credential admission.'
restaufwand: 3
issue_first: true
resume_cost: 1
requested_by: 'operator confirmation on 2026-09-05 that the protected PyPI deployment was approved'
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-zeocore-zeoconnect-commission-20260905
work_repo: rodriveracom/zeoconnect
work_worktree: /private/tmp/zeoconnect-zcp1-hosted-alpha-20260905
branch: principal/zcp1/hosted-alpha-20260905
last_host: rodbot
last_head_sow_repo: 07ecfe0af26a2c3d560899050856902be4c832e9
last_head_work_repo: cadb975389e8f2d548f3b417a659471678689988
next_three_acts: ['continue ZEOconnect PR 1 through its browser, pairing, PostgreSQL execution-store and approval paths without treating the foundation as complete', 'replace the temporary ZeoCore Git dependency with exact PyPI zeocore 0.8.0 and re-run the full gate', 'after accepted PR bytes reach clean main, provision the dedicated Supabase and Vercel resources through make deploy before admitting any Google or Bluesky credential']
ledger:
  - claim: zeocore-080-is-published-and-independently-installable
    state: VERIFIED
    commit: zeocore@15abad90
    check: 'GitHub Actions run 33981438012 completed every operative job successfully after the rodriveracom environment approval: verify, build, PyPI trusted publish, exact-index smoke and GitHub Release creation. A separate empty Python 3.14.3 environment installed zeocore==0.8.0 from PyPI without cache; runtime __version__ and importlib metadata both returned 0.8.0, ObservationOrchestrator imported, and the public Notion operation ID returned notion.page.upsert.'
    gate: 'GitHub Actions run conclusion success; fresh uv venv exact install; PyPI version JSON; runtime imports and identity assertions'
  - claim: published-artifacts-and-tag-are-addressable-by-hard-identity
    state: VERIFIED
    commit: zeocore@15abad90
    check: 'Remote tag v0.8.0 resolves to 15abad90c88d2484cf73cbf0d0b89a167928b840. PyPI reports wheel SHA-256 b6a9b3592c54d1f8caa26f152152f0756e3bfb1f40b19710750bf4dfa8f751ea and source archive SHA-256 2b780e71241ff751185bbe9baa85490e4cf7c831958193b252daf621b1719fe8. GitHub Release v0.8.0 is non-draft and non-prerelease.'
    gate: 'git ls-remote exact tag; PyPI 0.8.0 JSON; gh release view v0.8.0'
  - claim: independent-smoke-paid-for-a-false-probe-before-producing-valid-evidence
    state: VERIFIED
    commit: zeocore@15abad90
    check: 'The first independent smoke imported an invented NOTION_PAGE_UPSERT_OPERATION constant and failed. Inspection of shipped exports showed the real public symbol is NOTION_PAGE_UPSERT_OPERATION_ID. The corrected probe then asserted its value and passed. The initial ImportError is not represented as a package defect.'
    gate: 'failed first import retained in session evidence; source export inspection; corrected clean-environment import'
  - claim: zeoconnect-pr1-remains-an-active-draft-not-a-deployed-alpha
    state: HELD
    commit: zeoconnect@cadb9753
    check: 'PR 1 remains draft. Its token-only Supabase and Vercel foundation is remotely preserved and green locally, but the application still owes the browser, paired-device, PostgreSQL BrokerExecutionStore and connected-example journeys. No production project was provisioned and no customer credential was accepted.'
    gate: 'gh pr view 1; make verify evidence in SOW-05; absence of a completed production deployment receipt'
---

# SOW-06: ZeoCore 0.8.0 published

## Outcome

ZeoCore 0.8.0 is now a real public release, not a tagged intention. The protected workflow published through PyPI Trusted Publishing, installed the exact version from the public index, and created the matching GitHub release only after publication succeeded. An independent clean-environment install reproduced the package identity and the two new load-bearing surfaces needed downstream: governed observations and admitted Notion page upsert.

This discharges the ZeoCore release portion of the chain. ZEOconnect can now replace its temporary source dependency with exact `zeocore==0.8.0` bytes.

## Paid probe failure

The first independent smoke named a constant that does not exist. That was an invented probe target, not evidence of a broken package. The published module was inspected, the actual public export was selected, and the test was rerun successfully. This record keeps the false reading beside the corrected proof so a successor does not repeat or launder it.

## Remaining boundary

ZEOconnect PR 1 remains correctly draft. The Supabase and Vercel deployment foundation is implemented, but the foundation is not the member alpha. Production provisioning waits for accepted PR bytes on clean main, and credential admission waits for the unbuilt browser, pairing, durable hosted execution and confirmation journeys plus their negative tests.
