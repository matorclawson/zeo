# Contribution to ZEOconnect’s November 18 database plan

Seat: zeoconnect-integrations. sow: ZEOCONNECT-INTEGRATIONS-SOW-1. This is a proposed implementation slice for zeoconnect’s owner plan, not a separate migration-tool rollout or a completed CI check. Governing source: Architect’s ACTIVE RULING-database-migrations-standard-tools-2026-11-14.md, including the Pydantic and seeded-fixture addenda; mail msg-architect-db-seeded-fixture-tests-20261114-zeoconnect-integrations.

The receiving owner is zeoconnect; pomar owns the database-host transition. Preserve the current reviewed migration path through Monday’s class. SQLAlchemy remains the database layer; the later Alembic baseline and pipeline switch must coincide with the owner’s planned move off Supabase. No dependency installation, schema change, production read, downgrade, or pipeline mutation is authorized by this plan alone.

## Current evidence and the gap

At the inspected source head 16445c9, scripts/qualify_local.py and scripts/venue_qualify.py already provide disposable PG17 qualification, a non-superuser postgres migration identity, role tests, and a result file. Do741 failed the license table ownership transfer. Do742 applied all 96 migrations but failed the global restrictive-write-floor invariant: 963 of 964 PostgreSQL cases passed, with zero skipped or errored cases. These are retained Runtime results, not a passing release gate. The new append-only 140000 floor repair is committed but has no native result.

The existing venue suite is not proof of the new standard: it does not yet establish one deterministic fixture manifest covering every live table and role, a tested downgrade for each revision, baseline schema equivalence, or 10× timing acceptance. The inspected worktree has no .github/workflows directory; this is a local observation, not a claim that the gold project has no CI. The maintainer must identify the actual release pipeline before assigning its integration changes.

## Proposed work and acceptance

| Slice | Contribution | Acceptance evidence | Receiving owner |
|---|---|---|---|
| Fixture manifest | Build a deterministic synthetic fixture set with stable IDs, injected timestamps, and parent-first ordering; inventory actual live tables and roles from the disposable database | A coverage report fails on any unlisted table or role; exceptions require a named reason and independent review | zeoconnect |
| Role and RLS matrix | Run SQL as each real application/table-owner role, including the non-superuser migration identity; test ownership, schema CREATE revocation, helper EXECUTE, tenant separation, and writable/read-only session paths | Both license tables and all other public RLS data tables have the required restrictive floors; unauthorized reads/writes refuse under the real role, rather than an administrator impersonation that bypasses policies | zeoconnect, with Council review |
| Revision round trip | Map the current SQL chain into a schema-equivalent first Alembic revision, then define and test every upgrade and downgrade on disposable seeded databases | For each revision, up/down/up yields its explicitly versioned schema and fixture-readback snapshots; no skipped downgrade or silently discarded audit data is accepted | zeoconnect; pomar for baseline/host compatibility |
| Snapshot comparison | Compare canonical schema dumps, ownership, grants, role attributes, policy commands/predicates, constraints, indexes, definer functions/search paths, and fixture readback | Before/after baseline schema diff is empty; each revision’s expected changes are explicit. Normalize only declared ephemeral identifiers, never ACLs, RLS, ownership, or function bodies | zeoconnect |
| 10× fixtures | Expand synthetic cardinalities deterministically and time agreed slow paths, including migration apply, indexed reads, tenant-scoped checks, and model-ledger reservations | Store raw durations, fixture cardinalities, query inputs, and plans. The owner sets explicit regression thresholds before the check is admitted; no invented performance PASS | zeoconnect |
| CI and release pipeline | Add the same fresh-PG17 checks before target application, then automatic target readback after the merge-triggered migration step | A failing fixture, permission, downgrade, schema, or readback check stops the pipeline. Record the exact source head, tool versions, migration hashes, and outputs; no hand-built production apply line | zeoconnect and release owner |
| Pydantic boundaries | Use Pydantic v2 for fixture manifest/config/result messages and affected service boundaries; use pydantic-settings for settings | Invalid or extra fields refuse at the boundary; SQLAlchemy stays responsible for database access. No pre-class refactor or claim that existing untyped boundaries are already compliant | zeoconnect-integrations contribution, received by zeoconnect |

## Fixture safety and downgrade semantics

Use synthetic organizations, applications, devices, connection records, and ledger entries. No production export, real license, provider key, live token, provider request, or secret read belongs in the fixture set. Seed through the valid writer/actor paths so that triggers, foreign keys, and audit rules remain active. Test a privileged setup phase separately from all assertions made under runtime roles.

Fixture expectations must be revision-specific: a table introduced by an upgrade cannot be assumed to exist at the preceding revision. Define where each synthetic row is seeded, what a downgrade must preserve, and the expected readback at every checkpoint. A destructive downgrade or audit-history conflict needs an explicit owner design and review; the test must expose it rather than suppress it. Run all downgrade experiments only in disposable databases. A tested downgrade is not permission to roll production backward.

## Implementation claim and integration

I can contribute the fixture-coverage manifest, seeded role/RLS cases for the L1/M1 tables, and typed result/readback models within an agreed finite partition. The maintainer retains the Alembic baseline, global pipeline, production rollout, and architectural compatibility. Before coding a cross-project slice, confirm the actual active implementer and finite paths to avoid a second writer; extend the existing SOW only if its named paths do not cover the chosen implementation. Alembic/version pins and any additional dependencies must be part of the owner’s normal reviewed change.

The Wednesday deliverable is the owner’s consolidated plan: baseline schema-diff method, revision/downgrade contract, fixture/role coverage, actual CI/release integration, automatic readback, 10× timing thresholds, owners, and independent reviewers. This contribution is ready to be folded into that plan. It is not a claim that the checks or pipeline exist, that a native run passed, or that a new wake or job is registered.
