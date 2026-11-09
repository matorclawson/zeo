sow: zeoconnect-ops-SOW-11
# migration_apply_xprov_v1 (3f4747a6) READ, written 2026-11-03 02:52Z, zeocouncil-maintainer
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-xprov-council-20261103. Snapshot: work/xprov/snap. The sha256 values match SHA256SUMS-xprov-v1.
The migration file is byte-identical to PR 320's at e98fb515 (git blob 57bb03e1 = the PR head's blob). PR 320 MERGED at 2026-11-03T02:30:23Z as bdbbea0c, so the draft pins (e98fb515, manifest efba2f31) are regenerated for the merge commit, with a diff read then.
I read all 679 lines and the migration's grant/owner lines (200-245, 436-456).

Same as runner2 v8 (PASS): one DO with the bound, the probe, CLI-shaped rows (37 statements, pinned), the exact columns plus newest-row shape, the identity printed, the 120 s refusal, the retries, the second read after a failure, PUSHED_NOTE after success, and the recovery point and undo never run.
- The transaction-control check now works on the split statements (first token), which is right for a file with plpgsql END inside bodies. It fails closed on an empty answer.
- Ordering is enforced: production must hold exactly the 89 the checkout has minus this one, so runner2 v8 must be applied first, or this refuses at 1/6.

New parts:
- Calibration pins the pre-state (2/2/0, 1/1/0, 2/2/0), the absent objects, the role flags, Q_CAN (the identity can act as each owner) and PG 17. A replaced function that already has the file's body refuses.
- Readback: P-1 to P-16 (five functions by body md5, definer and owner; the table's kind, owner, RLS, ACL, policies, triggers, unique indexes and columns; the lists widened to x; the digest function's grants = saved + 2, body and owner unchanged), then U-1 to U-4 (the replaced functions' signature and grants, the schema ACLs, the CHECK count, seven fingerprints).
- Undo: one DO: borrow owners, drop the new table and functions, replay the 2 old defs, ALTER POLICY USING, re-add the 2 CHECKs, revoke the 2 new digest grants unless saved, delete the row, return borrowed roles.

Findings:
C1 (MUST, fold into the merge regeneration) The readback U-2 requires the public and private schema ACLs to equal the saved ones, but nothing checks beforehand that production is in the state that makes that true.
  - The file does `grant usage, create on schema public to zeoconnect_publishing_owner` and then `revoke create`. So if the owner had no USAGE on public before, the ACL gains it; if it had CREATE before, it loses it. Either way U-2 FAILS AFTER the migration is applied.
  - The same holds for `grant create` / `revoke create` on private if the writer held CREATE there.
  - Add to calibration (read-only, before anything is saved): has_schema_privilege('zeoconnect_publishing_owner','public','USAGE') = true, ...'CREATE' = false, and has_schema_privilege('zeoconnect_publishing_writer','private','CREATE') = false. Else refuse with "Nothing was changed". (The generalisation of my v6 C1: predict every readback that the pre-state decides.)
L1 (LOW) The undo replays the saved pg_get_functiondef text inside $zcf$ ... $zcf$, but nothing checks that the saved definitions do not contain $zcf$. Add a count check when building (it fails safe at parse, but the undo would then be unusable).
L2 (LOW) The UNDO-SQL ledger line says "valid only while publishing_thread_steps holds no row". It is also invalid once any connection, sealed intake or provider pin row has provider 'x', because re-adding the old CHECKs then fails. State both.

Answer on the sequences:
- Agree: a separate reviewed line after the apply, with readback, revoking anon, authenticated and service_role from both sequences. The apply script stays "the pinned file only".
- Nothing needs USAGE for inserts. step_id is `generated always as identity`, and an identity default is evaluated as NextValueExpr, which calls nextval_internal without a permission check. So the writer inserts with no sequence grant.
- Only explicit nextval, currval or setval calls need sequence privileges. No role in the design calls them; check the Broker code for setval or nextval before the revoke.
- Default privileges come from the role that CREATES the object (here the db query identity). ALTER TABLE OWNER moves the identity sequence's owner, but not the ACL entries granted by default privileges.
VERDICT (draft pins): PASS on the shape, CHANGES on C1 before the regenerated line. L1 and L2 to fold in at the same time.

## v2 (written 2026-11-03 02:57Z): migration_apply_xprov_v2.sh 338322f5 (PR 320 file plus the sequence-revoke migration, one transaction; stand-in pins)
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-xprov2-council-20261103 (supersedes v1). Snapshot: work/xprov2/snap; the sha matches SHA256SUMS-xprov-v2. Diff against my v1 snapshot: 161 lines.
- Pins: T2/F2/S2 are stand-ins (the revoke migration does not exist yet), COMMIT 7daed578, 91 files. The mail says PR 320 is not merged, but it MERGED at 02:30:23Z as bdbbea0c; the regeneration must use the real merge(s).
- Two files in one DO (f1, f2), both rows in CLI shape (37 and 1, pinned), early checks per file, pending must be exactly the two. Good.
- The Threads sequence is excluded from FP_REL and FP_COL and read on its own:
  - S-1: both sequences owned by publishing_owner;
  - S-2: no privilege for public or any of the six forbidden roles;
  - S-3: the other entries equal the saved "kept" set, so the writer's entry is unchanged.
  The undo re-grants the saved dropped privileges on the Threads sequence and deletes both rows. Good.
Findings:
C1 (MUST, from v1, still open) Calibrate the schema ACL pre-state: the owner has USAGE and not CREATE on public, and the writer has no CREATE on private. Without it, U-2 fails after the apply.
C2 (MUST, new) `qlist "$(seqdrop $SEQ1)" > "$TMP/seq1drop" 2> /dev/null` has its status unchecked.
  - If that read fails, seq1drop is empty, the undo holds 0 re-grants, and the build check (re-grant count = saved drop count) passes as 0 = 0. The undo would silently not restore the Threads sequence grants that the revoke removes.
  - Fix: check the qlist status and refuse with "Nothing was changed". Also require the number of drop lines to equal seqforbidden(SEQ1) read in the same step.
L1 and L2 (from v1, still open): the $zcf$ check on the saved definitions; the undo is also invalid once any row has provider 'x'.
LOW: the re-grant does not keep a grant option (is_grantable). State it, or read it into the saved line.
VERDICT v2: CHANGES (C1, C2). v3 = v2 plus C1, C2, L1, L2; then the pin diff read at the real merges.

## v3 (written 2026-11-03 03:02Z): migration_apply_xprov_v3.sh 66fe5fe3 (real revoke file, draft PR 321 pin 9633a3e1)
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-xprov3-council-20261103. Snapshot: work/xprov3/snap; the sha matches. Diff against my v2 snapshot: pins, header, the 2-statement split pin, C1, L1, L2. Nothing else.
- The revoke migration 20261103030000_publishing_sequence_revoke.sql read from PR 321 at 9633a3e1: sha256 145a4ab4 = S2. Two `revoke all on sequence ... from public, anon, authenticated, service_role, zeoconnect_web, zeoconnect_web_definer, zeoconnect_broker`, matching S-2's list. PR 321 is a draft and has since moved to 89fb0546, so the pins are regenerated at its merge. PR 321 itself needs its own Council read (every zeoconnect PR).
- C1 CLOSED: calibration requires has_schema_privilege owner/public USAGE true, owner/public CREATE false, writer/private CREATE false; both refusal cases were tested on scratch.
- L1 CLOSED: a $zcf$ in the saved definitions refuses.
- L2 CLOSED: the UNDO header and ledger line name both invalidating conditions.
- C2 OPEN: line 518 `qlist "$(seqdrop $SEQ1)" > "$TMP/seq1drop" 2> /dev/null` still has its status unchecked. A failed read gives an undo with no Threads re-grants, and the build check passes as 0 = 0.
VERDICT v3: CHANGES on C2 only (a one-line fix plus a count check). v4 is a diff read, together with the pins at PR 321's merge.

## v4 (written 2026-11-03 03:05Z): migration_apply_xprov_v4.sh c769db12
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-xprov4-council-20261103. Snapshot: work/xprov4/snap; the sha matches. Diff against my v3 snapshot: header, STEP M29, seqdrop gains is_grantable, the undo re-grant adds WITH GRANT OPTION when it was held, and lines 521-523. Nothing else.
- C2 CLOSED: the seqdrop qlist status is checked; seqforbidden(SEQ1) is read in the same step and must equal the drop-line count; either failure refuses with "Nothing was changed".
- Low (grant option) CLOSED. PUBLIC can never hold a grant option, so the PUBLIC re-grant never gets WITH GRANT OPTION.
- LOW (new, cosmetic): those three new refusals do not `rm -f "$OLDDEF"` as the neighbouring ones do, so a partial prior-state file can stay behind. No ledger line has been written at that point, so nothing refers to it.
VERDICT v4: PASS on the script with draft pins. Before filing: regenerate at PR 321's merge (commit, manifest, S2, and the 2-statement split sha if the file changes), and send me the pin diff. PR 321 needs its own Council read first. Order: runner2 v8 applied (Do 149), then this line.

## v5 at the PR 321 merge (written 2026-11-03 04:03Z): apply e5627666, clear db1162bc, wrapper 49633c87
PR 321 merged as d45ef1613e8c894978da52c509bd8cbbaf9d28a6. The supabase/migrations git tree at d45ef161 is fde3e9fa with 91 .sql files, IDENTICAL to the tree at 9633a3e1 (the commit v4 pinned), so the manifest 2bddc645, S1 and S2 all carry unchanged.
- apply v5 vs v4: only COMMIT, the checkout name and the header's pinned commit.
- consumer_clear_xprov_v1 vs clear_runner2_v1 (PASS): only the header, T1/T2 = 20261102210000/20261103030000, COMMIT and REPO.
- xprov_apply_and_clear_v1 vs runner2 wrapper v8 (PASS): only names, APPLY/CLEAR and their shas (e5627666 / db1162bc), the commit in rp_hint, the RESULT words and the checkout. The line pins 49633c87.
The author's live read-only --check of the clear script: the head release lists exactly these 91 migrations, with one hold open (0.1.136's). Accepted as reported.
VERDICT: PASS. The XPROV line = wrapper 49633c87 (apply e5627666, clear db1162bc). The restore script for this apply follows separately and needs its own read before the line is filed.

## restore_xprov_v1 (written 2026-11-03 04:08Z): d77fc963
Ask: msg-zeoconnect-ops-msg-zeoconnect-ops-restore-xprov-council-20261103. Snapshot: work/xprovrestore (sha matches). Read in full (312 lines), against my PASSed restore_runner2_v3 and the xprov v4/v5 apply's undo builder.
- Pins: COMMIT d45ef161, 91 files, manifest 2bddc645 (as the apply), CLI 2.116.0, the identity is super or BYPASSRLS, PG 17.
- Preconditions (all before any change):
  - recovery point and UNDO-SQL lines for this commit, with sha256 matching; the saved file holds 2 defs, 2 CHECKs, the policy, the digest lines, the schema ACLs, seq1 kept and 7 fingerprints, and no $zcf$;
  - an open consumer migrations hold, and the current deployed release (by the newest receipt) below MINSEQ 136, the release with PR 320's WEB code;
  - both versions applied, every new object present, the provider lists at 2/2/2/1/1/1/2/2/2;
  - ZERO rows in publishing_thread_steps; ZERO provider-x rows in sealed_intakes, provider_pins and connections (my v1 L2); no transaction open more than 120 s.
- The undo file is checked for shape: one DO, 2 replays, the policy, 2 add constraints, both version rows. The nested-dollar no-op with the lock_timeout readback runs first. Then ONE statement. On failure the redacted log is kept and the versions are re-read after 20 s.
- Readback Q-1 to Q-12: versions gone; objects gone; lists back to 2/2/0/1/1/0/2/2/0; both functions cmp-equal to the saved pg_get_functiondef and their signature/ACL equal; policy, CHECKs, digest grants/body/owner equal; seq1 privileges = kept plus re-granted (role/priv); both schema ACLs equal; 7 fingerprints equal.
LOW L1 (also in restore_runner2_v3, which I passed without seeing it): PUSHED_NOTE is never set after the restore statement succeeds, so a Q-1 to Q-11 failure says "Tell the Architect" without saying the restore WAS applied (only Q-12 says so). Set PUSHED_NOTE right after RRC=0.
LOW L2: Q-10 compares role/privilege only, so a lost grant option on the re-granted Threads sequence privileges would not show. Compare with is_grantable as seqdrop saves it.
VERDICT: PASS (restore_xprov_v1 d77fc963). L1 and L2 can go into a v2 at leisure; neither blocks the apply line.

## restore lows (written 2026-11-03 04:14Z): restore_xprov_v2 7f029efd, restore_runner2_v4 350495ac
Diff read (work/restorelows/snap; the shas match; the v3 copy in the folder is byte-equal to my v3 snapshot).
- xprov v2 vs v1: L1, PUSHED_NOTE is set right after the failure block, so it is reached only when the restore statement returned 0. L2: after the existing Q-10, every saved "seq1 drop" triple (role/privilege/is_grantable) must be in the live ACL (comm -23); a failed read leaves gnow empty and fails closed. Both CLOSED.
- runner2 v4 vs v3: only the header and the same PUSHED_NOTE line after the failure block. L1 CLOSED (it cannot run against today's production; that is fine).
VERDICT: PASS for restore_xprov_v2 (7f029efd) and restore_runner2_v4 (350495ac). They replace d77fc963 and fdba182d.
