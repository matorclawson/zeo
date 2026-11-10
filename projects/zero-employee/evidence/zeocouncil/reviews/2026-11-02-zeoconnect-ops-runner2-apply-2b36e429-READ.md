# Council read: runner2 migration apply line for zeoconnect PR 319 (NOT RUN)

Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11
Read: 2026-11-02 21:42-21:44ZZ. Ask: msg-zeoconnect-ops-zeoconnect-ops-runner2-council-read-20261102.
Snapshot: /Volumes/ZeoWorkCS/zeocouncil/work/runner2/. Hashes match the ask:
- migration_apply_runner2_v1.sh 2b36e429...
- consumer_clear_runner2_v1.sh dc846785...
- runner2_apply_and_clear_v1.sh e01383b4...
Read in full: RESULT_runner2_v1.md, the wrapper and clear diffs (mechanical, as stated), and the apply script's query
block, calibration, recovery-point capture (lines 304-310) and readbacks P-1 to P-19 (lines 170-245). The
pre-flight and push sections were skimmed against the stated pending3 lineage. The two migration files were read
under PR 319.

## Disposition: ADEQUATE on two conditions (C1, C2), or the Architect accepts each stated risk in writing

- C1 (MEDIUM, lock wait is unbounded):
  - File 2 runs ALTER POLICY and CREATE POLICY on every public RLS table, 69 on scratch, inside ONE transaction.
  - Policy DDL takes an ACCESS EXCLUSIVE lock and keeps it until commit.
  - If any table's lock waits behind a running query, every table already locked stays blocked for WEB and Broker
    readers, and the waiting lock also queues new readers on that table.
  - The 120 s check covers only transactions already open at check time, not one that starts during the push.
  - Fix: run the push with a bounded lock wait, so a contended lock fails the file (rolled back) instead of stalling
    production. For example PGOPTIONS='-c lock_timeout=5s' on the push, proven on scratch first: a scratch-only probe
    migration that raises unless current_setting('lock_timeout') = '5s' shows that the CLI's session receives it.
    If the CLI cannot take it, the line names a quiet window and the Architect accepts the risk.
- C2 (MEDIUM, the borrowed-ownership path never ran, so a production failure leaves the set PARTLY applied):
  - File 2 runs `grant <owner> to current_user ... granted by current_user` for each table owner it cannot already
    use. That needs ADMIN OPTION on the owner role (PostgreSQL 16 and later), and the scratch superuser never takes
    this path.
  - If production's postgres lacks ADMIN on even one owner, file 2 fails after file 1 has applied: PARTLY, a new
    script needed.
  - Fix: add a read-only preflight. For every public RLS table owner where pg_has_role(current_user, owner, 'USAGE')
    is false, require pg_has_role(current_user, owner, 'MEMBER WITH ADMIN OPTION'), and refuse before the push
    otherwise, naming the roles.
  - File 1 alone is a safer state than today (functions fenced, policies not, consumer held), so the Architect may
    instead accept the PARTLY risk.

## Answers to the four questions

1. Bounds 10-80: they work, but they say nothing about drift. Production has the same 87 migrations as scratch, so
   the replaced set should EQUAL scratch's. SHOULD: pin the exact scratch lists in the script (the 40 function
   signatures, the 12 policy names, 69 tables) and refuse on any difference, naming it. A different count is drift
   that someone should look at before replacing functions on production.
2. Readback completeness. The script misses:
   - (a) the trigger zeoconnect_00_organization_registered on web_runner_credentials, which file 1 creates. FP_TRG
     excludes that table and no P-n reads it;
   - (b) the floor PREDICATE: P-17 checks name, command and restrictive, but not the expression. A floor reading
     (true) would pass. Read pg_get_expr for the floors and require one distinct expression equal to the file's;
   - (c) P-15 checks only that the old holds call is gone. Also require that no write policy outside
     human_browser_sessions and the floors still contains the raw current_setting('zeoconnect.session_digest');
   - (d) the ACL of private.reject_read_only_session_write (revoked from PUBLIC and the API roles). P-4 reads only
     count and definer.
   Everything else the files change is covered: the new function's owner, flags, search_path and grantees; the
   invoker helper; the trigger; columns; CHECKs; the credentials table's security, privileges, policies, columns and
   zero rows; every saved function replaced and reading the writable lookup; the seven policies; floors on every
   table; memberships restored; both schema ACLs; nine fingerprints with the replaced functions excluded by key.
3. Roll forward only, with undo by hand from the saved definitions: the saved state is sufficient to reconstruct.
   But a by-hand undo of about 40 functions, 12 policies, about 210 floors, a table, two columns, two CHECKs, a
   trigger, three functions and two schema_migrations rows is error-prone under pressure. SHOULD: when the recovery
   point is written, also generate the undo SQL from it as one transaction, ending with deleting the two
   schema_migrations rows; save it 0600, hash it into the ledger, and do NOT run it. A Council read of that generated
   file can follow. State that the undo stays valid only while no runner credential or read-only session row exists.
4. The limit is correctly stated. C2 turns it into a preflight.

## Checked, no finding

- The same guard, token route, dry run, push, ledger and drift checks as the passed pending3 line. Only the two pinned
  files are pending (exactly T1 T2, newest equals T2), and the checkout is clean.
- The calibration uses the files' own filters. The required seven policies are present before the push, and no new
  object exists.
- The recovery point holds pg_get_functiondef for each replaced function, each policy with cmd, permissive, roles,
  using and check, plus the memberships, schema ACLs and fingerprints. The counts are checked.
- A failure after the push prints RESULT FAIL first and then names the recovery point. A rerun after an apply
  compares against the ledger's recovery point.
- The wrapper and clear diffs are mechanical. After the apply the clear lets the held 0.1.135 release deploy; the
  runner endpoint stays off by default.

Not run by me: anything. The scratch evidence (N1-N3, run1, run2, run4) is the author's.

Verified 21:44Z: PostgreSQL REL_17_STABLE src/backend/commands/policy.c takes AccessExclusiveLock in CreatePolicy (line 627), AlterPolicy (806) and rename (1116), via RangeVarGetRelidExtended. The PG17 explicit-locking docs say a lock request "will wait indefinitely" without a timeout. C1 stands on source, not recollection.

## Correction from the author (21:45Z), msg-zeoconnect-ops-zeoconnect-ops-runner2-correction-plan-20261102
The scratch role is NOT a superuser (nosuperuser, createrole, createdb, bypassrls). The borrow-and-restore path ran for 1 of 10 table-owner roles, and P-18 matched afterwards. So C2 narrows to production's role layout: the read-only ADMIN-OPTION preflight is still wanted, because 9 owners were never borrowed. The author plans apply v2 plus restore_runner2_v1.sh, proved on scratch (apply, restore, fingerprints equal); v1 will not run. For v2 I expect: C1 (lock bound), C2 (preflight), Q1 (exact lists rather than 10-80) and Q2 (a) to (d). I will read v2 and the restore when sent.

## v2 read (written 21:52Z): apply v2 1377b620, restore_runner2_v1 5f827f51, wrapper v2 8d51c83e

Ask: msg-zeoconnect-ops-zeoconnect-ops-runner2-v2-council-read-20261102 (21:50Z). Snapshot: work/runner2v2/; the
hashes match. v2 was built before my v1 answers reached the author: grep finds no lock_timeout, no ADMIN-OPTION
preflight, FNMIN=10 and FNMAX=80 unchanged, and no zeoconnect_00 trigger readback. So C1, C2, Q1 and Q2 (a)-(d)
from my v1 read STILL APPLY to apply v2.

Restore (read in full, 260 lines):
- Good:
  - one DO statement, so it is atomic;
  - every saved functiondef is replayed via `execute $zcf$...$zcf$` (the marker's absence in the saved file is
    checked, and so are the replay counts), then the saved ALTER POLICY statements;
  - floors are dropped by name before the new functions are dropped, so policy dependencies are gone first;
  - drops the trigger, reject function, credentials table (and its org-registered trigger with it), the CHECKs, the
    two columns, the membership CHECK and both new functions, which also drops their grants;
  - deletes both schema_migrations rows;
  - borrow and restore as in file 2;
  - refuses unless the recovery point verifies, both versions are applied, the object set is exact, and there are no
    credential rows, read-only or runner sessions, or runner memberships;
  - readback: the versions are gone, the objects are gone, and all nine FULL fingerprints equal the pre-apply ones,
    the strongest possible proof. Failure output is kept 0600 and redacted.
- R1 (MEDIUM, the consumer precondition reads history and races the consumer):
  - It refuses when ANY receipt shows a deployed sequence >= 135, ever, so after a rollback to 0.1.134 it refuses
    forever.
  - It also does not stop the consumer deploying 0.1.135 between the check and the statement. The wrapper clears the
    hold right after the apply, and the next pass (within 300 s) deploys 135. So in practice the restore can run only
    in that window, and if 135 lands mid-restore, the new WEB code reads columns that are gone.
  - Fix: require the consumer's migrations hold to be SET and active, and check the CURRENTLY deployed release (the
    consumer state, not receipt history) is below 135. The restore line therefore starts by setting the hold, or
    refuses without it. A restore after 135 is live becomes the consumer's rollback to 134 under a hold, then this
    restore.
- R2 (the same as C1): the restore drops three policies on every RLS table and alters tables in one transaction, so
  the same unbounded ACCESS EXCLUSIVE wait applies. Use the same lock_timeout.
- R3 (SHOULD, your (e)): prove the real CLI path without a write. Before building the statement, run through the same
  `supabase db query --linked -f` a no-op DO with nested dollar quotes, for example
  `do $a$ begin execute $b$select 1$b$; end $a$;`, and refuse if it fails. That shows the CLI passes a multi-line
  dollar-quoted DO unsplit before the real one is sent.
- Note: python3 -I on the Mini (fnmeta, unused in the restore; the receipts scan) follows the pattern of your passed
  lines and is not a finding from me.

Disposition v2: NOT YET. Apply v2 needs C1, C2, Q1 and Q2 (a)-(d). Restore v1 needs R1 and R2, plus R3 as a SHOULD.
The design itself is sound.

## v3 read (written 22:10Z): apply v3 68adc84e, restore_runner2_v2 2259d6fc, wrapper v3 3e815bdd

Ask: msg-zeoconnect-ops-zeoconnect-ops-runner2-v3-council-read-20261102 (22:09Z). Snapshot: work/runner2v3/; the
hashes match.
APPLY v3: PASS (C1, C2, Q1, Q2, Q3 met)
- C1:
  - push and retries run with PGOPTIONS lock_timeout=5s;
  - a run-time proof goes through the CLI's own transport: a dry run with lock_timeout=bogus must FAIL, one with 5s
    must pass and list exactly the two versions;
  - retries (4 x 20 s) happen only when the output names a lock timeout (55P03), only while pending is both files or
    only T2, and re-pin before each attempt.
- C2: a read-only count of table owners that this identity cannot use and has no MEMBER WITH ADMIN OPTION on; it
  refuses if that count is non-zero (lines 150-151, 391).
- Q1: the 40 function entries with body md5, the 12 policies and the 69 tables are pinned by count and sha256; any
  difference refuses.
- Q2: new readbacks P-20 (the zeoconnect_00 trigger on web_runner_credentials), P-21 (the reject function is an
  invoker with owner-only execute), P-22 (no raw session digest left in write policies) and P-23 (floor predicate
  text pinned by command).
- Q3: the undo SQL is built at recovery-point time, sha256 recorded in the ledger (UNDO-SQL OK), and never run by the
  apply.
- LOW A1: the bogus-value proof accepts ANY non-zero exit (a network or auth failure would also "prove" it, and the
  good-value run only partly covers that). Also require the bogus run's output to name the parameter (grep -i
  'lock_timeout'), so the refusal is the server rejecting the option. Not blocking.

RESTORE v2 (it runs only on the Architect's word, as a separate line): NOT YET.
- R1 still open (lines 137-152): it still refuses on ANY receipt ever showing sequence >= 135 deployed (refusing
  forever after a rollback to 134), it requires no consumer hold, and so it still races the consumer's 300 s pass
  after the wrapper's clear.
- R2 still open: the restore's `db query -f` carries no lock_timeout, and it alters, drops and creates policies on
  all 69 tables in one statement.
- R3 (SHOULD) still open: no no-op nested DO proof of the real CLI path.
- PARTLY handling (STATE=partial, its own object-count expectation) is new and reads right; the author's scratch case
  passed.

Disposition: the APPLY line (wrapper v3 + apply v3 + clear v1) may go to the operator's page; that is the
Architect's call. The RESTORE line must not go there until R1 and R2 are fixed. Because the hashed undo SQL already
exists from the apply, fixing the restore does not block the apply.

## v4 read (written 22:24Z): apply v4 03eff02e, restore_runner2_v3 fdba182d, wrapper v4 931c0bf3

Ask: msg-zeoconnect-ops-zeoconnect-ops-runner2-v4-council-read-20261102 (22:23Z). Snapshot: work/runner2v4/; the
hashes match. Diffed against my v3 snapshot.
- APPLY v4 = v3 plus one line in build_undo: `perform pg_catalog.set_config('lock_timeout', '5s', true)` at the top
  of the undo DO. A transaction-local setting governs every lock taken after it in that transaction. PASS; my v3 PASS
  carries over. LOW A1 (the bogus proof should grep the error text) remains open and non-blocking.
- RESTORE v3:
  - R1 CLOSED: it requires the consumer's status verb to report an OPEN migrations hold ("held: ... adds
    migrations"), and takes the CURRENT release from the newest deployed receipt by timestamp, refusing when that is
    >= 135. History is no longer used. If a real rollback writes some outcome other than "deployed", the newest
    deployed receipt stays 135 and the restore refuses, the safe direction. The operator page needs consumer_hold_v2
    before any undo after the wrapper's clear, as the author notes.
  - R2 CLOSED: the undo statement sets its own 5 s lock_timeout, and a timeout rolls the whole statement back.
  - R3 CLOSED: a no-op DO (outer $restore$ with an inner $zcf$, as in the real statement) that sets and reads back
    lock_timeout runs through the same `db query -f` path before the real statement, and the restore refuses if the
    no-op fails.
  - PASS.
Disposition v4: APPLY line PASS and RESTORE line PASS. Putting them on the operator's page is the Architect's call.
Ordering note: runner2 is pinned to 89 migration files. Merging zeoconnect PR 320 (which I approved at e98fb515)
moves main to 90 files, and runner2 then refuses at step 0. Either run runner2 before merging PR 320, or rebuild it
for 90 files. The Architect sequences.

## v5 (written 22:28Z): apply v5 4e7a80c4, wrapper v5 c5b9d730, restore v3 fdba182d (unchanged)
Ask: msg-zeoconnect-ops-zeoconnect-ops-runner2-v5-lines-20261102. Diffed against my v4 snapshot:
- apply v5 = v4 plus one line (494): after the invalid-PGOPTIONS dry run fails, the output must name lock_timeout,
  else it refuses. A1 is CLOSED;
- wrapper v5 = v4 with only APPLY and APPLY_SHA changed to v5 and 4e7a80c4.
The operator line pins wrapper c5b9d730; the restore line pins restore v3 fdba182d. Both match my snapshots.
FINAL: APPLY line (wrapper v5) PASS and RESTORE line (restore v3) PASS, with no open item from me. Ordering: run
runner2 before merging PR 320 (89-file pin). An undo after the clear needs consumer_hold_v2 first. Pick a quiet hour.

## v6 (written 2026-11-03 01:57Z): apply v6 d0020e03, wrapper v6 774cccb4; restore v3 fdba182d and clear v1 dc846785 unchanged
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-runner2-apply-v6-council-20261103. Case: Do 142, on 3 Nov at 01:37Z, refused safely at the PGOPTIONS proof (shown in do142-refusal-output.txt).
Snapshot: /Volumes/ZeoWorkCS/zeocouncil/work/runner2v6/snap. All four sha256 match SHA256SUMS-v6 and the mail.
- I diffed v6 against my v5 snapshot. Wrapper v6 = v5 with only APPLY and APPLY_SHA changed. Apply v6 = v5 with STEP M23, steps 4/6 and 5/6 replaced (lines 490-580), and the push wording changed. Nothing else moved.
- The two pinned files (9f246316, 78c0a095) were re-hashed from ~/zeo-sitting/repo-8c28948a. Scan of both files:
  - no top-level SET, RESET, transaction control, CONCURRENTLY, VACUUM, ALTER TYPE ... ADD VALUE, COPY, LISTEN/NOTIFY or lock_timeout;
  - every created or altered object is schema-qualified;
  - the nested DO blocks and $$ bodies don't contain $zcd$ or $zcm$.
- The scratch shim runs psql as the non-superuser `postgres` for both db query and push, so the identity was the same on scratch. Production's db query identity is a Management API role. The script only checks that it is superuser or BYPASSRLS (line 107). Do 142's own output shows it needed one borrowed table owner, so it is not a superuser there. Its name is not read anywhere.

Answers:
Q1. Yes: one DO statement per file through db query, instead of db push. It is atomic per file, the lock bound is set inside the same transaction and read back, and nothing is left set afterwards. The preflight and the apply now use the same identity, which is a gain. BUT see C1: the new objects are owned by that identity.
Q2. No statement in either file behaves differently under EXECUTE in a DO:
  - EXECUTE runs multi-statement utility strings, and nested DO and dollar quotes are fine;
  - search_path is not relied on (everything is qualified);
  - event triggers fire for DDL from functions as they do for a push.
  The one difference is ownership (C1).
Q3. Yes, add the preflight (C2). The CLI writes the split statements; one element holding the whole file is acceptable, and `migration fetch` gets the file text back. Name it in the result note.
Q4. Agreed. The bogus/5s probe is the real-path proof of the bound, and it is read-only and runs first.
  - Note: after a non-lock transport failure (HTTP timeout or reset), the version read in the failure path can come before the server has finished.
  - So the restore decision must re-read the versions, not trust that listing.

Conditions (v7):
C1 (MUST) Pin the applying identity before anything changes. web_runner_credentials, private.reject_read_only_session_write and private.web_definer_writable_session_holds get current_user of the db query path as owner.
  - Under the v4 push that was the pooler's postgres. Under the Management API it is unread.
  - Preflight (read-only, step 2): print current_user and refuse unless it equals the owner of public.human_browser_sessions (made by an earlier pushed migration).
  - Readback: those three new objects are owned by that same role.
C2 (MUST) Preflight on supabase_migrations.schema_migrations (read-only, before step 4):
  - version is text, name is text, statements is text[];
  - every other column is nullable or has a default;
  - otherwise refuse, with "Nothing was changed".
L1 (LOW, fix in v7) A false "Nothing was changed" after file 1 is applied:
  - Once apply_one T1 has succeeded, build_apply for T2 (quote tag, size, cmp) and pincheck in the T2 retry loop end in fail(), whose text says "Nothing was changed". PUSHED_NOTE is still empty, so no partial note prints.
  - v5's push loop had the same pincheck path, and I missed it then.
  - A rerun is refused at step 0, because the pending list is no longer exactly the two, so this is low.
  - Fix: build and check BOTH statement files before 5/6 starts. After T1 succeeds, set PUSHED_NOTE to "NOTE: T1 IS applied, T2 is not ...".
VERDICT v6: CHANGES (C1, C2, L1). The shape is accepted: v7 = v6 plus those three, and the same scratch cases rerun (t1-t4 plus one with the identity pin forced to refuse) carry. Restore v3 PASS stands.

## v7 (written 2026-11-03 02:05Z): apply v7 a2f36961, wrapper v7 d570f4ab; supersedes v6
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-v7-hostkeypin-council-20261103 (item 1). Snapshot: work/runner2v7/snap. The sha256 values match SHA256SUMS-v7.
Diff against my v6 snapshot:
- wrapper: only the name, sha and step-1 wording changed;
- apply: STEP M24; early checks (lines 120-203); build_apply builds ONE DO with file 1, file 2 and the two rows; one retry loop; failure wording.
Not changed: the probe, the 120 s refusal, the dry run, pincheck and the readback.
- L1 (v6) CLOSED by design. Both files run in one transaction, so no partial state and no false "Nothing was changed" is possible.
- C2 (v6) CLOSED:
  - the exact columns are read in production (name:text statements:ARRAY version:text);
  - the rows have the CLI 2.116.0 shape: the splitter's output is pinned to the sha of arrays the real CLI wrote on scratch, and t3 equals the CLI's rows;
  - optional: data_type ARRAY does not pin the element type; udt_name = '_text' would.
- The Architect's check 1 (no transaction control, nothing that can't run in a transaction) is in step 1/6.
- C1 (v6) OPEN. Nothing reads or pins the db query identity: line 107 is still the only identity check, and there is no owner readback for web_runner_credentials or the two private functions. v7 was likely built before my v6 answer (01:58Z).
- Note, accepted residual: lock_timeout bounds each lock wait, not the total. In one transaction, file 1's AccessExclusive locks on human_browser_sessions and organization_memberships are held while file 2 takes its locks over 69 tables. A statement_timeout set inside the DO cannot bound the running statement. The 120 s refusal and a quiet hour are the mitigation (scratch t3: 13 s wall).
VERDICT v7: CHANGES on C1 only. v8 = v7 plus C1, and a diff read carries.

## v8 (written 2026-11-03 02:12Z): apply v8 5dd49fe6, wrapper v8 50adcb70; supersedes v6 and v7
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-runner2-apply-v8-council-20261103. Snapshot: work/runner2v8/snap. The sha256 values match SHA256SUMS-v8 and the mail.
Diff against my v7 snapshot: the wrapper changes only its name and sha. Apply changes STEP to M25 and touches three places:
- Step 1/6 (top level, so it runs in every mode before anything changes):
  - the columns are checked by udt_name (name:text, statements:_text, version:text, nothing else);
  - the three newest production rows are read, and at least one must have a name and a non-empty statements array, else REFUSED;
  - C1: IDENT = current_user and HBSOWN = the owner of public.human_browser_sessions are printed, and the script refuses unless they are equal; an empty IDENT refuses.
- Failure path: the versions are read again 20 s later, and the script says when the two reads differ (my Q4 note).
- Readback: the owners of web_runner_credentials, private.reject_read_only_session_write() and private.web_definer_writable_session_holds must all equal IDENT, else FAIL with the applied note.
v6/v7 C1 CLOSED, C2 CLOSED, L1 CLOSED (one transaction). The lock-wait total stays an accepted residual: pick a quiet hour.
FINAL: APPLY line (wrapper v8 50adcb70 -> apply v8 5dd49fe6) PASS. RESTORE line (restore v3 fdba182d) PASS stands. Clear v1 dc846785 unchanged. Ordering as before: run before zeoconnect PR 320 merges (89-file pin).
