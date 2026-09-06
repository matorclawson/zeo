---
genre: intake
id: 2026-09-06-build-comprehensive-supabase-integration-in-zeocore
intake: 2026-09-06-build-comprehensive-supabase-integration-in-zeocore
created: '2026-09-06'
updated: '2026-09-06'
status: PROMOTED
promoted_to: projects/zeocore/sow/supabase-integration/supabase-integration-SOW-01-comprehensive-supabase-integration.md
project_hint: zeocore
stream_hint: supabase-integration
project: zeocore
---

WHAT:
Implement Supabase as a first-class Zeocore integration spanning typed database, Auth, Storage, Functions, and least-privilege Vault-safe service boundaries.

WHY:
Supabase is the managed platform used across ZEOconnect, Prof Rod, and the wider ZEO estate; leaving it outside Zeocore duplicates configuration, clients, error handling, and security policy in every consumer.

DONE WHEN:
A documented zeocore[supabase] extra exposes runtime-checkable protocols, typed models, configuration and service methods for Database, Auth, Storage, Functions, and safe secret references; mocked and local behavioral tests prove success, refusal, pagination, upload/download bounds, auth session handling, and secret non-disclosure; make verify passes.

NOT THIS:
Do not expose service-role keys, provider credentials, Vault decrypted views, or a generic arbitrary-SQL/URL escape hatch.
Do not move ZEOconnect tenancy, envelope custody, deployment roles, or product UI into the public package.

CONTEXT:
Operator directive 2026-09-06 superseding RULING-323's consumer-absence hold; Zeocore origin/main 15abad90; ZEOconnect Supabase decisions SOW-13 through SOW-15.
