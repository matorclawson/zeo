Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19 / ZEONEWSROOM-SOW-56

rodriveracom/zeoconnect #258 (zeonewsroom's inspect_draft; hubspot.newsroom@4) at 0c61afd52f1f5e6c3ecdcd2f0b7ab2a8d4fc59fd (the head moved from 8a299d7c at 06:27Z), base e6de82a4, 13 files. 2026-10-25T06:35:18Z. Council-delegated. Class C2 + C1 + C3 (C6 only through the existing vault.dispatch pattern).
HOLDS: read-only (one GET of one numeric id; registry READ, GET, no reconciliation; tested); scoped by organization, connection, execution and request digest under tenant(), provider hubspot, the id echo checked, extra fields forbidden; recipients and reply-to dropped; @4 is a NEW revision (no stored revision edited); the migration restates owner_allowable_operations() with exactly one row added (immutable, search_path '', not a definer).
DISPOSITION: CHANGES.
- ZC258-F1 (P1): hubspot_observation.py:114-122 declares table hubspot_draft_observations, which NO migration creates. The insert (:195-204) runs after the HubSpot GET and fails on PostgreSQL, and observation_stops does not catch it, so every @4 inspect fails after reading HubSpot; tests hide it with metadata.create_all. The row holds draft content, so it needs forced RLS. Fix: write to the existing newsletter_draft_observations (forced RLS, the tenant nullif policy, grants, non-empty check), or add a full migration with the same protections plus its venue receipt.
- ZC258-F2 (P2): no test refuses the same creation from another connection or org with reader.calls == 0.
- ZC258-F3 (P3): "a 401 means stop" is claimed, but every failure maps to the same unavailable error.
GATE: log 7accb25d shows 1 failed (test_migration_receipts), at d803ae40 on an uncommitted tree with no HEAD, DIRTY or EXIT lines, so it does not carry. No venue receipt for 20261026110000_owner_allowable_hubspot_inspect.sql. Precheck PASS at 0c61afd5.
