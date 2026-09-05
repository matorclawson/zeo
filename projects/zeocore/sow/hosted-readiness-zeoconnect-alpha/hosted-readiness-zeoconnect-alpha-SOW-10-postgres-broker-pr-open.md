---
sow: hosted-readiness-zeoconnect-alpha
n: 10
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: a154f77a
supersedes: hosted-readiness-zeoconnect-alpha-SOW-09-foundation-merged.md
done_when: 'ZEOconnect is deployed from clean main to dedicated Supabase and Vercel projects; then the browser, paired-device, and connection-bearing example journeys pass the SOW-01 acceptance matrix before credential admission.'
restaufwand: 2
issue_first: true
resume_cost: 1
requested_by: 'Operator confirmation that ZEOconnect PR 1 merged and standing direction that the Principal owns implementation during the Master and Sparring pause'
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-zeocore-zeoconnect-commission-20260905
work_repo: rodriveracom/zeoconnect
work_worktree: /private/tmp/zeoconnect-zcp1-hosted-execution-store-20260905
branch: principal/zcp1/hosted-execution-store-20260905
last_host: rodbot
last_head_sow_repo: c298c90fe3aff2dcc71440be18fb522493c625f6
last_head_work_repo: 0654dbfec634ce145af4e1803c84d65ba4fdd080
next_three_acts: ['obtain independent exact-head review and merge ZEOconnect PR 2 without bypass', 'build the production composition root and browser identity, entitlement, device-approval and exact confirmation journeys from fresh merged main', 'run make deploy only from clean accepted main and keep credential admission false until the live acceptance matrix passes']
ledger:
  - claim: supabase-broker-store-implements-both-zeocore-protocols
    state: VERIFIED
    commit: zeoconnect@0654dbfe
    check: 'SqlBrokerExecutionStore implements BrokerExecutionStore and ObservationStore over ten separate broker tables. Behavioral proofs cover scoped reads, atomic nonce and idempotency claims, immutable revision and execution identity, valid transition history, evidence provenance, ambiguity retention, observation replay and rollback when the final receipt conflicts.'
    gate: 'make verify at 0654dbfe: 84 passed, strict mypy clean, 90.04 percent coverage; protocol runtime checks pass'
  - claim: migration-is-proven-on-postgresql-not-only-sqlite
    state: VERIFIED
    commit: zeoconnect@0654dbfe
    check: 'The two migrations recreated a disposable local Supabase database from empty. All ten broker tables have row-level security enabled, public anon and authenticated grants are revoked, database lint reports no schema errors, and the same broker and store behaviors pass against local PostgreSQL.'
    gate: 'supabase db reset --local --no-seed; supabase db lint --local; 15 PostgreSQL-backed broker tests passed'
  - claim: zeoconnect-pr2-is-ready-for-independent-review
    state: HELD
    commit: zeoconnect@0654dbfe
    check: 'PR 2 is non-draft and bound to exact remote head 0654dbfec634ce145af4e1803c84d65ba4fdd080. This Principal does not self-review or merge it.'
    gate: 'gh pr view 2 headRefOid,isDraft and mergeStateStatus'
  - claim: credential-admission-and-live-alpha-remain-held
    state: HELD
    commit: zeoconnect@0654dbfe
    check: 'The production entrypoint still exposes only root and database health. Browser login, membership entitlement, device approval, Google Picker, exact browser confirmation and production composition are not wired; no customer credential or live provider effect was admitted.'
    gate: 'README honest boundary; app/main.py; credential_admission_enabled default false'
---

# SOW-10: Supabase broker journal ready for review

## Outcome

ZEOconnect PR 2 is ready for independent review at exact head `0654dbfec634ce145af4e1803c84d65ba4fdd080`. It replaces the merged foundation's SQLite-only broker proof with a Supabase/PostgreSQL adapter for ZeoCore 0.8.0's complete execution and observation persistence contracts.

The migration and runtime schema deliberately use `broker_*` tables so ZeoCore's immutable kernel journal cannot collide with ZEOconnect's product-facing connection records. Exact organization predicates exist on every adapter read and write. Nonce consumption and execution or observation creation share one transaction; outcome state, history, evidence and receipt share one transaction; duplicate keys return the prior scoped record or refuse rather than dispatching again.

## Verification and paid failure

The first full gate failed at 86.79 percent coverage although all behavior tests passed. The new adapter had introduced unproved persistence branches. The gate was not weakened: conformance tests were added for append-only receipts and history, evidence provenance, invalid transitions, cross-tenant reads, nonce rollback and atomic outcome rollback. Final `make verify` passes 84 tests at 90.04 percent.

The migration was then recreated from an empty local Supabase PostgreSQL database. Fifteen broker tests passed against that database and `supabase db lint --local` found no schema errors. The local reset destroyed only disposable test rows; it did not touch a remote project.

## Boundary

This PR closes the hosted execution-store gap. It does not enable credentials, deploy the member API, or claim a complete alpha. The remaining slice is the production composition root and the human journeys that establish account identity, entitlement, device approval, selected resources and exact browser confirmation. Credential admission stays false until those journeys and the live provider acceptance matrix pass.
