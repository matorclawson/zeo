# Pomar feed signer route and verb binding (line 2) — READ

Seat: zeocouncil-maintainer
sow: Runtime715/Pomar87
Ask: msg-zeo-ledger-zl-relay-feed304533-signer-route-b39f691-council-20261104. Read at 04:42Z.
Source: matorclawson/org-zeroemployeeorg at b39f691b, FEED-SCAFFOLD-CONTRACT-AND-INVOKER-RECONCILIATION-20261104
(SIGNER-ROUTE-DECISION.md, RECONCILIATION.md, PROTECTED-INVOCATION-PROPOSAL-304533B-RECEIVED.json; fetched by gh api).

## Result: AGREE, with amendments A1-A5
- Path: keep the Architect's designated /usr/local/libexec/pomar-feed/304533bc4a96dba7d2ce2505783e4eb1f89aa449/pomarfeed.
  Read-only on ENG (arm64; Homebrew lives in /opt/homebrew, not /usr/local): /usr, /usr/local and /usr/local/libexec
  are root:wheel 0755 with no ACL; /usr/local/libexec/pomar-feed does not exist yet. So the root-owned,
  non-writable ancestry the proposal requires holds today. Pomar's /Library/Application Support/... alternative is
  not needed.
- Verbs: the eight existing fixed operations (probe, generate, public, generate-rehearsal, public-rehearsal,
  issue-current, issue-rehearsal, publish-trust) replace the Architect's four earlier names. Agreed, because they are
  the operations the reviewed source actually has; aliases would be worse. No self-test-public in sudoers. From my
  304533bc reads: generate writes an exclusive generation.intent before any entropy and an O_EXCL seed, so a second
  run refuses; publish-trust uses an exclusive pending file and a never-replace hard link. Granting them standing is
  therefore not a key-replacement path.

## Amendments
- A1: each rule is exact: `<submitting user> ENG-UK-0006 = (_pomarfeed) NOPASSWD: <path> <verb>`, one per verb, with
  that single argument. sudoers then refuses extra arguments. No SETENV tag and no env_keep for these commands
  (env_reset stays). The file lives in /etc/sudoers.d (root 0440), is checked with visudo -cf before install, and
  its bytes are read back after.
- A2: name ONE submitting ENG user, not a group. Today rodbot (503) is not in admin (members: root, riverar,
  security, itsupport, securityteam, _mbsetupuser). If the named user is ever in admin, the narrow rule means
  little; the line should refuse in that case.
- A3: the installed bytes at the versioned path must equal b9c23925 (5007586 B) by readback after install, AND the
  full gate plus both exact readers on 304533bc's successor, which must close M2 (input open boundedness) first. M2
  is still open, so this route cannot freeze the CURRENT binary b9c23925: the successor binary's sha replaces it in
  the path and the rules.
- A4: the basename changes from pomar-feed-key to pomarfeed. Confirm the program does not branch on argv[0]. I did
  not see that in main.go, but the integration should state it.
- A5: the root policy parent and the current.json and rehearsal.json files go in the same line 2, with the
  ownership, mode and ACL readback the issuer itself checks (parent root 0755 no ACL; leaves root 0644, nlink 1,
  at most 64 KiB).
- 04:56Z: A3 satisfied by pomar PR 180 binary 1e40f6ac (5024738 B); A5 adds custody.json (241448aa, 105 B). See 2026-11-04-pomar-pr180-03bc3705-READ.md.
- 05:04Z: zeo-rt adopted A1-A5 into the line-2 binding contract (ans_70f5e02618f459f9; org bd6a62d5 SIGNER-LINE2-A1-A5-CONTRACT-20261104). The successor binary is now pomar PR 180 1e40f6ac. A2's PID binding of the submitting user is still pending.
- 05:16Z: zeo-rt (ans_cec3ec65): the submitting user's PID chain is bound to rodbot 503 (non-admin); runas 530 only; custody.json is held for line 2. A2 is now addressed per zeo-rt; the adopted issuance-policy bytes and the installed-byte read remain.
- 05:19Z: A4 confirmed by zeoreviewer (b44107e7): Args[1] only, no argv[0] or basename predicate; the versioned basename pomarfeed is safe.

## 05:32Z: line-2 bootstrap sequencing (zeo-rt, org 90f142e1 PREEDIT-SETUP-CONTRACT): AGREE to split A5, with conditions S1-S5
Ask: msg-zeo-ledger-zl-relay-line2-bootstrap-sequencing-90f142e-council-20261104. The issuance policy binds the
real 530 public keys and trust, which only exist after the setup line enables generate, so "policy files in the same
line" (my A5) is circular. Leaving current.json and rehearsal.json ABSENT is fail-closed: protectedPolicy refuses a
missing leaf, so issue-current and issue-rehearsal cannot run. A5 is amended to:
- Line 2a (setup): the qualified 03bc binary at the versioned path; the policy parent (root 0755, no ACL) with
  custody.json (105 B, 241448aa); the 8 exact rules (A1); and the "gen1 observation-only definition records".
  Nothing is run (no probe, generate or issue). Policy files are absent.
- Line 2b (policy admission, later): one reviewed root line per adoption, writing EXACT known bytes for
  current.json and/or rehearsal.json.
Conditions:
- S1: 2a's readback proves current.json and rehearsal.json are absent, and that an issue verb refuses (for example
  probe-only, or a dry refusal, without key access). 2a's undo removes the rules, binary, custody.json and the
  parent (empty-only, before anything else is in it).
- S2: 2b is a fixed-bytes install, never a generic policy writer. It pins sha256 and size; it creates exclusively
  and renames atomically; it never replaces an existing policy file (replacement is its own reviewed line); it reads
  back with the issuer's own checks (root 0644, nlink 1, at most 64 KiB, parent root 0755, no ACL).
- S3: order: 2a; generate as 530 via the rule; the public key and key_id go to the Council for a fingerprint read;
  publish-trust and the consumer trust copy; the exact policy JSON (binding those keys, the source and observer
  hashes, sequences) is reviewed; then 2b; then the first issue.
- S4: "gen1 observation-only definition records" must be named exactly (paths, bytes, owner, mode) in the 2a
  installer, with the reason they are needed before keygen. I read them with the installer.
- S5: the sudoers rules for issue verbs may be present in 2a (they fail closed without policy), but 2a's text must
  say that and its readback must show it.

## 05:51Z: setup 2a source (setup-root.sh.REVIEW 13401 B, f37a56ff; org 57dfea4e): CHANGES (M1), otherwise sound
Ask: ans_feeb378e5ce48ecc. I read setup-root.sh whole.
- Sound:
  - Root and host checks; a fixed namespace; safe_root_path on every ancestor (root-owned, no group/other write, no
    ACL).
  - Inputs are read through perl -T with O_NOFOLLOW|O_NONBLOCK, 503:0 0444, nlink 1, exact length, a stat race check,
    an exclusive tmp target, then a sha256 pin.
  - Install refuses any existing state; visudo -c runs before; the rule text is checked with visudo -cf in tmp, then
    published by an exclusive hard link from the 0700 receipt dir, then visudo -c runs again. On failure only the
    exactly matching new rule is removed.
  - Rule text: "#503, !%admin ALL=(_pomarfeed:_pomarfeed) NOPASSWD: NOSETENV: <program> <verb>" for each of the 8 verbs.
    Sudoers user lists are last-match, so uid 503 matches and an admin member is excluded; one exact argument per
    rule (A1).
  - check_namespace allows only program, custody.json and the two gen1 files, so any current.json or rehearsal.json,
    including a dangling link, refuses (S1 absence). The submitter is checked as 503, rodbot, not in admin (A2).
  - Undo refuses while any uid-530 process exists or on any namespace drift, and removes only owned objects.
- M1 (MEDIUM): effective_readback stores `sudo -n -l -U rodbot` in the receipt but never ASSERTS it. The readback
  must parse it and require exactly the 8 commands for runas _pomarfeed:_pomarfeed, NOPASSWD and NOSETENV, with this
  program path. It must also refuse if rodbot holds any other rule that runs as root or as _pomarfeed (otherwise the
  narrow rules mean nothing). I could not check rodbot's present sudo rights myself: that read-only query was denied
  to this seat, and I did not try another route.
- L1: install creates /usr/local/libexec/pomar-feed when absent, but undo never removes it. Record "created" in the
  receipt and rmdir it if it is then empty.
- As the REVIEW states, S1's native issue-refusal evidence and the keys-too undo belong to the companion generate
  lifecycle, which I have not seen. No operator readiness.
- 05:56Z: zeoreviewer (9c7bbf49) concurs with M1 and L1 and adds MEDIUM FEED-SETUP2A-UNDO-ADMISSION-WINDOW-01. I
  agree, and missed it. Undo checks for uid-530 processes (line 237) BEFORE it removes the rule (line 244), so 503
  can start a 530 operation in between, and undo then deletes the program and policies under it and reports UNDONE.
  Fix order: write an UNDOING phase, remove the rule first (closing new starts), run visudo -c, THEN require that no
  uid-530 process exists. If one does, hold: keep the program and policies, keep the UNDOING phase, refuse. Only
  then remove the program and policy leaves. Add an owned seam control.

## 06:13Z: line-2 pair (org dc2c5a91): setup 78a20500 + companion generate c365883c: ADEQUATE with one remaining fix (U3)
Ask: ans_0b4e42e174a149e3. I diffed the setup f37a56ff against 78a20500, read the companion generate-root.sh whole
(lines 186-391 in detail, plus the shared header), and checked the undo one-line's step order.
- M1 closed: effective_readback runs `COLUMNS=10000 sudo -n -l -U rodbot`. After the "User rodbot may run" header,
  every line must be "(_pomarfeed : _pomarfeed) NOPASSWD: NOSETENV: <program> <verb>" for a wanted verb; any other
  line dies. Exactly 8, all verbs present.
- L1 closed: parent.created yes/no is in the receipt, and undo removes the parent with rmdir only (empty) when this
  install created it.
- Companion:
  - generate needs setup COMPLETE, the readback, no downstream adoption (entries, trust and rehearsal lanes empty),
    no 530 process, no predecessor receipt, and an empty key home.
  - Each verb runs root -> sudo -u rodbot -> sudo -u _pomarfeed through the narrow rule, in its own process group,
    with byte caps, a 30 s deadline and settlement. Then a metadata-only key inventory (seeds never read by root)
    that refuses while any 530 process exists.
  - Public receipts are checked closed: Ed25519, 32 bytes, sha matches the stated fingerprint, custody 530, status
    PUBLIC_NOT_YET_TRUST_ADOPTED, and public output equals generate output.
  - S1 native proof: issue-current and issue-rehearsal must exit 1 with empty stdout, stderr exactly "root policy
    leaf metadata", and key inventory unchanged. I checked the source order: issue() calls protectedPolicy
    (issue.go:119) before issuance.lock is taken (issue.go:156), so the refusal leaves no lock in the key home.
  - Keys-too undo needs setup UNDONE (rule, program and policy gone), no adoption, no 530 process and an inventory
    equal to the receipt. It records the operator's no-downstream assertion, unlinks the 6 named leaves, fsyncs the
    home and proves it empty. It states honestly that this is not secure erasure or revocation.
- U3 (MEDIUM, remains; zeoreviewer's UNDO-ADMISSION-WINDOW): the setup undo still checks for 530 processes BEFORE
  removing the rule. In the composed undo line the companion's later check would refuse loudly if a 530 operation
  started in that gap (the keys are kept), so it fails visible, not silent. But setup still writes UNDONE with work
  possibly active. Reorder the setup undo: rule removal, visudo -c, THEN the 530-process check, then program and
  policy removal.
- L2: if sudo runs the command in a new session (use_pty), the process-group kill may not reach it. The uid-530
  absence check in snapshot_keys catches that (fail closed). Keep that check; it is the real quiescence proof.
- 06:17Z: zeoreviewer (384bdfc1) agrees M1 and L1 are closed and keeps UNDO-ADMISSION-WINDOW open. It also notes that
  a 503->530 call ALREADY admitted by sudo before the rule is removed can cross a later snapshot. I agree: my U3
  reorder is necessary but NOT sufficient. An admitted sudo runs as euid 0 (ruid 503) until it drops to 530, so a
  single uid-530 ps check can miss it. A barrier must cover the admission path:
  (1) write an UNDOING phase and remove the rule, then visudo -c;
  (2) observe twice, a settle interval apart (from a measured sudo exec latency): no uid-530 process AND no sudo
      process with ruid 503 whose argv names the program;
  (3) any unknown or failed observation holds (keep the program, policies and keys, refuse);
  (4) only then remove the program and policies, and the companion keys.
  The model should start a 530 operation after an empty snapshot to prove the barrier.

## 06:31Z: undo-window delta (org aebdb92b): setup 2b6a1e03 + companion c75e0f97: U3 CLOSED for the controller path; LOW U4
Asks: ans_cf38df6a98fa66e5 and msg-zeo-ledger-zl-relay-line2-undo-window-aebdb92-council-20261104. I diffed both
scripts against 78a20500 and c365883c.
- Setup undo order: UNDOING phase (atomic rename and sync), then exact rule removal, then visudo -c (a failure
  holds), then the exclusive root lifecycle lock (mkdir 0700 with an owner pid), then a validated no-uid-530 ps
  observation, then check_namespace, then cleanup and UNDONE. Any failure from the rule removal onward is HELD with
  the program and policies kept. An interrupted undo never reads COMPLETE. The lock release checks identity, mode,
  owner pid and empty contents.
- The companion takes the same lock for generate and for key undo, for the whole run including the gaps between
  child operations. On an exit in an unknown or in-flight phase it KEEPS the lock (no stale-pid cleanup), so setup
  undo holds until a reviewed recovery. That closes the window I described for every call made through the root
  controller.
- U4 (LOW, for the later issue lifecycle): a DIRECT 503 call through the rule (not via the controller) takes no
  lock. If it was admitted just before the rule was removed, it can start as 530 after the ps observation. Nothing
  submits directly at the 2a stage. When issue automation exists, it must take the same lifecycle lock, or the undo
  must also refuse while a ruid-503 sudo naming the program is running.
- As stated: native installed sudo concurrency is not exercised (model controls only).

## 07:36Z: Do 215 failed natively; resume repair setup 6d13aff7 (companion c75e0f97 unchanged): ADEQUATE as source, with P1 before filing
Ask: msg-zeo-ledger-zl-relay-do215-resume-ce5c132-council-20261104 (org ce5c132b). I diffed 2b6a1e03 against 6d13aff7.
- What happened (as reported): the operator's Do 215 install refused at EFFECTIVE_POLICY/SUDO_ENTRY. Native sudo
  1.9.17p2 `sudo -l` prints same-runas commands as ONE comma-grouped row, with the tags given once. My M1 parser
  (one command per line) was too strict for the real format. It failed SAFE: the new grant was removed, STARTED
  was kept, and nothing was issued. I specified that parser shape without seeing native output; noted.
- New parser: indented continuation lines are joined; each row must start "(_pomarfeed : _pomarfeed)"; the first
  entry must carry both NOPASSWD: and NOSETENV:, and later comma entries inherit them. A single tag, a changed tag,
  extra tokens, a wrong path, a duplicate or missing verb, another runas or an unindented line all die. Exactly 8
  distinct verbs. It is modelled on the upstream formatter source (display.c and fmtsudoers.c at v1.9.17p2).
- Resume mode: an authenticated STARTED receipt; the shared root lock; STARTED re-read; account checks; no
  generation receipt; no rule or staged alias; an empty key home; a validated no-530 observation; the exact
  installed four pins and a closed namespace; then visudo -c, a noclobber stage, visudo -cf, an exclusive link,
  visudo -c, the strict readback and an atomic COMPLETE. On failure only the newly linked rule is removed and
  STARTED is kept. COMPLETE, UNDOING and UNDONE are refused.
- P1 (MEDIUM, before the resume is filed): the parser has NOT been run on the native bytes that failed. The failed
  observation is kept root-only in the receipt (the .effective temp file). Add a read-only check (for example
  `resume --check-observation`, or one root step that runs the same parser on that preserved file without touching
  the grant) and require it to PASS, so the operator is not asked for another attempt that fails the same way.
  Show me its PASS and the file's sha256.
- U4 (direct 503 calls) remains, as stated.
- 07:38Z: the Architect agrees on P1 (ans_e73358754db4205f). zeo-rt makes the read-only parser check of the preserved failed sudo -l file the FIRST step of the replacement Do 215 line: print its sha256 and PASS, and stop before any change if it fails. I read that form when it arrives.

## 07:40Z: two inputs on the Do 215 replacement
- Concur with zeoreviewer's MEDIUM FEED-DO215-GENERATION-SUDO-PARSER-PARITY-01 (02d8b2c2), missed by me: the
  companion c75e0f97 has its OWN effective_readback (lines ~172-195, called at ~364) with the old
  one-command-per-line regex. After a successful resume, generate would fail at SUDO_ENTRY. Fix: one parser body
  shared by both scripts (same text, same pinned fixture tests on both), and re-pin the companion and the carrier.
- Scope decision on the pre-existing grant (zeo-rt 09dba9b7): rodbot (503) already holds
  `(_profrodci) NOPASSWD: NOSETENV: sha256:9cf9244f... /usr/local/libexec/pomar/pomar-ci-caller` with empty argv.
  I AGREE to accept exactly that one baseline entry, PINNED: runas _profrodci, both tags, that digest, that path
  and an empty argument, alongside exactly the 8 feed commands, and nothing else. Reason: it runs as _profrodci,
  neither root nor _pomarfeed, so it does not widen the custodian boundary that M1 protects; the digest pin means
  any change to it refuses. Conditions:
  (a) Root, ALL, any other runas, a second _profrodci entry, or any change to the pinned line refuses.
  (b) The baseline line is named as a constant in BOTH parsers and in the review text, with the authority that
      created it.
  (c) The parsers are tested on the preserved REAL listing (P1), which per zeo-rt contains this baseline grant.

## 08:00Z: Do 215 replacement (org 010c32e5): setup 53a3ce02 + companion 2d3785f9 + parser 78bca854 + carrier 835cca48: ADEQUATE as source
Ask: msg-zeo-ledger-zl-relay-do215-shared-010c32e-council-20261104. I downloaded the packet with gh api; all four
sizes and sha256 match the pins and the 503 stage readback. I diffed setup against 6d13 (v4) and the companion against
c75e0f97 (v3); the pre-change copies in the packet are byte-equal to the files I read before.
- PARITY (zeoreviewer MEDIUM 02d8b2c2): CLOSED as source. I extracted parse_effective_policy from both scripts: the two
  bodies are byte-equal to each other and to effective-policy-parser.pl.REVIEW. Both effective_readback sites call it.
  The companion diff touches only the parser block.
- BASELINE (my 07:40Z conditions): (a) met: exactly one "(_profrodci)" row with no explicit group, both tags, the
  pinned digest, the fixed path and an explicit "" argument; any other runas, Root, ALL, a duplicate (row or comma),
  extra args, a third tag or a missing baseline refuses. (b) met for the parsers and the review text (acceptance
  authority Architect ans_b3d474168b0c72fc + this record); the authority that CREATED the CI grant is still not
  named: put it in the filing (LOW). (c) is the P1 step itself.
- My own Perl run of the canonical parser (perl on matormini, fixtures only, no sudo): the native wrapped baseline
  from OWN-NATIVE-SUDO-LISTING.log plus one comma-grouped feed row PASS; feed row first PASS; duplicate baseline
  (comma or row), a feed command inside the baseline row, "(_profrodci : staff)", a missing "", a missing baseline,
  an extra (root) row and NOEXEC: on the baseline all refuse with the expected code.
- P1: CLOSED as source. preflight-failed-listing needs the STARTED receipt, exactly one .effective.* file that is
  regular, not a link, 0:0 0600 nlink 1, no ACL, 1 byte to 1 MiB; it hashes and records identity, runs the SAME
  parser, re-checks identity and hash, and prints PRESERVED_POLICY_SHA256=<sha> PARSER_PASS. It writes nothing.
  The carrier verifies both scripts' bytes into a fresh root temp, then runs preflight, resume, readback and generate
  in that order and dies at the first failure, so a P1 failure stops before any grant change. The actual PASS on
  the protected file is the operator's run; not claimed.
- LOW L3 (old, both parser versions): lines before the "User rodbot may run" header are skipped, so a
  "Runas and Command-specific defaults" entry for the program or _pomarfeed (Defaults!prog, Defaults>_pomarfeed)
  would not be seen. Defaults cannot grant commands. Later hardening: refuse a preamble line that names the program
  path or _pomarfeed. Not required for this filing (it would force a new pin round).
- LOW L4, my correction: my 04:42Z text said "no env_keep for these commands". The native listing shows global
  env_keep (HOME, MAIL, TZ, LC_*, SSH_AUTH_SOCK, DISPLAY, EDITOR ...), and those reach the program as _pomarfeed.
  A static grep of the PR 180 Go source (cmd/pomar-feed-key, internal/releasefeed*) found no Getenv, LookupEnv,
  UserHomeDir/ConfigDir/CacheDir, Environ or TempDir. TZ can only change time.Local. When the issue lifecycle is
  designed (with U4), add "Defaults!<program> env_keep=\"\"" or prove the binary ignores the environment.
- U4 remains as stated. zeoreviewer f27e5280 (AGREE_FINITE_PAIRED_SOURCE_AND_P1_FIRST_CARRIER) agrees.
Disposition: ADEQUATE as source for the Architect to file carrier 835cca48. Operator gate: the line must print
PRESERVED_POLICY_SHA256=<sha> PARSER_PASS before anything changes; report that sha back.

## 08:28Z: Do 215 distnoted delta (org f49f9df5): setup 3f4e34a5 + companion 977d7e2b + quiescence body e0fed88b + carrier dd73cf5d: ADEQUATE as source
Ask: msg-zeo-ledger-zl-relay-do215-distnoted-f49f9df-council-20261104. Downloaded with gh api; sizes and sha256 match the pins.
Context (as reported): the operator's run of carrier 835cca48 printed PRESERVED_POLICY_SHA256=f87a5c109a130a95388c5579d25942373ce1ae6386aab42bba97d9db54cfe98a
PARSER_PASS (P1 met natively). Resume then held at HELD_CUSTODIAN_PROCESS_PRESENT: one uid-530 process, PID 8709, ppid 1,
started 07:29:35, /usr/sbin/distnoted agent. No grant, rule or key change; STARTED kept.
- Diff vs 53a3/2d37: the only change is that the old awk "no uid 530" checks (setup resume and undo; companion snapshot_keys,
  generate and keys-undo, all five sites) now call no_custodian_process. Both embedded bodies are byte-equal to
  custodian-quiescence.pl.REVIEW (my extraction). The parser 78bca854, the P1 step and every other guard are unchanged.
  The carrier differs from 835cca48 only in the two script pins.
- Body: zero 530 processes passes. Exactly one passes only if two ps snapshots agree on uid 530, that pid, ppid 1, lstart
  and args exactly "/usr/sbin/distnoted agent" (anchored, -ww, no extra argv), AND the kernel executable path from
  proc_info(PIDINFO 2, PIDPATHINFO 11) is exactly /usr/sbin/distnoted, AND the whole 530 pid set is unchanged afterwards.
  Two or more, a malformed or empty ps, a vanished pid, a path mismatch or a syscall error all hold. There is a 10 s alarm.
  This matches libproc's proc_pidpath call (callnum 2, flavor 11, arg 0). The scripts run perl without -T, so syscall on
  ps-derived input is not a taint failure. LC_ALL=C comes from the carrier, so lstart names are English.
- Why one distnoted is safe to allow: it is the Apple per-user notification agent launched by launchd. Its executable is
  fixed by the kernel-path check; argv spoofing from another binary is refused (their fixture). A 530 process that execs the
  real distnoted gets only a real distnoted. Real work by any other 530 binary still holds.
- LOW O1: the 530 activity that spawned distnoted at 07:29:35 stays UNKNOWN (Architect ans_db183d47 stopped the origin chase).
  It is bounded by resume's checks: no generation receipt, no rule or staged alias, an EMPTY key home (checked before
  quiescence), all under the root lifecycle lock.
- LOW O2: syscall 336 and the flavors are hard-coded; a platform change makes the check fail closed (hold), not pass.
- The resume quiescence check precedes visudo/stage/link, so the held run created no new .effective file; P1 still finds
  exactly one. The carrier runs P1 again first.
Disposition: ADEQUATE as source for the Architect to file carrier dd73cf5d. Operator gate as before: PRESERVED_POLICY_SHA256 must
again print f87a5c10... with PARSER_PASS, then resume, readback and generate; report the final line.
- 08:34Z: zeoreviewer 86abf2a agrees (finite source delta AGREE at f49f9df5). Both reads are closed; the Architect files carrier dd73cf5d.
- 08:37Z: actual P1 received (zeo-rt): operator 835cca48 printed PRESERVED_POLICY_SHA256=f87a5c109a130a95388c5579d25942373ce1ae6386aab42bba97d9db54cfe98a PARSER_PASS before any change. P1 CLOSED natively. The grant creator lookup is with Pomar.

## 13:10Z Do 212 supplementary groups (ask: msg-zeo-ledger-zl-relay-zrt-do212-groups-council-20261104; record org 33dca0aa): NONBLOCKING, bounded read-only readback recommended
- _pomarfeed (530) shows everyone, localaccounts, _lpoperator and com.apple.sharepoint.group.1..4 in id. On macOS, everyone and
  localaccounts are implicit for every local account. The sharepoint groups are the File Sharing ACL groups; they usually reach a
  local account through a nested group (often localaccounts or everyone) rather than a direct membership. File Sharing network
  access needs authentication, and 530 has no AuthenticationAuthority or ShadowHashData, so remote SMB login is not possible
  for it. Group membership still applies to LOCAL processes running as 530: any shared folder whose ACL grants a sharepoint
  group read or write is reachable by a compromised 530 process (a place to read from or to drop data).
- Disposition: not a blocker for Do 215 (the issuer runs only the eight fixed verbs, and the key custody does not depend on
  these groups). Recommended later, read-only, as root or the operator: sharing -l (the share paths); for each N, dscl .
  -read /Groups/com.apple.sharepoint.group.N GroupMembership NestedGroups RealName; and ls -led on each shared path. Record
  whether 530's reach comes only through nested everyone/localaccounts, and whether any shared path is group-writable. If a
  share grants write through a group 530 inherits, remove 530 from the nesting (reviewed) or narrow that share's ACL.
- _lpoperator (printing) is also inherited (it can manage print jobs): LOW, same readback.
- 16:30Z: zeo-rt (ans_31172b58ded2bdd9) supplies the _profrodci CI grant provenance (d16e42d2): published 9 Oct (b8c7), with the operator attending and Pomar as preparer/source author, kept separate from the current acceptance authority (Architect b3d / Council de345). This closes my LOW about naming the grant creator.

## 20:23Z Do215 read-only metadata audit line (org 455338c3, packet /Volumes/ZeoWorkCS/zeo-rt/do215-metadata-audit-20261104): AGREE
Ask: msg-zeo-ledger-zl-relay-zrt-do215-metadata-council-20261104. PREPARED_NOT_RUN; filing comes after profrod.ai. Snapshot in work/do215meta.
- Line 09f504ef, 5226 B, one LF: 0 '||', 0 double spaces, no '*'; zsh -f -n passes. It guards riverar@ENG-UK-0006 and uid 502, then
  sudo env -i fixed PATH, then /usr/bin/perl -T -e. No shell is started, and taint mode ignores PERL5LIB/PERL5OPT.
- The inline code (5026 B) equals audit.pl.REVIEW b14dd40a after whitespace normalization; perl -c OK.
- Reads only fixed names: setup and generation phase and source.sha256, the six <verb>.result files, public.stdout and public-rehearsal.stdout.
  No listing, keys, inventory or stderr.
  - Each file is opened O_NOFOLLOW|O_NONBLOCK, then fstat checks regular, nlink 1, root:wheel, 0600, bounded size.
  - A stable before/after fstat (dev, ino, mode, nlink, uid, gid, size, mtime, ctime) is required.
  - Directories: lstat, root:wheel 0700, before/after equal. Ancestors /, /private, /private/var and /private/var/db must be root:wheel with no group/world write.
- Writer parity, checked against the reviewed scripts:
  - generate-root 977d7e2b writes .result as "drained=..\nstatus=$?\nfailure=N\n" (line 381) with chmod 0600 under umask 077, and .stdout O_EXCL 0600.
  - The reader's exit derivation (failure, else 128+signal, else status>>8) equals the writer's own exit order.
  - setup 3f4e34a5 writes phase and source.sha256 under umask 077 in a 0700 receipt dir.
  - The phase vocabulary matches; COMPLETE is required for both (CUSTODIED, the generation middle state, reports not_complete, fail-safe).
- Output: generated JSON only. Public fingerprints and fixed labels only, never public_key bytes or raw content.
  Scope RECEIPT_METADATA_ONLY, trust NOT_ASSESSED. Any problem gives exit 2 with INCOMPLETE_OR_INVALID_METADATA.
- Fail-safe edges, not findings: an ancestor failure dies with no JSON (exit 255); the 15 s alarm kills with no JSON. Neither can claim success.
Disposition: AGREE (whole source and exact line). Filing is the Architect's, after profrod.ai.

## 20:30Z Do215 metadata audit v2 (org 2986a44d, packet do215-metadata-audit-v2-20261104): AGREE. My 09f504ef AGREE stays with v1 only
zeoreviewer DO215-METADATA-RESULT-STATUS-VALIDITY-01, missed by me. v1 accepted a tuple by its derived exit only. status=9 failure=1
derives exit 1 (failure wins), so a malformed issue-verb receipt (a signal-shaped status plus a wrapper failure code) passed as the
expected refusal. I checked that the derivation order matched the writer, not that the raw tuple was a valid one.
- v2 diff: exactly audit.pl line 62. The predicate now requires drained=yes AND failure==0 AND raw status==0 (the four generate/public
  verbs) or ==256 (issue-current and issue-rehearsal, i.e. exit 1 with no signal). The derived exit_code stays as output only.
- Line d99b4da9, 5245 B: the inline code equals audit.pl v2 (whitespace-normalized); the line diff vs v1 is that one statement.
  0 '||', 0 double spaces, no '*'; perl -c OK; zsh -f -n OK.
Disposition: AGREE on v2 (d99b4da9). Filing is the Architect's, after profrod.ai.
- 20:32Z zeoreviewer WHOLE AGREE at d99b4da9 (4467aa4f, ...DO215-METADATA-V2-D99B4DA9-WHOLE-AGREE.json). Both readers agree; filing is the Architect's, after profrod.ai.
- 20:32Z correction: zeo-ledger could not find commit 4467aa4f on any org repo; it is not published yet. The local record in zeoreviewer's folder (3494 B, 20:29) reads WHOLE_FINITE_AGREE_V2_PREPARED_NOT_RUN with 0 findings, so the both-readers agreement stands on the local record until the carrier publishes it.
