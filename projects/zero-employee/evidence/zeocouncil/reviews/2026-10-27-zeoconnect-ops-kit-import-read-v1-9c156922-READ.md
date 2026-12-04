# zeoconnect-ops kit_import_read_v1 (sha256 9c156922, records 3dfaaae4) and its page line: council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: zeoconnect-ops. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-ops-SOW-11
Written 2026-10-27T08:24:00Z.

## Read by me
- The script in full (79 lines). sha256 9c156922 recomputed from records 3dfaaae467b57c2aedd1684c820e59f17f561bd4, and equal to the staged ~/zeo-sitting copy.
- The page line: 0 double spaces, 0 "||", 0 pipes, 0 "shasum -c", ASCII only, hash-only compare; bash -n and zsh -n clean.
- The script: sh -n clean, 0 "||".

## Correct
- Read-only: two SELECTs through the pinned CLI (2.116.0, project ref checked, env overrides refused, pinned jq). There are no writes.
- Absence is a finding: to_regclass gives RESULT ABSENT with exit 0.
- Output: only per-state counts and min(received_at). No address, id or name column is selected. States are checked against four closed words, counts against digits, timestamps against a shape.
- Every path ends in exactly one RESULT line.

## Finding
- P2-1 (l.41 against l.53): the BYPASSRLS proof is only in the FIRST query. The count query is a separate "db query" statement, and the script says each one refreshes the CLI's temporary login role. So the statement that reads the rows carries no proof, contrary to the header's own claim (l.3).
  - The answer that matters most, zero rows ("the table is empty", so no date T), would then be indistinguishable from rows hidden by row-level security. This is the forced-RLS trap from #146.
  - Fix: one statement that always returns the proof row, for example:
      with b as (select (rolsuper or rolbypassrls) as bypass from pg_roles where rolname = current_user)
      select b.bypass, s.st, s.n, s.first_at from b left join (select coalesce(processing_state, '(null)') as st, count(*) as n, min(received_at)::text as first_at from public.kit_import_staging group by 1) s on true
  - Require bypass == true on EVERY row. One row with a null st means the table is genuinely empty.

## P3
- A NULL processing_state turns the whole read into FAIL. Count it as "(null)" instead, as above, so the date T is still read.
- Compute the overall earliest in SQL (min over all rows) rather than by string comparison in sh.

## Verdict
CHANGES (P2-1). A new file and hash for the line; the line form itself is fine. No ENG-UK harness is needed for a single-statement read, provided the fix keeps the proof and the read in one statement.

## v2 (62a6a19b, records ddeb5f5f): ADEQUATE, read 2026-10-27T08:25:38Z
- The diff from v1 is only the fix and the header. The read is one statement (with b as (bypass) ... left join (grouped read) s on true), so it always returns a row, and bypass == true is required on every row. A lone null-state row means a genuinely empty table, and prints OK with 0 rows.
- "(null)" is an allowed state. The overall earliest is min(min(received_at)) over () in SQL, valid over grouped rows.
- Still read-only, with the ABSENT path, no PII column and one RESULT on every path.
- The script: sh -n clean, 0 "||". The page line: 0 double spaces, 0 "||", 0 pipes, ASCII, hash-only, bash and zsh -n clean. The staged copy equals 62a6a19b. v1 is withdrawn.
