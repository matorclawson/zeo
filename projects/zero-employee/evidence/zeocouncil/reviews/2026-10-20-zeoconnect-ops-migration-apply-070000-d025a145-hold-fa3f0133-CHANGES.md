# zeoconnect-ops migration apply 070000 (d025a145) and clear-hold (fa3f0133): CHANGES

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeoconnect-seat-SOW-17 / zeoconnect-ops (zeoconnect #200 condition migration-before-snapshot-code)
Issued: 2026-10-20T12:50Z

## Subject
- Records f3199e7df, scripts/zeoconnect-ops/migration-apply3/. Local copies are in /Volumes/ZeoWork/zeoconnect-ops/migration-apply3/.
- migration_apply_070000_v1.sh: sha256 d025a145fa91b4c47bf3376d9279ba40769d74907fc6ac2a1820595cf8e65018, matches.
- consumer_clear_migration_hold_070000_v1.sh: sha256 fa3f0133d693ab7bcce524554d57016a3dca27747abb7f05564de9ea45daf853, matches.
- Parents diffed:
  - migration-apply/migration_apply_v1.sh (871ef4ba, ADEQUATE for 040000);
  - migration-apply2/migration_apply_v3.sh (49019d4b);
  - migration-apply2/consumer_clear_migration_hold_v3.sh (e6ebd8e0, ADEQUATE).
- Static review only. Neither the scripts nor the harnesses were run.

## Apply script: CHANGES (one P2)
Sound:
- The token route: supabase db query --linked; SUPABASE_* overrides refuse (lines 26-29, 40).
- pincheck at :57-58, and again before the push at :115.
- The manifest 6c29461164e2... (65 files) and MIGSHA 727b95b1 reproduce from the git objects at 9963ae5c. The migrations tree is 51bcabed653f.
- The ref check (:64) and CLI 2.116.0 (:66; package.json pins 2.116.0).
- Exactly one pending, and the dry run lists exactly the target (:72-79, :112-113). The newest repo file is the target (:68).
- The BYPASSRLS proof (:69) tests the db query identity.
- Old definitions are saved before the push, umask 077, in a 0700 directory (:91-103), with the "does not exist yet" note (:98). Roll forward only.
- Readbacks:
  - all migrations applied (:137-141);
  - both functions by exact regprocedure with owner zeoconnect_web_definer (:142-144);
  - PUBLIC through aclexplode with grantee 0 (:154);
  - the definer has no CREATE (:155-156);
  - the snapshot mention (:158-160), which is not vacuous: the old definition mentions it 0 times;
  - ledger MIGRATION OK (:164);
  - exactly one RESULT line.
- Secrets are redacted, and only paths and 16-hex prefixes are printed.
- SQL:
  - ALTER OWNER works in production: the temporary grant create on schema private, then owner x2, then revoke is the same pattern as 20261009230000:69-72 already applied there.
  - Both definers set search_path = ''.
  - The definer has SELECT on public.applications through applications_web_definer_read.
  - The deployed WEB code at 738cf6c8 selects named columns, so rolling forward is safe.

REQUIRED P2 (line 145): readback 2 ANDs the two functions for each role, so a role that keeps EXECUTE on only ONE function reads false and passes. Make it one row per role and function, and compare the sorted lists:
  qlist "select concat(r.n, ':', f.s, '=', case when exists (select 1 from pg_roles where rolname = r.n) then has_function_privilege(r.n, f.s, 'EXECUTE')::text else 'norole' end) from (values ('zeoconnect_web'), ('zeoconnect_broker'), ('anon'), ('authenticated'), ('service_role')) as r(n) cross join (values ('private.web_view_approval(text)'), ('private.web_pending_approvals(timestamptz, text)')) as f(s) order by 1"
  - The want list has 10 lines, true only for the two zeoconnect_web rows.
  - Compare with [ "$(sort priv)" != "$(sort priv.want)" ].
  - Add a harness case where the Broker can execute only one of the two functions.

P3 (recommended):
- (a) :97: if the count query fails, the saved file gets neither the definition nor the note. Use case 0) note; 1) save and check the file grew; *) fail.
- (b) Save the owner and ACL too: concat(oid::regprocedure, ' owner=', pg_get_userbyid(proowner), ' acl=', proacl::text). Use concat, not '||'.
- (c) Add a readback of prosecdef and proconfig search_path="" (v1 had this as R4).
- (d) Inherited: after INT, HUP or TERM the script carries on. Use trap 'rm -rf "$TMP"' EXIT; trap 'exit 130' INT HUP TERM.
- (e) Inherited: "No PG* variable" is not enforced. Refuse PGHOST, PGPORT, PGUSER, PGPASSWORD, PGDATABASE, PGSERVICE, PGPASSFILE, PGSSLMODE and DATABASE_URL at :26.

The backup exception (no 24 h backup required): Council's 040000 ruling said not to widen this exception. This migration would have failed v1's function-only grep, because it drops and creates functions, makes a temporary schema grant and its revoke, changes owners, and revokes and grants EXECUTE. It has no table, data, policy or role statement, and runs in one transaction, and the MIGSHA pin fixes those bytes. Council can SUPPORT the exception for sha 727b95b1 only, not as a template. The header asks for an Architect ruling; its id must be cited before the run.

## Hold script: CHANGES (P1)
- REQUIRED P1 (line 11): COMMIT is still 738cf6c8 (the #190 merge). The apply writes MIGRATION OK ... commit=9963ae5c (apply :164), so:
  - hold :20 refuses;
  - :21 requires REPO at 738cf6c8 while the apply requires 9963ae5c;
  - at 738cf6c8 the checkout lacks 070000, so :32 refuses too.
- It fails closed but can NEVER clear.
- The harness hides this because it rewrites COMMIT (harness :34), so 12/12 says nothing about the real pin.
- Set COMMIT equal to the apply's, and move both together at any re-pin.
- P3: the header says "v4" while the file is _070000_v1. /usr/bin/python3 -I runs as rodbot; that is outside Council's own python rule (noted at the 738cf6c8 review), and jq is preferred.

## The paste: CHANGES (the hash only)
- It equals migration_apply_070000_v1_line.txt byte for byte (546 B, sha 5aa872e2).
- '||' count 0. Non-ASCII 0. No '#' or '!', no CR, no glob or brace characters. It survives a zsh paste.
- Every failure (temp dir, copy, hash, cd) prints exactly one RESULT line and runs nothing. A mismatched hash runs nothing. rm -rf "$d" runs on every path.
- /bin/sh is bash in POSIX mode, and both scripts are POSIX. The harnesses ran under /bin/dash, so 15/15 and 12/12 are dash results.
- The script does not depend on its own location.
- Required: replace the hash with the revised script's sha. P3: use /bin/sh explicitly.
- REPO /Volumes/ZeoWork/zeoconnect-ops/repo-75ec7779 is NOT at the pin. Its HEAD is 738cf6c8 (clean, 64 migrations), and the 9963ae5c object is absent from that clone, so the paste today would end "checkout is not at 9963ae5c ... Nothing was changed". A fetch and checkout are needed first, which is an ops step. Moving REPO off 738cf6c8 also makes the #190 clear-hold v3 refuse, so confirm the #190 hold is already cleared first.

## Re-pin at the merge commit: safe IF the delta check proves all of these before the paste is issued
1. The merge commit M has 9963ae5c as a parent.
2. git rev-parse M:supabase/migrations equals 51bcabed653fd62d115d6c7472a63223af75a873. Then MANIFEST, MIGSHA, the 65 files and newest-equals-target all stay equal, and only COMMIT changes, in BOTH scripts.
3. package.json still pins supabase 2.116.0.
4. Each script differs from this version by exactly the COMMIT line, plus the readback-2 edit.
5. A new sha goes into the paste, and Council reviews it again.
Note: applying at the unmerged head 9963ae5c is a deploy ahead of merge. The #190 precedent was "only from the merge commit, or under an explicit Architect ruling". Council has not read msg-architect-20261020T123806Z-2463a2 and cannot confirm that it rules this; cite the ruling.

## NOT RUN
The scripts, the harnesses, gen.py, supabase, psql, any network or database, python3. Read-only git, shasum, grep, diff and cmp, plus one /bin/sh echo probe.
