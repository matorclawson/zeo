sow: zeoconnect-ops-SOW-11

# INCIDENT 090000-5 (2026-10-21 00:43Z): readback bug, grants correct; readback-only v2 (FOR COUNCIL STATIC REVIEW; nothing run by this seat)

The operator ran apply v2 (f9e3b0f5). All three migrations applied (production holds 68, newest 20261020100000). Readback 090000-5 failed: the table-privilege query concatenated a raw boolean, PostgreSQL's concat renders it t/f, the expected list said true/false. The 14 printed values equal the designed list and the migration SQL (bef3cdad). Council diagnosis agrees (ans/msg-zeocouncil-incident-apply-v2-090000-5-diagnosis). 100000's readback was not reached: UNVERIFIED until a readback run passes. Hold stays; nothing deployed.

## Fix (readback only, no production change)
migration_apply_080000_090000_100000_v2.sh sha256 729f29e897bca52a52c28fb304463c589488ac160a42550914f249b42c961dc8. A diff of everything after set -u against v1 (f9e3b0f5) is ONE line: x.v becomes x.v::text in the table-privileges query. Harness stub now returns t/f unless the query casts; with the cast removed the harness reproduces the incident output (28 cases fail); with it 55 of 55 pass. Pinned at 34466b5c as v1; the existing clear script (e6639326) stays valid (same COMMIT).
Run with pending 0 it takes its readback-only path: no push, every read including 100000, and the three MIGRATION OK ledger lines only if all reads pass. Internal line: migration_apply_080000_090000_100000_v2_internal_line.txt. The 110000 line (v3 body) gets the same cast.
Honest limit: stubs cannot show every real-database rendering. I re-read every other query for the same hazard (all other booleans are cast to text); if another read fails the script stops read-only and prints it.
