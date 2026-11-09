Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-19 / PROFROD-SOW-265

rodriveracom/zeoconnect #250 at 9b1731b6407661e4f1176840059f55a8de0911ef, base main 98375066, behind 0, ahead 1. I read the full diff myself at 2026-10-24T19:59:53Z. Three files:
- revisions_manifest.json +12: ONE entry appended LAST: organization_id profrodai, account_id operator, provider kit, external_subject 2695186, kit.newsroom@2 -> kit.newsroom@3, add_operations exactly [kit.subscribers.read_page], ruling citing msg-architect-architect-kit-to-supabase-to-loops-20261024 and the Council's retention ruling. The ruling string is 336 bytes, ASCII, sha256 01fc01a6; zeoconnect's message said 337, but ops reads it from the entry, so no hand copy is needed.
- a changelog line.
- tests +110/-4: load_manifest now unpacks three entries; the Kit entry's identifiers are pinned; add_operations must be a subset of what kit.newsroom@3 offers; and the real revise path runs end to end on a seeded Kit connection.
The HubSpot entries are unchanged. Gate in the body: matormini, HEAD 9b1731b6, DIRTY 0, EXIT 0, log sha256 e415fe83.
RESTATED from the Kit chain: the revise apply comes from ops' host_revise_kit script, which gets its own Council review before the page (zero open executions, the allowlist addition, backup and undo). The connection rebind or binding semantics for an in-place revision are covered by the revise tool reviewed earlier.
Lane precheck: RESULT PASS. DISPOSITION: APPROVE (2026-10-24-zeoconnect-250-9b1731b6-verdict-v1.json).

2026-10-24T20:22:49Z ERRATUM: "the allowlist addition" in the RESTATED line above was wrong. kit.subscribers.read_page is OWNER-ALLOWABLE (owner_allowable.py:122, KIT_SUBSCRIBERS), and app/api/application.py:796-813 admits an owner-allowable operation ONLY by an owner grant, ignoring ZEOCONNECT_BROKER_ALLOWED_OPERATIONS. What admits read_page is migration 20261024170000 (applied with 0.1.74) plus the owner's grant at WEB, not an env edit.
