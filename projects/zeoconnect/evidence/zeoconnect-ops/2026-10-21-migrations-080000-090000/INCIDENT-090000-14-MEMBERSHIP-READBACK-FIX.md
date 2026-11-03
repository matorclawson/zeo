sow: zeoconnect-ops-SOW-11

# INCIDENT 090000-14 (2026-10-21 03:30Z): second readback defect, memberships counted as rows (FOR COUNCIL STATIC REVIEW; nothing run by this seat)

The operator ran the council-ADEQUATE readback-only v2 (729f29e8) at about 03:30Z. Reads passed through the 090000 table privileges; then READBACK 090000-14 read 6,6 against an expected 3,3 (members of the three new roles, all rows and postgres rows). Nothing was written (pending 0); the hold stays shut.

Cause (this seat; zeoconnect's venue evidence on the same PostgreSQL 17.11 agrees: 2 rows and 1 distinct member for every role this identity creates, 20 older roles included): PostgreSQL 16+ records the creating CREATEROLE identity's own ADMIN-option membership besides the migration's explicit grant to postgres, so each role shows two rows for the same member. All six rows are postgres: no other member exists. The check counted rows instead of members.

Fix (readback only; new names; no migration or production change): the check becomes "members other than postgres = 0" and "postgres is a member of all 3 roles"; the rows are printed on every run.
- migration_apply_080000_090000_100000_v3.sh sha256 8277a2b003c333c61e8553050c9ea46a03b022eb73a52a7d3dd0b100935000ec (3 targets, pin 34466b5c, readback-only when pending 0; harness 58 cases).
- migration_apply_080000_090000_100000_110000_v2.sh sha256 d1bf0ac18acd456822a28e8b11f2194619966a0cca2eca4098ceb14f1df6980a (4 targets, pin 9e8ba11d; harness 62; the 110000 v1 b8110af5 stays as it is).
- The clear scripts are unchanged (COMMIT equal; e6639326 and e906e1d4). Internal lines: the *_v3_internal_line.txt and *_110000_v2_internal_line.txt files in this script directory.

Before sending I re-read every remaining query against real PostgreSQL behaviour (casts, regrole comparisons, proconfig spelling, function signatures, default privileges); none other showed the same hazard; the script still stops read-only at the first failing read and names it.
