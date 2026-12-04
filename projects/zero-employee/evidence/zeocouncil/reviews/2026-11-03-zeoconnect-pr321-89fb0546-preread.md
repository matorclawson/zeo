sow: zeoconnect-seat-SOW-19
# zeoconnect PR 321 at 89fb0546 PRE-READ (draft), written 2026-11-03 03:17Z, zeocouncil-maintainer
Read all 4 files (184 lines) at 89fb054647f98e98ab900f1742ab5794dc22b962.
- Migration 20261103030000_publishing_sequence_revoke.sql (sha256 145a4ab4..., byte-equal to the file the xprov v4 apply pins as S2): two `revoke all on sequence` for publishing_steps_step_id_seq and publishing_thread_steps_step_id_seq, from public, anon, authenticated, service_role, zeoconnect_web, zeoconnect_web_definer and zeoconnect_broker. No grant, no table touched.
- Tests (static): exactly 2 statements, exactly the two sequences and the 7 roles, no grant and no table; ordered after both creating migrations.
- Tests (PostgreSQL, run by the venue qualify): no listed role holds USAGE, SELECT or UPDATE; no PUBLIC entry; zeoconnect_broker is refused nextval and setval; the writer still inserts two steps through the Broker's functions (the identity default needs no sequence privilege, which matches PG17 NextValueExpr -> nextval_internal(seqid, false)).
- Body: the sow line is there; "not applied by merging", and the apply goes with xprov in one transaction. Private repo.
LOW: test_it_comes_after_both_migrations_that_made_the_counters asserts `names[-1] == NAME`, so it FAILS as soon as any later migration lands in the repository. Drop that line (the two index comparisons are the real check).
No source finding beyond that LOW. The verdict waits for the PR to leave draft and for its qualify and full-gate receipts at the exact head.

UPDATE 03:18Z: head c9b30c5c removes exactly the names[-1] line (diff read via compare: one line in one file). LOW CLOSED. The migration is unchanged (145a4ab4). A receipt commit is still to come (tests/test_migration_receipts.py), so the verdict is at the final head after the qualify and the full gate.

## Verdict at 2c45c999 (written 2026-11-03 03:42Z)
The delta since c9b30c5c is 2 commits: scripts/venue_qualify.py and tests/test_venue_qualify.py now list tests/test_publishing_sequence_revoke_postgres.py (5 cases), which the first qualifies had missed. Receipt commit 2c45c999 adds only supabase/receipts/20261103030000_publishing_sequence_revoke.sql.md (compare 875bca21..2c45c999: that one file).
Qualify at 875bca21 (venue-result.json b3535764, passed true, PG 17.11, migration_role postgres; per the receipt, 91 applied and 918 PG tests passed, 0 skipped). Full gate at 2c45c999: 7336 passed, 919 skipped, coverage 92.77%, gate_exit and final_exit 0. Migration unchanged (145a4ab4, = the xprov S2 pin). 0 behind main; lane precheck PASS. No zeoreviewer read of 321 in its folder.
APPROVE: 2026-11-03-zeoconnect-321-2c45c999-verdict-v1.json sha256 424ac33699fc7483dea41f851220856d0bfdbb0bd4e6f43e12aecb028f0c2bf5.
Order note for the merge: once PR 321 merges, xprov v4 is regenerated (commit and manifest) and gets a pin diff read before its line; the migration is applied only by that line, together with PR 320's.
