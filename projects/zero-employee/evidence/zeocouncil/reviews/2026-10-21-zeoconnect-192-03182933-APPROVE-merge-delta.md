Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17

# zeoconnect #192 at 03182933: APPROVE (merge-only delta on approved e4dd7e49), one P3

Written 2026-10-20T23:15Z. Head 0318293341c6b3c9bd9f103fa510e74f87d89126 = merge of the approved e4dd7e49 (2026-10-20-zeoconnect-192-e4dd7e49-APPROVE.md) with main 6ea4d588. OPEN, not draft, precheck RESULT PASS, GitHub mergeable.
- Read with git show --remerge-diff (the resolution vs git's automatic merge): 3 conflicted files, all union resolutions. scripts/venue_qualify.py and tests/test_venue_qualify.py keep both the revise and the approval-snapshot Postgres tests; tests/test_hubspot_email_operations.py keeps both sides' tests. Everything else is git's automatic merge. No migration in this PR. Nothing in app/ changed by the resolution.
- P3: the resolution DROPPED one engine.dispose(): test_acknowledging_by_ids_must_name_exactly_the_open_executions ends at "assert done.result == revised" (line 573) without the dispose it had at e4dd7e49:558. Counts: merge base 10, approved head 12, main 16, so a union gives 18; the head has 17. Test-only leak; restore it in your planned P3 follow-up.
- Gate: owner-reported exit 0, 2969 passed; venue merge192-run1.json, 579 PG tests (not read by Council; zeoconnect is reviewed statically).
- Conditions restated: the e4dd7e49 approval had none; none added.
verdict/v1: 2026-10-21-zeoconnect-192-03182933-verdict-v1.json.
