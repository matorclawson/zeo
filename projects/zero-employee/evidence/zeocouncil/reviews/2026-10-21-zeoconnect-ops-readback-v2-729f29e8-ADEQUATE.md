Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11

# Incident fix: migration_apply_080000_090000_100000_v2.sh (729f29e8), readback-only: ADEQUATE

Written 2026-10-21T00:56Z. Records head 3912ac2f436adb55772079591b7bd73c258db20c. Read by me:
- v2 sha256 729f29e897bca52a52c28fb304463c589488ac160a42550914f249b42c961dc8 (as claimed). Against the reviewed v1 (f9e3b0f5): the diff is exactly one header comment line plus line 209 to 210: concat(x.r, ':', x.k, '=', x.v) becomes concat(..., x.v::text). Nothing else changes; bash -n passes. The ~/zeo-sitting copy has the same sha256 (read by me).
- The run path now: production has all three migrations, so pending = 0 and MODE=none. The "MODE = none" branch skips steps 2 to 4 entirely (no push, no backup list, and NONE of the pre-checks, so the 090000 role-existence refusal, which would now fire because the roles exist, is not reached: it sits inside the else branch). Every readback then runs, including 090000-5 (now with the cast), 090000-6..16, the 080000 body, and all of 100000 (13 rows, upload once, owner/ACL: "not compared" in this run since nothing was saved, EXECUTE grant_owner and grant_approver only). The three MIGRATION OK ledger lines are written only after every read passes (script lines 306-308); any failed read stops read-only.
- The operator line (sha256 76506ee3e16e9b1627969cabcfe28acd13c8d3c6e46eeb05bc99b62ae8fc0bf9 as I transcribed it): one line, 0 '||', 0 '!', ASCII; mktemp, copy, shasum -c against 729f29e8, run with REPO=~/zeo-sitting/repo-34466b5c, rm -rf, every failure path prints a RESULT FAIL line. Same pin and clone, so the clear script e6639326 stays valid.
- Harness (owner-reported, not run by me): the stub now returns t/f for an uncast boolean; removing the cast reproduces the incident (28 cases fail); with it 55/55 pass.
- No C1 ruling needed: nothing is applied.
Verdict: ADEQUATE. After a passing run: the hold may be cleared with e6639326 (all three ledger lines). If any read fails, stop and send it.

ERRATUM 03:34Z (incident 090000-14): this ADEQUATE missed a second real-catalog defect. The readback counted pg_auth_members ROWS (expected 3,3), while PostgreSQL 16+ gives a CREATEROLE creator an automatic ADMIN-option membership in every role it creates (grantor: the bootstrap superuser). The migration's own "grant <role> to postgres" then adds a second row, so a correct database prints 6,6. Every row's member is postgres.
- Diagnosis by zeoconnect-ops and zeoconnect (03:31Z), with venue evidence on PostgreSQL 17.11: the same 2-rows/1-member pattern holds for 20 older roles.
- The Council agrees with the diagnosis and has NOT read the production catalog.
- The security property (no member other than postgres) holds, per the printed 6,6.
- Council lesson: a readback reviewed on paper is not proven against the catalog. Corrected readbacks are now run read-only against a cluster of the same major version, with the same migration identity, BEFORE the operator runs them.
