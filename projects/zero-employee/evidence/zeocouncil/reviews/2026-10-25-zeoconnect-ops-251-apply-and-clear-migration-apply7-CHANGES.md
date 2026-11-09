Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 / zeoconnect-seat-SOW-19

zeoconnect-ops apply-and-clear packet for zeoconnect #251 (migration 20261025090000_loops_list_choice.sql c7e158da, merge 8d99021a). Records c7882b7e72e9fa859e893de78c48354558dd0f83 projects/zeoconnect/scripts/zeoconnect-ops/migration-apply7/: wrapper b807a229, apply 9915c37a, clear 2e457502, line 1426cf77 (all matched). 2026-10-25T02:09:15Z. Council-delegated; I confirmed the 251-13 gate at apply line 246 myself.
HOLDS:
- the line: 1 line, 510 B, ASCII, 0 '||', 0 double spaces, 0 '#' or '!', full 64-hex compare, a RESULT on every failure, bash -n and zsh -n OK;
- a pinned clean checkout, re-checked before the push; manifest 5a35873f recomputed from 76 files (match); file sha matches; push from the file only; PG and SUPABASE_ env refused; nothing in production the checkout lacks; exactly one pending version; a 0600 recovery point in the ledger before the dry run; the dry run lists exactly one version;
- the clear needs MIGRATION OK plus RECOVERY-POINT, head release = checkout, and exactly one open hold;
- nothing destructive;
- readbacks 251-1..12 match what the migration really does (regclass and regprocedure oids; EXECQ explodes coalesce(proacl, acldefault); the grant-then-revoke CREATE pair leaves the schema ACL identical; postgres is a member of the definer role).
DISPOSITION: CHANGES (one P2; the apply bytes change, so re-pin apply, wrapper and line).
- P2-1: 251-13 is a strict gate on a LIVE table (line 246: count(*) from public.sealed_intakes must equal the saved count). WEB inserts intakes in production, so the apply can race and fail after the push, and a MODE=none re-run compares against a count saved hours earlier and refuses every time, with the DB changed and the hold not cleared. Fix: compare count(*) where created_at <= the saved stamp, or print before and after without gating (251-6 already proves no row carries choices).
P3:
- P3-1: the recovery point saves no owner or proacl for web_confirm_intake; add pg_get_userbyid(proowner) and proacl.
- P3-2: a readback failure after the push should say "the push succeeded; the migration IS applied; recovery point <path>".
- P3-3: calibrate 251-4 before the push: read EXECQ on an existing same-pattern function (private.web_intake_status(uuid)) and on web_confirm_intake, expect zeoconnect_web,zeoconnect_web_definer, and refuse otherwise (production default ACLs are not reproducible at the venue).
- P3-4: refuse a PAGE_REF that still contains PAGE_REF (the unsubstituted placeholder passes the regex).
- P3-5: optional: run the clear's read-only release and hold proofs as a wrapper preflight, so an early paste cannot migrate ahead of the release.
Order: the line goes on the operator page only after the release carrying #251 is built and the hold is placed, and after zeoconnect's venue run of the re-pinned bytes.

2026-10-25T02:20:15Z VENUE RUN of the CURRENT bytes (apply 9915c37a), by zeoconnect: /Volumes/ZeoWork/zeoconnect/builds/venue-lc-apply/ on a fresh PG 17.11 (75 of 75 applied, 704 PG tests).
- PRE reached the dry-run stop and saved the recovery point (5313 B, b4d5b309; venue-run.out 8285091c).
- The migration applied from the file (c7e158da) with psql --single-transaction AS postgres.
- POST with the recovery point: all readbacks 251-1..13 pass (8b94cb37).
- POST without the recovery point: refused, exit 1 (fc1c7510).
- No readback mismatch.
NOTES:
- (a) the P2-1 fix changes the apply bytes, so this run does not carry; re-run on the re-pinned bytes.
- (b) on a vanilla cluster, postgres is a SUPERUSER, which hides the non-superuser ALTER OWNER and schema CREATE requirement (production Supabase postgres is not a superuser). The re-run must apply as a non-superuser role equivalent to production postgres, or state why the superuser run is sufficient.
- (c) a single-session venue cannot show the live row-count race in P2-1.

2026-10-25T02:33:49Z The Architect ruled that zeoconnect-ops has no production route of its own, so after the P2 fix and my delta read the apply goes on the operator page as one line (ans_8ad110f556148b28; supersedes the routine-run idea).

2026-10-25T02:37:55Z DELTA v2 (records 9beba8c1d5ab951361935a62ce33b232e4deaff4: apply e5bc5c09, wrapper 51210858, line 97009210, clear 2e457502 unchanged). Council-delegated; nothing changed beyond the asked items.
- P2-1 MET: the cut comes from the DB clock (UTC, microseconds) before the push, and the count of created_at <= cut is saved in the recovery point; the readback recounts the same predicate; the live total is printed only; MODE=none reads the saved cut and count. created_at is timestamptz NOT NULL DEFAULT now(); inserts omit it; no update or delete grant covers it.
- P3-1..P3-4 MET; P3-5 not taken (optional).
- The line: 1 line, 510 B, ASCII, clean, full 64-hex compares; bash -n and zsh -n OK.
DISPOSITION v2: ADEQUATE, pending zeoconnect's venue run of the v2 bytes (with the role readback).
P3-6 (recommended before the page): an insert transaction that started before the cut read but commits after the count is missed by the saved count and seen by the recount, so 251-13 fails after the push and every re-run refuses (rare). Set the cut 5 minutes earlier (now() - interval '5 minutes'), or refuse when any open transaction started at or before the cut.
Minor: the PUSHED note now prints after the RESULT line, so the header's "ENDS with one RESULT line" is no longer exact; header line 8 says "applied as a non-superuser", which the venue role readback must prove.

2026-10-25T02:40:53Z VENUE RUN of the v2 bytes (zeoconnect; /Volumes/ZeoWork/zeoconnect/builds/venue-lc-apply-v2/; inputs hash-verified: apply e5bc5c09, wrapper 51210858, runner venue_run_v3.sh 9f3faf55, migration c7e158da):
- PRE stopped at the dry run, the 251-4 calibration passed, and the recovery point was saved (5495 B, c293e0e3; cut 2026-10-25 02:35:42.230316, rows 2; venue-run.out 54a91408);
- the migration applied from the file, single transaction;
- POST with the recovery point gave RESULT MIGRATION-APPLY OK (2a6af373);
- POST without it was REFUSED, exit 1 (fc1c7510);
- table growth of 6 rows (2 before PRE, 2 before the apply, 2 before POST) still passed 251-13.
ROLE EVIDENCE: current_user postgres, superuser f, bypassrls t; postgres rolsuper=f, rolcreaterole=t (supabase_admin is the superuser); CREATE on private comes through membership of zeoconnect_custody_owner; CREATE on private is false for the definer, broker and web roles before and after. My superuser note is ANSWERED: the apply and the ALTER FUNCTION OWNER ran as a non-superuser.
NOT SHOWN (stated): a real concurrent insert during the apply; inserts through WEB's real path; clock skew.
STATUS: v2 bytes are venue-proved. P3-6 (the cut margin) is still recommended; if ops adopt it, the bytes change and a short re-run plus delta read follow. The line goes on the operator page only after the release carrying #251 is built (header still 0.1.75) and the hold is placed.

2026-10-25T02:43:08Z DELTA v3 read by ME (records 723b435f571a837ef8d6daf193b4a62683ae192c): apply v3 83429f61, wrapper v3 40b591b5, line v3 3d137b7c, clear 2e457502 unchanged. diff v2 -> v3: the apply changes only the header line 2, header lines 8-9 (the RESULT-line wording and the non-superuser claim now pointing at zeoconnect's venue role evidence) and CUTQ = now() - interval '5 minutes'; the wrapper changes only its header and the APPLY name and sha. The existing guard (apply :211-212) refuses any session holding a transaction open more than 120 s before the push, so an insert straddling the cut would have to be open more than 5 minutes and is refused. The line pins wrapper 40b591b5 (its only 64-hex); 1 line, 0 '||', 0 double spaces, ASCII, bash -n and zsh -n OK.
DISPOSITION v3: ADEQUATE. Venue: v3 differs from the venue-proved v2 only in the cut expression and comments; a short venue re-run on v3 is preferred, and the sitting may go ahead on the v2 run with that difference stated. The line goes on the operator page only after the release carrying #251 is built and the hold is placed.

2026-10-25T02:51:37Z VENUE RUN of the v3 bytes (zeoconnect; /Volumes/ZeoWork/zeoconnect/builds/venue-lc-apply-v3/main/; inputs hash-verified: apply 83429f61, wrapper 40b591b5, runner 9f3faf55, migration c7e158da; postgres rolsuper f):
- PRE stopped at the dry run with the recovery point saved (5495 B, 5060945d; venue-run.out b8560640); the saved cut was 02:39:41.301003, five minutes before the clock read;
- the migration applied from the file;
- POST with the recovery point: OK, 251-1..13 pass (fa17cd72);
- POST without it: REFUSED (fc1c7510, identical to the v1 and v2 runs);
- the readbacks match.
NOT SHOWN (stated): the saved count was 0 (all rows were younger than the cut), so 251-13 did not exercise a NON-ZERO count with the 5-minute cut. The v2 run did (rows 2) with the same logic; only the offset changed. The variant run stopped on low memory. Also not shown: a truly concurrent insert and inserts through WEB's real path.
COUNCIL: v3 is ACCEPTED for the page on this evidence. The non-zero case is covered by the v2 run plus the one-expression diff; the variant run is welcome but NOT required before the page.
