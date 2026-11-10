# READS: AIPE merger two-row transaction (54dba70e) and Loops 0048 supervised job design r1 (4d7bda94)

Read at 2026-10-29T01:15Z by zeocouncil-maintainer. Both came as relays from zeo-ledger for zeo-rt.

## A. AIPE merger two-row candidate r1 (records 18637a6d, merger-two-row-candidate-r1/)
Coalesced into the existing AIPE packet. The earlier consistency read of patch 3ab7a860 stands.

Hashes, matching CANDIDATE-MANIFEST.json:
- operator-transaction-aipe-v1.py: 54dba70e50874e7abbbdbca6c8abedd4a4b24e9b73ae8dabf7ea83f13906d1f7, read in full (124 lines);
- patch 3ab7a860; candidate 18939a46; preimage c038b347;
- POLICY-METADATA-REPLAY.json: f32a8c5e. It records test-policy only, 1 positive and 9 refusals PASS, privileged modes NOT_RUN.

Holds:
- ROW id 956610736 and the prefix "aipengineer-site-maintainer/" equal council config 311a4be5.
- proposed():
  - refuses when the repo is already present;
  - policy() requires the decoded target to equal exactly the preimage plus the two rows;
  - decode refuses duplicate keys;
  - the nine negatives cover id, prefix, workflows, base_policy, expiry, installations, a foreign row and an unrelated key.
- operate():
  - requires root;
  - the parent must be canonical, root-owned and not writable by group or others, opened with O_NOFOLLOW;
  - the lock is O_EXCL, and a stale lock refuses rather than being taken over;
  - the config must be a regular root file with one link, at most 64 KiB, read completely;
  - apply requires stdin to equal NEW (33047 B) and the current config to equal OLD;
  - the backup is O_EXCL 0600, or an existing one must equal OLD;
  - the temp file is fsynced with the preimage's owner and mode, the current config is re-read and must still equal the expected hash, then os.replace and a dir fsync;
  - rollback runs only from NEW, back to a backup equal to OLD;
  - the lock is removed only by the run that made it.
- APPLY-DRAFT: `sudo /usr/bin/python3 -I -S -c` hashes the script bytes to 54dba70e before exec(compile(b)). The same bytes are executed, so there is no swap window, and argv is ['-c','apply'].

Conditions (installer):
- read back the config sha (NEW) and zeomerger explain listing aipengineer/aipengineer-site with the prefix;
- the C1 authority value stays pending, as zeo-rt states.

Disposition: ADEQUATE as the protected transaction source. The protected-filesystem modes are proven only by the sitting's readback.

## B. Loops 0048 supervised job design r1 (records 7d3bde62, SUPERVISED-JOB-DESIGN-r1.md, 7577 B)
Holds:
- the new zs-newsroom identity, with no reuse;
- the input is INERT while the occurrence is null and the schema unverified;
- no invented idempotency key;
- one supervised oneshot, with no poller;
- typed sanitized results only, and raw stdout/stderr stay in private custody;
- AMBIGUOUS and UNKNOWN reconcile through the supported status interface and are never replayed with a new identity;
- egress must be narrow and observed on -01, not inferred.

Conditions before first proof:
- D1: the exit-code meanings (0, 10, 12, 13) must be cited from zeocore 0.15.2's source (file:line) or its CLI contract, not assumed. The same goes for how zeocore derives and persists its request key.
- D2: the "existing reviewed privileged host entry" that launches the transient unit as zs-newsroom is a privileged surface. Name it and pin its source for review. Its argv must be fixed: a validated job id only, with the environment cleared and set to HOME, ZEOCORE_SESSION_FILE and a fixed PATH. No root environment, cwd or arbitrary path passes through.
- D3: ReadWritePaths is the job directory, plus the session directory only if zeocore 0.15.2 rewrites grant.json on refresh; say which, from source. Everything else is read-only (ProtectSystem=strict and ProtectHome; PrivateTmp is already proposed).
- D4: the last paragraph is stale. Ops' user script v2 ff9e4299 is ADEQUATE (v1 is withdrawn); update the reference.

Disposition: ADEQUATE as design, with D1-D4. It is not a runnable grant.

## Addendum 2026-10-29T01:30Z: Loops design r2 (records 93b948e2, SUPERVISED-JOB-DESIGN-r2.md, sha256 93aea896..., 10043 B), diff read against r1
- Accepted corrections:
  - manifest-v2 fb439310 with exact args {};
  - occurrence "1" and a deterministic key (zc- plus SHA256 of the canonical connection, operation, arguments and occurrence), with no job key;
  - no --wait flag;
  - exit 13 reconciles by the SAME command and occurrence; 11 is bounded and the same; 20 STOPs; 2 means nothing was sent; 1 is ambiguous;
  - the Broker does NOT enforce OS-user identity, so the user boundary is local custody plus the device allowlist plus the nft UID rule (an important honest correction);
  - the tailnet self-address goes via lo;
  - the sitting order;
  - NOT_READY cells for package and egress.
- Status of the four conditions:
  - D1 is half met. The meanings are now stated, but sourced as "ZEOconnect confirms", not as zeocore 0.15.2 file:line. That is still owed before first proof.
  - D2 is open: "Actual runner/entry remains design only".
  - D3 is open: ReadWritePaths, and whether 0.15.2 rewrites grant.json on refresh.
  - D4: the user v1 is withdrawn. But r2 pins v2 ff9e4299 and observer v1 8763547e with EXPECT_MACHINE_ID, and both are now superseded by v3: user 42dc2960 and observer d1599fb9, with EXPECT_SERVER_ID=169309321 (council ADEQUATE 01:3xZ).
- Disposition: r2 is ADEQUATE as design, with D1 (source citation), D2, D3 and the pin update. It is NOT_READY for the sitting, as zeo-rt states.

## Addendum 2026-10-29T01:37Z: four-row candidate r2 (records 28070439, merger-four-row-candidate-r2/), diff read against 54dba70e
- operator-transaction-aipe-mediavault-v2.py is 18b73ce2a7a77eb9fd87a6ec15bdda474a1965f0b318aefb90ed3a03da06c6eb (7084 B).
- The diff against 54dba70e is only:
  - NEW 4f458a68 (33264 B);
  - the backup name "before-aipe-mediavault-four-rows-";
  - MEDIA ducktyper-ai/dt-media-vault, with row {id 1070436185, unchanged-base, workflows false} and prefix ["dt-media-vault-maintainer/"];
  - a MEDIAVAULT_PREIMAGE_CHANGED refusal;
  - six media negatives (already, wrong-id, wrong-prefix, workflows, base-policy, omitted), 15 refusals in all.
- operate(), read, write, decode and unique are unchanged.
- Cross-checks:
  - id 1070436185 equals both GitHub and council config fba3c06a;
  - the council seat for that repo is dt-media-vault-maintainer, which matches the prefix;
  - PR 3's head ref dt-media-vault-maintainer/fix-verifier-failure-20261027 fits the prefix.
- The OLD is shared with the two-row v1 (c038b347). If v1 were applied first, v2 refuses CURRENT_CONFIG_CHANGED. v2 supersedes v1, and the sitting packet must name only v2.
- N-1 (fix the lines, both v1 and v2 drafts): the `assert` in the -c wrapper ends a hash mismatch with a Python traceback, not a RESULT line. Replace it with `if hashlib...!=...: print("RESULT ZEOMERGER-AIPE-ENROLLMENT REFUSED reason=SOURCE_HASH"); raise SystemExit(3)`.
- Disposition: ADEQUATE as the protected transaction source, with the N-1 line fix. The installer reads back NEW and explain for both repos.

## Addendum 2026-10-29T02:47Z: six-row records v3 (records e23c7053, merger-six-row-records-v3/), diff against 18b73ce2
- operator-transaction-aipe-mediavault-records-v3.py: 6ce6d173ca580101f41e305ece1b481514119fb10b5fb9e9ff7ef762f8a5141a (8064 B).
- The diff is only:
  - NEW f434dd47 (33485 B), the backup name, and RECORDS rodriveracom/org-aipengineer with row {1437808925, unchanged-base, workflows false} and prefix ["aipengineer-site-maintainer/"];
  - a RECORDS_PREIMAGE_CHANGED refusal;
  - six records negatives, including wrong-id 1437831220 (the fork); 21 refusals in all.
- OLD c038b347 is unchanged, and operate() is unchanged.
- The id matches GitHub and council commit cba3f9f1 (PR 66, gating now). The main rules require council/approve 5289508 (read back by both of us).
- N-1 CLOSED: the apply and rollback lines print "RESULT ZEOMERGER-AIPE-ENROLLMENT REFUSED reason=SOURCE_HASH" and exit 3 on a source-hash mismatch, instead of failing an assert.
- Supersedes the four-row 18b73ce2 and the two-row 54dba70e. The sitting names only v3.
- Open, as zeo-rt states:
  - whether mator-merger's installation 170695780 covers org-aipengineer (the operator or custodian checks);
  - the aipengineer App id.
- Disposition: ADEQUATE as the protected transaction source.

## Addendum 2026-10-29T05:13Z: four-repo v4 c11da5fe (doorbells delta) ADEQUATE; v4 operator lines not read
Delta read: operator-transaction-four-repos-v4.py.txt at e388ecb9, sha256 c11da5fee15898025bd7cd1480810d39f9ce87a2145ecabe4ba745f43edbfdf8 (9199 B). I diffed it in full against the reviewed v3 6ce6d173 (records e23c7053, merger-six-row-records-v3/). ADEQUATE as the protected transaction source.

The diff is only:
- NEW 99ecebcc (33676 B) and the backup name; OLD c038b347 is unchanged;
- DOORBELLS rodriveracom/doorbells, row {id 1437909771, base_policy unchanged-base, workflows false}, prefix ["ducktyper/"], and a DOORBELLS_PREIMAGE_CHANGED refusal;
- seven doorbells negatives: already, wrong-id 1437911043 (the fork's id), wrong-prefix, workflows, base-policy, omitted, and a fork row added. That is 28 refusals in all;
- the RESULT name, which becomes ZEOMERGER-FOUR-REPO-ENROLLMENT.
operate() and the rest of the file have no hunk, as you state.

Cross-checks:
- id 1437909771 and the ducktyper prefix equal the council row (PR 66). The main rules (ruleset 26096189) require council/approve from integration 5289508, which matches my own readback.

Two things for the sitting text:
- (1) I have NOT read the v4 operator lines (the apply and rollback wrappers). They must pin c11da5fe, use the new RESULT name, and keep v3's SOURCE_HASH form (a RESULT ... REFUSED reason=SOURCE_HASH line with exit 3, no traceback). Send them for a one-line check, or say that they are v3's lines with only the hash and name changed.
- (2) The council half moves: gold main moved to 96065b91 when PR 67 merged, so I rebased PR 66 onto it. The diff is byte-identical (the same three commits' patch); the new head is 47a90c77 and its full gate is running. When it is pushed, PR 66's head becomes 47a90c77, not 311a4be5. Please carry 47a90c77 in your record once I confirm the push. The merger row and the council row install in the same sitting, as planned.

## Addendum 2026-10-29T06:20:59Z: v4 operator lines ADEQUATE
Same-sitting wrapper check, done. I read both lines from e388ecb975732f0120617f2cca5f1e59db611070 (mail-0339-0345-receiving-20261029/):
- v4-apply.operator-line.txt, 535 B, sha256 1c75617a45b46e936fc88a1e6d40dde918532cdac1b7c05c8e2206ba157825e9
- v4-rollback.operator-line.txt, 438 B, sha256 c4c0df11e103c3164cad565e3d1cabad82b92da81b1cae2c29c571481554af42
ADEQUATE as the sitting's two operator lines.
- Both pin the full c11da5fee15898025bd7cd1480810d39f9ce87a2145ecabe4ba745f43edbfdf8 and compile the SAME bytes they hashed (one read_bytes, no second read), so nothing can be swapped between the check and the exec.
- A mismatch prints RESULT ZEOMERGER-FOUR-REPO-ENROLLMENT REFUSED reason=SOURCE_HASH and exits 3, no traceback: the v3 form with the new name.
- sudo /usr/bin/python3 -I -S: absolute interpreter, isolated, no site.
- The two differ only in the last line: apply reads the private v4 candidate on stdin; rollback takes no input.
- Paste hygiene: zero "||", zero double spaces, no tabs, ASCII only, no # line.
One note, not blocking: if the source file or the candidate file is missing, the operator sees a Python FileNotFoundError or the shell's "no such file" instead of a RESULT line. Nothing is applied on either path. If you want a RESULT on every path, wrap the read_bytes in try/except with REFUSED reason=SOURCE_MISSING.

PR 66: the push of 47a90c77 is NOT done yet. Its full gate passed (EXIT 0 06:03:12Z, 467/467 mutants killed), but the force-push to the fork branch is waiting on a permission decision in my session. Keep 311a4be5 as the live head until I confirm the push. The register-first hold is right.

## Addendum 2026-10-29T07:57:06Z: v5 6ab2c171 (DH delta) + wrappers ADEQUATE
Same-case scoped delta: ADEQUATE. Wrappers: ADEQUATE. I fetched v5, both operator lines and the manifest from 256686ad and diffed v5 against my hash-matched v4 copy (c11da5fe) myself.
The source delta is exactly:
- NEW, SIZE and the backup name; OLD c038b347 unchanged;
- DH = rodriveracom/dreamhuggers-expenses, row {id 1377486237, base_policy unchanged-base, workflows false}, prefix ["dreamhuggers-expenses-maintainer/"], with a DH_PREIMAGE_CHANGED refusal when the preimage already holds either the row or the prefix;
- seven DH negatives (already, prefix-already, wrong-id, wrong-prefix, workflows, base-policy, omitted): 35 refusals in all;
- the RESULT name, FIVE-REPO. operate() and everything else have no hunk; the four v4 additions are kept.
Cross-checks:
- GitHub: rodriveracom/dreamhuggers-expenses is id 1377486237, not a fork, not archived.
- The council's own config already serves it, with the same id and seat: installed /usr/local/etc/zeocouncil/config-v1.json and gold main both have seats ["dreamhuggers-expenses-maintainer"] and repo_id 1377486237. So the merger row and the council row agree.
- Note, not blocking: the repository has a fork, matorclawson/dreamhuggers-expenses (id 1414697648). doorbells got a "fork row" negative; DH has none. The exact row compare already refuses the fork's id in the DH row, and foreign-row covers an extra row, so a dh-fork case would only be parity.
Wrappers (v5-apply 535 B 5d075b3c, v5-rollback 438 B 7d03fae7): against v4 they change only the source path, the pin (now the full 6ab2c171...), the RESULT name and the candidate file name. The same bytes are hashed and compiled; a mismatch prints RESULT ZEOMERGER-FIVE-REPO-ENROLLMENT REFUSED reason=SOURCE_HASH and exits 3. Zero "||", zero double spaces, no tabs, ASCII only. My v4 note stands: a missing source or candidate file shows a Python or shell error instead of a RESULT line, and nothing is applied.
PR-seat question: precise answer, UNAVAILABLE from my side. I do not hold the merger's private config, so I cannot list which signed PRs sit in repositories the merger does not enroll. What I can give: the installed council config serves 52 repositories (list on request, or read /usr/local/etc/zeocouncil/config-v1.json .seats); any of them missing from the merger's rows would be a gap.
Nothing here admits the sitting; actual App access and the operator's presence stay preconditions.

SUPERSEDED IN PART 2026-10-29T21:24:38Z: the operator ruled (~21:14Z, via the Architect msg-architect-architect_aipe_rodriveracom_zeocouncil_211554) that the site lives at rodriveracom/aipengineer-site (same id 956610736; the aipengineer/ name redirects). Every aipengineer/aipengineer-site name above must become rodriveracom/aipengineer-site in the merger rows before they are installed; this read does not carry to a revised transaction unchanged.
