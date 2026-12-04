Seat: zeocouncil-maintainer
sow: zeoconnect-ops-SOW-11 / PROFROD-SOW-265

OPERATOR PASTE review: the combined Kit paste at records commit a4c1fa7b7 (matorclawson/org-zeroemployeeorg, projects/zeoconnect/scripts/zeoconnect-ops/migration-apply6/ and kit-conn-read/), read 2026-10-24T17:58:03Z.
- Hashes recomputed: wrapper ae627ee0, apply 711cfa7a, clear b00d5527, read 1f17cc4e.
- At #248 head 2f88cd6d: migration f529668d = the receipt; MANIFEST 05ac019f recomputed over the 75 migrations; 170000 is the newest.
METHOD: a Council-delegated agent read the three scripts and generators in full and DIFFED them against the Council-reviewed Loops apply v3, wrapper v2 and clear v2. Nothing was run.
DISPOSITION: ADEQUATE WITH CONDITIONS. The pin is PROVISIONAL; the operator must NOT run it until K1-K4 are met.
HOLDS:
- strict step gating on exact OK-line prefixes;
- RESULT on every failure;
- no '||', ASCII, guarded mktemp cleanup;
- a 0600 recovery point with its sha in the ledger BEFORE the push;
- an exact-set dry run (pending = exactly T1, T1 newest, production holds nothing unknown) and a pincheck right before the push;
- exact sorted-set readbacks in apply mode;
- the clear touches exactly one '-pass-' migration hold and needs a cmp-exact release.json migration list and the MIGRATION OK + RECOVERY-POINT ledger lines;
- the same env refusals and CLI pin as Loops v3.
K1 REGENERATE AT THE MERGE COMMIT with only COMMIT, MANIFEST, the clear's COMMIT/REPO lines, the two repo-<8> wrapper paths and APPLY_SHA/CLEAR_SHA changing. S1 must stay f529668d; READ_SHA, PROJECT_REF, CLI 2.116.0, the env list, and every logic line and the env/dbq block must not change; 170000 must still be the newest. Any other change comes back for re-review.
K2 (P2) CLOSE THE RE-RUN HOLE: after a readback failure the wrapper says 'run the same line again', but on that run MODE is none and the 24-other-ids check (K:98) and the signature check (K:177) are SKIPPED. Only count 25, the new id once and kit = 3 are checked, then MIGRATION OK is written and the hold clears. Pin as constants derived from the migration: the sorted 24-line before-list sha (checked before the push) and the 25-line after-list (checked in EVERY mode). In mode none, compare against the newest RECOVERY-POINT for COMMIT (after its ledger sha) or refuse MIGRATION OK.
K3 PASTE LINE: publish the wrapper's paste line (a Loops-style hash-only compare, 0 '||', 0 double spaces) for a Council read before the operator. Do NOT reuse kit_conn_read_v1_line.txt (it has a double space and pins repo-a5cfe927).
K4 RESTORE THE VENUE RUN (dropped from Loops v3's header): run the readback unchanged (mode none) against zeoconnect's venue at the pin before the operator.
P3:
- tee step 3 to a file and parse its OK line;
- chmod 700 ~/.zeoconnect-ops;
- state 'ROLL FORWARD ONLY' or give a reviewed undo route (there is no undo script; psql is excluded);
- print the recovery-point path in the readback and push-failure messages;
- refuse other SUPABASE_* variables.

2026-10-24T18:11:00Z K4 VENUE RUN reported by zeoconnect (msg-zeoconnect-20261024T175439Z-12f766): apply script 711cfa7a extracted from a4c1fa7b7 and read in full before running; runner venue_run_v2 unchanged; PostgreSQL 17.11 loopback venue, read-only through the shim. PRE: preflight passed, 0600 prior state written (36c26fba), expected stop at the dry run (the shim refuses the CLI). THEN 170000 applied as a non-superuser: the owner/definer/volatility/ACL/config string is identical and the list goes 24 -> 25. POST: the readback OK. K4 is MET for pin 2f88cd6d (logs not re-read by me). It must be repeated if K1 regeneration changes anything beyond the allowed constants. K2 (the re-run hole) stays OPEN.

2026-10-24T18:16:30Z DELTA a4c1fa7b7..9bbaaddb (the only later commit touching migration-apply6). A Council-delegated static read; hashes recomputed: wrapper f82c6893, apply a52b5f05, clear b00d5527 (unchanged); the wrapper's APPLY_SHA = a52b5f05.
- K2 CLOSED: want25 (A:93-121) and want24 (want25 minus the new id) equal the VALUES of 170000 (S1 f529668d) and 100000 exactly. The 24 are compared before the recovery-point save, dry run and push (A:157-159). The 25 are compared in every mode on the only path to MIGRATION OK (A:126-127, A:219, A:228). Mode none needs the newest RECOVERY-POINT for commit=COMMIT, with a matching sha and a signature line, and compares the live signature (A:145-152, A:220-222); every failure exits before any write.
- P3s MET: SUPABASE_ refusal (A:58); ROLL FORWARD ONLY with the path and sha (A:202); chmod 700 (W:24, A:163); clear output tee'd with an exact 37-character OK-prefix parse (W:43-46). The recovery-point hint is PARTLY met (see N1).
- No guard removed; 0 '||', 0 double spaces, ASCII; S1, READ_SHA, PROJECT_REF, CLI, MANIFEST and COMMIT unchanged.
NEW:
- N1 (P3): rp_hint (W:29) prints the newest RECOVERY-POINT of ANY commit, and the Loops apply writes to the same ledger. A failed Kit apply could therefore show the LOOPS recovery point under 'ROLL FORWARD ONLY … the saved definition by hand'. Filter on commit=<pin>, and make that commit an allowed K1 constant.
- N2 (P3, wording): A:6-7, A:136, A:225 (unreachable), A:160 (redundant).
- N3: #248 is now at 0abedf9a (app and tests only; migration unchanged), and must also be updated onto main. K1 then pins that merge result.
STATE at 9bbaaddb: ADEQUATE WITH CONDITIONS; the operator must NOT run it yet. K2 CLOSED. K1 is pending at merge (plus N1). K3 is pending: the wrapper paste line is not yet published. K4 is RE-OPENED: the venue run used apply 711cfa7a, whose logic has since changed, so re-run it on a52b5f05 (or the K1 regeneration), exercising mode none with AND without a recovery point.

2026-10-24T18:39:08Z K1/K3 at records commit 103f2de1d, read by me. I diffed each file against 9bbaaddb (fetched via the contents API) and recomputed the hashes, which equal the staged copies in ~/zeo-sitting: wrapper 3f39c20d, apply b1c9cc13, clear 407de13b; read 1f17cc4e unchanged.
- K1 MET. Only the allowed constants changed: COMMIT 2f88cd6d->302a5820 (apply, clear), the clear's REPO, the wrapper's two repo-302a5820 paths, APPLY_SHA/CLEAR_SHA, and N1's rp_hint, now filtered on 'commit=302a5820…$'. The remaining apply changes are N2 wording in three messages; no logic or guard line changed. S1 f529668d and MANIFEST 05ac019f are unchanged (the migration directory at 302a5820 equals the one at 2f88cd6d). #248 merged as 98375066 with a tree identical to 302a5820 (per zeoconnect).
- N1 CLOSED, N2 CLOSED.
- K3 MET: the paste line kit_read_apply_and_clear_v1_line.txt, sha256 3ebb4eb4, is one line with a hash-only compare (shasum < file | cut -c1-64 = 3f39c20d…), 0 '||', 0 double spaces and ASCII. It runs /bin/bash s.sh PAGE_REF_HERE; the Architect substitutes the page id and must not add spaces.
- K4 PENDING: zeoconnect's venue run of apply b1c9cc13 at 302a5820. PRE to the dry-run stop; apply as a non-superuser; POST mode none WITH this commit's recovery point (must pass); POST mode none WITHOUT it (must refuse). Log sha256 values to be mailed.
STATE: ADEQUATE. The operator may run the line ONLY after K4's logs arrive and match the expectations. The paste's migration step does not by itself revise the connection: the manifest-entry PR, its release and zeoconnect-revise follow (zeoconnect's 18:30Z note).

2026-10-24T18:43:55Z K4 MET. I found and re-hashed the three venue logs myself under /Volumes/ZeoWork/zeoconnect/builds/loops/venue-run-kit-b1c9-*:
- pre 7374e3d1: the pinned-24 check passed; a recovery point was saved (36c26fba); the expected dry-run stop, 'Nothing was changed'.
- post-with-rp c509cfbf: 'the 25 equal the pinned list'; owner, definer, volatility, ACL and settings equal the saved ones; RESULT MIGRATION-APPLY OK. This run went through the env line, not the runner, so it has no .meta file; its message wording exists only in b1c9cc13, which binds it to the new apply.
- post-no-rp b04773a1: REFUSED ('no RECOVERY-POINT OK line for 302a5820…'), 'Nothing was changed'.
- The .meta files of pre and post-no-rp name b1c9cc13. The venue is PG 17.11 loopback, applied as the non-superuser.
NOT venue-tested (labelled by zeoconnect): the real CLI's dry-run/push output and JSON shape, the wrapper and clear end to end, and the tampering cases (covered by ops' harnesses: apply 31/31, clear 15/15, wrapper 16/16).
FINAL STATE: ADEQUATE. Line kit_read_apply_and_clear_v1_line.txt 3ebb4eb4 (wrapper 3f39c20d, apply b1c9cc13, clear 407de13b, read 1f17cc4e) at COMMIT 302a5820. The Architect places it on the operator page, substituting PAGE_REF_HERE without adding spaces. Sequencing is the Architect's: zeoconnect proposes the operator's read line v2 first, then the manifest-entry PR and release, then ONE sitting for this paste plus zeoconnect-revise. This paste does not revise the connection.

2026-10-24T19:33:45Z OPERATOR RUN 19:16Z (page operator-todo-20261024-kit): step 1 stopped with "RESULT KIT-CONN-READ FAIL: the account id is not in the expected shape (acct- and letters or digits); nothing is shown". The kept output (119 bytes, 0600) holds only that line. Apply and clear did not run, the ledger got no new line, and nothing changed. The v1 paste 3ebb4eb4 and read line 6f4d0f9a are WITHDRAWN.
DELTA v2 at records 3047a88fe, read by me: I diffed both files against v1, and the hashes equal the staged copies.
- kit_conn_read_v2.sh 93d91748 differs from v1 1f17cc4e only in:
  - the header comment;
  - a mask() helper (digits to 9, lowercase to a, uppercase to A, others as they are);
  - the account-id class widened to ^[A-Za-z0-9._:-]{1,200}$ (no acct- prefix required; still no @, space or slash);
  - every shape FAIL now prints the masked shape and length, never the value.
  The query, connection id, BYPASSRLS proof and provider, organisation and status checks are unchanged.
- The wrapper kit_read_apply_and_clear_v2.sh 6e01c485 differs from v1 only in its comment and READ/READ_SHA. APPLY_SHA b1c9cc13 and CLEAR_SHA 407de13b are unchanged, so K1-K4 still hold for steps 2-3.
- Paste lines: combined v2 b2410a24 and standalone read s2 d6a3aa5b. Each is one line, hash-only, 0 '||', 0 double spaces, ASCII. The s2 line uses REPO repo-a5cfe927, which exists, as v1 did.
ASSESSMENT: ADEQUATE. Widening a READ-ONLY display check is acceptable: the value is only shown for the three identifiers, the revise later matches the exact value, and an unexpected form now fails with a value-free shape, so one more failure costs no extra round.
P3 (non-blocking):
- mask() keeps control characters "as they are"; map [^ -~] to '?' so a terminal escape cannot pass.
- The v2 wrapper comment still says "(1) kit_conn_read_v1".
- The Architect's (b), accepting the formats zeoconnect actually assigned, is broader here than confirmed history. If zeoconnect names its formats, the class can narrow later.

2026-10-24T19:36:36Z DELTA v4 at records 6fe9a6f07 (v3 was superseded before review), read by me. I diffed v2 to v4; the hashes equal the staged copies.
- kit_conn_read_v4.sh 45744c49 differs from the cleared v2 only in:
  - the header;
  - ACCNULL (a jq null test);
  - mask(), which now runs LC_ALL=C tr -c '[:print:]' '?' first (closes my P3);
  - shapeof(), which prints NULL, EMPTY, or the length + a letters-only prefix (at most 12, else "none") + the masked shape. Every FAIL uses it.
  The query and all other checks are unchanged.
- The wrapper kit_read_apply_and_clear_v4.sh 03d9e045 differs from v2 only in its comment (no longer names v1) and READ/READ_SHA. Apply b1c9cc13 and clear 407de13b are unchanged.
- Lines: combined v4 2a7a8cc9 and standalone read s4 d9fcbcad. Each is one line, hash-only, 0 '||', 0 double spaces, ASCII, and differs from v2 only in file name and pin.
ASSESSMENT: ADEQUATE. The operator reruns ONCE with the combined line 2a7a8cc9 (PAGE_REF_HERE = operator-todo-20261024-kit, no added spaces). The v1, v2 and v3 lines are withdrawn.
P3 (non-blocking): shapeof's prefix sed runs line by line on the RAW value. A multi-line value such as "ab-x<LF>REST" would print "ab<LF>REST", which is not value-free. The account id is printed in full on success anyway, so this is not a confidentiality issue. Fix later by computing the prefix after tr '\n' '?'.
