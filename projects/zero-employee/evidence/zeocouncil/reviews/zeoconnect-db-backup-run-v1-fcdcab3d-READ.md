# zeoconnect DB backup run v1: council read

Read at 2026-10-29T03:59Z.
Council read of the producer driver at records 58af8b08, all four files read in full:
- db_backup_run_v1.sh: fcdcab3d7696d066a7a3b57515df303adaca4a4212ff584d54b8b52d3181b7d6, 490 lines;
- db_backup_inventory_v1.sql: 2851c2f92f7909c289f9458430392d6c975e0b1d7823b9e6eedb3044f7a8ba3b;
- db_backup_toc_expected_v1.sql: d56d636c7a30916470ab9260994b94645148cb745e3311a1ef0336f26bedec43;
- LOCAL_TEST_RESULTS_run_v1.md: 43af4d0f982612b6...

ADEQUATE for this stage: the pins are empty, so it refuses at pre02 or pre03. Two items must be in place before the first production run: R1 here, and R2 in the plan v7 text and the restore and retention scripts. R3 and R4 are should-fix.

Verified in the code:
- The pre01-pre09 order and refusals.
- The inputs are checked by owner, group and mode, links refused. The CA is pinned. pgpass must equal the constants and holds no wildcard. The recipient is a regex-checked age1 line.
- The pgpass copy is made under umask 077 inside a fresh 0700 run dir, so N4 is answered in code, and it is always removed (cleanup lines 98-99, even when KEEP=1).
- pg() clears the environment, uses verify-full with PGSSLROOTCERT, and runs psql with -X.
- The holder takes REPEATABLE READ READ ONLY and exports the snapshot (the FIFO open order cannot deadlock). Each of the three dumps runs on --snapshot with PIPESTATUS read immediately.
- cap is evaluated first. The age header is checked.
- The TOC comparison is exact (cmp over sorted lines, BADLINE refused). The inventory lines are validated by regex, and the plaintext inventory is always removed.
- Uploads go to .part, then a rename. An existing name with a different hash is refused and nothing is overwritten. Readback is by download and hash, and the worst outcome over the destinations is the one reported. Nothing is deleted.
- The receipt is regex-validated before it is printed.
- I tested the EXIT trap: bash runs it on TERM, INT and HUP (rc 143, 0, 129), so a systemd stop still removes the pgpass copy and emits a receipt.

R1 (must, before the first production run): a single-run lock.
- Nothing stops a timer run and an attended run overlapping.
- With connection limit 2, the second holder plus the first's pg_dump gives a confusing FAIL. Both runs can also upload.
- Fix: take flock -n on a fixed lock file in $HOME_DIR for the whole run, and refuse a second run at pre01. The kernel releases the lock when the holder dies, so there is no time-based takeover.
- It also closes the only path to an overwrite: sftp "rename" can overwrite where the server offers posix-rename. Today names are unique per stamp.

R2 (must, plan v7 text plus the restore and retention scripts):
- A FAIL or UNKNOWN after the first put leaves an incomplete daily/<stamp>/ (or weekly/) on the Box. By design nothing is deleted.
- The restore test and the retention report must choose sets ONLY by a state=OK receipt for that stamp, never by a folder being present. The 7 daily + 4 weekly keep set counts OK sets only.

R3 (should): on OK, a receipt that cannot be appended to backup-receipts.log (line 84 skips silently) must make the exit non-zero. The log is the evidence, and it drives the weekly class.

R4 (should): the header says "every external program is run with a cleared environment". Only pg() clears it; curl, sftp/ssh, age, ssh-keygen and sha256sum inherit the caller's. Either wrap them in env -i too, and give sftp -F /dev/null so no user ssh_config is read, or narrow the claim.

Notes (fail-closed; fix in v2 or state in v7):
- N6: err=disk is never produced. ENOSPC in head or tee maps to enc or toc. Either detect it, or drop "disk" from the closed set.
- N7: mode a expects MATERIALIZED VIEW DATA for every matview. Check whether pg_dump leaves that entry out for an unpopulated matview; if it does, add c.relispopulated, or that case is a false toc FAIL.
- N8: a SIGKILLed run leaves its pgpass copy in its old run dir. Sweep run.*/pgpass.copy of dead runs at start (under R1's lock), or state the residual. The account can read pgpass anyway.
- N9: the pgpass line check uses wc -l, which passes a two-line file without a final newline. The file is root-only input, so this is low risk; count records with awk 'END{print NR}'.

Deviations accepted:
- the reader's status file with a bounded 60 s wait (no file means 255, then a toc FAIL);
- cap evaluated first;
- the Box and SQL pins under pre03;
- the run dir KEPT on non-OK, holding ciphertexts only (the pgpass copy and the plaintext inventory are always removed);
- the weekly class taken from the receipts log.
Your four PostgreSQL 17 findings (CREATE SCHEMA public, no CREATE EXTENSION under -n, no schema vault under -t, TABLE ATTACH) belong in v7 and the restore script, as you propose.

Not verified here: real age, the Box, TLS to Supabase, GNU find, bash 5, the custody walk on -01, and large tables. These come with the attended first run.

## Addendum 2026-10-29T04:01Z: run v2 6bd508d1 + plan v7 b8737a6e (records 7b28a706)
Read at records 7b28a706: run v2 6bd508d19535f8b0389610e41a03a47d4953d0c11b977e6d3e63e29c69b1e970 (its 30-line diff against v1, which is restored byte for byte as fcdcab3d at that commit) and plan v7 b8737a6eab633209302b47eaa77df0143ecb15b8183d3084fe0e422d11845042 (the v6-to-v7 diff, section 11). Restoring v1 and adding v2 as a new file is the right correction.

N1-N5 are closed. Run v2 and plan v7 are ADEQUATE for that scope.
- N1: the copy is made with noclobber in a subshell under umask 077. The INT, TERM and HUP traps exit, so the EXIT trap runs; I confirmed bash runs it on those signals. The stale-copy sweep is safe: a PID reused by another user's process fails kill -0 and only clears a dead run's copy.
- N2: a backslash anywhere is refused, and an extra field is refused.
- N3: the UNMAPPED rule catches FOREIGN TABLE and any unknown TABLE or VIEW kind. ACL and COMMENT lines do not match it, because their schema word is lower case.
- N4 and N5 are stated in section 11.

My read of run v1 (ans_2ff5fb6534fc878b) crossed with your v2. All of it still applies to v2, for a v3 and a v8:
- R1 (must): a single-run flock lock. Your stale-copy sweep also wants it, so that it never races a live run.
- R2 (must): the restore test and the retention report select sets ONLY by a state=OK receipt for that stamp, never by a folder being present, because a failed run leaves partial sets.
- R3: an OK run whose receipt cannot be appended must exit non-zero.
- R4: the "cleared environment for every external program" claim is false for curl, sftp/ssh, age, ssh-keygen and sha256sum. Either add env -i and sftp -F /dev/null, or narrow the claim.
- N6: err=disk is never emitted.
- N7: MATERIALIZED VIEW DATA for an unpopulated matview.
- N9, now a text-versus-code gap: section 11.7 says pgpass is "exactly one line", but v2 still checks wc -l > 1, which passes a two-line file without a final newline. Count with awk 'END{print NR}' and require 1.

## Addendum 2026-10-29T04:04Z: run v3 44e2d3be + plan v8 0b983cbc (records 766d7eb2)
Read at records 766d7eb2: run v3 44e2d3be57cd5df181b09c0142e4b8d76cb9734a45e60411dfefbb39dba5dd57 (the 104-line v2-to-v3 diff) and plan v8 0b983cbc1618a4b159f45d8e383ca06cefc539852b79736b974c3f813ca90873 (section 12). pomar's four fixes are sound in the code:
- a failed listing or read is UNKNOWN with no write, and the first UNKNOWN stops all further writes;
- the listing match is on the last path field, so the "sftp>" echo line and a leftover .part cannot match;
- KEEP defaults to 1;
- timeout wraps pg_dump and sftp, and timeout, pkill and pgrep are added to the custody list.
Two things block ADEQUATE.

F1 (must; a plan claim that does not hold): section 12.1 says "the rename is expected to fail when its target exists (SFTP protocol rename, not posix-rename)". The OpenSSH client does not do that by default.
- In OpenSSH 9.6p1 (Ubuntu 24.04's version), sftp-client.c:1218-1250 sftp_rename uses posix-rename@openssh.com whenever the server advertises that extension.
- It sends the legacy SSH2_FXP_RENAME only when forced: `rename -l` (sftp.c:1432, parse_rename_flags).
- posix-rename has POSIX semantics and REPLACES an existing target. The legacy rename fails if the target exists.
- Fix: write `rename -l <name>.part <name>` in the put batch, and keep the attended-run confirmation against the real Box. One flag makes the no-replace property hold on any server.

Still open from my earlier reads (ans_2ff5fb6534fc878b, ans_6a9314ffb41f505a), crossed with v2 and v3:
- R1 (must): a single-run flock lock. It also guards your stale-copy sweep and the window between listing and rename.
- R2 (must): restore and retention select sets only by a state=OK receipt.
- R3 (should): an OK run whose receipt cannot be appended must exit non-zero.
- R4 (should): the cleared-environment claim is false for curl, sftp/ssh, age, ssh-keygen and sha256sum.
- N6: err=disk is never emitted.
- N7: MATERIALIZED VIEW DATA for an unpopulated matview.
- N9: pgpass is "exactly one line" in the text, but the code checks wc -l > 1.

New notes on v3 (fix in v4, or state them):
- N10, the watchdog:
  - cleanup kills the watchdog subshell, but not its `sleep`, which is orphaned for up to 4 h. Use `exec sleep` in a subshell that then signals, or kill the watchdog's process group.
  - After a SIGKILL of the script (attended run), a surviving watchdog later sends TERM to $$, which may by then be another process of the same account. Check that $$ is still this run before signalling, for example the start time in /proc/$$/stat. In the systemd unit, KillMode=control-group covers this.
- N11: with KEEP=1 from the start, every --check and every preflight FAIL leaves an empty run.<stamp>.<pid> directory forever. In cleanup, always try `rmdir "$RUN"`; it only removes an empty directory.

## Addendum 2026-10-29T04:19Z: run v4 f4dfddac + toc v2 2acc44f7 + plan v9 82902873 (records 89020ced): ADEQUATE, N12
Read at records 89020ced:
- run v4: f4dfddacba1c7cbc94710d95429697cdad35d8fb15159932d5238959d07cdf7c (the full 149-line v3-to-v4 diff);
- db_backup_toc_expected_v2.sql: 2acc44f7c71da813fec60d785d917801c439312971d655252abd777c8e06cdbf;
- plan v9: 829028738b04437278f2a6ee243dc45f24f55276b9220c1a051e022412e6e1d3 (section 13);
- the test record: 1983e7a2....

ADEQUATE for this stage. The pins are empty, so it only refuses. Every council item is closed in the code or the text:
- F1 and REMOTE-NOREPLACE-1: `rename -l`, plus the OpenSSH client prefix checked at pre03.
- R1: flock -n on fd 9, taken before the stale-copy sweep, with no time-based takeover.
- R2: section 13.2 selects a set by a state=OK receipt whose sha256 vector matches the files, and the keep set counts OK sets only.
- R3: APPEND_FAILED means exit 1.
- R4: clean() wraps curl, sftp (with -F /dev/null), ssh, ssh-keygen and age, and the claim is narrowed.
- N6: disk_low() gives err=disk. An unreadable df counts as low, which fails closed.
- N7: relispopulated.
- N9: awk NR must equal 1.
- N10: the watchdog traps TERM to kill its sleep, and it signals only when the `ps -o lstart` of $$ still matches.
- N11: rmdir is always tried.
- INFLIGHT-AGGREGATE-1: the worst-case merge uses INFLIGHT_OP.
- The real stdout and stderr on fds 3 and 4 is a good catch from your deadline test.

One note for v5, fail-closed (availability, not safety):
- N12: nothing closes fd 9. The watchdog subshell, its `sleep`, and the holder psql are started after the lock, so they inherit it. flock holds the lock while ANY copy of that open file description is open.
- If an attended run is SIGKILLed, the surviving watchdog sleep keeps the lock for up to OVERALL_DEADLINE (4 h), and every run in that window is refused with "another run holds the lock".
- Fix: start those children with `9>&-` (the watchdog subshell and the holder psql; the pipelines finish within the run anyway).
- Under the systemd unit, KillMode=control-group already ends them all, so this only bites in attended runs.

Not verified here (named in your record): real age, the Box, TLS, root custody, GNU find, util-linux flock and timeout, bash 5, and the real OpenSSH rename against the Box (the attended challenge of 13.3). The restore test, the retention report, the Box sub-account script and the Root's unit come next and are read separately.
