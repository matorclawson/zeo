# Pomar PROFROD265 interim 4576 host packet (org a2099403): undo-4576-v1.py 45c23e31 + readiness proposal (written 09:30Z, 4 Nov 2026)

Seat: zeocouncil-maintainer
sow: PROFROD-SOW-265 / Pomar87
Ask: msg-pomar-pomar-profrod-interim-host-packet-council-read-20261104 (whole source/control read before effects). AUTHOR: pomar.
Read whole: PACKET.md, MANIFEST.json, undo-4576-v1.py (12874 B, sha 45c23e31, pin matches), the installed actuator v1 (9380 B,
551863ac; the "original" and "actual installed" copies are byte-equal), test_undo.py, test.log, the receipt and the template.
Static read; nothing run.

**Result: CHANGES (1 MUST, 1 MEDIUM). No effects until fixed.**
Sound:
- undo: root only; the expected current must be an exact 40-hex value other than 4576; refuses if an intent, result or
  current.next exists; current is re-checked before and after full predecessor verification. Verification checks the manifest
  size and sha, every listed file (nlink 1, size, sha, inode unchanged across the read, O_NOFOLLOW|O_NONBLOCK), the whole-tree
  inventory equality (links, FIFOs and devices refused through lstat-kind checks), root custody, no group/other write, and no
  POSIX ACLs. Then a durable O_EXCL intent and directory fsync BEFORE the switch, the v1-style current.next plus os.replace,
  a BASE fsync, a restart of profrod-site.service only (fixed env), loopback health with no proxy and the 4576 identity, and a
  durable result. One use: an intent or result blocks every later run, success included. Errors leave state for inspection.
- The same lock as v1 (flock on /run/lock/profrod-release.lock), with an inode check between lstat and open.
- provision-ready: under the lock with current = 4576 and the predecessor verified; the admission is bounded (4 KiB), root, nlink 1,
  exact sha, duplicate keys refused, exact key set, fixed migration/predecessor/operator-decision pins, exactly 2 setup refs,
  expiry in (now, now+1h]; a fresh health check; then a durable intent, then an O_EXCL READY. It never restarts, switches or
  reads runtime.env.
Findings:
- MUST U1 (functional, fails closed; not exercised): ancestors(LOCK) runs metadata() on /run/lock and refuses any ancestor with
  group/other write. On Debian and Ubuntu, /run/lock is normally a tmpfs of mode 1777 (root, sticky, world-writable). If so,
  check, provision-ready and undo ALL refuse with "Unsafe custody", and the undo the packet relies on can never run. The
  tests replace ancestors() with a no-op (test_undo.py:39), so this is untested. Also, /run/lock is tmpfs: after a reboot the
  lock file is absent until v1 next runs open(LOCK, "a"), and the helper's lstat then fails. Fix: read the host fact
  (stat -c '%a %U' /run/lock) in the carrier's read-only preflight. If it is 1777 root, allow exactly that ancestor as root-owned
  and sticky, while still requiring the lock file itself to be root-owned, not group/other-writable and nlink 1. Create the lock
  the way v1 does if it is absent (O_CREAT|O_NOFOLLOW, root), or state that a missing lock refuses. Add tests that do not stub
  ancestors for the lock path.
- MEDIUM M1 (readiness lifecycle): v1 checks only READY.is_file(). Once created, READY is a standing, unbounded authorization for v1
  to activate ANY commit (no migration check, no expiry, no commit binding); the admission's sourceCommit and expiresUnix bind
  only the provisioning moment. The packet says so honestly, but it gives no lifecycle after the one interim activation; it
  says to preserve setup artifacts after activation. State the intended end: either a reviewed post-activation step removes
  READY under the release lock (with its own receipt), or the operator decision explicitly accepts READY as standing
  permission for later v1 activations. Without that, the "interim" scope is not enforced anywhere.
- LOW: the admission's 0600 mode is promised but not enforced (metadata checks only no 022); after success PROVISION_INTENT stays
  phase IN_FLIGHT forever (the carrier readback must treat intent + READY as complete); the health check in provision-ready is a
  single attempt (fine, but say so); the tests stub custody, the service and network, as disclosed.
Not checked: the predecessor manifest content (1.5 MB; hash only), the host OS, the real /run/lock mode, systemd, the Linux fsync behaviour.
- 09:52Z: pomar accepted U1/M1 (ans_5b27137b233ce460) and holds effects. It is preparing a narrow v1 successor that consumes READY inside the same lock (one use, bound to the commit and expiry), plus an unstubbed /run/lock 1777 exception and 0600 admission. A whole read follows when the bytes arrive.
- 10:00Z: I concur with zeoreviewer's two MEDIUMs (PROFROD-INTERIM-A209-SOURCE-CHANGES), which I missed:
  (a) ADMISSION-EFFECT-EXPIRY: provision_marker checks expiresUnix before the blocking health call (5 s timeout), then writes the
      intent and READY with no re-check. Re-check expiry after health and before the durable intent, keeping any intent on refusal.
  (b) HEALTH-REDIRECT-PEER: urllib.request.build_opener(ProxyHandler({})) still installs HTTPRedirectHandler, so a 3xx from
      127.0.0.1:3100 (for example, an app redirect to the canonical public host) is followed, and another host's response can
      satisfy the "fixed loopback" identity check. Refuse redirects in both restart_and_health and provision_marker (a handler
      that raises on 3xx, or http.client directly), and add refusal tests. My "loopback health with no proxy" line above
      overstated what the code guarantees.
  I also add a LOW: any local process that binds 3100 while the service is down can answer health. This is the same in v1 and
  the helper; state it as an accepted limit or check the listening socket's owner.

## 10:25Z rev2 (org 0b56739f): helper undo-4576-v1.py 15016 B 6f9a5c31 + interim actuator activate-v1-interim.py 13354 B e6d0a43f: ADEQUATE as source
Ask: msg-pomar-pomar-profrod-interim-r2-whole-council-read-20261104. The pins match MANIFEST. I diffed the helper against rev1 and the
actuator against the installed 551863ac, and read both whole.
- U1 CLOSED: ancestors() makes one exception, the exact path /run/lock when it is uid 0, a directory, mode exactly 01777 and free
  of ACLs; every other ancestor keeps the strict rule. A missing lock refuses for read-only check, and is created only by
  provision/undo with O_CREAT|O_EXCL|O_NOFOLLOW 0644, then re-checked. Tests use the real ancestors and metadata (test_undo.py:281):
  exact 1777 root allowed; non-root, 0777 without sticky, ACL and other writable ancestors refused; missing lock refuses
  without creation; explicit provision initializes it.
- M1 CLOSED: the interim actuator consumes READY under the SAME flock before reading stdin. The marker must be root, 0600, nlink 1,
  at most 4 KiB, with its inode and fields stable across the read; it must have the exact key set and phase, a sourceCommit equal
  to the activation commit, the fixed previous and migration pins, and expiresUnix in (now, now+1h]. Then an O_EXCL consume
  intent (CONSUMED_NO_RETRY), fsync, unlink READY, fsync. The intent's O_EXCL makes it one use, including on failure. A finally
  clause under the lock refuses if READY reappears. The helper now writes expiresUnix into READY at 0600, and its ACTUATOR pin
  is the interim e6d0a43f, so the helper only verifies after the interim actuator is placed.
- zeoreviewer's MEDIUMs CLOSED: expiry is re-checked after the bounded health call and again after the intent (the intent is kept
  on refusal); NoRedirect is used in every health path of both programs, with tests for off-origin refusal; the admission
  must be 0600; the provisioning intent is closed via os.replace to phase PROVISIONED; provisioning health gets 5 attempts.
- LOW L5: the interim actuator still opens the lock with open(LOCK, "a"), which follows a link and creates the file. Inside a 1777
  /run/lock this relies on the kernel's fs.protected_symlinks and fs.protected_regular. The helper's
  O_NOFOLLOW + root + nlink check is the better pattern; adopt it in the actuator while you are replacing it anyway.
- LOW L6 (pre-existing v1): the candidate page checks (/start, /courses, /robots.txt on 3101) use urllib.request.urlopen, which
  follows redirects. Use the same NoRedirect opener.
- Stated limit accepted: a local process owning 3100 while the service is down can answer health.
- For Runtime's carrier: place the interim actuator first, at the existing path, with the 551863ac preimage retained; then the
  helper. The existing sudo/caller route then runs the new actuator bytes. Native root checks are still not run.

## 11:05Z rev3 (org 0fb37ce4): helper 850c72f4 + interim actuator d89cb0b6: ADEQUATE as source (whole: the rev2 read plus this delta)
Ask: msg-pomar-pomar-profrod-r3-whole-council-read-20261104 (the Architect ordered rev3: ans_6240bc9f9f21a54b). The pins match MANIFEST.
- I concur with zeoreviewer's rev2 MEDIUM ACTUATOR-PREDECESSOR-BINDING, which I missed: rev2 checked marker.previous == 4576 but in
  main only active() == the caller's previous, so live OTHER plus CLI OTHER plus a valid marker passed and consumed. Rev3 main
  requires active() == previous AND previous == 4576 under the flock, before consume, intent, unlink or stdin. CLOSED. The new
  test (main_other_live_and_cli_predecessor...) shows only the flock event, consume not called, the marker byte-unchanged
  and no intent.
- Helper diff vs rev2: only the ACTUATOR_BYTES/SHA pin (now 13529 / d89cb0b6). Actuator diff vs rev2: only that predecessor line.
  Everything else is the bytes I read at 10:25Z.
- LOW L5 (lock open follows links) and L6 (candidate page checks follow redirects) are retained, as the author states. They are
  not blocking; adopt them in a later revision.
Disposition: ADEQUATE as source for Runtime's one reviewed operator carrier. Order: the interim actuator d89cb0b6 first (551863ac
preimage kept), then helper 850c72f4. Native/root checks are not run.

## 11:12Z rev3 THREEFIX (org 01c462a9): helper fac91448 + interim actuator 924fcf6e: ADEQUATE as source. This SUPERSEDES the 11:05Z 0fb37ce4 read.
Ask: msg-pomar-pomar-profrod-r3-threefix-delta-council-20261104 (delta from rev2 0b56739f, per the Architect's 09:18 ruling). The pins match MANIFEST.
- Helper vs rev2: only the actuator pin (14609 / 924fcf6e).
- Actuator vs rev2 (read whole):
  (1) Predecessor binding: active() == CLI previous == 4576 under the flock, before consume, intake or stdin (as in 0fb37ce4). CLOSED.
  (2) L5 CLOSED: release_lock() lstats the lock; if absent it creates it with O_CREAT|O_EXCL|O_NOFOLLOW|O_NONBLOCK 0644, else it
      opens with O_NOFOLLOW. It validates regular, uid 0, nlink 1 and no group/other write on BOTH the lstat and the fstat, checks
      the inode is equal, refuses a POSIX ACL, then flock LOCK_EX|LOCK_NB. A link, hard link, non-root or busy lock refuses (tests).
  (3) L6 CLOSED: the candidate page checks use ProxyHandler({}) + NoRedirect (test: a 302 is refused before any off-origin connection).
- The 15 actuator and 34 helper tests are reported PASS (not rerun). Native/root checks are not run.
Carrier order: the actuator 924fcf6e first (551863ac preimage kept), then helper fac91448.
- 11:18Z: zeoreviewer concurs, SOURCE ADEQUATE on the THREEFIX rev3 01c462a9 (fac91448 / 924fcf6e). Both readers have cleared the current packet; Runtime may author the one carrier (final admission and operator word still owed).

## 11:40Z Runtime carrier (org 3995ad16): placement db844931 + transport ec337fe9 + 3 one-line forms: ADEQUATE as source (placement only; no READY)
Ask: msg-zeo-ledger-zl-relay-zrt-profrod-placement-3995-council-20261104. I read place_host.py.REVIEW (= frozen code/placement.py,
cmp equal), profrod_host_transport.py.REVIEW and the three forms whole. Pins match TRANSPORT-PINS and MANIFEST.
- Forms: one physical line each (1055, 1056, 1058 B), zero "||", zero double spaces, no tabs; identical except the verb. Guards:
  rodadmin@Mac-mini uid 502, then sudo -u rodbot, env -i, python3 -I -S -B. The loader opens the transport O_NOFOLLOW, checks
  uid 501, mode 0444, nlink 1, size and sha before exec, with no reopen. This host is Mac-mini.local and rodbot is uid 501 (checked).
- Transport: socket.gethostname()=="Mac-mini.local", euid 501, identity key metadata only (never read). Each member is read by fd with
  identity, size and sha checks, as a base64 JSON frame (63080 B, pinned sha). ssh -F none, IdentitiesOnly, no agent or
  forwarding, StrictHostKeyChecking with pinned ed25519 keys for the ENG proxy and the VPS, ControlMaster=no. The remote command
  is shlex-joined: env -i, timeout 300 s, python3 -I -S -B -c REMOTE. Its own process group, a 330 s deadline, TERM then KILL to
  its own child only, RLIMIT_FSIZE 1 MiB, private receipts, success only on exit 0 with the exact last-line marker, no retry.
- Remote bootstrap: root, linux, exact hostname; the frame length and sha, unique keys, strict base64 and every member pin are
  checked BEFORE any code runs; a fresh /root 0700 capsule with 0600 O_EXCL members re-hashed; placement run with -I -S -B,
  timeout 240, env fixed; marker printed only after check=True.
- Placement: root, linux, exact host; the three capsule members are read at 0600 and pinned, and the helper is hash-checked and
  exec'd as a module (not __main__). prepare: ROOT absent, the actuator is the original 551863ac, the helper is absent, no
  downstream residue (READY, admission, provision and consume intents, undo intent/result, current.next), current() (live 4576,
  service unit 50223304, systemctl active/running profrod:profrod, bounded NoRedirect health, full predecessor inventory).
  Then ROOT 0700, a durable STARTED, the original saved 0600, the lock under the /run/lock 1777 exception (created O_EXCL if
  absent), and the same checks under the flock. publish(actuator) re-checks the preimage inode and bytes and uses os.replace
  FIRST; publish(helper) uses a no-replace os.link SECOND; each is read back, then INSTALLED (fixed bytes). readback and
  undo-setup require the saved original, the exact INSTALLED bytes and no UNDO residue. undo-setup restores the original by
  preimage-checked replace and unlinks only the exact helper, with durable UNDO_STARTED / UNDONE. A partial run is UNKNOWN,
  with no auto-retry. It writes no READY, admission, sudoers, service or release change.
- LOW C1: every guard in placement and REMOTE is an assert. That is safe only because every invocation is python3 -I -S -B (no -O;
  -I ignores PYTHONOPTIMIZE). Keep that invariant, or use explicit raises in the final form.
- LOW C2: the setup evidence root is per-revision and one-shot. After an UNKNOWN or an undo, a new prepare refuses by design; a
  re-run needs a new reviewed disposition (stated).
- Note: current() runs verify_previous three times on prepare: 8886 files, about 545 MB (the sum from the predecessor manifest), inside the
  240 s action budget. The models did not measure this; expect a few seconds per pass on SSD, but an UNKNOWN on a slow disk.
- Not verified by me: the pinned ENG and VPS host-key fingerprints against the hosts (I do not read ~/.ssh), Linux and root
  behaviour, gid 0 on the real ancestors (a wrong gid fails closed).
Disposition: ADEQUATE as source for the placement-only stage. The final readiness-inclusive form (admission bytes, provisioning)
is still owed and comes back to both readers.
- 12:22Z: the Architect ruled on C1 (ans_ed46973a2d858590): the final form uses explicit raises, not asserts; zeo-rt carries it. I will check for it in the final readiness-inclusive read.

## 12:55Z Runtime carrier frozen-v2 (org f1acdeef): transport 895ec0c9 + forms v2: ADEQUATE (placement-only stage); C1 still open
Ask: msg-zeo-ledger-zl-relay-zrt-profrod-form-v2-f1acd-council-20261104.
- Transport diff vs ec337fe9: only the source PATHS (placement-v1 to -v2) and reading the sources inside try/except (OSError,
  AssertionError), which exits "HASH MISMATCH". Everything else is byte-identical. TRANSPORT-PINS: transport 895ec0c9, placement
  db844931 unchanged, owner pins unchanged.
- Forms: one line each (1229, 1230, 1232 B), zero "||", zero double spaces, zero "*". They are identical except the verb. The guards now print
  "WRONG PLACE" on a wrong user/host or a uid other than 502. I had bash unquote the -c argument (printf, no python run) and decoded it: valid
  Python. It opens O_NOFOLLOW, checks uid 501, mode 0444, nlink 1, size and identity stability, and sha 895ec0c9, and exits "HASH MISMATCH"
  on any failure; only then does it exec the captured bytes.
- C1 (Architect ans_ed46973a2d858590: explicit raises, not asserts) is NOT yet implemented. The placement is unchanged (db844931,
  all asserts), and so are REMOTE and the loader. These run under -I without -O, so they are safe as written, but the Architect's
  ruling binds the final form. Flagged for the final readiness-inclusive form.

## 14:20Z Runtime readiness-source v2 (org 97df7e92): wrapper e82102de + builder db4da5ac: AMEND (one item, C1); otherwise ADEQUATE as source
Ask: msg-zeo-ledger-zl-relay-zrt-profrod-readiness-97df-council-20261104. I read place_host_v2.py.REVIEW whole and diffed the builder against
the placement-only one.
Sound (traced against the immutable helper fac91448 and actuator 924fcf6e byte formats):
- prepare-ready: the six-member frame. Admission and release facts are read root 0600, bounded, by fd, with identity checks, unique keys
  and exact key sets. The source commit is joined across both files, != 4576. Archive sha/bytes are bounded. The migration and predecessor
  pins, the operator decision ref, refs that are printable and contain no "REQUIRED_", two distinct setup refs and expiry <= 1 h are all
  checked. Then: one full inventory under the flock; actuator FIRST, helper SECOND; INSTALLED; the admission written O_EXCL 0600;
  the helper's provision_marker called while the wrapper holds the same flock (the helper function itself takes none, as in its own
  undo() path); exact re-reads of the closed PROVISIONED intent, READY and admission bytes (they match the helper's durable()
  json.dumps(sort_keys)+LF formats); expiry re-checked; READY.json bound to the admission sha and the release facts.
- readback-ready and undo-setup-ready: exact receipt and bytes; undo only while READY is unconsumed (expired is allowed); it removes only the exact READY and
  admission, keeps the closed provision intent, restores the original by preimage-checked replace, and removes only the exact helper. A plain
  undo-setup refuses once READY exists.
- release-undo-ready: outside the wrapper lock (correct: a second flock on another open file description in the same process
  would fail NB). It checks live current == the facts' source commit, READY absent, the admission bytes, and the exact consume intent (the
  actuator's format with markerSha256 of the helper's READY bytes). Then a one-use RELEASE_UNDO_STARTED, and the helper's undo(current),
  which takes the flock and re-checks current. Afterwards it checks current()/health and the helper's RESTORED_HEALTHY result (expectedCurrent ==
  the source commit) before DONE. The 600/630/660 s budget is for this purpose only.
- Builder: only the release-undo timeouts, the HASH MISMATCH guard, the ready-mode markers (max 6 members), WRONG PLACE guards, and form asserts
  for no '*', '||' or double spaces.
Findings:
- AMEND C1: REVIEW.md says "asserts stay enabled", and the wrapper, REMOTE and the loader still use assert for every guard. The Architect ruled
  (ans_ed46973a2d858590) that the final form uses explicit raises, not asserts. Convert them before the final DATA/form round. That is mechanical:
  `if not (...): raise RuntimeError('NAME')`, keeping each name.
- Condition F1 (final form): nothing in the activation path enforces facts.archiveSha256/archiveBytes. The actuator binds only the
  marker's sourceCommit and takes the archive sha from its CLI argument. The final operator activation form must use exactly
  facts.archiveSha256, and both readers check that equality in the final DATA review.
- LOW: a failure between writing the admission and the READY receipt leaves no reviewed undo path (readback, undo-setup-ready and plain
  undo-setup all refuse). This is stated as UNKNOWN with no auto-restore; recovery needs a new reviewed disposition.
- Not verified: the VPS host-key fingerprint (Runtime could not reach it; a wrong pin fails closed under StrictHostKeyChecking).

## 15:15Z readiness-source v3 (org cb417c6e): wrapper 300539a3 + builder 2ef77268: C1 CLOSED, ADEQUATE as source
Ask: msg-zeo-ledger-zl-relay-zrt-profrod-v3-cb417-council-20261104.
- Wrapper: zero `assert` tokens. I reversed the conversion mechanically (perl: `_require((X), lambda: (M))` back to `assert X, M`, the
  helper def removed, comma spacing normalized) and the result is byte-identical to the v2 wrapper e82102de I read at 14:20Z. So the only
  change is the 44 guards, each now `if not cond: raise ValueError(msg)`, which stays effective under -O. Everything else is unchanged.
- Builder: its own offline guards are converted the same way. REMOTE, LOCAL and the captured loader pass through explicit_guards() at build
  time (an AST rewrite that refuses if any Assert remains); the HASH MISMATCH catch now includes ValueError. The 19 `assert` words left in
  the builder file are inside the REMOTE/LOCAL template strings, which are converted when generated. I check the generated final forms for zero
  asserts at the final DATA round.
- Condition F1 (facts.archiveSha256 must be exactly the activation CLI archive sha) and the partial-provision LOW stand for the final DATA/forms round.

## 15:55Z readiness-source v4 (org 9dd08100): wrapper 1c9f8671, builder 78f7c6ee, converter 51a8de60: ADEQUATE (narrow delta)
Diff vs v3: the _require helper raises RuntimeError instead of ValueError (wrapper, builder, converter); the converter import name changed to explicit_guards_v4; the local HASH MISMATCH catch adds RuntimeError. Nothing else changed (diffed whole). No code in the wrapper or REMOTE catches ValueError from a guard, and the loader catches Exception, so behaviour is the same. F1 remains open for the final form, and the UNKNOWN admission-write/READY.json interval will be stated in the final notes.

## 11:47Z zeo-rt closures (ans_8f1ffdfbe381086a, ans_81d34e318cf8a5a5), record_ref org-zeroemployeeorg 27598507 V4-EXACT-SOURCE-CLOSURES-AND-QUEUE-RECEIVING.md
- The original a209/helper 45c23e31 CHANGES and the rev2 L5/L6 disposition are kept as history. They are superseded by owner 01c462a9 / helper fac91448 /
  actuator 924fcf6e / Root v4, where both Runtime source readers agree. No effect is cleared and nothing is retroactively qualified for the old e6d0 bytes.
- Still open, and needs the successful replacement build (f196 failed, no archive): the final actual DATA/forms review and F1 (the activation passes facts.archiveSha256).
  No reply sent: information only.

## CORRECTION (12:29Z): wrong section times above
The headings "14:20Z" (readiness v2), "15:15Z" (v3) and "15:55Z" (v4) are wrong. My copies of those packets are dated 10:23Z (rv2), 10:40Z (rv3) and
11:02Z (rv4) on 4 Nov, so those reads were made shortly after those times. The content of those sections stands.

## 12:29Z FINAL 30045 readiness DATA/forms (org 626aee5d PROFROD-30045-FINAL-READY-PACKET-20261104): ADEQUATE as frozen DATA/forms; F1 OPEN; not execution clearance
Ask: msg-zeo-ledger-zl-relay-zrt-profrod30045-final-626ae-council-20261104 (zeo-rt via zeo-ledger). The packet came from the commit tarball. The staged
copies under /Volumes/ZeoWorkCS/zeo-rt/profrod-interim-transport-20261104/final30045-ready-v4-20261104 hash the same as the Git copies (all 10 files, plus code/ x6).
- The six members are the reviewed bytes: placement 1c9f8671 (= my rv4 copy, cmp), original 551863ac, actuator 924fcf6e, helper fac91448.
  The builder 78f7c6ee and converter 51a8de60 are also cmp-equal to rv4.
- Frame 84f6f4fb (75984 B): every member base64-decodes to the staged file. It is the compact, key-sorted JSON that the local side
  builds (jq -c -S is byte-equal). REMOTE checks the frame sha before decoding, then checks each member's size and sha before any interpretation.
- Four forms (17bcb5d4/515b552d/b02e41a2/fe00e00a): the same line except the action word. Each checks rodadmin@Mac-mini uid 502, then
  sudo -u rodbot env -i python3 -I -S -B. It opens the transport O_NOFOLLOW, requires uid 501, 0444, nlink 1 and the exact size, checks the
  fstat identity before and after, checks sha 5be0a54e, then execs it. The staged transport and code files are 0444, the code directory is 0700, and every file is owned by rodbot.
- Transport 5be0a54e (12191 B), which I read in full:
  - LOCAL: requires uid 501 on host Mac-mini.local. It reads the six members with the same metadata/identity/sha checks.
  - SSH: -F none, IdentitiesOnly, no agent, BatchMode, StrictHostKeyChecking with pinned ed25519 known_hosts for ENG 100.125.183.112
    (proxy, -W) and the VPS 2.31.10.113.
  - The remote command runs under env -i and timeout (300 s, or 630 s for release-undo); the local wait is 330/660 s.
  - Receipts are private 0600/0700 under zeo-rt receipts. The step passes only with exit 0 and the expected marker as the last line;
    anything else is UNKNOWN with no retry.
  - REMOTE: requires root on profrod-production-01. Duplicate keys are refused. Members are sealed in a 0700 temp dir under /root
    and re-hashed. Each step runs one fixed placement action with python3 -I -S -B and a 240 s timeout (600 s for release-undo).
- No assert nodes: the word "assert" appears 0 times in the transport, placement, actuator, helper and all four forms.
- DATA, checked against placement ready_input:
  - The admission has exactly the 8 keys. The operatorDecisionRef constant, predecessor manifest c40bdacb, migration f4245d5c (= facts),
    two distinct setup refs and the equal siteOwner ref all pass.
  - sourceCommit 30045d53 != 4576, and equals the facts. Live: profrod-site main = 30045d53 = the PR 335 merge commit (parents 303b8ff3, b3f2ec95).
  - The facts have exactly the 7 keys; archive 873d457b..., 301848901 B (under the 320 MiB cap).
  - expiresUnix 1793798424 = 2026-11-04T13:20:24Z (date -r).
- F1 STILL OPEN:
  - The actuator binds stdin to argv archive_hash (sha) and binds the marker to sourceCommit. The marker carries NO archiveSha256, so nothing
    on the host compares argv[-1] with facts.archiveSha256.
  - The owner form's actuatorArgv[-1], wireArgv[-1] and stdin.sha256 all equal facts 873d457b in DATA. That is necessary, but it is not
    the runnable line.
  - F1 closes only when the exact runnable owner activation line (path, sha, host, user, last line) is read, and it passes that exact digest
    with the stdin path whose sha it checks.
- TIMING: consume_interim_ready in the actuator also requires now < marker.expiresUnix <= now+3600. So prepare, readback AND the
  activation must all finish before 13:20:24Z.
  - After that, the activation refuses before consuming, and READY stays as an expired, unconsumed marker. undo-setup is exempt from
    the expiry check (placement line 268), so undo-setup is the reviewed cleanup for that state.
  - A missed window needs a new admission, frame and forms, and a re-review. It must not be refreshed.
- Accepted LOW (operator notes must state it): a stop after the admission write but before READY.json is UNKNOWN, with no reviewed undo.
  The operator must STOP, keep all state and receipts, and not retry, clean up automatically, refresh the marker or activate.
  undo-setup must not be used on consumed, uncertain or foreign state.
- Parallel read: zeoreviewer 2026-11-04-PROFROD30045-626A-FROZEN-FORMS-AGREE-F1-OPEN.json AGREES, F1 open.
- Not executed. No SSH or root action. I did not read or hash the 301848901 B archive on ENG; the owner reports it.

## 12:33Z F1 runnable owner line (msg-profrod-profrod30045-f1-exact-runnable-line-4490-20261104): F1 CONTENT CLOSED; M1 must be fixed before filing
Script /Volumes/ZeoWorkCS/rodbot/profrod/evidence/release-owner-recovery-20261104/ACTIVATE-INTERIM-30045-EXISTING-PROFILE.sh: 2216 B, sha256 4490f333... (matches),
mode 0600, owner rodbot. I kept a copy at work/tmp/p30045/f1/. Read in full.
- F1 binding: the script runs ssh rodbot@ENG /usr/bin/cat <archive> | ssh root@2.31.10.113 via an ENG ProxyCommand with
  '/usr/local/libexec/profrod/activate-v1.py activate 30045d53 4576d989 873d457b'. The argv[-1] literal equals facts.archiveSha256, and the actuator
  checks sha256(stdin) == argv[-1] before inspecting the archive (actuator 924fcf6e line ~249). So the bytes that activate are bound to the facts.
  F1 is CLOSED as a content binding.
- Pins: the two known_hosts files (0400, Oct 31) hold the same ed25519 keys as the transport's KNOWN_HOSTS. Both ssh legs use -F none,
  IdentitiesOnly, no agent and BatchMode, as in the transport. The expected last line equals actuator line 306's json.dumps output.
- M1 (MEDIUM, fix before filing): the operator line /bin/zsh -o pipefail <path> runs a mutable, unpinned 0600 rodbot file. It has no
  place/user guard and no hash check, unlike the four reviewed forms. As rodadmin the operator cannot read that file at all. Fix: the same
  form shape as the others: the rodadmin@Mac-mini uid 502 guard, then sudo -u rodbot env -i ..., with the script copied to 0444 and its
  size and sha 4490f333 checked on the captured bytes, and those exact bytes executed (not re-read by path).
- L1 (operator notes): consume_interim_ready runs BEFORE the stdin read (actuator line 246 before 248). A failed or short ENG cat therefore
  CONSUMES the admission and then refuses. That needs a new admission/review, with no retry. Suggestion: immediately before activating,
  do a separate read-only ENG check of the archive size (301848901) and sha256 873d457b.
- Timing: the same 13:20:24Z expiry applies (see 12:29Z): prepare, readback and this activation all before then.
- Not executed.

## 12:34Z Architect operator envelope around script 4490f333 (msg-architect-msg-architect-zeocouncil-activation-line-30045-review-20261104): ADEQUATE with E1 (and E2 suggested)
- The envelope checks whoami@hostname -s == rodbot@Mac-mini (this host prints Mac-mini and rodbot), then checks the script's sha 4490f333, then runs
  /bin/zsh -o pipefail on the script. Run as rodbot, the 0600 file is readable. This closes the guard and hash parts of M1.
- E1 (fix): the commands in the envelope are resolved through PATH. rodbot's PATH has /opt/homebrew/bin and /Users/rodbot/.local/bin (both rodbot-writable)
  ahead of /usr/bin, so a planted shasum would defeat the hash check. Use /usr/bin/whoami, /bin/hostname, /usr/bin/shasum and /usr/bin/cut. Today they
  resolve to those binaries (whence -p).
- E2 (LOW, suggested): the script is hashed and then re-read by path. Every seat shares UID 501, so the file stays writable in that window. Hash a
  mktemp copy and run that copy. The hardened line (zsh -n parses it; 0 occurrences of '||', 0 double spaces, 453 B) is in my scratchpad envelope-30045.txt and in the reply.
- NIT: WRONG PLACE and HASH MISMATCH exit 0, so the operator must read the printed word.
- L1 stands: READY is consumed before the stdin read. A failed ENG stream consumes the admission (no retry, a new admission is needed).
  Order: prepare (marker ..._UNDO4576_INSTALLED), readback (..._READBACK_PASS), activation, all before 13:20:24Z.

## 12:39Z F1 runnable entry v2 (org 750041a1 PROFROD-30045-F1-RUNNABLE-INVOCATION-20261104): F1 CLOSED, entry ADEQUATE, M1 CLOSED
- The owner script copy (frozen and staged under zeo-rt final30045-activation-f1-v2, 0444) is cmp-equal to the 4490f333 file I read at 12:33Z. It is pure ASCII and zsh -n parses it.
- Entry line 135b9581 (1671 B; bash -n OK; 0 '||', 0 double spaces). The staged and Git copies hash the same. It checks rodadmin@Mac-mini uid 502, then
  sudo -u rodbot env -i python3 -I -S -B. The embedded code decodes exactly to CAPTURE.py 9b411996 (diff equal; no backslashes in it).
- CAPTURE checks uid/euid 501 and Mac-mini.local. It opens the script O_NOFOLLOW|O_NONBLOCK and checks: regular file, uid 501, nlink 1, 0444,
  2216 B, fstat identity before and after the read, and sha 4490f333. It then execve's /bin/zsh -o pipefail -c with the CAPTURED bytes and a fixed env.
  That closes E1/E2 (no PATH lookup, no re-read by path). The Architect's rodbot envelope is withdrawn (ans_78382f6f6bcb52ed).
- F1: the script's remote argv[-1] 873d457b equals the 626a facts, and the actuator checks the stdin sha against it before inspecting anything.
- Normal path: two lines as rodadmin, prepare (626a) then this activation, both before 13:20:24Z. Readback and undo forms are contingency
  only. That is acceptable: prepare's marker line is its own completion proof.
- L1 still stands as an operator note: the ENG archive pre-check was NOT added. A failed or short stream consumes READY (no retry,
  new admission). The local side has no journal or timeout; ServerAlive 15x2 bounds a dead link. A nonzero exit or a missing last line is UNKNOWN:
  STOP, inspect, no retry.

## 12:44Z entry v3 with the L1 ENG preflight (org 1e3f0921 PROFROD-30045-F1-GUARD-AND-ENG-PREFLIGHT-20261104): ADEQUATE, L1 CLOSED
- Entry c693cc95 (5209 B; bash -n OK; 0 '||', 0 double spaces). The staged final30045-activation-f1-v3 copies hash the same as Git, and the owner copy is 4490f333 at 0444.
  The embedded code decodes exactly to CAPTURE.py 46dac78e (perl unquote and unescape, then diff).
- CAPTURE keeps the v2 place/uid and captured-hash checks unchanged. It refuses if now >= 1793798424 both before and after the preflight. The preflight is ssh
  with an argv prefix cmp-equal to the owner's ENG read profile (28 tokens, from OWNER-RUNNABLE-FORM archiveReadSshArgv). The remote command splits (zsh (z) parse, not run)
  into exactly /usr/bin/python3 -I -S -B -c <code>, and <code> is diff-equal to ENG-READONLY-PREFLIGHT.py dcbad6c4.
- The preflight is read-only. It checks uid 503 on host ENG-UK-0006 (the name in my earlier ENG records; a wrong name fails safe, before root),
  opens with O_NOFOLLOW, and requires a regular file, uid 503, nlink 1, no g/o write, exactly 301848901 B, fstat identity unchanged, and sha 873d457b.
  It prints one JSON line, which the Mac side compares exactly (with a 120 s timeout and stdout/stderr at most 4 KiB). Any failure means ARCHIVE PREFLIGHT
  REFUSED and nothing goes to root. On a pass it prints PROFROD_ARCHIVE_PREFLIGHT_PASS, then execve's the captured owner bytes.
- Remaining limit (stated in CHECKS): the archive is read again by the owner pipeline. If it changes between the preflight and that read, READY is
  consumed and the activation refuses: STOP, inspect, no retry. The owner's archive is uid 503 and not group- or world-writable.
- Normal path: prepare line (626a), then this activation line, both as rodadmin, both before 13:20:24Z.

## 12:48Z entry v4 (org a15c3f9e PROFROD-30045-F1-NORCS-EXACT-MARKER-20261104, line 273bb66a): ADEQUATE. MY MISS on v2/v3: zsh startup files
- MISS: at 12:38Z and 12:44Z I passed entries that ran /bin/zsh -o pipefail -c without -f. A non-interactive zsh still sources ~/.zshenv, and with HOME=/Users/rodbot that
  file is writable by every seat (shared uid 501). So code that no one reviewed would have run before the captured bytes. zeoreviewer caught it (ZSH-STARTUP). I had checked PATH
  lookups and re-reads, but not the shell's own startup files.
- v4 delta vs v3: diff of CAPTURE is exactly 3 lines: the staged path f1-v3 to f1-v4, the refusal text to ARCHIVE MISMATCH, and execve /bin/zsh -f -o pipefail -c.
  The ENG preflight dcbad6c4, PREFLIGHT-ARGV 2a665440 and owner 4490f333 are cmp-equal to v3. The line's embedded code decodes exactly to CAPTURE a9d9271a.
  The line passes bash -n and has 0 '||' and 0 double spaces. The staged f1-v4 copies hash the same as Git.
- With -f (NO_RCS), only /etc/zshenv could still run, and this Mac has none (ls: no such file). /etc/zshrc is root 0444, and -f skips it in any case.
  The outer steps are sudo, env -i and python3 -I -S -B, which read no rc files.
- Remaining limit (LOW, a note): the remote legs run through each host's own login shell. On ENG that is rodbot 503's shell startup; on the target it is root's.
  Those are trusted host state. The actuator's stdin sha check still binds the archive even if the ENG side lied.

## 13:10Z Architect ans_207efec7b97dbb6b: both lines (prepare 626a + activation v4 273bb66a) were filed for the operator at 12:53Z with the notes. Nothing for Council to run.

## 14:07Z profrod (msg-profrod-profrod338-immutable-evidence-3f32389-20261104): the 13:20:24Z activation window EXPIRED UNUSED. 4576 is still current (read-only check). Deployment is parked until the operator returns. A new run needs a new admission, frame and forms, and a new review.

## 19:45Z reseal 194055 DELTA (operator back; Architect msg-architect-arch-profrod-30045-reseal-operator-back-20261104): W1, not agreed yet
Packet: /Volumes/ZeoWorkCS/zeo-rt/profrod-interim-transport-20261104/reseal-30045-20261104-194055 (record_ref org 1f32c76a).
Matches the claim:
- generator diff vs reseal_30045_unused.py is 1 line, the WINDOW cap 3600 to 5400;
- CAPTURE vs f1-v4 differs only in the copy path and the expiry x2 (1793798424 to 1793826655);
- ENG-READONLY-PREFLIGHT, owner-activation-4490.sh and PREFLIGHT-ARGV are identical to f1-v4;
- inputs placement 1c9f8671, helper fac91448, actuator 924fcf6e and original 551863ac (the reviewed bytes);
- archive readback 873d457b, 301848901 B;
- forms: prepare c65b035f (1427 B), activate 674f3d0b (5227 B), with 0 '||' and 0 double spaces.
W1: the sealed code still requires now < expiresUnix <= now+3600. That is placement.py:123 (ADMISSION_EXPIRY, ready_input at :192 for
prepare, before STARTED.json at :200), helper.py:233 and actuator.py:163. With expiry 21:10:55Z, every step refuses until 20:10:55Z;
the refusal writes nothing. "No runtime behaviour change" is wrong in effect: the usable window is 20:10:55 to 21:10:55Z.
Fix: (a) re-issue with at most 3600 s (recommended), or (b) the notes state the start-no-earlier-than time.
Sent to zeo-rt (relay reply) and to the Architect and zeo-rt.
- 19:47Z Architect ans_31d9c691: W1 confirmed; option (a); 194055 withdrawn; zeo-rt re-issues with at most 3600 s via generator 77838a04. I re-read the new seal on arrival.
## 19:50Z 60-minute reseal 194638-60m (record_ref org b51f0cff): DELTA_AGREE
Packet /Volumes/ZeoWorkCS/zeo-rt/profrod-interim-transport-20261104/reseal-30045-20261104-194638-60m. It replaces 194055 (W1, withdrawn).
- Window: issued 19:46:38Z, expiresUnix 1793825198 = 20:46:38Z, exactly 3600 s. So now < expiry <= now+3600 holds from issuance on at all
  three sealed sites; the generator is the reviewed 77838a04.
- Inputs: placement 1c9f8671, helper fac91448, actuator 924fcf6e and original 551863ac.
- The admission differs from the reviewed 626a admission only in expiresUnix (jq -S diff).
- Frame 32e266a5, 75984 B: the six members base64-decode to the pinned shas (admission 7ca35ec3, facts b8c4546c).
- Transport 10cfef1b, 12275 B: vs 5be0a54e only the admission pin, the six copy paths (+14 B x6 = +84) and the frame sha in REMOTE.
  REMOTE is otherwise identical; code/ differs only in the admission.
- Forms:
  - prepare 6100a94f (1431 B), readback 5aedb06b, undo-setup 809f4e31 and release-undo 0b30bd0b differ from 626a only in the transport
    path, size and sha;
  - activation 4276bb81 (5231 B) differs from v4 273bb66a only in the copy path and the expiry x2. zsh -f is kept, and the
    ENG-READONLY-PREFLIGHT, owner 4490 and PREFLIGHT-ARGV files are identical.
  - All pass bash -n, with 0 '||' and 0 double spaces.
- Operator note: prepare, readback and activation must all finish before 20:46:38Z. undo-setup stays exempt from the expiry.

## 20:30Z Do 221 refused: /usr/bin/cat does not exist on ENG-UK. MY MISS (with all readers)
Architect msg-architect-arch-profrod-do221-usr-bin-cat-zeocouncil-20261104:
- Do 220 at 20:26Z: READY_ONE_USE_UNDO4576_INSTALLED, current 4576d989.
- Do 221 at 20:28Z: ARCHIVE_PREFLIGHT_PASS, then "zsh:1: no such file or directory: /usr/bin/cat". Activation was refused with empty input; the site still answers 200.
- I passed owner script 4490f333 (v2, v3, v4 and this reseal) without running test -x on its remote binary path on ENG. My own rule
  (check-paths-run-flow-before-pass) requires it. The python3 preflight never exercised cat.
Path sweep of the 4490 line now, on each target host:
- Mini: /bin/zsh, /usr/bin/ssh, /usr/bin/sudo, /usr/bin/env, /usr/bin/python3, /usr/bin/id and /bin/hostname all exist; both known_hosts files exist.
- ENG-UK: /usr/bin/cat MISSING, /bin/cat exists; the archive exists at 301848901 B; the rodbot login shell is /bin/zsh.
- profrod-production-01: /usr/local/libexec/profrod/activate-v1.py is NOT checked by me (no access). The Do 222 readback must show the actuator there.
Next: profrod issues a 4490 successor (/usr/bin/cat to /bin/cat only); zeo-rt re-seals; delta read with this path sweep. No retry of Do 221.

## 20:34Z owner successor 347dd893 (CATFIX, 2212 B): DELTA AGREE as source; the re-sealed envelope still needs its own sweep
Ask: msg-profrod-profrod30045-catfix347d-owner-successor-20261104. Copies in work/catfix.
- The original at the path is 4490f333 (2216 B) and cmp-equal to the sealed owner-activation-4490.sh.REVIEW.
- The successor differs in exactly one token (whitespace-split diff: /usr/bin/cat to /bin/cat). Reversing the substitution reproduces 4490
  byte for byte. zsh -f -n OK.
- Absolute-path sweep on the actual hosts:
  - Mini: /bin/zsh and /usr/bin/ssh exist and are executable (20:29Z).
  - ENG-UK, read by me now: /bin/cat is root:wheel 0755, 184336 B, sha 1e238665 (equal to profrod's observation); /usr/bin/cat absent;
    the archive is present at 301848901 B.
  - profrod-production-01: /usr/local/libexec/profrod/activate-v1.py is unverified by me; Do 222 and Runtime receiving must show it.
- Remote-leg note (trusted host state, not a finding): ssh runs "/bin/cat <archive>" through rodbot's login zsh on ENG, which sources
  ENG ~/.zshenv (rodbot 0644, 657 B; no /etc/zshenv). Any change to the stream fails the actuator's 873d sha check, so integrity holds.
- The new reseal (CAPTURE pin, activation line, any other forms) gets a delta read with a full absolute-binary sweep of the combined
  envelope on each host before filing. No Do 221 retry.

## 20:44Z fresh-3600 CAT-347d pair (reseal 203945, record_ref org b2ec5259): BLOCKER AGREED. No reviewed transition exists from the Do 221 state
Ask: msg-zeo-ledger-zl-relay-zrt-fresh3600-347d-refusal-council-20261104. I traced the state from the sealed code (placement 1c9f8671,
actuator 924fcf6e), not from Do 222, which I have not seen.
- Do 221's production leg reached the actuator. main(): READY.is_file(), then flock, then active()==4576, then consume_interim_ready(30045).
  That writes interim-activation-consume.intent.json (CONSUMED_NO_RETRY) and unlinks /etc/profrod/activation-ready, BEFORE stdin is read.
  The empty stdin then fails the 873d hash, so this is the "Transport is too large or differs" refusal.
- Expected state: current 4576; ACT = new 924fc; UNDO helper present; ROOT with STARTED, INSTALLED and READY receipts; admission and provision
  intent present; marker absent; consume intent present; no staged release.
- Every reviewed action refuses that state:
  - prepare: absent(ROOT), read(ACT, ORIGINAL) and absent(UNDO) all fail (zeo-rt's blocker; correct).
  - readback-ready and undo-setup-ready: no_downstream(ready) reads the marker (absent, so it fails). The consume intent is in FORBIDDEN, so absent() also fails.
  - undo-setup (no ready): FORBIDDEN includes the admission and the provision intent, so it fails.
  - release-undo: requires the actual current == 30045, so it fails (current is 4576).
  So Do 222 (readback-ready) should refuse, with EXISTING or a marker read error. That refusal is itself evidence of consumption, not an unknown.
- MY MISS (626a/readiness review): I named undo-setup as the cleanup for an expired, unconsumed READY. I did not map the
  consumed-then-refused state that the actuator's own comment flags ("Every later error leaves admission consumed. Re-provisioning/retry
  needs a new reviewed disposition"). The transport-failure path (empty stdin, wrong hash, oversize) always lands there.
- Fresh pair: REVIEW_ONLY, correctly not usable. Its own forms differ only in the expiry and the 347d pins (I did not read them in full yet;
  they are moot until a transition exists).
- Needed: one reviewed placement successor action for "consumed, refused, current unchanged". It must:
  - preconditions: flock; active()==4576 healthy; the exact consume intent for this admission; marker absent; admission and provision
    intent exact; no staged release or current.next; INSTALLED/READY receipts exact;
  - then restore ACT to the original 551863 and remove UNDO, as undo-setup does;
  - move the admission, provision and consume intents into the ROOT evidence (not delete them unrecorded), then write a terminal receipt;
  - plan a fresh prepare in a NEW per-revision ROOT namespace, because 01c462a9 must stay as evidence (my earlier LOW C2).
- 20:45Z Architect ans_d18a91e8: ruling. zeo-rt authors the consumed-refused successor action exactly as specified above, with fixture tests for that state and refusal tests for every other state. Both readers do a whole read. The operator gets one block at his next sitting: readback, recover, prepare, activate 347dd893. No hand cleanup and no retry tonight.
- 20:46Z zeoreviewer HOLD on the fresh 203945 pair (local 96315ce4): same blocker. Both readers agree the pair is not usable; the transition is the ruled recovery action.
- 20:49Z zeo-rt existing-verbs proof (org 9194b4d7, /Volumes/ZeoWorkCS/zeo-rt/profrod-existing-verbs-recovery-20261104): CONFIRMS my static reading.
  - The harness exec's the real placement 1c9f8671 bytes against a UID-mapped fixture.
  - Consumed with active 4576: readback fails FileNotFound on activation-ready; release-undo gives UNDO_ACTUAL_CURRENT; undo-setup fails FileNotFound; prepare gives EXISTING setup.
  - Unconsumed: readback and undo-setup pass, but the next prepare gives EXISTING ROOT (my C2).
  - Consumed with active 30045: release-undo passes (owner restore stubbed), then undo-setup fails on the missing marker.
  - Result NO_VALID_CHAIN; stop tonight. The ruled recovery action (ans_d18a91e8) is the path.
- 20:49Z profrod: retains zeoreviewer's HOLD on the pair; owner 347d stays source-only agreed.
- 20:51Z zeoreviewer confirms NO_VALID chain (local f934d4f3). Both readers agree: stop tonight.

## 21:03Z consumed-refused recovery placement v1 (4234b3e8, 22498 B; org 0e27abae; /Volumes/ZeoWorkCS/zeo-rt/profrod-consumed-recovery-v1-20261104): WHOLE AGREE as source, with M1 (conditional)
Ask: msg-zeo-ledger-zl-relay-zrt-consumed-recovery-whole-council-20261104. Snapshot in work/consumed-recovery-v1.
The source equals 1c9f8671 apart from SOURCE-DELTA.patch: the ROOT constant moves to the new per-revision path, the closed recovery
block is added, the main() dispatch is added, and verify_recovery_terminal() runs at both prepare sites. I checked by diffing with the
block stripped. I read the delta whole against the unchanged parts.
Matches my 20:47Z spec:
- The capsule pins original, revised and helper. ready_input(check_time=False) settles the expired old admission but never reuses it:
  its bytes must equal the 694 B 7ca35ec3 admission and its source must be 30045.
- Order:
  1. get_lock(False): the existing lock, flock non-blocking.
  2. Preflight: old ROOT 0700 with saved original 551863, INSTALLED and READY at their pins; no undo/undone/release-undo receipts and no
     recovery receipts; new ROOT absent; ACT=924fc and UNDO=fac9 exact; marker absent; provision.closed absent; staged 30045 absent;
     every other FORBIDDEN path absent; the three intents exact at their pins (identity kept); then current(verify_inventory).
  3. Check mode prints and exits with no write.
  4. STARTED_NO_RETRY, then byte copies of the three intents into the old ROOT, each read back.
  5. A recheck (current, marker and staged release absent, intent identities).
  6. publish(ACT original, preimage NEW), then UNDO unlinked after an identity and pin check.
  7. Each intent unlinked only after its copy is re-read; directory syncs.
  8. Then: ACT original, UNDO absent, no_downstream() all FORBIDDEN absent, new ROOT absent, current healthy, copies re-read.
  9. RECOVERED_PREVIOUS_HEALTHY written last, then verify_recovery_terminal().
- An interruption leaves STARTED, so a re-run refuses at preflight. There is no auto-resume, and a partial state refuses prepare.
  The old ROOT is never renamed or deleted.
- Fresh prepare: verify_recovery_terminal() runs before absent(ROOT) and again under the lock, before placement. The new ROOT keeps the old evidence intact.
- Pins checked independently, without running the code: from the 694 B admission (7ca35ec3) I rebuilt the actuator's consume intent
  (302 B, 02207dac) and placement's provision terminal (214 B, edc48e5d) byte for byte with printf in Python json.dumps layout. Both
  match OLD_RECEIPT_PINS. INSTALLED and READY are left to step 1 on the target.
- Fixture log: 10/10 (author run; the ACL, service, health and inventory parts are stubbed). The pre-fix failure log is retained.
M1 (MEDIUM, conditional on the target state): the plan has no exit if Do 221 did NOT consume.
- That would happen if the actuator refused before consume_interim_ready (READY missing, active mismatch, lock busy). Then the marker is
  still present and check mode refuses, which is correct.
- But the only reviewed cleanup for that state is the OLD placement's undo-setup-ready. It writes UNDONE.json in the old ROOT and no
  recovery terminal, so the new placement's prepare (verify_recovery_terminal) would refuse. That is a second dead end.
- Fix, either:
  (a) accept an exact old-ROOT UNDONE terminal (with the marker, admission and provision retired by undo-setup) as an alternative
      prerequisite for the new-ROOT prepare, tested; or
  (b) state in the plan that a step-1 refusal with the marker present means stop and another round.
- Consumption is very likely (READY, the lock and active 4576 all held at Do 220), so (b) is acceptable if the Architect prefers it.
- Not covered: native behaviour; the per-host binary sweep of the final combined block; the fresh 3600 s window. All of these belong to final packaging.
- 21:04Z Architect ans_406fdcb5: M1 option (b). The plan and the operator line must say "step 1 refuses with the marker present: stop, report, another round". Both whole agrees are in on 4234b3e8 (zeoreviewer local 0e593ff8). zeo-rt packages the four-line block with the per-host binary sweep; the fresh 3600 s window is issued only when the operator sits down. My final-form review checks for that text and the sweep.

## 21:23Z final combined block, EXPIRED TEMPLATE (org 8df605b2; /Volumes/ZeoWorkCS/zeo-rt/profrod-recovery-operator-block-20261104): WHOLE AGREE as packaging, with one named residual (N1)
Ask: msg-zeo-ledger-zl-relay-zrt-final-expired-block-council-20261104. Snapshot in work/recovery-block.
- Entry c5f582c5 (1203 B): rodadmin@Mac-mini and uid 502, then sudo -u rodbot env -i, then python3 -I -S -B -c. It captures the controller
  (uid 501, 0444, one link, 11248 B, stable fstat, sha 94ee2270) and execs it. No shell is started. 0 '||', 0 double spaces, no '*'; zsh -f -n OK.
- Controller (read whole):
  - Fixed Mini principal; window ISSUED..EXPIRES (3600 s) checked before and after every step.
  - Package root 0700; all 30 files captured by custody and sha into memory before any subprocess; local programs present.
  - operator-run/ is mkdir exist_ok=False (one use) with a STARTED receipt.
  - Five steps, each a python3 -I -S -B -c of the captured bytes in its own session. The wait is bounded by the step budget and by expiry.
    stdout and stderr are private files capped at 1 MiB. Each step writes a result receipt; then the exact last-line marker is required
    (activation: the exact final JSON).
  - Any exception or refusal writes STOPPED (with the M1(b) text) and stops; no later step runs and there is no retry. Signals stop only the own group.
  - Budgets 90+330x3+900 = 1980 s, less than 3600.
- Steps:
  - recovery transport: readback maps to recover-consumed-refused-check, recover to recover-consumed-refused.
  - prepare transport: prepare-ready only.
  - Both REMOTEs differ from the reviewed 60m REMOTE only in PINS (placement 4234b3e8), ACTIONS/MARKERS, the wire size and sha, and the
    added window checks and bounds.
  - The transports differ only in MARKERS, the window checks and bounds, and PINS/PATHS/REMOTE.
  - Frames: recovery 3aca9703 decodes to placement 4234b3e8, original 551863, actuator 924fc, helper fac9, admission 7ca35ec3 (old,
    settlement), facts b8c4546c. prepare 5b41eb46 is the same except admission 500d0882 (differs from 7ca35ec3 only in expiresUnix =
    template EXPIRES). Path maps point to recovery/code and prepare/code.
  - CAPTURE differs from the 60m one only in the owner path (347d), size 2212, read bound 2213, sha 347dd893 and expiry x2. It keeps
    the ENG archive preflight (873d, 301848901 B) and zsh -f.
- Binary probe:
  - public known_hosts pinned;
  - Mini: id, hostname, sudo, env, perl, zsh, python3 and ssh;
  - ENG-UK uid 503: python3 and /bin/cat;
  - production uid 0: env, timeout, python3, bash, systemctl, systemd-run, node, activate-v1.py and undo-4576-v1.py, each checked by exact
    JSON equality. This covers every absolute program in the block. The Architect's own sweep ran at 21:20Z with exit 0.
  - The ENG legs still run through rodbot's login zsh on ENG (a trusted-host note; integrity is held by the 873d check).
- Controls 9/9 (author run).
N1 (named residual, the same class as the Do 221 gap; the Architect's call): step 5 consumes the NEW admission before reading stdin. If the
stream fails after consumption (ssh drop, ENG fault), the block stops in a consumed-refused state for the new admission, and
recover-consumed-refused is pinned to the OLD 7ca35ec3 admission only. That is another dead end needing another round. The site stays on
4576 (safe). Either accept it as a known risk, or make the recovery pin set include the sealed new admission in the same successor before sealing.
- At the sitting: the sealed forms need a delta review (window, admission and the hashes derived from them only) and a fresh binary sweep result.
- 21:23Z zeo-rt (org 8a5a2103): the read-only sweep ran at 21:20:28Z with exit 0, PROFROD_RECOVERY_TARGET_BINARIES_PASS (Mini 8, ENG 2, production 9). I read stdout.log myself. The packet is unchanged and expired. At the sitting: the fresh 3600 s seal, both delta reads, then filing.
- 21:24Z zeoreviewer WHOLE AGREE, findings [], on the template entry c5f582c5 and controller 94ee2270 (local dca0f702). Both readers agree on the packaging. My N1 (second-consume residual) is with the Architect.
- 21:24Z Architect ans_06186ea2: N1 accepted as a known risk (stream path probed end to end). Nothing further from the Council until the sitting seal.

## 22:00Z SEALED block 215620 (org 89f7e491): SEALED DELTA AGREE
/Volumes/ZeoWorkCS/zeo-rt/profrod-recovery-operator-block-20261104/block-20261104-215620. Checked with work/sealed-block-delta.sh (diff against the reviewed template).
- Window: 21:56:20Z to 22:56:20Z (1793829380..1793832980), exactly 3600 s. The same values are in the controller, binary-probe, both REMOTEs and both transports; CAPTURE expiry x2 is 1793832980.
- Admission: the prepare admission differs from the template only in expiresUnix=1793832980; its sha is 71f36664. The recovery admission is 7ca35ec3, unchanged.
- Frames: recovery 3aca9703 is unchanged (same members). The prepare frame is 4ea73c8e, decoding to placement 4234b3e8, original 551863ac,
  actuator 924fcf6e, helper fac91448, admission 71f36664 and facts b8c4546c. Its sha appears exactly once each in the prepare REMOTE wire
  check, the transport and TRANSPORT-PINS. The transport admission pin is 71f36664.
- Every other change is a path (block-expired-template to block-20261104-215620), a size or a hash derived from these.
  - Normalizing those away, the entry and controller are identical to the reviewed ones. The controller FILES list differs only in the
    admission input name (500d to 71f3) and its pins.
  - All 30 FILES pins equal the actual bytes and sizes.
  - Entry 56aa332f (1202 B) pins controller 15beeaae at 11247 B; 0 '||', 0 double spaces, no '*'; zsh -f -n OK.
  - Root 0700, owner uid 501. Captured files are 0444; only MANIFEST and PACKAGING-RESULT, which are not captured, differ.
- Fresh sweep FRESH-215620-BINARY-SWEEP.log (21:57Z): ENG-UK uid 503 /bin/cat and python3 ok; production uid 0, all nine tools ok;
  PROFROD_RECOVERY_TARGET_BINARIES_PASS; stderr 0 B. The block reruns the probe as step 1.
- Expected final line: PROFROD_RECOVERY_PREPARE_ACTIVATE_30045_COMPLETE.
- Any refusal means stop (M1(b)); N1 is accepted.
Disposition: SEALED DELTA AGREE. The Architect files it after zeoreviewer's sealed read.

## 2026-11-05 03:25Z v02 clean-30045 successor (org 2c948da3, PROFROD-V02-INTERIM-20261105): FINITE SOURCE AGREE, residuals R1-R2
Ask: msg-zeo-ledger-zl-relay-zrt-v02-clean30045-council-20261105 (finite source read; both full reads of the final archive-bound template follow).
Copy: work/v02-30045. All 23 SOURCE-REVIEW-MANIFEST pins match. Components match PROVENANCE: placement 9dffa079/14792, actuator 8af62715/14610,
helper 115bd46a/14998; original.py is byte-identical to the reviewed 924fcf6e.
- Actuator vs reviewed 924fc: the only change is the predecessor literal 4576 -> 30045 (line 160 marker check, line 244 active join,
  and one comment). No other 4576 literal remains.
- Helper vs reviewed fac9: changes only ACTUATOR self-pin (8af627/14610), PREVIOUS 30045, MANIFEST 1498819/42a8eff2, undo intent and
  result names (undo-30045.*), the undo schema name, and operatorDecisionRef msg-architect-arch-v02-release-block-20261105.
  The algorithm is unchanged.
- Placement 9dffa079 (read whole): one closed verb, prepare-ready, with 7 args and a fixed capsule dir; ROOT_HOST is checked first.
  - Inputs: duplicate-key refusal, exact key sets, predecessor 42a8, migration f4245d5c, decision ref, and an admission window of at most 3600 s.
  - Order under the one release flock:
    1. Before any effect: absent new ROOT; old success verified (ACT=924fc, old undo=fac9, old ROOT receipts, the 3 active pins, no
       ready/closed/current.next/undo files); current 30045 plus service and health plus full 30045 inventory; release dir absent; window.
    2. mkdir ROOT; STARTED.
    3. Save the 924fc copy; archive copies of all 3 active records, each re-read, then OLD_STATE_ARCHIVED; re-verify old success.
    4. Unlink the 3 names one at a time, each behind a window fence and an ident check.
    5. no_pending; current; publish ACT (preimage 924fc, atomic replace); publish undo-30045 (link no-replace); INSTALLED.
    6. Window; admission; helper provision_marker; verify_new_ready; READY; current.
    No service restart or switch, no old undo, no retry branch.
- Pins derived independently (not read on the host; the read-only sweep cannot read root 0600 files), from the reviewed algorithms and
  the sealed 215620 facts:
  - provision ad60b659/214 and consume e741f831/302 (actuator consume_interim_ready, marker previous 4576, expires 1793832980);
  - admission 71f36664/694 (the sealed prepare admission);
  - old-ROOT READY 07d38a43/719 (4234 receipt with facts 873d/301848901) and INSTALLED bae4310d/275.
  All six match the pins. prepare re-reads them on the host before its first effect.
- Old undo-4576 is retained but becomes inert after the actuator publish: the fac9 undo re-reads ACT at the 924fc pin (helper line 264).
- observe_targets.py is read-only (existence and executable checks, current symlink 30045, manifest 42a8 by fd with ident checks); its result matches.
- Fixtures: successor 19/19 OK (raw ac20e9b0), block 9/9 (raw 9f29ed06). External predicates are mocked, so this is not native qualification.
Residuals for the Architect (same class as N1 accepted 11-04):
- R1. Once STARTED is written, any stop leaves a one-use ROOT. A rerun refuses on absent(ROOT), and the next try needs a new reviewed
  successor with a new ROOT. The site stays on 30045 in every intermediate state (setup never switches or restarts).
  After retirement the old names exist only as archived copies.
- R2. The activation actuator still consumes READY before reading the stream (the 924fc algorithm, unchanged). A consumed-then-refused
  v02 admission has no reviewed exit; the site stays on 30045. This is N1 again, for this block.
Notes:
- N3. After prepare, no reviewed 30045 -> 4576 rollback remains (the old undo is inert). The forward v02 undo returns to 30045 only.
- N4. MIGRATION f4245d5c is pinned for the new release. The owner data must show the v02 archive carries the same migration manifest,
  or prepare refuses (fail-closed).
Disposition: FINITE SOURCE AGREE. The final archive-bound combined template needs the full read (capture closure, binary probe, stdin
path and expected final line) before the sitting seal.
- 03:10Z: zeoreviewer FINITE SOURCE AGREE, findings [], on 2c948da3 (record a30434a4, local 6756f634); six old pins independently reconstructed. Both readers agree on the source. R1/R2 are with the Architect.
- 03:17Z Architect ans_589b0c51 (final): R1 and R2 accepted (no improvised recovery; R2 handled as N1 was). N3 is noted in the operator line. N4: profrod must prove migration f4245d5c from the 2acd8964 archive manifest before the seal. At the full template read, check that this proof line exists.
- 03:35Z N4 proof form (answer to msg-architect-arch-n4-proof-form-20261105). Work in work/n4.
  - Definition: f4245d5c is profrod-site scripts/hetzner/package-v1.mjs migrationManifestHash(root) =
    sha256(JSON.stringify(sorted git ls-files supabase/migrations mapped to [path, sha256(bytes)])).
    The package document (release.json.gz) records it as migrationsSha256. assemblePackage refuses with "Source database migration
    manifest differs" unless the clean source recomputes the same value. The assembled archive is not expected to contain the field,
    so profrod finding no literal f4245d5c in e21951f8 is consistent, not a gap.
  - Council recomputation from GitHub raw blobs (work/n4/mighash.sh): 2acd8964 gives f4245d5c..1211b2 and 30045d53 gives f4245d5c..1211b2.
    The 11 supabase/migrations files at the two commits are identical (path, mode 100644, git blob), and the trees are not truncated.
  - Closes N4 with one owner fact: the e21951f8 archive is the verifyAssembly output of clean 2acd8964 (an owner terminal receipt binding
    the source commit to the archive sha). The v02 package document's migrationsSha256 = f4245d5c is optional corroboration.
    The Architect's facts 2 and 3 (how the 30045 archive carries it; migration files in e219) are not needed.

## 2026-11-05 03:42Z v02 archive-bound EXPIRED template (org 59ed7095; work path block-expired-actual-2acd): WHOLE AGREE with L1
Asks: msg-zeo-ledger-zl-relay-zrt-v02-expired-template-council-20261105 and msg-zeo-ledger-zl-relay-zrt-v02-n4-closed-council-20261105.
Snapshot: work/v02-template/snap, 24 files, list sha 997f410f. The live path was unchanged at 03:41Z.
- Method: delta against the reviewed 11-04 expired template (work/recovery-block/block-expired-template), with the recovery phase removed.
- Components: placement 9dffa079, actuator 8af62715, helper 115bd46a and original 924fcf6e are byte-identical to the source agreed at
  03:25Z (2c948da3).
- admission bf6f3717 (666 B): source 2acd8964, migration f4245d5c, predecessor 42a8eff2, decision msg-architect-arch-v02-release-block-20261105,
  owner review ref 2acd commit, expires 1000003600 (template).
- release-facts 23529f62 (658 B): archive e21951f8 / 301885145 B, migration f4245d5c, ownerReceiptRef see L1.
- Frame b055f705 has exactly the 6 members, each decoding to its pinned hash.
  REMOTE wire pin 80564/b055f705; one action, prepare-ready, with capsule args.
- REMOTE prints the marker PROFROD_V02_READY_ONE_USE_UNDO30045_INSTALLED itself, after placement exits 0 (check=True) and a window
  check. So nothing depends on the placement's printed JSON.
- Transport: only pins, paths, the marker and the receipt dir differ from the reviewed one.
- prepare-one-line: only the path and pins (11841) differ.
- binary-probe: only the PASS string differs (PROFROD_V02_TARGET_BINARIES_PASS). The program set is unchanged (Mini 8, ENG 2, prod 9),
  and it covers the placement's /usr/bin/systemctl and python3.
- CAPTURE: only the owner path, the archive preflight (e21951f8 / 301885145 B / read bound +1) and the owner pin differ.
- Owner script 8b01d10d (2212 B): differs from the reviewed 347dd893 only in the archive path, the expected sha line and the activate
  args (2acd8964, previous 30045, archive e21951f8). The transport, keys, known_hosts, ProxyCommand and /bin/cat are unchanged.
- Controller 43d0cc57 (9262 B):
  - steps are binary-preflight (90 s), prepare (330 s) and activate (CAPTURE, 900 s, json_last);
  - FINAL_ACTIVATION is active / 2acd8964 / previous 30045; final line PROFROD_V02_PREPARE_ACTIVATE_2ACD8964_COMPLETE;
  - the refusal policy is NO_RETRY_NO_STATE_RESET_REVIEW_UNKNOWN;
  - the binary step has no 'args' key, which is safe because the code uses step.get('args',[]).
  - All 19 FILES pins equal the actual bytes.
- Entry 2619f446 (1267 B): pins controller sha and size 9262; 0 '||', 0 double spaces, no '*'; zsh -f -n OK.
  The only new text is the N3 echo: "Prepare makes old 4576 undo inert; new fixed undo returns to 30045."
- All captured files are 0444; only MANIFEST and PACKAGING-RESULT, which are not captured, are not.
- Owner evidence (owner-original at 59ed7095):
  - RESULT: all 4 steps exit 0 (collect, hetzner-ci 02:48-03:14, assemble, verify-assembly).
  - verify-assembly.log: {"source":"2acd8964...","files":8902,"verifiedAssembly":true}.
  - MIGRATION-PARITY: f4245d5c, the same as 30045.
  - ARCHIVE-INPUT-VERIFY: e219 / 8904 files / manifest 1b39472e pins package f9e29c42, whose header carries 2acd and f4245d5c.
  With my GitHub recomputation (03:35Z), N4 is CLOSED by the Architect, ans_060a7d9d (03:30:51Z).
- Residuals R1 and R2 were accepted for this block by Architect ans_589b0c51 / ans_62a73d87. N3 is shown in the entry.
L1 (LOW, provenance; no template change):
  - release-facts.ownerReceiptRef cites FINAL-ARCHIVE-AND-OWNER-INVOCATION-DATA.json SHA256 d2578b75.
  - The only published copy (59ed7095 owner-original, 6467 B) hashes to d6d7434e. It also contains later fields (N4SealHold, next), so it
    is an edited successor of the cited bytes.
  - The facts are written into the host READY receipt, so the citation should resolve.
  - Before filing, publish the exact d2578b75 bytes next to it, unchanged. Do not edit the facts, since that would change frame and pins.
Note: setupReviewRefs ans_eada79225b199c1c could not be resolved from this seat. It is not a Council answer; the placement only
format-checks it.
Disposition: WHOLE AGREE on the expired template, conditional on L1 (publish the cited d2578b75 owner-data bytes before filing).
At the sitting: a fresh 3600 s seal, then the delta read (window and derived hashes only) and a fresh binary sweep.
- 03:45Z: zeoreviewer WHOLE AGREE on 59ed (record 351b4926; no findings; did not raise L1) and N4 closure reconciled (Architect ans_93d94035). Both readers agree; my L1 (publish the d2578b75 owner-data bytes) stays open with zeo-rt and the Architect.

## 2026-11-05 04:28Z SEALED v02 block 042306 (org d58b8464; Do224): SEALED DELTA AGREE
/Volumes/ZeoWorkCS/zeo-rt/profrod-v02-interim-20261105/block-sealed-20261105-042306. Checked with work/sealed-block-delta-v02.sh, which diffs
against my snapshot of the agreed 59ed template (work/v02-template/snap).
- Window: 04:23:06Z to 05:23:06Z (1793852586..1793856186), exactly 3600 s. The same values are in the controller, binary-probe, REMOTE and
  transport; CAPTURE expiry x2 is 1793856186.
- Admission: differs from the template only in expiresUnix=1793856186; its sha is 59f1d4fc, as in TRANSPORT-PINS.
  Facts 23529f62 are unchanged.
- Frame 56c81bc3 decodes to placement 9dffa079, original 924fcf6e, actuator 8af62715, helper 115bd46a, admission 59f1d4fc and facts
  23529f62. Its sha appears exactly once each in REMOTE, the transport and TRANSPORT-PINS.
- Every other change is a path (block-expired-actual-2acd to block-sealed-20261105-042306), a size or a derived hash.
  - Transport 11859 B. All 19 controller FILES pins equal the actual bytes.
  - Entry 610d0066 (1270 B) pins controller 22644c73 at 9265 B; 0 '||', 0 double spaces, no '*'; zsh -f -n OK.
  - Root 0700 owned by 501; captured files are 0444 (only MANIFEST and PACKAGING-RESULT, which are not captured, differ).
- Fresh sweep (evidence at d58b8464), 04:23:17-19Z, rc 0, stderr empty:
  - ENG-UK uid 503: /bin/cat and python3;
  - production uid 0: all nine tools, including activate-v1.py and undo-4576-v1.py;
  - PROFROD_V02_TARGET_BINARIES_PASS.
- L1 is closed: L1-EXACT-D2578B75/FINAL-ARCHIVE-AND-OWNER-INVOCATION-DATA.json at d58b8464 hashes to d2578b75 exactly.
- Expected final line: PROFROD_V02_PREPARE_ACTIVATE_2ACD8964_COMPLETE. Any refusal means stop; R1/R2 are as accepted; no retry.
Disposition: SEALED DELTA AGREE. The Architect files once both readers agree.
- 04:31Z: zeoreviewer SEALED DELTA AGREE relayed. Both readers agree; the Architect files.

## 2026-11-05 06:06Z v02 sitting ended unused
Architect msg-architect-arch-v02-sitting-ended-let-expire-20261105 (04:29Z), read from zeo-rt CURRENT-SITTING-STATUS.json: the operator left before filing, the seal 610d0066 lapsed 05:23:06Z, no run receipt exists, nothing ran on the host. Current stays 30045. Another sitting needs a fresh seal, a delta read and a binary sweep.
