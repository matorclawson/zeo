---
sow: hosted-readiness-zeoconnect-alpha
n: 4
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: a154f77a
supersedes: hosted-readiness-zeoconnect-alpha-SOW-03-zeoconnect-foundation-checkpoint.md
done_when: 'ZeoCore 0.8.0 is published and installed by exact PyPI version; ZEOconnect is deployed from clean main to dedicated Supabase and Vercel projects; then the browser, paired-device, and connection-bearing example journeys pass the SOW-01 acceptance matrix before credential admission.'
restaufwand: 3
issue_first: true
resume_cost: 2
requested_by: 'operator direction on 2026-09-05 to standardize the ZEOconnect POC on Supabase and Vercel and make production deployment one Makefile command'
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-zeocore-zeoconnect-commission-20260905
work_repo: rodriveracom/zeoconnect
work_worktree: /private/tmp/zeoconnect-zcp1-hosted-alpha-20260905
branch: principal/zcp1/hosted-alpha-20260905
last_host: rodbot
last_head_sow_repo: 40e4e51c023e924f34796cd4244690b5390d9ce7
last_head_work_repo: 2c764a82c2cbd005d625f3b2abc6a53be3aee970
next_three_acts: ['publish the already-merged ZeoCore 0.8.0 release and replace ZEOconnect temporary Git source with the exact PyPI artifact', 'provision dedicated zeoconnect Supabase and Vercel projects plus Vault references and run make deploy from clean current main', 'implement the PostgreSQL BrokerExecutionStore and browser identity, enrollment, Picker, approval, device and connection UI before accepting credentials']
ledger:
  - claim: zeocore-080-remediation-is-merged-but-not-published
    state: VERIFIED
    commit: zeocore@15abad90
    check: 'PR 50 merged at 15abad90c88d2484cf73cbf0d0b89a167928b840 and origin/main contains version 0.8.0 plus the accepted changelog. PyPI and GitHub Releases still expose 0.6.0 and no v0.8.0 tag exists, so ZEOconnect correctly retains an exact Git source and bars real credentials.'
    gate: 'gh pr view 50; git branch -r --contains; gh release list; PyPI JSON API'
  - claim: zeoconnect-poc-uses-supabase-and-vercel-explicitly
    state: VERIFIED
    commit: zeoconnect@2c764a82
    check: 'The Vercel-discoverable Python 3.14 FastAPI entrypoint performs a database-backed health check. Production SQL uses the Supavisor transaction pooler on port 6543 with SQLAlchemy NullPool and prepared statements disabled. Versioned Supabase migrations define the private application tables, enable RLS, remove anon and authenticated grants, and enable Supabase Vault rather than deprecated pgsodium.'
    gate: 'tests/test_deployment.py; supabase db lint --local; make verify'
  - claim: supabase-vault-custody-is-behaviorally-proven
    state: VERIFIED
    commit: zeoconnect@2c764a82
    check: 'Against a real isolated local Supabase stack, a canary completed Vault create, same-tenant one-shot dispatch and delete. Cross-tenant lookup refused, the provider never received a missing reference, and SET ROLE anon could not read credential_refs. The first live attempt caught and repaired a real UUID-versus-varchar metadata mismatch; the final database linter returned zero findings.'
    gate: 'local Supabase migration plus live custody and role-denial probe; tests/test_supabase_custody.py'
  - claim: production-deployment-is-one-fail-closed-make-target
    state: VERIFIED
    commit: zeoconnect@2c764a82
    check: 'make deploy installs frozen Python and exact Node locks, runs the full gate, refuses non-main, dirty or stale source, verifies GitHub and Vercel operator identities, checks the named Supabase project, links both services, dry-runs and applies migrations, checks parity and required Vercel environment names without printing values, deploys production, waits for READY and validates live database-backed health. The instrument has a non-network self-test and critical npm advisories block deployment.'
    gate: 'scripts/deploy_release_v1.py --self-test; Makefile deploy graph; make verify'
  - claim: dedicated-cloud-resources-do-not-yet-exist
    state: HELD
    commit: zeoconnect@2c764a82
    check: 'The authenticated Supabase account lists only profrod-site and the authenticated Vercel account has no zeoconnect project. The existing project must not be reused because its members, migrations and custody boundary belong to another product. No production migration or Vercel deployment has run.'
    gate: 'supabase projects list; vercel project ls; operator provisioning checkpoint'
  - claim: full-member-alpha-is-not-deployed-by-this-foundation
    state: HELD
    commit: zeoconnect@2c764a82
    check: 'The deployed entrypoint is intentionally only root plus database-backed health. The paired-device API factory is not wired to a PostgreSQL BrokerExecutionStore; browser login, entitlement, enrollment, Picker, approval, device and connection UI remain absent. PR 1 moved to a new head and is REVIEW_REQUIRED. The two FastAPI and Starlette TestClient dependency warnings remain visible.'
    gate: 'README honest boundary; gh pr view 1; make verify reports 73 passed at 90.67 percent'
---

# SOW-04: Supabase and Vercel deployment foundation

## Outcome

The Operator changed the hosted POC disposition from Google Cloud Run, Cloud SQL and Cloud KMS to Vercel plus a dedicated Supabase project. That is now implemented at ZEOconnect draft PR 1 head `2c764a82c2cbd005d625f3b2abc6a53be3aee970`, remotely preserved and awaiting a fresh exact-head review.

The concrete deployment shape follows the measured Prof Rod release pattern: exact CLI locks, clean-current-main proof, operator identity checks, remote environment inspection without value disclosure, migration parity, a full local gate, deployment-state polling and a live health verdict. ZEOconnect narrows that pattern to one `make deploy` command which also applies the versioned Supabase migrations before submitting the Vercel production build.

## Paid failures

The first repository gate failed at 89.07 percent because the newly added Vercel entrypoint had no behavioral tests. The threshold was not lowered. Database-success and database-loss tests brought the full result to 73 passed at 90.67 percent.

The first real Vault run also failed safely. Supabase returned a native UUID while the SQLAlchemy table described its metadata column as text; PostgreSQL rejected the insert and rolled back the Vault secret with it. The adapter now uses a native UUID. The identical live sequence then passed create, tenant-bound dispatch, cross-tenant refusal, role denial and deletion.

The first local Supabase start applied the migration but collided with Prof Rod's auxiliary analytics port because ZEOconnect's minimal config left several defaults implicit. Every local port is now explicit and the nonessential analytics service is disabled, allowing both project stacks to coexist.

## Boundary and next act

Supabase consistency is a direction across the estate, not an already-existing three-repository fact: the inspected Zeo Site head `63ae4dabcf3d93f029bf8181848760b3b218d2a6` contains zero Supabase references. Prof Rod Site is the proven deployment precedent; ZEOconnect now shares it. Zeo Site convergence remains its own project scope.

No cloud resource was guessed or silently shared. A dedicated Supabase project is an Operator billing and credential checkpoint, and ZeoCore 0.8.0 still needs its release act. Until those are complete, `make deploy` is built and tested but has not performed a production deployment, and credential admission remains held.
