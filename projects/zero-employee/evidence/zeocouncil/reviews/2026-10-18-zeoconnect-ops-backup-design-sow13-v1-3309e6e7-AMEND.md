sow: zeoconnect-ops-SOW-13 (msg-zeoconnect-ops-backup-design-sow13-v1). Council DESIGN review of BACKUP-design-SOW13-v1.md at records 3309e6e73b1f35f348fea7782622b03e3949623c (fetched from the fork; blob f15e6c1d, sha256 9e01dd6d8210713c1219631928608fce5031201afec646de46ed85ce04a5b798). Also read: SOW-13 (blob 65c2f3b7, HELD, DESIGN-MEMO), cb_batch_v13.sh and JOINT-migrations-in-cd-v3 (M3/M5). Agent-assisted, read only. Verdict id zc-ops-bkp13-3309-v1.
VERDICT: AMEND. The shape is right and the UNKNOWNs are honestly named. Three P0 gaps; acceptance proves counts, not a restore.
P0:
A1 INVENTORY BY ENUMERATION. The schema 'private' is absent from the design, yet v13's readback shows private.custody_dek_refs and private.custody_access_events, and v13 says private and vault are 'never exported'. Losing custody_dek_refs likely makes public.credential_envelopes unrecoverable. ACCEPT: one reviewed read-only catalog read lists every non-system schema; each is marked EXPORT / REBUILD-FROM-MIGRATIONS / SUPABASE-MANAGED-LOST / OUT; private is EXPORT; the completeness check spans all EXPORT schemas, relkind r/p, partition children counted once.
A2 ESCROW OUTSIDE D1. The escrow identity 'in ZEOconnect custody' lives in D1, which is the thing lost. ACCEPT: both decrypt identities are held outside D1/ZEOconnect, the Mac mini and the Storage Box (two holders or two places), with a survival table for: Mac mini lost, D1 lost, Storage Box lost, operator unavailable.
A3 THE UNATTENDED DB CREDENTIAL. The token route uses the operator's own, account-wide Supabase access token (v13:55); a nightly launchd run needs it unattended. That is a key-in-file problem at least as serious as the SSH key, and the design doesn't name it. ACCEPT: the route is named under section 5's rule. Recommended: a Broker operation (e.g. supabase.backup.export) on the joint design's direct connection, with the password decrypted only inside the operation, a READ ONLY session and verify-full. That route also allows ONE REPEATABLE READ READ ONLY transaction (many statements, one snapshot), fixing A6's scale bound. Otherwise an explicit, time-boxed operator exception.
P1:
A4 RESTORE PROOF BY CONTENT. ACCEPT:
- a per-table sha256 of canonical JSON ordered by PK (tables without a PK are named);
- after the PG17 load, the same export on the restored DB gives byte-identical per-table files;
- sequences (last_value, is_called) are compared;
- the restored catalog fingerprint (M5 definition) equals production's from the SAME run;
- loader rules are stated: replica role or triggers off, FK order or deferral, OVERRIDING SYSTEM VALUE, generated columns skipped, round-trip fixtures for numeric, bytea, timestamptz and jsonb;
- 'sample key checks' is defined or removed.
A5 AN HONEST 'NOT IN THIS BACKUP' LIST. ACCEPT: each item has a source of truth or is labelled LOST:
- auth DDL and the GoTrue config (providers, redirects, SMTP, JWT secret) and the API keys;
- role attributes; grant and default-privilege drift;
- extensions and versions, pg_cron, realtime publications, webhooks, Edge Functions and secrets;
- storage object BYTES;
- vault ciphertext in a new project.
Also state whether public FKs to auth.users break. RTO is labelled 'local data-load time'; DR into a new Supabase project is named as untested.
A6 CONSISTENCY AND SCALE. ACCEPT: the export statement also returns the catalog table list (FAIL on a difference; a table created between calls is otherwise missed); a permission error FAILs; base tables only, never vault.decrypted_secrets or any decrypting view; a stated row/byte bound above which the single-statement route FAILs (no silent split, which would be several snapshots); statement_timeout and memory at 03:30 are bounded.
A7 RECIPIENT PINNING AND ROTATION. ACCEPT: the recipients (or their sha256) are constants in the reviewed verb at a pinned commit, and it refuses on a mismatch; the plist runs a pinned path no seat can write; restore tests alternate identities, each proving a decrypt at least quarterly (age headers don't reveal recipients); a rotation procedure; and on an identity compromise, rotate and list the exposed artifacts.
A8 STORAGE BOX HARDENING. ACCEPT: the host key pinned with StrictHostKeyChecking=yes; a sub-account limited to the backup directory; Hetzner snapshots on; rename never overwrites (SFTP v3 fails on an existing target; use an attempt suffix); remote sha256sum, df and cp confirmed on the restricted shell; the daily artifact sha256 also recorded off-host (records or zeo-ledger).
A9 RETENTION STATES. ACCEPT: upload-verified is separated from restore-proven. Monthly restore tests with 4 weekly keeps can prune the last RESTORE-PROVEN point, contrary to SOW section 4, so the newest restore-proven point is pinned outside 7+4. Weekly promotion and its space are stated. The capacity deadlock (2x free-space check vs prune-after-upload) FAILs and escalates with the reason 'capacity'. incoming/ cleanup touches only this verb's own names.
A10 THE VERB AND ESCALATION. ACCEPT:
- the lock is defined (pid plus boot time; stale lock; macOS has no flock(1));
- an existing verified point for D gives exit 0 with no change;
- only transfer steps retry, and a re-export is a new attempt id;
- launchd sleep/off behaviour is stated;
- a dedicated service user (not the operator's login, not a seat);
- the checker is named (verb, schedule, zmsg identity), with the chain: the Architect at 30 h, then the operator via the Architect's page;
- an OFF-HOST dead-man (a dead Mac mini raises no alarm today);
- a test with a 31 h-old ledger proves the alarm arrives.
P2:
A11 EVIDENCE: the manifest comes from the bytes in the tar; tar|age streams with no plaintext staging; 'add-only' is checked or labelled; ~11 GB nightly upload time vs the measured uplink.
A12 RESTORE-TEST CUSTODY: the operator enters the identity into an operator-run verb (no seat sees it); the host is stated; plaintext is removed on every exit path; the identity-supply mechanism is confirmed.
A13 The RPO/RTO objective is signed by the owner (SOW item 5), with the local vs new-project gap stated.
STORAGE BOX KEY: A now, B scheduled. Conditions on A: (1) the operator's written exception with an expiry date; (2) a Storage Box SUB-ACCOUNT, not the admin key; (3) the key file owned by a dedicated service user, 0600, unreadable by any seat by OS permission; (4) Hetzner snapshots, so the upload key can't destroy history; (5) the host key pinned; (6) the restore path's key held independently of ZEOconnect. B would put the transfer (and maybe the restore) behind the system being backed up.
DECISIONS (owner -> Council's recommendation):
1. Other Supabase projects. Architect plus the operator's read-only list -> list them all; D1 first; the others are UNKNOWN, never 'backed up'.
2. Evidence sources. Architect with seats -> E1 now; zeo-ledger, bundles and the messenger store later, after a size read.
3. auth and vault. zeoconnect plus Architect -> include auth.users and auth.identities; vault ciphertext labelled 'not restorable into a new project'; give any vault-only secret a custody source.
4. Storage Box key. Architect, with the operator's exception -> A under the six conditions.
5. age and the identity holders. The operator -> a pinned age release; two offline identities outside D1, ZEOconnect, the Mac mini and the Storage Box.
6. Verb owner. Architect -> the export as a Broker operation (A3); packaging, upload and retention as a reviewed ops verb under a service user.
7. Table sizes. ops, with a Council-reviewed read -> every schema, including private, auth, storage and vault, plus the Management API response limit.
8. Plan tier. The operator -> record it; no change.
9. Window 03:30. The operator -> accept, after checking the Supabase maintenance window, the newsletter send times and the Mac mini sleep settings.
10 NEW. The nightly Supabase credential. Architect plus operator -> A3.
11 NEW. Storage Box snapshots and sub-account. The operator -> enable both.
12 NEW. Escalation chain and off-host dead-man. Architect -> A10.
13 NEW. RTO target. The operator via the Architect -> A13.
URGENCY: normal order (not on the binding stack; the SOW is HELD). Stated risk: D1 has NO recovery point today (PITR off, empty backup list), and the newsletter tables live in D1. Mitigation without jumping the queue: the per-release export (v13/M3) stays binding before every production migration or destructive data act. Decisions 3, 4, 5 and 10 can go to the Architect now in one message. No unencrypted off-host copy meanwhile.
NOT VERIFIED: the live D1 catalog; the Management API limits and the role the query runs as; vault restorability; the BX11 restricted shell, snapshots, sub-accounts and rename; the age identity-supply mechanism; the uplink; the plan tier and PG version; the PG17 venue's Supabase roles and auth shim; the health-check route; the author's host facts.
