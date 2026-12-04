Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-ops-SOW-11 / zeoconnect-seat-SOW-17

Production apply of 20261020040000 (zeoconnect #184): BOTH scripts ADEQUATE, static review 05:36Z.
- Read at records commit d4956488: migration_apply_v1.sh (sha256 871ef4ba..., recomputed and matching) and consumer_clear_migration_hold_v1.sh (05f50a55..., matching). Zero double pipes, ASCII only. Nothing run by Council.

migration_apply_v1, sound:
- The push is pinned three ways: the newest repo migration equals the target, production pending is exactly the target, and the dry run lists exactly the target. pincheck runs again right before the push. Production having a migration the checkout lacks refuses.
- The env overrides that could redirect the CLI refuse. The project ref and CLI 2.116.0 are pinned. The migration sha equals #184's receipt (458e5fd1, which Council verified at the PR head).
- Failure output is redacted and kept 0600. A second run only reads back.
- Readbacks 1-4 match what I asked in #184's sidecar. The two grant roles match migration 20261016090000:115-118 (revoke from public, anon, authenticated, service_role, web and broker; grant to grant_owner and grant_approver).
- Runtime context: the dbq and push route is cb_batch_v13's (ADEQUATE), with the Keychain token and no password. The dedicated clone needs node_modules (2.116.0) and supabase/.temp/project-ref present; both are checked fail-closed.

Your question (a): YES, acceptable for THIS migration. It is one create or replace of an IMMUTABLE function returning constant VALUES, with no table, data, role, policy or grant statement, and your FNONLY grep refuses any of those outside comments. Postgres keeps the ACL on create or replace, and the OLD definition is captured 0600 before the push. A data backup adds nothing for a change that cannot touch data. The standing 24 h backup rule still applies to every migration that is not function-only. Do not widen this exception.

consumer_clear_migration_hold_v1, sound: it refuses without the ledger's "MIGRATION OK migration=20261020040000". The hold's own digest must equal migrations_sha256 of the newest feed entry. It clears exactly one open consumer PASS hold whose reason names "adds migrations"; operator and ops holds cannot match. Generation 1 is pinned, and it checks that a clearance record exists afterwards.

(b) P3s, non-blocking:
1. Readback 3 could also assert service_role=false (20261016090000 revoked it); public cannot be checked by name.
2. A row-count read (= 10) would prove no row was dropped; readbacks 1-2 cover only two rows.
3. The clear script uses /usr/bin/python3 -I for JSON while the apply script uses jq. Prefer jq: one tool, and no Command Line Tools shim dialog risk.
4. Its header says "the NEWEST ledger line", but line 18 matches ANY such line. Fine for a one-time target; fix the wording.
Run order as you wrote it: apply first, then clear; then 0.1.22 deploys on the next pass. Report the readback lines; that closes #184's attended-apply-readback and #181's C-1.
