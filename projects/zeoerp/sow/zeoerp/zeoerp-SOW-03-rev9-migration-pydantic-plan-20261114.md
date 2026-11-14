---
sow: zeoerp
n: 3
rev: 9
supersedes: 8
schema_rev: 17
project: zeoerp
status: PROGRESS
lifecycle: DECISION-RECORD
created: "2026-11-14"
updated: "2026-11-14"
genre: sow
done_when: Steps 1 through 3 pass their approved full gates, both readers, and normal merge; channel-neutral products, stock, customers and orders, a Sheets backend and in-memory fake, and the seven-tool MCP server are usable by Rasa without a channel import; step 4 separately proves admin Status changes emit notices through a channel port.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: matorclawson/zeoerp
requested_by: Operator core-first direction and Architect msg-architect-arch-zeoerp-core-first-20261114-1340
---

# ERP standard migration plan, November 14, 2026

sow: zeoerp-SOW-03 rev9
Planning authority: msg-architect-db-migrations-standard-ruling-20261114-zeoerp and RULING-database-migrations-standard-tools-2026-11-14.md.
Owner: zeoerp. Due: Wednesday, November 18; no hour was supplied.
Disposition: prepared implementation plan, not an implemented or executed migration.
Nothing switches before Monday's class. No dependency, source schema, database, service or pipeline was changed for this plan.

## Observed source inventory and boundaries

Receipt source is preserved branch73f2f3ee79284ba60855ca2f7b3cda4dfb76ce0f, not canonical integration or a deployed database. Five numbered SQL files build20 tables and7 functions by static source inventory, including append-only evidence, current-review/catalog heads, effect claims/results, frozen exports and publication requests. They are forward-only today. Their exact SHA256 pins are enforced by src/zeoerp/persistence.py; initialize_company and later schema transitions insert immutable legacy schema-history rows. This inventory is not a database introspection, schema diff or successful PG test.

| Current file | SHA256 |
|---|---|
| 001_receipt_evidence.sql | 4e03cea9aad12d5d28676994c3d6901cef0e95b67b7537f3ba6a8b19bc1aa0ac |
| 002_workflow_operations.sql | 0589378110372cb5f81f79dd0adfb6c23c996a66939d2c49e14071ea881a8ea3 |
| 003_catalogue_versions.sql | f39c07c950654defd487afb0a6ccd167de6a94bff269f4821f1c4e90c0065fb0 |
| 004_frozen_inventory.sql | 5af4ab8145d2bfe8283b8a442e873c6fcff819c31f06e4386124c26e4a84652a |
| 005_publication_requests.sql | 0d06e3a7099d717ac1aa53f01ae05a0252403f3b220342d350f48cc60435dbd7 |

Commerce source at4bf797f283c4a025d059f5d74a08d79ea8aebfb7 uses sqlite3 and creates core_metadata, customers, core_orders and core_operations in ordering.py, plus sheet_effects in sheets.py. It is separate from receipt PostgreSQL storage. Class synthetic runs use in-memory storage. No live/persistent customer database inventory has been established. Existing .github/workflows/verify.yml runs make verify only; it is not a migration/deployment pipeline.

The detailed read-only inventory is /Volumes/ZeoWorkCS/zeo-evidence/zeoerp/migration-standard-20261114/SOURCE-INVENTORY.json, SHA2565f49077ba5f907eedb61f13a25c77f3ad1a2c3aa9177ecae3bd1405ec511c09c.

## First Alembic revision without business-schema drift

Recommendation: separate receipt and commerce SQLAlchemy metadata/Alembic environments inside the same repository; never point one at the other's database. Preserve PostgreSQL17 and one receipt database per company. The initial receipt revision establishes the exact final schema of001 through005, retaining hand-reviewed SQL where necessary for triggers, functions, deferred constraints and permission semantics. SQLAlchemy/Alembic becomes the sole migration controller. Do not regenerate the baseline from ORM autogeneration alone.

Freeze a source/head/SQL-hash manifest first. Build reference database A on a fresh disposable PostgreSQL17 instance from the existing chain in its actual order and existing initialization contract, including legacy schema-history provenance. Build database B from the first Alembic revision. Bind both to the same approved role profile, extensions, encoding and PostgreSQL17 version. Keep old SQL bytes/history pins intact; future revisions must not rewrite them or manufacture another migration history.

Compare normalized schema-only dumps AND catalog inventories. Compare tables/columns/types/defaults, PK/FK/unique/check constraints and deferrability, indexes/predicates, sequences, triggers and their enabled state, function bodies/security/search_path, schemas/extensions, owners, ACLs/default privileges and policies. Normalize only documented nondeterministic dump framing and database names. Do not omit owner/privilege differences or broadly ignore metadata. The only proposed addition is Alembic's explicitly named revision-control table; report it separately rather than claiming zero total DDL difference. Acceptance is zero unexplained application-schema or permission diff.

For an existing target, NEVER rerun001: it explicitly refuses a nonempty company database. The pipeline verifies target company identity, the complete legacy history/pin sequence, schema/permission digest and candidate baseline equality on a fresh copy first. Only after all checks match does the pipeline record the Alembic baseline revision on the target without replaying application DDL. A history mismatch, partially applied chain or object drift refuses adoption and requires an independently reviewed repair. No manual stamp, checksum rewrite or bypass.

Retain existing hash/history validation until callers have an independently reviewed compatibility transition; switching the migration controller must not weaken company routing or evidence guards.

## Downgrades and data preservation

Every revision must include a tested downgrade. On disposable PostgreSQL17 copies prove upgrade, downgrade and upgrade again, comparing expected schema, permissions and behavioral controls at each point. Include injected failure/transaction rollback and a populated synthetic copy. Verify downgrade dependencies explicitly; test that no disabled trigger, widened privilege or orphaned FK remains.

Baseline teardown is destructive to the application's evidence schema. Test that teardown only on disposable copies; do not automatically execute a destructive baseline downgrade against a populated target. Target failure recovery uses transactional rollback before commit, or the reviewed previous compatible application release and verified isolated backup/restore through the pipeline. A destructive target recovery needs an explicit owner-approved recovery plan, still pipeline-executed, never a hand-built line. This safety boundary does not waive the requirement to implement and test downgrades.

## Release pipeline and readback

Proposed pipeline, after Monday and after implementation/review/resource admission:

1. Bind exact merged source, approved dependency lock, expected Alembic from/to revision, company/database identity and permitted migration role. A per-database release lock prevents competing applications of the chain. Take and verify the backup required by the owning release policy. Credentials come through the admitted execution/custody route, never prompts or committed configuration.
2. Restore or provision a fresh PostgreSQL17 copy of the bound target. Verify the copy's identity and baseline/history; run the full migration chain, downgrade/upgrade controls and application/permission tests there. Retain source, revision, dump/catalog/ACL hashes and test receipts.
3. Stop if copy qualification, history or schema equality fails. The release job applies exactly the qualified chain to that bound target using the migration role and an explicit transaction/locking policy. No worker startup DDL or second handwritten migration path remains in the adopted runtime.
4. Automatically read back Alembic head, company identity, unchanged legacy provenance, expected schema/permission digest, constraint/trigger enabled state and runtime-role permissions. Verify no extra company or database is reachable. Report the release complete only after target readback and application health pass; drift is a failed release, not a successful merge.
5. Preserve the original run/result on interruption. Resume by reading database revision/state and recorded receipt, not blindly replaying nontransactional operations. Document transactional and explicitly nontransactional steps per revision.

Runtime primary ans_a42d0c8cbdff7df3 reports the production pipeline repository/job, verified ERP PG17 target, backup/restore and migration-role profiles and admitted disposable-copy interface are NOT_HELD. The existing source-specific ENG qualification mechanism is not a transferable production-copy service. Runtime named zeoconnect-ops as release/host-line receiving maintainer and Pomar as placement design owner, and has requested their exact existing DATA; no adopted ERP contract is inferred. Existing test-only GitHub Actions is not evidence of an admitted target executor or automatic deployment authority. Pipeline mutations and credentials require their established owning path; implementation will add the selected standard migration stage there, not invent a parallel runner.

## Readback and acceptance cases

Acceptance must cover empty baseline equality; adoption of an already current schema without business DDL/data changes; refusal of partial/wrong history or drift; exact company isolation; one concurrent migrator; interrupted upgrade/rollback/resume; each tested downgrade; immutable evidence and no-TRUNCATE behavior; deferred review/head/evidence/catalog constraints; runtime role denied schema/owner escalation; successful isolated backup/restore; and post-target revision/schema/privilege readback. Existing PG schema-control tests are useful inputs, not complete migration or receipt-product acceptance.

No PostgreSQL17 copy, schema diff, downgrade, release job or target readback was run while preparing this plan. Those results must be produced after resource and implementation admission.

## Commerce SQLite and the PostgreSQL17 rule

Nothing changes in Monday's SQLite class fixture. Do not present a SQLite-to-PostgreSQL conversion as a no-schema-change Alembic baseline. First inventory whether any maintained persistent commerce database exists; its identity, content and owner are currently unknown.

Adopted decision, Architect ans_c48bdba4d9c2d0b9: Monday's current commerce SQLite remains class/synthetic only. After Monday baseline receipts on PostgreSQL17/Alembic first, inventory any persistent commerce database, then port commerce to PostgreSQL17 as its own reviewed change. There is NO SQLite Alembic release target and no exemption from PostgreSQL17 qualification. The commerce port is not a no-schema-change baseline. This resolves the draft's earlier scope question; it does not authorize a pre-class switch or establish that a persistent commerce database exists.

## Ownership, dependencies and checkpoints

| Work | Owner | Current commitment |
|---|---|---|
| Baseline/metadata, schema comparator and downgrade/readback tests | ERP | Proposed finite implementation; plan authorized now |
| Disposable PostgreSQL17 copies, database host/backup and role profile | Pomar with Runtime/owning ops | Needed; exact resource and target not yet confirmed |
| Pipeline repository/job, merge gate and custody-bound migration role | zeoconnect-ops receiving; Runtime coordination; ERP contribution | NOT_HELD by Runtime; exact owner DATA requested, no receiving agreement yet |
| Tool/version/hash-lock admission and transition scope | Architect/operator | Tool names and receipt-first/separate-commerce-PG17 scope adopted; exact new pins not selected |
| Independent schema/permission/release review | Council and required reader | Required; no plan acceptance inferred |
| Plan filing | Existing ERP SOW lane through Ledger | Requested on completion of this draft |

By November18 deliver the source inventory, reviewed baseline/pipeline/readback plan and exact remaining execution dependencies. No implementation or package installation before Monday. After class, attach a finite implementation scope and exact SQLAlchemy/Alembic/driver lock proposal to the existing authorized work, then obtain the required pin/resource/review dispositions before a target switch. Continue the existing Singapore receipts release1 plan due November17 noonUTC; this migration standard is an additional requirement, not a replacement or claimed completion of that obligation.

Next actions: receive plan feedback and confirm target/pipeline owners; after Monday freeze dependency and baseline source pins; then implement and prove the two-database schema comparison, downgrades and pipeline readback in the admitted PostgreSQL17 venue. Preserve the completed native class case; no rerun, schema edit, deployment or timer was started for this planning instruction.


## Pydantic v2 boundary standard, adopted addendum21:36UTC

Authority: msg-architect-python-pydantic-standard-20261114-zeoerp and the ruling addendum. Pydantic v2 is the data-boundary layer; SQLAlchemy remains the database layer. No pre-Monday refactor or package installation is authorized by this planning action.

Observed: mcp_models.py already uses closed, strict Pydantic v2 request/response models with nonfinite numbers refused; the approved B lock contains pydantic2.14.2 and pydantic-core2.50.2. It does not contain pydantic-settings. Core HostedOperationRequest/Response is typed, but plain nested Sheets payloads, protocol/dataclass envelopes and receipt controller/message serialization still need a boundary-by-boundary review as their files are touched. This is not a claim that every internal dictionary must become an ORM or DTO.

After class, include these finite steps with the migration implementation scope:
- Define explicit Pydantic request/response/message/row DTOs at actual service/tool/process boundaries, including migration job input and readback receipts. Validate closed fields and sizes before dispatch or database actions. Keep caller authorization and company routing separate: a valid model is not authority.
- Use pydantic-settings for nonsecret configuration. Disable dotenv discovery explicitly and retain fresh-process poisoned-.env import/read tests; do not add credential-directory scanning or a fallback environment/DSN search. Database credentials and provider authority stay on the admitted execution/custody path. Export only an allowlisted, redacted audit projection of settings.
- Preserve existing integer-minor monetary representations, currencies, exact revision/idempotency identifiers and canonical serialized bytes. Golden tests compare the seven-tool contract95e864f6, receipt/export digests and original replay behavior before/after conversion; no implicit bool-to-integer, string coercion, nonfinite values or silent extra fields.
- Treat the SQLAlchemy/Alembic/driver/pydantic-settings additions as an exact dependency-lock proposal with registry provenance/age and required operator admission. Existing name-level standards do not fabricate selected version/hash approval. Do not modify the approved class B lock before Monday.
- Add negative boundary tests for unknown/missing fields, wrong company, stale revision, oversized payload, unexpected secret-bearing fields and malformed readback. Reuse existing valid canonical fixtures and actual native synthetic evidence as regression inputs; do not relabel old tests as fresh execution or add a new model/provider trial.

Acceptance of this step is explicit typed boundary/config coverage and unchanged business/wire/canonical semantics, with a new exact-head gate and independent review. No Pydantic conversion, settings import, dependency resolution or new test execution occurred while writing this addendum.

