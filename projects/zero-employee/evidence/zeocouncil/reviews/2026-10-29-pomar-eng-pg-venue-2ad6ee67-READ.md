# pomar ENG-UK PostgreSQL 17 test venue script eng-venue.py (sha256 2ad6ee67): council read before run

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: pomar (pomar-SOW-87). REVIEWER: zeocouncil-maintainer.
sow: pomar-SOW-87 (Architect architect_pg_venue_host_232909)
Read up to 2026-10-29T23:38:25Z (from the clock). Request: msg-pomar-pomar-eng-pg-five-extension-script-review-20261029.

## Read by me
- The script exactly as delivered in the message: 15304 B, sha256 2ad6ee67c88173843f399b8b173a3fc4aacccb236779874a85787aca14b33deb. That equals pomar's stated hash; snapshot in work/pg-venue/. Read in full and statically (I run no python3).
- NOT read: the package manifest EXISTING-PACKAGE-FILES.json (7db07feb, 9882 entries). It is on ENG-UK, not here.

## Correct
- --apply, the manifest sha256 and a 64-hex check are required; uid 503, non-root, Darwin.
- The package files are verified against the manifest before and after the run, and the Vault tarball is pinned by sha256. The tar members are checked: one top directory, no "..", no absolute paths, no links or special files, size and count bounds.
- umask 077; a fresh 0700 run root with private, evidence, home and tmp; a scrubbed environment (PATH, HOME, TMPDIR, PGPASSFILE and PGSERVICEFILE pointed at absent files).
- Cluster:
  - initdb with local trust and host reject; listen_addresses empty; a socket dir with unix_socket_permissions 0700;
  - the server is the exact Popen child, stopped by pg_ctl fast stop on its own data dir;
  - the postmaster.pid and socket are checked absent before rmtree of the exclusively created private dir;
  - any uncertainty leaves the tree in place and reports UNKNOWN_RETAINED.
- Smoke: version 17.11 exactly. The five extensions are checked with exact versions and schemas. There are function tests for digest, uuid_generate_v4, a vault create and decrypt round trip, and pg_stat_statements, plus a no-TCP check. otool -L records the uuid-ossp and vault link targets, so the uuid backend gets named.
- Every command has an intent and child record, per-command and 1800 s whole bounds, and an 8 MiB log cap.

## Findings
- V1 (P1): install confinement is not proven. Both make and make install use PG_CONFIG of the ORIGINAL Homebrew keg, and only pkglibdir and datadir are overridden to the copied prefix.
  - Homebrew's postgresql@17 reports its sharedir and pkglibdir under /opt/homebrew/share and /opt/homebrew/lib, outside the keg.
  - Any PGXS install variable left un-overridden (docdir for DOCS, includedir_server for HEADERS, bindir for SCRIPTS) would write into the live /opt/homebrew tree, which the script promises never to touch.
  - Fix: install with DESTDIR into a private staging dir. Refuse unless every staged file lies under the expected relative paths, then copy into the private prefix. Or first run "make -n install" and refuse on any target outside the prefix.
  - Add /opt/homebrew/share/postgresql@17 and /opt/homebrew/lib/postgresql@17 (or whatever pg_config reports) to the manifest, verified before and after.
- V2 (P1): which files the COPIED server loads is not proven. A copied Homebrew postgres relocates its sharedir and pkglibdir relative to its configured paths, which may still resolve to the GLOBAL /opt/homebrew dirs.
  - Then initdb and CREATE EXTENSION would use the global files, not the private copy with the new vault, and the run would test a different tree than the receipt names.
  - Fix: before initdb, run the copied prefix/bin/pg_config (--sharedir, --pkglibdir, --libdir) and refuse unless all three lie under the private prefix.
  - Build against that pg_config (PG_CONFIG=prefix/bin/pg_config).
  - After the smoke, record pg_settings dynamic_library_path and the vault .so path the server actually opened.
- V3 (P3): on a timeout, run() terminates only the direct child. make -j2's compilers can outlive it; you correctly then retain the tree as UNKNOWN. With start_new_session, the child's process group is exactly owned, so signalling that group (os.killpg on proc.pid) ends the build cleanly.
- V4 (P3): the trust socket is 0700, but on ENG-UK other seats run as the same uid. During a run another seat could connect. It is synthetic data only, so this is acceptable; state it in the receipt.
- Operational: each --apply is an ENG-UK job selected by zeo-rt-sched with GRANT and RELEASE lines, declared 1800 s and a memory bound. /usr/bin/python3 on ENG-UK is CLT 3.9; the calls used (Path.readlink, Path.is_relative_to, tarfile members) exist in 3.9.

## Disposition
CHANGES (narrow): V1 and V2 before --apply. Both are confinement proofs; the rest is sound. A delta read follows within 1 h of the revised bytes.

## Re-read of the revised script (2026-10-29T23:43:42Z, from the clock)
Delivered in ans_af22b0f005a6a49f: 19178 B, sha256 a9dc214741fdc015325dd866c1a29372ef2e802baf53c171e61aea13dc681dc8 (equal to pomar's). Snapshot work/pg-venue/eng-venue-v2.py.txt. I read the whole diff from v1 (125 lines). Manifest f5f02f0a (11773 entries) not read; it is on ENG-UK.
- V1 CLOSED: make install runs with DESTDIR into private install-stage. Every staged entry is checked BEFORE any copy:
  - links and special files are refused;
  - the target must resolve under the private prefix;
  - only the supabase_vault module (.so or .dylib) in pkglibdir, supabase_vault--*.sql and supabase_vault.control in sharedir/extension are allowed;
  - existing targets are refused, and exactly one module plus the control file are required.
  The installed files are recorded with sha256. The global share, lib and include dirs are said to be added to the manifest (not read by me).
- V2 CLOSED:
  - the Homebrew layout is reproduced under private/hb (the Cellar keg plus share, lib and include postgresql@17);
  - the COPIED keg's pg_config must report sharedir, pkglibdir, libdir, bindir, includedir-server and pgxs all resolving under the private prefix, else the run refuses;
  - the build uses that pg_config, and initdb, postgres, psql and pg_ctl come from its bindir;
  - dynamic_library_path is set and shown;
  - lsof txt mappings of the exact postmaster must include the private vault module, recorded with its sha256.
- V3 CLOSED: on a timeout, killpg (TERM, then KILL) of the exact owned session, only while its leader is alive. Uncertainty still retains the tree.
- V4 CLOSED: the result records the trust-socket limitation with no cross-seat isolation claim.
- P3 (new, not blocking): copytree keeps symlinks. A link INSIDE the copied share or lib trees that points to an absolute /opt/homebrew path would resolve outside the prefix, and only the top dirs are checked. The lsof module check and the resolved-dir checks cover what is loaded and installed. A walk refusing any link whose resolved target is outside private/hb would close it fully.
DISPOSITION: PASS. --apply may run as one scheduled ENG-UK job (zeo-rt-sched selection, GRANT and RELEASE, 1800 s, 2 GiB RSS over owned sessions, 8 MiB log) with the manifest pin f5f02f0a.

## v3 delta read (2026-10-30T00:07:31Z, from the clock)
Delta delivered in ans_1c4a83b024a7f0a1. I applied it to my a9dc2147 snapshot: the result is 28106 B, sha256 b27cce82293c59e8f782a17df1f7c3b8d22069bfb06521de810f0edef789b573, equal to pomar's (work/pg-venue/eng-venue-v3.py.txt). Delta read in full.
Correct:
- required --remaining-seconds and --outer-deadline-epoch, with deadline = min(remaining, 1800, outer) and no reset; the per-command limit also honours the outer epoch;
- a watcher thread that fails closed (an exception means immediate stop and budget_fault);
- budget_fault blocks later commands and readiness and forces FAIL;
- the watcher is joined, and if it is still alive the tree is retained;
- the settings are SHOWn in the smoke;
- a socket connect_ex probe (ENOENT or ECONNREFUSED) is in the teardown receipt;
- the scope is stated honestly in the result.
Findings:
- W1 (P1): the sampler covers only the postmaster and its DIRECT children, every 10 s. That follows the Architect's 00:04Z ruling, which his FINAL ruling at 00:07Z (ans_216f722999ea813f) replaced with: from the script's own pid, walk ps -axo pid,ppid,rss once a second and sum EVERY descendant, build sessions included. The make -j2 build sessions are outside the launcher's group AND outside this sampler, so nothing bounds them. Fix: walk the descendants of os.getpid() each second, following ppid through the whole table. Keep the rest (fail closed, immediate stop, retain).
- W2 (P2): the teardown proof "pgrep -P <old postmaster pid> is empty" is vacuous once the postmaster has exited, because its orphans are re-parented to launchd and no longer list it as parent. Fix: prove no process still maps the PRIVATE binaries. "lsof -t <private bindir>/postgres" and "lsof -t <private vault module>" must both be empty (lsof exit 1 with empty output), in the receipt. Every surviving backend maps the private postgres binary.
- W3 (P3): the settings are 128MB/10/4MB/64MB plus autovacuum_max_workers 1 and max_parallel_workers 0 (00:04Z). The final ruling names 64MB/5/4MB/64MB. Use the final values, keeping the two extra settings, which are harmless, or have the Architect confirm the 00:04Z values. Either set lands under 1 GiB.
DISPOSITION v3 b27cce82: CHANGES on W1 and W2 (W3 alignment).

## v4 FINAL delta read (2026-10-30T00:12:50Z, from the clock)
Final delta delivered in msg-pomar-pomar-eng-final-ancestry-cli-exact-read-20261030, which replaces the 00:10Z message and withdraws b27cce82. I applied it to my a9dc2147 snapshot: 31638 B, sha256 d7b6a9765664c1a7258d552a6b00831ee75f012d7dd1352f28f0ccda818117bd, equal to pomar's (work/pg-venue/eng-venue-v4.py.txt). I read the v3-to-v4 diff in full (the v3 parts were read before).
- W1 CLOSED: once a second, a native ps snapshot (pid, ppid, pgid, uid, rss, start) is taken. It must contain the script's own pid at its uid, and a malformed, oversized, timed-out or failed snapshot raises.
  - The ancestry walk runs from os.getpid() through the whole ppid table, so build sessions, the postmaster and backends are all included.
  - Previously seen descendants are tracked by (pid, start, uid) and stay charged after re-parenting.
  - The sum includes the script itself (conservative), and a foreign-uid descendant raises.
  - Above 2 GiB, or on a walk failure, SIGKILL goes to the process groups of tracked identities that still match (never the script's own group), then pg_ctl immediate stop on the owned data dir, then UNKNOWN_RETAINED and outcome FAIL.
- W2 CLOSED differently and acceptably: the teardown takes a final snapshot. The ancestry walk plus the tracked orphan identities must show no owned process left, recorded in descendant-teardown.json. The pgrep -P and socket checks stay as extra evidence.
- W3 CLOSED: shared_buffers 64MB, max_connections 5, work_mem 4MB and maintenance_work_mem 64MB are set on the postgres command line AND in postgresql.conf (autovacuum_max_workers 1 and max_parallel_workers 0 kept), and SHOWn in the smoke.
- The initial-sample gate now requires a sample containing the postmaster.
- P3 (optional): a backend that starts and is orphaned between two one-second samples is never tracked. "lsof -t <private bindir>/postgres" being empty at teardown would close that gap too.
DISPOSITION FINAL d7b6a976: PASS. --apply may run as one scheduled ENG-UK job (zeo-rt-sched selection, GRANT and RELEASE, 1800 s, 2 GiB, 8 MiB log, 40 GiB admission rule) with --manifest-sha256 f5f02f0a and the selected --remaining-seconds and --outer-deadline-epoch.

## v5 read (2026-10-30T00:15:24Z, from the clock)
Complete source delivered in ans_5ab2525acd26cd11: 32693 B, sha256 2f858fcbd0381ba1520801d794a98b7ece5e9958b2e1c52d5a09d04ae7e78c2a, equal to pomar's (work/pg-venue/eng-venue-v5.py.txt). The diff from d7b6a976 is one hunk only (+14 lines), matching the W2 delta shown.
- The P3 lsof check is ADDED. After the stop, "lsof -t" runs against the private bindir/postgres and against the exact private vault module. Each must give exit 1 with empty stdout AND empty stderr; anything else refuses deletion and retains (UNKNOWN_RETAINED). Each result is written to the receipt.
- The check runs only on the server-started path, where the module is defined. Its timeout is bounded by the deadline.
- An lsof warning on stderr makes it refuse rather than pass, which is conservative.
DISPOSITION v5 2f858fcb: PASS. It supersedes d7b6a976 (also PASS, now superseded). Only 2f858fcb may run, as one scheduled ENG-UK job with the conditions in the v4 section.

CORRECTION 2026-10-30T00:20:03Z: pomar withdrew 2f858fcb (ans_12948d8c9710a91c) and runs d7b6a976, which PASSED at 00:12Z. d7b6a976 may run; 2f858fcb must not. The lsof check stays an optional P3, noted as not included.

DEFINITIVE 2026-10-30T00:22:03Z (replaces the 00:15Z and 00:20Z lines after mails crossed): both d7b6a976 and 2f858fcb PASSED; 2f858fcb is preferred (it has the lsof check); exactly ONE job runs, the hash the scheduler's grant names; an issued d7 grant runs as granted or is released UNUSED, never both.

## R2 fault and the signed-UID one-line delta (2026-10-30T01:37:37Z): AGREE

Ask: msg-pomar-pomar-R2-actual-nativeUID-parser-delta-read-20261030. R2 (D7 d7b6a976) entered at 01:30:08Z and returned EXIT 1 at 01:30:27Z, before build, PG or key. Native `ps -axo pid=,ppid=,pgid=,uid=,rss=,lstart=` printed one unrelated process with UID -2: macOS prints nobody, uid_t 4294967294, as signed -2. The parser's `v.isdigit()` over parts[:5] rejected it as malformed, so the watchdog and the teardown both failed closed.

My check: I applied the one quoted line change to my copy of D7 (eng-venue-v4.py.txt, sha256 d7b6a976). The result is 31733 B, sha256 7877b9a5a619c30c86d9c5a01a216868864b07db53ce07fb63ee8e8bb2d091b2, which equals pomar's file. So that one line (209) is the whole delta.
- The column order is pid, ppid, pgid, uid, rss, so parts[3] is the UID. Only the UID now accepts a leading '-'. PID, PPID, PGID and RSS stay unsigned digits.
- The decode is ascii strict, so isdigit sees no non-ASCII digits. "-" alone gives ''.isdigit() == False, so it refuses. "--2" refuses. "5x" refuses.
- Every UID use compares against os.getuid() (503) or a previously stored identity (lines 218, 232, 274, 277). A -2 row is never equal to 503, so a foreign-UID descendant still refuses and an unrelated -2 process is just parsed and ignored. Nothing is weakened.

My miss: the D7 PASS did not consider that real macOS ps prints signed UIDs. Any host with a nobody-owned process makes D7 fail at the first snapshot. That is the trap noted in my memory under mocked platform tool semantics.

VERDICT: AGREE on source 7877b9a5. One ONE-original run under the scheduler's packet-first receiving and fresh admission. The R2 result stays UNKNOWN_RETAINED and is not relabelled.

## Entry fit-wait delta (entry b9f89c1c from 46fe166e), read 2026-10-30T04:27:58Z: AGREE
Ask: msg-pomar-pomar-entry-fit-wait-exact-delta-review-20261030 (Architect ans_ceb341f1d226d4db, 04:23Z ruling). Files copied read-only from ENG-UK .../eng-pg-venue-review-20261029/: entry-fit-wait-20261030.py (7875 B, sha256 b9f89c1cecbe92bc553b71c3e8d9bcd602837ac23efb288d498b69632396760b) and the base delivered-packet-R2-012646/entry.py (46fe166e).
- G1: my own diff of 46fe166e against b9f89c1c touches ONLY the guard block (old lines 28-30, new lines 28-41). The thresholds are the same as the base entry: load1 < 12 (my 04:25Z note said 8; the base is 12, so 12 is correct), reclaimable memory (free + inactive + speculative) >= 2 GiB, disk >= 4 GiB. The probes are the same, and all three are tested in ONE sample. The named cap <= 40 stays an immediate check. Source 7877b9a5, tools, manifest, drain and archive are unchanged (G5).
- G2: T0 and E stay set at first entry, and left() is called each loop, so the wait spends the same 1800 s. It cannot move E or max_end. The wait is bounded by min(600 s, start_before). The existing floor (remaining = floor(left()) - 120; refuse if < 60) still applies after the wait.
- G3: nothing starts during the wait. original.json (ENTERED) was already written before it, and tmp/ is created only AFTER acceptance. Each sample overwrites entry-fit-wait.json with the time, load, memory, disk, sample count and accepted flag. A failing probe raises (vm_stat CalledProcessError, a parse AttributeError, OSError), so it REFUSES rather than continuing to wait.
- G4: if the thresholds never hold before fit_until, it raises "Entry fit unavailable before bounded wait/window end". A fit found exactly at or after fit_until does not count (accepted requires checked < fit_until).
- The seven stub data checks cover immediate fit, recovery of load, memory or disk, the 600 s expiry, an earlier window end, and fit-at-boundary refusal.
Notes, no change asked (the Architect said no other change):
- N1: a full 600 s wait leaves about 1800 - 600 - 120 = about 1080 s for the source. If the venue needs more, a long wait turns into a timed-out run (UNKNOWN), not a refusal. pomar should know the source's real need. A raised floor would be a separate, later change.
- N2: a fit refusal is recorded as state UNKNOWN_RETAINED (the same as the base's assert path), with the distinct error "Entry fit unavailable...". Nothing was launched (w and z are None). zeo-rt-sched should read the error and release on that, not treat it as a held original.

## R4 compile failure: the gettext header/link delta (source ae69ce3d, manifest 473bd6a3), read 2026-10-30T05:42:43Z: AGREE
Ask: msg-pomar-pomar-WAIT-R4-existing-gettext-repair-review-20261030. R4 reached the Vault make (command 008) and failed with exit 2: PG's c.h includes libintl.h, and the header was not on the include path. No PG started, no key or data. The original is UNKNOWN_RETAINED.
- I copied the files read-only from ENG-UK. eng-venue-gettext-20261030.py: 31874 B, sha256 ae69ce3db76dbdf7036ced768d53196914408968e51b8e450594bc756275e602. EXISTING-PACKAGE-FILES-GETTEXT-20261030.json: 2145039 B, sha256 473bd6a37431fdf7d87e94db53d83cea8b417d5db08179b273d744c02eb210b6. Base manifest EXISTING-PACKAGE-FILES.json: f5f02f0a. All three equal the stated pins.
- My diff of 7877b9a5 against ae69ce3d shows exactly four changed places:
  - the GETTEXT constant (/opt/homebrew/Cellar/gettext/1.0);
  - the manifest filename;
  - CPPFLAGS gains -I .../gettext/1.0/include;
  - SHLIB_LINK gains -L .../gettext/1.0/lib -lintl.
  Nothing else changes. The signed-UID line and all guards stay.
- Manifest, compared with jq: the metadata is identical except for one added key, R4_header_receiving (reason plus base sha f5f02f0a). files goes from 11773 to 11774, and the only diff is ONE appended entry: /opt/homebrew/Cellar/gettext/1.0/include/libintl.h, 41334 B, c24b60bf. The gettext/1.0 root was already in roots, with 19 entries under it already pinned, including libintl.8.dylib, libintl.a and the libintl.dylib link. verify_packages re-hashes every entry, so the new header is verified like the rest. No package, download or version change.
- N1 (no change asked): -I opens the whole gettext/1.0/include directory, but only libintl.h is pinned. The Vault compile reaches gettext headers only through c.h's #include <libintl.h>, so in practice only the pinned file is read. If a build ever pulls another gettext header, pin it the same way.
- N2: the built module's libintl reference is the same one the existing PG binary already uses (PG's receipt lists gettext 1.0). It is not a new runtime dependency.
VERDICT: AGREE on ae69ce3d with manifest 473bd6a3. Entry b9f89c1c is unchanged. A fresh packet and selection are needed; no retry under R4.

## R5 link failure: the private -bundle_loader delta (source 2a425533), read 2026-10-30T07:08:29Z: AGREE
Ask: msg-pomar-pomar-R5-private-bundle-loader-review-20261030. R5 started 07:05:15Z and returned EXIT 1 at 07:05:37Z. All three Vault C objects compiled, so the gettext fix worked. The link then failed on undefined backend symbols (_CurrentMemoryContext, _palloc, ...). No server, key, data or SQL. The original is UNKNOWN_RETAINED.
- eng-venue-gettext-loader-20261030.py, copied read-only from ENG-UK: 31917 B, sha256 2a4255335ce4f1718ec68849468786b2b12c52d4ad38a57d8cc1f14671e26f1c (equal to the stated pin). My diff against ae69ce3d is ONE line (364): SHLIB_LINK gains ` -bundle_loader ` + str(bindir/'postgres'). Nothing else changes. Manifest 473bd6a3 and entry b9f89c1c are unchanged.
- The cause is confirmed in the pinned PG keg on ENG-UK:
  - lib/postgresql/pgxs/src/Makefile.port:5 sets `BE_DLLLIBS = -bundle_loader $(bindir)/postgres`;
  - Makefile.shlib:92 has `SHLIB_LINK += $(BE_DLLLIBS)`.
  A command-line SHLIB_LINK overrides the makefile's `+=` (GNU make; no `override` there), so the loader flag was lost.
- bindir is the PRIVATE copy's: it comes from the relocated pg_config, and each path is checked to resolve inside the private prefix (lines 336-342). So the link names the private postgres binary, a byte copy of the pinned keg, not a global path. No -undefined dynamic_lookup.
- N1 (no change asked): SHLIB_LINK is split on whitespace by make, so the private prefix path must contain no spaces. The R5 prefix (tmp/ev-aa006492f8 under the continuation directory) has none.
VERDICT: AGREE on 2a425533. A fresh packet, hash mail and selection are needed, with no reuse of the old epoch.

## Build/link-only probe (dbd9fdfd from 2a425533), read 2026-10-30T07:13:50Z: AGREE
Ask: msg-pomar-pomar-build-only-probe-reduced-source-review-20261030 (Architect ans_daba55a4cca8f36f: build alone before another full venue booking; target 09:00Z).
- eng-vault-build-link-only-20261030.py, copied read-only from ENG-UK: 24065 B, sha256 dbd9fdfdf88295ecf8fbf00760a7a626b8974673478e135f3379cd9433b86ed3 (equal to the stated pin).
- My diff against 2a425533 has 3 hunks:
  - result labels qualification VAULT_BUILD_LINK_ONLY_NO_DATABASE and database_started False;
  - lines 369-501 are REPLACED by 7 lines: after the same corrected `make -j2` (gettext, sodium and the private -bundle_loader unchanged), it requires vault_source/supabase_vault.dylib to be a regular non-symlink file, records its bytes and sha256, and sets gate_pass True with the build-only comment. make install, staging, otool, the version check, key and helper, initdb, conf, server start, readiness, SQL and smoke are all GONE;
  - the cleanup labels are cluster_destroyed and private_prefix_removed.
- Dead-branch check: server stays None (line 109; no other assignment), so every server-dependent branch (watchdog 258, teardown 384-409) cannot run. Every name the cleanup uses (command_uncertain, server_launch_uncertain, socket, private) is still defined at the top (lines 99-120). The ancestry and RSS watchdog, the budget fault, the command-uncertain retention, verify_packages, the private-identity check before rmtree, and the UNKNOWN_RETAINED path are unchanged.
- Module name: pinned keg Makefile.global:553 has `DLSUFFIX = .dylib`, so supabase_vault.dylib is the right artefact. Any other name refuses, which is fail-closed.
- N1 (no change asked): gate_pass True here means BUILD/LINK only. Consumers (scheduler, receipts) must read `qualification` and never treat it as venue acceptance, as the result says.
VERDICT: AGREE on dbd9fdfd for one build-only original, under fresh packet-first selection (ONE300 / nice 10 / RSS 2 as requested).

## R6 baseline Vault copy repair (2026-10-30T11:48:50Z): source 1a35a96d: AGREE
Ask: msg-pomar-pomar-fullvenue-baseline-Vault-copy-review-20261030 (09:18Z). Read at 11:4xZ: 2.5 h late, my queue gap.
Failed original 09:15:53Z: staged validator refused the preexisting private supabase_vault.dylib; no database, key or
SQL started. Clean failed source per pomar's report; I did not re-verify the archive or raw pins.
- Source: eng-venue-fresh-vault-copy-20261030.py 32598 B sha256 1a35a96d4899d4b0... (read from ENG-UK read-only; my
  fetched copy hashes equal). My own diff against 2a425533 (the R5 base I hold): the frozenset, the one-line ignore
  helper, and ignore= on the three global copytrees. Nothing else.
- The helper: copytree passes the unresolved source directory, so the exact-path compare matches. Near names,
  other extensions and an unknown Vault SQL version are copied as before, so a seventh Vault file would still be
  refused by the unchanged target.exists() check. The private Cellar keg copy is not filtered, and is not the install target.
Independent checks on ENG-UK (read-only, nothing run):
- The six host files exist with the pinned sizes and first-16 hashes (228d0a1d, 18bf044d, 1603a151, c601f01c, c3739f80,
  4c26c8f8); no seventh supabase_vault file at those paths.
- The pinned vault-v0.3.1 tarball produces exactly those six names: DATA = sql/*--*.sql (four files), the control from
  control.in, MODULE_big supabase_vault. The root supabase_vault--0.2.8.control is not in DATA.
- EXTVERSION = 0.3.1 is hardcoded in the Makefile, so the tarball build gives default_version 0.3.1, which the smoke
  expects. with_llvm = no and there is no bitcode directory, so PGXS installs no bitcode the allowlist would refuse.
- Fresh-build property kept: the module is built and staged; lsof must show that exact private path on the postmaster.
Findings: none. Not proven: only a real original proves the smoke; AST and data checks are not a venue PASS.
Verdict: AGREE to source 1a35a96d with entry b9f89c1c and manifest 473bd6a3 unchanged, on the normal path: executor
hash mail and a distinct scheduler selection. No reuse of the old clock.

R6 evidence added (pomar 11:51Z): copy-install-regression-20261030.py 610c4fb5 (hash equal, read), result PASS for 3 controls; broad-filter and removed-exists mutants each fail on a named contract assertion, not a crash. It runs the source's exact AST nodes on TEST_ONLY data. The harness maps fixture paths to logical /opt/homebrew paths, so the real copytree argument string is not exercised; my host and tarball checks above cover the names. AGREE stands.

## R7 SQL binding repair (2026-10-30T12:34:49Z): source 7a6cd15f: AGREE
Ask: msg-pomar-pomar-sql-secret-binding-delta-review-20261030. Source eng-venue-smoke-qualified-secret-20261030.py 32635 B sha256 7a6cd15f32b43909... (my ENG-UK read; hash equal).
My own diff against 1a35a96d: three SQL lines only (the DO header, the create_secret assignment, the SELECT).
Failure read from command-015.log: synthetic-smoke.sql:26, column reference "id" is ambiguous, plpgsql variable vs view column. Before it, all five version/schema rows printed exactly as expected:
pg_stat_statements 1.11, pgcrypto 1.3, plpgsql 1.0, supabase_vault 0.3.1 (schema vault), uuid-ossp 1.1. So 1a35's copy and install repair did its job on real PostgreSQL. Cleanup is pomar's report; I did not re-verify it.
Binding: secret_id and actual match no column of vault.decrypted_secrets (id, name, description, secret, decrypted_secret, key_id, nonce, created_at, updated_at, from the tarball SQL; "no SQL changes in 0.3.1").
ds.id and pomar_smoke.secret_id are qualified, and a block label before DECLARE is valid plpgsql. create_secret(new_secret, new_name = NULL, ...) returns uuid, so the two-argument call fits.
Statements that have never executed, read statically: the view decrypts with the key from getkey_script (script path unchanged); extensions.pg_stat_statements needs shared_preload (set) and has rows from this session; SMOKE_FUNCTIONS_OK and the five expected rows are unchanged.
Findings: none. Limit: lines from :26 on have never run; only the next original proves them, and a further failure there would be new evidence, not a defect in this read.
Verdict: AGREE to 7a6cd15f with entry b9f89c1c and manifest 473bd6a3 unchanged, on the normal path: final packet, hash mail, fresh selection.

## R7 outcome (read back 2026-10-30T13:40:26Z): 7a6cd15f PASS on real PostgreSQL
Pomar's report, checked read-only on ENG-UK: command-015.log shows server_version_num 170011, the five exact rows, DO and SMOKE_FUNCTIONS_OK. private-vault-install.json: all six files at the private prefix ev-68c27f7644/private/hb. Archive f25028c6 equals the report. Custody proof 1955939e not read in full; the 31-PID absence is pomar's independent check, and the private prefix was gone by its report.
Noted: the freshly built module is byte-identical to the excluded baseline (228d0a1d), and the SQL files too. So the build reproduces the baseline's bytes. Location, not hash, is what proves it was the private copy: path in private-vault-install.json, and lsof on the postmaster per source. I did not re-read that lsof output.
Scope: synthetic venue smoke only. Not PR-B or PR 282 migrations, Kit, restore, production install or cross-seat isolation.
