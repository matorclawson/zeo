---
sow_id: ZEOCONNECT-INTEGRATIONS-SOW-1
seat: zeoconnect-integrations
record_kind: assignment-path-amendment
updated: 2026-11-14
---

# L1/M1 owner partition amendment

sow: ZEOCONNECT-INTEGRATIONS-SOW-1 / Ledger05

This is a narrow subsequent amendment to the exact r2 assignment published in org PR2366 at a6dbf0a31bb3162bcc6beec7297f5439886a091a, 10165 bytes/SHA256 5905edffbc41f1c5d92e6fa5b74923ec6b8e814ae1c9d5446e8f8cb12e660c3b. It preserves that record and its review history. It is not a replacement SOW, new ordinal, or independent assignment. PR2364 is closed unmerged and remains historical. The local complete r3 composite is preparation evidence, not a second full-document publication request. Only the later owner-partition section follows, so its changed seams are explicit and independently reviewable. Publication and main integration of each record remain separately verified.

## Controlling owner partition update, November 14, 2026

This later same-case allocation replaces conflicting provisional seams above; it grants no new ordinal or general authority. Actual owner partition is ITAM-SEAMS-ALLOCATION-20261114.md in /Volumes/ZeoWorkCS/zeo-evidence/zeoconnect/router-20261112/, supplied with owner replies ans_09d0cb8ea7ddad1a and ans_f79d3de6cc05152f. Owner retains architecture and serial migration order.

### L1 migration and intake

The exact L1 migration is supabase/migrations/20261114070000_rasa_license.sql, after the merged Recraft migration20261114060000, which itself requires20261113110000. One matching receipt follows the owning existing receipt contract; no production apply or applied migration edit. Additional numbers require the maintainer's reservation.

Replace Integrations' former intake edit with NEW app/intake/license_cli.py. app/intake/api_key_cli.py remains owner-only; Integrations does not edit it. Owner initially proposed a separate command and one console line, while Integrations reports the primary entrypoint as zeoconnect-key-intake and requested a tiny owner-written dispatch hook to license_cli. The new module is covered; a separate public command is NOT substituted by this record. A one-line pyproject.toml console-script change is conditional on the owner/Architect's actual command decision, with no dependencies, package policy, or lock changes. If preserving the existing entrypoint requires a dispatch hook, the maintainer owns and supplies that exact hook; no concurrent writer or silent alternate command. This unresolved interface decision does not block independent typed sealing/lease/test work.

Owner assigns Integrations the license/model route hunks in app/api/application.py and app/composition.py. Owner reports no competing HTTP mount there. app/config.py gets a separate new block of closed nonsecret worker grant fields, without changing existing fields. The license Provider line in app/connections/models.py is serialized by merge order with TWILIO/RECRAFT; retain all lines without reorder. scripts/venue_qualify.py and tests/test_venue_qualify.py add only this slice's exact migration-contract test entries, with main merged before qualification. app/broker/standing.py remains owner-only and is excluded. Z2/Z3 dispatchers, operation registry, Google enrollment, and consent remain excluded.

### M1 existing app-dimension contribution, not a second implementation

Owner serially hands Integrations app-dimension tip e2fa55ec460e910b896ac08aeac3b3050dee45ad from base38e3193b038a2424b22ceab67ac4649a9b367d8b, and reports no competing app-cap writer. The inspected eight-commit delta has thirteen paths. This is source to adapt on current main, not an approved current merge or wholesale cherry-pick. Source path/blob map is M1-APP-DIMENSION-HANDOFF-PATHS.json in issuer evidence; no test or semantic PASS is inferred from tree inspection.

Minimal contribution coverage is the existing app/model_ops/memory_store.py, pg_store.py, and store.py interface hunks, plus tests/model_ops_contract.py, tests/test_model_ledger_app_dimension_postgres.py, tests/test_model_ledger_contract_postgres.py, tests/test_model_ledger_part2_postgres.py, and tests/test_model_ops_contract.py as needed to preserve the existing app-dimension contract and meaningful positive/refusal/concurrency behavior. scripts/venue_qualify.py and tests/test_venue_qualify.py are limited to its actual migrated contract-suite registration. This closes the earlier no-overlap condition for reuse of that named contribution; it does not authorize a duplicate app_budget.py implementation.

The app-dimension migration from the old branch, supabase/migrations/20261028100000_model_ledger_application_dimension.sql, must NOT be added with its old timestamp. Conditional on the current-main composition needing this migration, use the owner-reserved080000 slot, preserving its application-dimension purpose, and an exact matching venue receipt. The natural renamed file is supabase/migrations/20261114080000_model_ledger_application_dimension.sql; confirm the basename with the owner before writing if their reservation differs. No migration-order inversion.

The other inherited old-branch addition, supabase/migrations/20261028090000_model_ledger_moonshot_provider.sql, is NOT allocated for resurrection or another number by this handoff. Existing tests/test_model_ledger_moonshot_postgres.py is a conditional compatibility seam only if current-main adaptation demonstrably requires it, not permission to replay old provider migration/state. At inspected39a6729, shared code/tests have different blobs and both historical SQL paths are absent; difference/absence is not proof they should return. If the app-dimension SQL requires an absent prerequisite, return the exact dependency and proposed minimum adaptation to the maintainer before writing another migration.

Expiry tip cc74a20a38207e5b9915c21cc4ab8f2b355e3170 is explicitly NOT adopted; no expiry sweep, CLI, migration, or4000-line restoration is included. No changes to the maintainer's reserved090000 caps option or standing-policy work. Existing M1 receiver/openai_chat/api and finite tests remain as above, with the actual rasa contract as interface authority. Capture its exact record pin in the source claim; this issuer has not independently inspected the newly reported consumer contract yet. Re-gate and run the required venue contract on the actual composed current head, not on the old branch.
