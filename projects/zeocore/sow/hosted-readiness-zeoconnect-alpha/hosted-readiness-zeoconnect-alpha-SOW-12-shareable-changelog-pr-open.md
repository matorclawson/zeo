---
sow: hosted-readiness-zeoconnect-alpha
n: 12
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: 78fba472
supersedes: hosted-readiness-zeoconnect-alpha-SOW-11-postgres-broker-ci-green.md
done_when: 'ZEOconnect is deployed from clean main to dedicated Supabase and Vercel projects; then the browser, paired-device, and connection-bearing example journeys pass the SOW-01 acceptance matrix before credential admission.'
restaufwand: 2
issue_first: true
resume_cost: 1
requested_by: 'Operator request for a comprehensive shareable changelog after ZEOconnect PR 2 merged'
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-zeoconnect-changelog-20260905
work_repo: rodriveracom/zeoconnect
work_worktree: /private/tmp/zeoconnect-zcp1-changelog-20260905
branch: principal/zcp1/changelog-20260905
last_host: rodbot
last_head_sow_repo: 2521431d4b29250ff024df661d541518b7761774
last_head_work_repo: 80f1238652a12fdf2d068a0ac2183be910431a19
next_three_acts: ['obtain independent exact-head review and merge ZEOconnect PR 3 without bypass', 'compose the production application and browser identity, entitlement, device-approval and exact confirmation journeys from fresh merged main', 'run make deploy only from clean accepted main and keep credential admission false until the live acceptance matrix passes']
ledger:
  - claim: postgres-broker-slice-is-merged
    state: VERIFIED
    commit: zeoconnect@67b256db
    check: 'ZEOconnect PR 2 merged from reviewed head 0059f17c198165a4e6205b60068fbaaeb3d7edd5 as merge commit 67b256db2384f59db37eb883ddafe77fcce309dc.'
    gate: 'GitHub PR 2 state MERGED at 2026-09-05T20:38:25Z'
  - claim: comprehensive-shareable-changelog-is-reviewable
    state: HELD
    commit: zeoconnect@80f12386
    check: 'Root CHANGELOG.md separates the merged 0.1.0a1 foundation from planned alpha work and records product boundary, managed stack, custody, integrations, devices, broker behavior, deployment, verification and current limits. Its SHA-256 is 3f31450174e59eeab68f3bc46456cde6b67a3173cb1fda3948f52fbc6a266098.'
    gate: 'ZEOconnect PR 3 is non-draft at exact head 80f1238652a12fdf2d068a0ac2183be910431a19; GitHub verify run 33991157861 passed; independent review remains required'
  - claim: changelog-claims-are-grounded-and-bounded
    state: VERIFIED
    commit: zeoconnect@80f12386
    check: 'The final audit corrected two tempting overclaims before filing: Supabase Auth and Storage are selected options but not wired, and a completed OAuth callback replay returns the prior safe result without a second exchange rather than being refused. The document states that browser journeys are unwired, no credential-admission receipt exists and no live public post is claimed.'
    gate: 'Direct implementation and behavioral-test inspection plus git diff --check'
  - claim: zeoconnect-gate-remains-green
    state: VERIFIED
    commit: zeoconnect@80f12386
    check: 'Fresh local make verify passed 84 tests at 90.04 percent coverage, Ruff, strict mypy and the deploy release v2 instrument self-test. The exact remote head passed the repository verify workflow.'
    gate: 'make verify exit 0; GitHub check-run verify conclusion SUCCESS'
  - claim: credential-admission-and-live-alpha-remain-held
    state: HELD
    commit: zeoconnect@80f12386
    check: 'The changelog is documentation, not deployment or credential authority. The production composition root and browser journeys remain absent; no customer credential or live provider effect was admitted.'
    gate: 'CHANGELOG current-availability boundary and credential_admission_enabled default false'
---

# SOW-12: Shareable ZEOconnect changelog PR open

## Outcome

ZEOconnect PR 2 is merged and the first comprehensive shareable changelog is ready for independent review as PR 3 at exact head `80f1238652a12fdf2d068a0ac2183be910431a19`. The changelog is self-contained because its intended readers cannot inspect the private repository.

It records what the `0.1.0a1` private foundation actually contains and keeps unfinished alpha work in an explicit Unreleased section. It does not turn merged implementation bytes into a deployment claim.

## Verification

The exact PR head passed the local and remote repository gate. Local verification produced 84 passing tests and 90.04 percent branch coverage; Ruff, strict mypy and the deployment-instrument self-test passed. GitHub Actions run `33991157861` completed successfully on the same head.

## Corrections made before filing

The first draft repeated the architecture proposal's full Supabase product list even though current code wires PostgreSQL and Vault only. It now identifies Auth and Storage as unwired choices. It also described callback replay as refusal even though the implemented safe behavior returns the completed result without exchanging twice. Both claims were corrected from live bytes before commit.

## Boundary

PR 3 needs independent exact-head review and merge. This Principal does not self-approve or self-merge. Credential admission, production deployment and live-provider effects remain held until the still-unwired production and browser journeys pass the acceptance matrix.
