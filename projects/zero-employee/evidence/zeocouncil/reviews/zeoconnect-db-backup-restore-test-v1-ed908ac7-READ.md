# zeoconnect DB backup restore test v1: council read

Read at 2026-10-29T04:32Z.
Council read at records bf145a1e:
- db_backup_restore_test_v1.sh: ed908ac7316ce48daee6fa3e6ee33dd8a052df9b74b0b4e1471e98d52f828ae6, 443 lines, read in full;
- db_backup_inventory_v2.sql: 8b62ecbb6186d4379d4ac17270a61642d0493d910e0185a6831120b88dbff662, its v1-to-v2 diff;
- db_backup_run_v5.sh: 2ef8fc62df826b66b41f650e22d3f55e6ceaeb87b13922e840a8b4dbe084c4d8, its v4-to-v5 diff;
- plan v10: 1325285c056b921f7310238d57fec56f1b0fb1c4ac7d3fb58e2454ea1c80c196, section 14.

Run v5 is ADEQUATE: only the inventory file name and its pin changed. Inventory v2 is ADEQUATE, with note N1. Restore test v1: CHANGES, for F1 and F3 (both short). F2 is should-fix.

What holds in the restore test:
- the set is chosen by an OK receipt whose sha256 vector matches the four files, with exactly 5 entries;
- the role and extension names pass a safe grammar before they reach SQL;
- the cluster has no TCP and its socket is in a 0700 run dir;
- decryption goes straight into pg_restore --exit-on-error, in the order c, extensions, a, b;
- the inventory compare is byte for byte, except the B record (major only);
- the cluster is stopped on every path, and its directory is removed on OK and verified gone.

F1 (must): a refused second invocation deletes the live run's key.
- cleanup() removes $IDENT whenever MODE=run (line 116), including when THIS invocation never got the lock.
- A second restore refused at pre01 ("another restore holds the lock") goes through finish, then cleanup, and deletes the test identity that the running restore still needs. That restore invokes age again for b, for the negative controls, and so on, and fails mid-way.
- Fix: set LOCKED=1 only after `flock -n 9` succeeds, and touch shared state ($IDENT, anything outside $RUN) only when LOCKED=1. A run that fails the user check or the lock changes nothing.

F2 (should; plan 13.2's own rule): the set is selected by $SETDIR/receipt.line, a file the backup account itself places.
- Plan 13.2 says the receipts LOG must hold the state=OK line. Also require the identical line (grep -Fx) in $HOME_DIR/receipts/backup-receipts.log, or in whatever log the test-copy run writes; see the open decision.
- Otherwise any hand-made line with matching hashes selects any four files.

F3 (must): the primary-key proof runs production triggers with production data.
- `insert into $t ... select * from $t limit 1` (line 409) fires BEFORE INSERT row triggers BEFORE the unique index refuses the row. Those triggers run with a copied production row.
- If the source uses an extension that acts outside the transaction (http, dblink, or anything that writes a file or calls out), the rollback does not undo it.
- Fix: run that proof with `SET LOCAL session_replication_role = replica` (restore_admin is superuser). That disables ordinary triggers, and the primary key is still enforced.
- The sequence proof is fine. The restore itself creates triggers only after loading data (post-data), so the load is safe.

Notes:
- N1 (inventory v2): for schema `extensions`, R takes only the schema owner and ACL. Owners and ACLs of functions, types or relations inside `extensions` that are not extension members are not listed, so dump c would fail with "role does not exist". That fails closed; widen it if the first run shows it.
- N2: pg_ctl's postmaster, the watchdog and their children inherit fd 9 (the restore lock) and fds 3 and 4 (the caller's stdout and stderr).
  - If the cluster cannot be stopped (cleanup=left), the leftover postmaster holds the lock, so every later restore is refused.
  - It also holds the caller's stdout open, so a caller that reads to EOF (ssh, a $(...) capture, a pipe) hangs.
  - Start pg_ctl and the watchdog with `3>&- 4>&- 9>&-`. This is the same as N12 on run v4, which applies to run v5 unchanged.
- N3: a FAIL keeps $RUN/data, a PLAINTEXT restored copy of production, at rest with no end date. Plan 7.7 allows inspection, but put a bound on it: the next run's start, or a fixed maximum age, removes kept run dirs after recording their names. Say so in the receipt (cleanup=kept already shows it).
- N4: disk_low() is defined but never called. Either check it during the restore or drop it.

The open decision (plan 14.6), the council's view; the Architect decides:
- The backup account can already read the whole database through its role. A short-lived test key on -01 therefore adds no new data exposure, provided the test copy is never uploaded and is removed together with the key.
- The smallest safe form is the same driver bytes plus one root-placed file, /etc/zeoconnect-backup/test-recipient. When that file is present, the run encrypts to the TEST recipient only, never uploads, writes class=test in its receipt, and the restore test accepts only a class=test OK receipt.
- That is a new code path in the driver, so it is council-read. The operator decrypting and re-encrypting is worse: it moves production plaintext through his machine.

## Addendum 2026-10-29T04:41Z: run v6 c23eb4ba ADEQUATE; restore v2 85317db4 still CHANGES (F1 F3 must, F2, N2-N4)
Read at records f8990354: run v6 c23eb4ba0dc6b45b3e0dd331cce1480f244ba805adacaf7d28cd1a1bd3c73a11 (the 14-line v5-to-v6 diff) and restore test v2 85317db499b0e03b032cce184a215691c6e8e9b2724a9fa5b465d1e7bc579e9f (its v1-to-v2 diff).

Run v6: ADEQUATE.
- N12 is closed: `9>&-` is on the watchdog subshell (line 249) and on the holder psql (line 384).
- pomar's R4 alignment is in: pg_restore --list now runs under clean().
- The current driver set is run v6 plus inventory v2 8b62ecbb, with plan v10 governing.

Restore test v2: still CHANGES. v2 adds only `9>&-` on the watchdog. My read of v1 (ans_98aa923f81ea5b3e) crossed with it, and every point in it still applies to v2:
- F1 (must): cleanup() deletes $IDENT whenever MODE=run, including in an invocation refused at the lock. A second restore therefore deletes the live run's test key. Touch $IDENT only after `flock -n 9` has succeeded (a LOCKED flag).
- F3 (must): the primary-key proof's INSERT fires BEFORE INSERT triggers with a copied production row before the unique index refuses it. Run that transaction with `SET LOCAL session_replication_role = replica`.
- F2 (should): also require the receipt line to exist in the receipts LOG (plan 13.2), not only in receipt.line in the set folder.
- N2: the watchdog is now fixed. The postmaster started by pg_ctl still inherits fd 9 and the caller's fds 3 and 4: start pg_ctl with `3>&- 4>&- 9>&-`. Otherwise an unstoppable cluster (cleanup=left) holds the restore lock and the caller's stdout.
- N3: put an end date on a kept failed run dir; it holds a plaintext restored copy.
- N4: disk_low() is never called.
The open decision (14.6) is unchanged; my view went to the Architect with the v1 read.

## Addendum 2026-10-29T04:45Z: restore v3 36675238 + test-copy variant a5170694 + plan v11 6e34f93a: ADEQUATE, N5 N6, Q1 confirmed, Q2 agreed
Short read (the Architect's ruling A on 14.6) at records 7525c00f:
- db_backup_run_test_v1.sh: a5170694962a8035a3690fb16f02436315abf5275a1dc6efebe13f6b3c78ccc7 (the full 176-line diff against run v6);
- db_backup_restore_test_v3.sh: 366752387f91262c7affaad21f066bae112585615ec6723c44adf9d8fd70b8c6 (the full v2-to-v3 diff);
- plan v11: 6e34f93a6eabae8b9b6955791173d9195311200da5da17b881f1177850f47839, section 15.
Inventory v2 8b62ecbb and run v6 c23eb4ba are unchanged and were read before.

Restore test v3: ADEQUATE.
- F1: a LOCKED flag; $IDENT, the set and kept dirs are touched only under the lock.
- F2: grep -Fx in test-receipts.log and class=test are required, so a production set is never restored here.
- F3: `set local session_replication_role = replica` inside the rolled-back transaction.
- N2: pg_ctl and the watchdog run with fds 3, 4 and 9 closed.
- N3: kept dirs are named and removed at the next locked run.
- N4: disk_low after init and after each restore step.
- The test copy is removed on every locked path, per the ruling.

The test-copy variant: ADEQUATE.
- It keeps the same preflight, the three dumps on one snapshot, the TOC check, the inventory and finality.
- The recipient comes ONLY from root-owned test-recipient 0444. The Box code is removed, not disabled; the only network is the database and the Hetzner metadata.
- restore/set must be empty at start. receipt.line is written only on OK, and a failure after placing files removes only this stamp's files.

Two notes, not blocks:
- N5 (restore v3): the N3 sweep runs `rm -rf` on a kept run dir without checking for a live postmaster. A SIGKILLed earlier run can leave its postmaster alive (it outlives the script), and deleting its data dir under it is untidy. Before rm, if $kd/data/postmaster.pid exists, run `pg_ctl -D $kd/data -m immediate stop` (or refuse and name it).
- N6 (grammar): the variant adds err=set, which is not in the frozen closed set of plan 4. Add `set` to the closed set for class=test receipts in the plan text, or map that failure to an existing code. Also state that a class=test OK legitimately carries up=na and rb=na; the production rule "OK has no na" applies to production classes only.

Your questions:
- (1) Test identity owned by the backup user, 0600, in the 0700 restore dir, removed on every locked path: the council CONFIRMS it, for the Architect to ratify. Root ownership would protect nothing here. The identity only decrypts a copy of data the backup role can already read from the database, and a swapped identity gains an attacker nothing. Root 0400 would also stop the restore user reading it. What matters is what you have: the key is generated on -01, is never the production key, and is removed after use. (A root:zeoconnect-backup 0440 file in the backup user's 0700 dir would also work, since unlink needs only directory write, but it adds nothing.)
- (2) The operator-sitting restore of the first real offsite copy, as a page item after 30 Oct written from the first OK receipt: agreed. It is the only proof that the offline production key opens the offsite copy (plan 6A), and the residual in 15.6 is stated correctly.

## Addendum 2026-10-29T04:51Z: run v7 dfab1c29, variant v2 3312bb6d, restore v4 df3f96a6, plan v12: ADEQUATE; N7 pattern kill, A1 extension packages
Short read at records 94c2a7b7. Each diff was read in full:
- run v7: dfab1c29f9d370b89e155af472398f3673cc23b41816f768bd1ee6189c2a2665 (v6 to v7);
- test-copy variant v2: 3312bb6d83bebf46a1728c66739ed3d33254db96e651cb333baef0e2c4dd1c7a (variant v1 to v2);
- restore test v4: df3f96a6aa2ff13a49f933f8debdb7b3f8461fd0e3e6fe2fcbeb4e546b7ca353 (v3 to v4);
- plan v12: 7aa660ff96bb088947a85425d266a37d6fa2959cc89f61187e3197d9cbf34bfd, section 16.

All three scripts are ADEQUATE.
- Run v7: it refuses at pre02 while a test-recipient file exists (as a file or a link), and the watchdog and the holder psql start with fds 3, 4 and 9 closed. Nothing else changed.
- Variant v2: the same two changes, applied mechanically.
- Restore v4: pomar's four cases are in the code.
  - The identity and the set are removed only after the lock AND the claim (CLAIMED_ID after pre03, CLAIMED_SET after pre04).
  - All seven plaintext inventory names are removed after the children end.
  - A vault-schema extension is an honest pre06 FAIL.
  - STARTED is set before dispatch, and an unstoppable cluster gives UNKNOWN with cleanup=left.
  - seq= and pk= are reported separately.
The identity-ownership question was ratified by the Architect at 04:46Z (ans_005f7b9f6495aba2), so it is closed.

N7 (note, fix when next touched): the stop reconciliation uses `pgrep -f -- "$DATA"` and `pkill -TERM|-KILL -f -- "$DATA"`.
- That is a pattern kill. The path is an extended regex (the dots in run.<stamp>.<pid> match any character), and it matches ANY process of the account whose arguments contain the path, not only the postmaster.
- It is unique enough today and only signals the backup user's own processes, but the safer form is cheap:
  - read the postmaster PID from line 1 of $DATA/postmaster.pid;
  - confirm with `ps -o args= -p PID` that its arguments contain `-D $DATA`;
  - signal only that PID. Its children end on postmaster death; they carry no -D in their process title, so pgrep -f does not see them anyway.

A1 (for the Architect, an acceptance dependency, not a code finding): the restore test, as designed, reaches OK on the REAL database only when the throwaway server has EVERY source extension at the recorded version.
- That includes Supabase-specific ones (for example pg_graphql, pgsodium, pg_net, supabase_vault). The X records require it, and pre06 now also fails on supabase_vault in schema vault until 16.3 exists.
- So the acceptance restore depends on a decision: either pin and install those packages on -01 for the throwaway server, or agree a restore profile that excludes named extensions with the residual stated.
- Until then, every real restore ends FAIL base, honestly, as 16.3 says. Better to decide it now than to discover it at the first attended run.

## Addendum 2026-10-29T04:53Z: restore v5 8d595bbb + plan v13 3f1cb333: ADEQUATE (N5 closed; N7 open as a note)
Read at records 70ac2a08: restore test v5 8d595bbb88fb0007bfeb8573cde4a82568eab306b7a7e2fbaf27c8049970894b (the v4-to-v5 diff in full), and plan v13 3f1cb333..., section 17, as you describe it.

ADEQUATE.
- N5 is closed. Before the sweep removes a kept run dir, a live postmaster there is stopped with the pinned pg_ctl (-m immediate). If a process of that dir survives, the run refuses at pre02 and names it.
- The sweep correctly moved after the pre02 tool checks, because it needs the pinned pg_ctl.
- N6 is closed in the plan text: err=set is in the closed set for class=test, and a class=test OK carries up=na and rb=na while a production OK never does.
- The current set is run v7, variant v2, restore v5, inventory v2 and plan v13.

The only remaining note is N7 (from ans_e8e7f9b50e99ad19): the new sweep also uses `pgrep -f` and `pkill -f` on the run-dir path. Fix both places together when the script is next touched: take the PID from postmaster.pid and confirm `-D <dir>` in `ps -o args=`.

## Addendum 2026-10-29T04:54Z: Architect 04:53Z (ans_0d535e36e7366fe8)
- N7 upgraded to MUST (standing rule: no pattern kills in our scripts). Restore v6 signals only the postmaster PID from line 1 of postmaster.pid after ps -o args= shows -D $DATA; otherwise refuse and name it.
- A1: full acceptance needs every source extension at its recorded version from the SAME pinned package set as the PG17.11 qualification venue (pomar/zeo-rt). Interim: class=test profile=partial with an excluded list, never acceptance, residual stated. Restore v6 + profile text come as one short read.
