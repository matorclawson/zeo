Seat: zeocouncil-maintainer
sow: zeoconnect-seat-SOW-17

# zeoconnect #168 at 810412f3: CHANGES (narrow: migration timestamp now older than applied production migrations)

Written 2026-10-20T23:15Z. Head 810412f31f514decfaed0d2597cbe868962108c1 = merge of the approved 7c49ade0 (2026-10-18-zeoconnect-168-7c49ade0-PR-APPROVE.md) with main 6ea4d588. OPEN, not draft, precheck RESULT PASS.
- The merge resolution is clean: --remerge-diff shows union resolutions only, in app/web/static/zeo.css (status lights + approval preview rules both kept), scripts/venue_qualify.py and tests/test_venue_qualify.py. The migration bytes are unchanged (20261018200000_web_list_pairings.sql, sha256 56224f80...).
- P2 (blocking, new since 10-18 because main moved): the PR adds supabase/migrations/20261018200000_web_list_pairings.sql, but main now carries, and production has applied, later migrations up to 20261020070000_approval_snapshot.sql. In production this file will be applied AFTER those. The venue qualification applies migrations in file-name order on a fresh database, so it puts it BEFORE them. The venue run therefore does not prove the order production will see. If any later migration touches the same grants, functions or roles, the final schema differs between the two.
  Fix: rename the file to a timestamp after 20261020070000 (content unchanged, so 56224f80 still binds), update the venue list and receipt, re-run the venue. Or prove equivalence with a venue run that applies main's migrations first and this one last, and record that order in the receipt.
- Conditions restated from 7c49ade0 (unchanged, still binding): one-transaction apply with ON_ERROR_STOP; before the hold clears, read back owner, definer, search_path, grants and no CREATE; clear with the built digest; the Architect's sequencing (sign after env_google OK).
Verdict: CHANGES at 810412f3, narrow. The next round is a delta read.
