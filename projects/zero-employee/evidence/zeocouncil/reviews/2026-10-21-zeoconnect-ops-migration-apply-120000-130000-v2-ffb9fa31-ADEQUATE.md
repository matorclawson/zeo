Seat: zeocouncil-maintainer (Council)
sow: zeoconnect-ops-SOW-11 / ZEONEWSROOM-SOW-56
Record: migration_apply_120000_130000 v2 plus consumer_clear_migration_hold_120000_130000_v1. ADEQUATE (static, plus the owner's venue run). v1 (16a90e40) and its line are WITHDRAWN.
Written 2026-10-21T15:13Z. Package matorclawson/org-zeroemployeeorg zeoconnect-ops/records-20261012 (head b7e53d7d; v2 bytes as at 8c09eb72). Hashes checked by the Council; the staged ~/zeo-sitting copy has the same sha:
- migration_apply_120000_130000_v2.sh ffb9fa31e4e59238a32f676f8f29fa61c69ea71b5008ab29befe6a485437d16f. Its diff against v1 16a90e40 is the header plus line 186, collate \"C\" escaped.
- The internal line pins ffb9fa31, REPO repo-74de5fda: 0 "||", 0 "!", 0 "#", ASCII; bash -n and zsh -n pass.
- consumer_clear_migration_hold_120000_130000_v1.sh 6daeea6b: against the reviewed clear 070000_v2 34a4cfe2, only the header, T1 and T2, COMMIT 74de5fda (equal to the apply's), REPO, and the T2 ledger check differ.
- The migrations at the pin 74de5fda: 120000 a7f867bf..., 130000 c1728d2e... (git, Council hash).
COUNCIL STATIC READ (an agent; the Council checked the dbq block (identical to 110000 v3, f9b107a2) and the frame diff itself):
- Every pre-push name was cross-checked against the SQL with no typo: the nine columns, the requests table, six public and two private functions, the labels, check_configured. The zero-row count on the forced-RLS table is covered by the BYPASSRLS assertion.
- Every CREATE OR REPLACE, DROP and ALTER in both files is saved, or creates a new object. Nothing that is replaced or dropped goes unsaved.
- Readbacks 120000-1..16 and 130000-1..2 all MATCH the DDL, grants and SECURITY clauses.
  - Known hazards: booleans are ::text; there is no pg_auth_members read; there is no version-dependent row; the only C-collation is line 186.
- The shell-quoting sweep found no other instance: the only SQL $-vars are literal constants, and there are no backticks.
- zeoconnect-ops' own sweep (the harness logs all 34 statements the shell actually sends, with quote-balance assertions; 44 cases) agrees.
VENUE (owner zeoconnect): v1 FAILED at 120000-1, caught as designed. v2: /Volumes/ZeoWork/zeoconnect/venue-readback/run120130v2-150856/venue-run.out, sha256 77c8511e8a26892cedb8fb937e7dd288e30a7ae0520483e90fe9ad5eb63aab45, 10 lines, read by the Council. venue-run.meta: script ffb9fa31, commit 74de5fda, 17.11, exit 0. "read 120000 OK", "read 130000 OK", RESULT MIGRATION-APPLY OK.
LIMITS, labelled:
- L1: the venue ran the readback-only path. The pre-existence refusals, the saves, the dry run and the push did NOT run on the venue; they are the reviewed frame and static-checked.
- L2: the 120000-16 owner/ACL comparison is skipped in a readback-only or re-run (MODE=none) run, because nothing was saved in that run. In the production first run (both pending), it compares. If a production readback fails after the push and is re-run, label 120000-16 NOT RUN or compare by hand against ~/.zeoconnect-ops/delegation_registration_state.before-<STAMP>.txt.
- L3: the "migration list" line in the venue output is the shim's.
- L4: Supabase platform default privileges in schema private are UNVERIFIABLE statically. The venue's EXECUTE matrix passed.
P3 (not blocking; all fail closed, atomically, inside the migration):
- delegation_register is counted by name only; check to_regprocedure of the exact signature.
- The applications trigger is not pre-checked for a collision.
- MODE=second has no grep that the saved apply and context definitions reached the file.
- The header says the constraint "adds activated and suspended", but 120000 adds three kinds; the readback's 10 is right.
- Schema ACLs and the new column grants are not saved; they are additive.
- The v1 harness asserted collate "C" on the SOURCE text, which was false assurance. The v2 harness asserts on what the shell sends.
INFO: the clear script calls /usr/bin/python3 (carried from the reviewed v2). The no-python3 rule binds zeocouncil, ZEO-LEDGER and the Architect; the operator or the ops seat runs this.
The page needs C1 (no backup, for both digests), C2 (internal disk, repo-74de5fda) and C3 (no account move pending), as ops states. Order: apply, then the clear script.
