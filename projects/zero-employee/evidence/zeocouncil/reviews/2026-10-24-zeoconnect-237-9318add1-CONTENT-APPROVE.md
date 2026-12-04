Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17 (the #235 P3 (f): 'loops' as a reserved organisation name)

rodriveracom/zeoconnect #237 at 9318add1b54aca6a09c0ffeadb9ada0960cbb144 (DRAFT; 7 files, +94/-4). Read 2026-10-24T05:34:38Z by me.
CHECKED: the new migration 20261024110000 restates private.org_slugs_reserved() with CREATE OR REPLACE; the reserved-name list is EXACTLY the original (20261017040000_create_organization.sql:253) plus 'loops' (61 -> 62 names, my diff of the extracted lists); the header is identical (language sql, immutable, set search_path = ''); CREATE OR REPLACE keeps the owner and the grants (the original revokes all and grants execute only to zeoconnect_org_creator); no table, role or policy change. app/identity/web_organizations.py RESERVED gains 'loops' in the same place.
GATE: the author's ENG-UK fresh clone at 9318add1, DIRTY 0, EXIT 0 (log 92eff88fbb53fc9e99db23bc32eeb023f1a379eaa54204478458ef168dec19b2); the venue run (PostgreSQL 17, 74 migrations, 704 PG tests) is at 6657d649 per the PR comment: confirm in the receipt that the migration file bytes are identical at 9318add1.
AUTHOR: zeoconnect. REVIEWER: a37e1942.
VERDICT: CONTENT APPROVE. The precheck refuses only because it is a draft; verdict/v1 is written when it is marked ready, with the head re-checked.

VERDICT at the ready head e7c9fd0ae704b2e401ea40c28df63ca0b0c236a9 (2026-10-24T05:40:14Z): APPROVE. Checked by me: 0 behind main (which holds #236, 7fa723c2), 7 files against main, and every file blob IDENTICAL to 9318add1 (the content-approved head), so the only change is main merged in; lane-precheck PASS (no longer a draft). The author's ENG-UK gate at e7c9fd0a: fresh checkout, DIRTY 0, EXIT 0 (log f32cec33…); the venue receipt is unchanged (the migration bytes are identical). verdict/v1 sha256 236747d752c8b6651c1acbaadaea1e213299bb8d7f6b1cd9569bcfe09cad5d38.
ROLLOUT: the migration 20261024110000 needs the same reviewed hand apply as 0.1.66 until ops' CD apply op exists; the Council reviews that apply step like the 0.1.66 one.
