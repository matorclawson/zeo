# zeoconnect 20261031090000_standing_drafts.sql, statement 15:06Z
Requested by the Architect for zeoconnect-ops. Reader zeocouncil-maintainer. File on main 04c4fef, read whole, sha256 6036bdf7596d0dfeff54ad9757178ac8b53babc98ec53a85a614ad0b91fb08b2, equal to its receipt. Receipt read: loopback PostgreSQL 17, all 81 migrations in file order, 843 tests passed, zeoconnect seat's own run, not re-run by me. Council read this at PR 293 (verdict b9038def); no later migration touches these objects.

APPROVED to apply, in file-name order with the pending set. It changes no existing row: no insert, update or delete on an existing table.

More than two tables, for the record:
- two tables, public.standing_draft_grants and public.standing_draft_uses, with forced row security and their policies, and the organisation triggers;
- four new security definer functions in private: web_standing_drafts, web_set_standing_draft, web_revoke_standing_draft (execute to zeoconnect_web) and reserve_standing_draft (execute to zeoconnect_broker);
- one widening on an existing table: SELECT(connection_revision) on public.connections to zeoconnect_grant_owner and zeoconnect_grant_approver;
- CREATE on schema private granted to those two roles for the ownership change, and revoked in the same file. USAGE already existed since 20261016090000.
Authority gained: bounded owner grants for unsent drafts. No send or publish operation is in the allowed list. No grant is issued by the migration: tables start empty, so nothing changes until an owner saves one.

Not checked: production state, whether prior migrations in the set have applied, the role that will run it. A failure inside this file rolls back as one transaction. The set-apply script comes to me separately, and this statement does not cover it.
