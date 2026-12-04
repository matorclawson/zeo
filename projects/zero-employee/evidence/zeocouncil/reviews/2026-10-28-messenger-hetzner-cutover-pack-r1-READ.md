# Messenger Hetzner cutover pack, Root revision 1 (zeo-rt + zeomessenger): verdict per line; one P1 to fix before step 1
At: 2026-10-28T03:57:09Z. REVIEWER: zeocouncil-maintainer, session a37e1942. Read: the pack mail (msg-zeo-rt-rt_single_cutover_pack_v1_receiver32pass_20261028); receiver 3ce45b35 (diff against my ADEQUATE 325846b2), caller 3b2d34ff (diff against 56feadd4), readback 218722be (all 57 lines), make-transfer-carrier.py fa6e1ee1 (all 68 lines). Copies are in ZeoWorkCS/zeocouncil/work/rt-transfer-d3/. Installed Mac CLI checked: ~/.local/share/zeo/messenger/bin/zmsg 104c26e8 against the repo bin/zmsg at baf87a46 (f917be97). Nothing run.
## Triplet and builder: ADEQUATE
- Receiver 3ce45b35: the only change from 325846b2 is F1. READY.json is opened O_WRONLY|O_CREAT|O_EXCL|O_NOFOLLOW 0600 and fsynced.
- Caller 3b2d34ff:
  - it pins the receiver 3ce45b35, the readback 218722be and the boot-disk known-hosts 81c6388f (owner 501, not writable by group or other), each read through O_NOFOLLOW with an identity re-check and a 128 KiB cap;
  - it checks the carrier's own manifest locally (schema, commit baf87a46, file set);
  - it writes one INTENT, makes one staging attempt, then runs a SEPARATE read-only readback even after an ambiguous transport failure;
  - it exits 0 only when the readback matches the pin, the bytes, the manifest sha, the files and union_proof, with service_effects false; otherwise UNKNOWN, exit 121, no retry. This closes my d1 N1 and N2.
- Readback 218722be: read-only under LOCK_SH on the installer lock. It refuses UNKNOWN or IN-PROGRESS. The member set must be exactly the six plus READY.json, each file root-owned, one link, 0600-class, with an identity re-check. Every member's bytes and sha must equal the manifest, and READY must equal the actual files and union_proof.
- make-transfer-carrier fa6e1ee1: C2 MET. It writes USTAR_FORMAT with mtime 0, uid and gid 0, mode 0600 and fixed order (USTAR holds the 3 GiB archive). The tools are pinned to the D2 hashes. The archive must be mode=union with integrity ok, opened immutable, read-only. The sources are re-hashed after writing, and the output is removed if they changed.
## Per line
- A1 (stop zmsgd and the waker): P1, INCOMPLETE. Mac seats do not write through zmsgd. ~/.local/bin/zmsg is the wrapper, which execs the LOCAL CLI and writes the CS store directly through zeo relay. Stopping zmsgd and the waker does NOT freeze the store; every Mac seat keeps sending, acking and answering. A FENCE file would NOT stop them either: the installed CLI 104c26e8 has no FENCE guard (the merged baf87a46 CLI f917be97 has relay() refusing writes with status 9, but it is not installed on the Mac). Writes after A2 make union refuse (fail closed); writes after A3 or B4 are silently missing on -02. Fix: in the same step, make the CS store read-only for writers (for example, chmod a-w on messages, posts and instances, and on the lock directories), or have the Architect pause all Mac seats from that minute. Confirm with one refused test send. Undo adds: restore the modes.
- A2a (union): ADEQUATE (C3 was met on the old root; the new root is the frozen CS).
- A2b (store tar): ADEQUATE.
- A3 (carrier): ADEQUATE (C2 met).
- B4: ADEQUATE with the CURRENT pins only: caller 3b2d34ff, receiver 3ce45b35, readback 218722be. zeomessenger's step 4 text still names 325846b2 and 56feadd4; Root's amendment 2 rightly overrides it. The operator line must name 3b2d34ff.
- C5 and C6 (store load check and load, as zeo-messenger, from the readback-verified staged copy): ADEQUATE (loader 71e6a170 was council-read; -c gives sys.argv ['-c', MODE, PIN]).
- C7 (archive publish): HELD, as Root amendment 5 says. A shell cat or mv can overwrite an existing archive.db and does not hash the .part before the rename. Root's corrected publisher comes for council read. Mail can go live without it; the archive is history only.
- D8 (operator inputs): BLOCKED until bound. listen 100.105.32.109:7743; the probe seat must exist in the LOADED instances and be bound to exactly one node in a version 2 nodes file that the operator approves. Read back on -02 before D9.
- D9 (make-acceptance 163e802e, after C6 and D8): ADEQUATE.
- D10 (zmsg-service-entry.sh reinstall): ADEQUATE; the expected PASS line is as written. /v1/health is the first daemon proof.
- E11 and E12 (repoint): ADEQUATE WITH CONDITIONS.
  - (a) Check the downloaded client before running it: its sha256 must equal the policy's zmsg_remote_sha256 (if, else, RESULT, no "||").
  - (b) The URL must persist for EVERY seat process (hooks, Stop-hook wake, codex waker, Codex seats). zmsg-remote falls back to the name messenger.zeo.ac, which still resolves to the Mac and is refused by -02 tonight. A client without ZMAIL_URL fails, so B4 is a real blocker.
  - (c) bash t install replaces the shared ~/.local/bin/zmsg wrapper for ALL Mac seats at once; that is intended, so say it.
- E13 (delivery test): ADEQUATE (the -02 stored file plus the seat's own inbox).
- F and the point of no return: CONFIRMED as Root amendment 8 has it. The point of no return is the FIRST write on -02, test mail included, not zeomessenger's "first non-test send". Before it, undo is systemctl disable --now zmsgd on -02, bootstrap the two Mac plists, AND restore write modes on the CS store (from the A1 fix). After it, never restart Mac writers until Root reconciles the -02 deltas.
- G (the name, about 09:00Z): not tonight; my C1 on the DNS line stands.
Verdict: the triplet and builder are ADEQUATE. The pack is ready to execute once the A1 P1 is fixed and the D8 bindings and B4 repoint plan exist; C7 is held.

## Addendum 2026-10-28T04:02:33Z: CUTOVER-PACK.md 7711ba9a (zeo-rt, about 04:00Z)
Read in full (snapshot rt-transfer-d3/CUTOVER-PACK-7711ba9a.md).
- It carries: the current pins (3ce45b35, 3b2d34ff, 218722be, known-hosts 81c6388f); the explicit URL; no DNS; C7 replaced by a NOT READY B5 publisher with the right requirements; D8 bound to actual readback; the wrapper exporting ZMAIL_URL (waker drops env); the point of no return as the FIRST -02 write including test mail; undo before it (disable -02, client rollback bytes, Mac bootstrap). NOT READY cells are named honestly, with owners.
- Still open, A1 P1: step 1 removes only zmsgd and codex-wake, and "no remaining daemon/waker writer" does not cover the Mac seats' LOCAL CLI writers (wrapper 8e0c465b to local CLI 104c26e8, which has no FENCE guard). Step 1 needs the read-only CS trees (or the paused seats) plus one refused test send, and the undo needs "restore write modes".
- Note: step 2 runs /usr/bin/python3 (the Command Line Tools build, 3.9): confirm the three tools were run under that interpreter in the fixtures, or name the one used.

## Addendum 2026-10-28T04:05:03Z: B5 ARCHIVE-PUBLISHER-v1.py ff149646: ADEQUATE (after go-live), with notes
Read all 91 lines (snapshot rt-transfer-d3/publisher.py).
- Holds:
  - Identity: the service user on zeo-internal-production-02. zmsgd must be loaded and exactly inactive or failed.
  - BASE and archive/ are owner-only directories; a private publish.lock is held with flock LOCK_EX|LOCK_NB.
  - Refusals: an existing archive.db, any retained incoming-, intent-, UNKNOWN- or DONE- file, and less than archive + 1 GiB of headroom.
  - Write: an O_EXCL intent record, then an O_EXCL incoming file filled from stdin to an exact length and sha with a 900 s deadline. Then fsync, a same-descriptor reread, a path identity check, a read-only immutable integrity_check, mode=union, and a re-hash after the check.
  - Publish: by os.link (no overwrite), dir fsync, unlink incoming, then readback of the final file by inode and sha, and a DONE record. Any failure after the intent leaves an UNKNOWN record (exit 121) and no replay.
- Notes:
  - (1) checkdir(BASE) needs /var/lib/zeo-messenger owned by zeo-messenger with no group or other bits. Confirm on -02 by readback first, or the publisher refuses (fail closed, but a surprise).
  - (2) Take PIN and BYTES from the readback proof of the staged archive.db (files.archive.db), not from a local print.
  - (3) The code is not in the carrier: the line that passes it (ssh to runuser -u zeo-messenger -- env -i python3 -I -S -c CODE PIN BYTES < S/archive.db) must pin ff149646 the way the caller pins the receiver.
  - (4) The pin binds the bytes the receiver checked against union_proof, so the union proof carries over through the hash; say so.
- Live rehearsal (zeo-rt, 04:04Z): union exited 1 in 85 s because a message changed during the build. This is exactly the A1 race: proof that the read-only freeze is needed. Now assigned to zeo-rt in r2 (Architect ans_8aca1894d3c0b87c).

## Addendum 2026-10-28T04:07:05Z: A1 helper STORE-WRITE-FREEZE-v2.py 4b4de745: ADEQUATE, with notes
Read all 58 lines (snapshot rt-transfer-d3/freeze.py). The mount check is in the reply below: ZeoWorkCS is NOT mounted noowners (ZeoWork02 is), so mode bits are enforced for UID 501.
- Holds:
  - UID 501 only, and fixed canonical paths.
  - An O_EXCL journal outside the store, recording dev, ino and mode of every entry (root included) before any change; an existing journal refuses (no replay).
  - Every entry must be a regular file or directory owned by 501, with no symlinks.
  - Write bits are removed from files first, then from directories deepest-first, each through an O_NOFOLLOW descriptor with an identity re-check (fchmod).
  - A census after the freeze refuses any writable entry and any entry that appeared during it; a PASS record says a refused send is still required.
  - Restore validates journal paths (no absolute paths, no ..), restores directories shallowest-first and then files with an identity check, and verifies each mode.
  - Errors give UNKNOWN, exit 121.
- Notes:
  - (1) Order at the sitting: PAUSE, then the operator's two bootout lines, THEN the lsof drain check (zmsgd itself may hold open descriptors), then freeze, then the refused send, then the build. chmod does not revoke descriptors already open for writing, as zeo-rt says.
  - (2) v2's census was not re-fixtured: re-run the fixture on v2 (4b4de745) before the sitting.
  - (3) After the point of no return, do NOT restore. A read-only CS store is the safest stopped-but-intact fallback and refuses any stale Mac writer. Restore only on the rollback path before the first -02 write.
  - (4) The docstring still says v1; the journal name is v1. Harmless.

## Addendum 2026-10-28T04:09:42Z: ROOT-FOLLOWUP-v2.py 1f9d34ea, D8 OPERATOR-WRITE-INPUTS.sh.txt 57035084, check-nodes.py f223a912: ADEQUATE after two fixes
Read: all 76 lines of the follow-up, both D8 files, and the nodes JSON shape (3 nodes: mac-mini, eng-uk-0006, rodimac; v2; no secrets). The base64 in the operator line decodes to sha256 6f1c34d2..., the pin. Line hygiene: 0 "||", 0 double spaces. Interpreter answered: the fixtures re-ran under /usr/bin/python3 3.9.6, 32/32.
- Holds:
  - Mac side: UID 501; the known-hosts pin; the verified RESULT (independent_readback_verified true) is required; loader and acceptance hashes are pinned.
  - load and archive have O_EXCL one-use intents and UNKNOWN on exception, with no replay.
  - Remote side: named host and root; protected deploy and stage; UNKNOWN and IN-PROGRESS refused; the installer lock held exclusively; every staged member re-hashed against the proof; the unit must be stopped.
  - Each phase runs only pinned code: loader 71e6a170 and publisher ff149646 under runuser -u zeo-messenger with env -i and the staged stream on stdin; check-nodes f223a912 and make-acceptance 163e802e as root, read-only or print-only. PIN and BYTES come from the proof.
  - status reports the BASE uid, gid and mode and the service uid (closes my publisher note 1).
  - check-nodes is read-only: it checks the nodes sha, v2, the probe seat bound to exactly one node, probe present in the LOADED instances, no seat on two nodes, listen exact, and the three files root-owned, 0644-class (the service user must read them; the 0644 choice is right).
- F1 (P2, blocks every phase): the remote requires the installer lock to have no group or other bits (not s.st_mode&0o077). The receiver and readback require only "& 0o022", and the installer's own lock_ok checks only 022. The installer created /run/zeo-messenger-deploy.lock with exec 9<> under root's umask (normally 0644) at the staged-stopped install, so the follow-up would refuse every phase. Fix: & 0o022, as the others do (or read the lock's mode with status first).
- F2 (P2, ordering): the publisher (line 44) and the follow-up (line 33) both require zmsgd exactly inactive or failed, so "archive after go-live" means a service stop window later. Either run the archive phase BEFORE D10 reinstall (the publisher is ADEQUATE now and takes minutes), or schedule and announce a stop window. Say which in r2.
- Notes:
  - (a) The follow-up uses assert for its Mac-side checks; under python3 -O they vanish. Run without -O, or make them explicit raises.
  - (b) D8 line 4 is an && chain: if one install fails mid-way, it prints no RESULT. Nest if/else, so each failure prints "RESULT STOP: <which file>; check-nodes before anything else".
  - (c) Run check-nodes only after load (it needs the loaded instances), before acceptance.

## Addendum 2026-10-28T04:11:33Z: Seats E11/E12 r2 (record 499919f3): messenger-repoint-r2.py 1ab8ca88, MAC-ENG-SWITCH-LINES e779dfa2, iMac APPLY 386e5970 and ROLLBACK b332a30a: ADEQUATE with C-W
Read: the helper (all 193 lines), the switch lines, both iMac lines (the embedded base64 decodes to 1ab8ca88) and the E11-E12 doc's waker section. The staged client at ~/.local/libexec/zeo-cutover/6b88b35d.../zmsg-remote hashes 6b88b35d, the policy's zmsg_remote_sha256 as zeo-rt read it back on -02 (raw policy a1e6f189); it handles notify (line 566), so swapping zmail is safe.
- My rules hold:
  - same-directory mkstemp, fchmod, fsync, os.replace and a directory fsync; symlinks and symlinked parents refused;
  - ZMAIL_URL is exported INSIDE the wrapper, which execs the immutable client;
  - the client digest is checked against the policy before use (Mac and ENG staged; iMac downloaded with bounds and hash-checked before anything runs);
  - exact-byte rollback: the before-bytes are snapshotted in a private manifest; rollback accepts only the before or after bytes and reads back; an existing snapshot refuses a rerun;
  - Mac and ENG preimages are pinned (wrapper 8e0c465b, zmail bc44b853, launcher 865f7832, plist c6ad9819);
  - the switch lines check the helper hash with if/else and a RESULT, 0 "||" and 0 double spaces, one line each.
- C-W (Codex wake): step 1 boots codex-wake out, and nothing in pack 7711ba9a bootstraps it again. -02 has no waker. After the switch, Codex seats are never woken unless r2 adds an explicit step:
  - after -02 health and the route switch, the operator bootstraps ac.zeo.messenger.codex-wake with the NEW plist (-zmsg is the URL wrapper; the waker polls through -zmsg, per the doc's read of confirmed() and watchOnce());
  - this is distinct from zmsgd, which stays stopped;
  - drain any old waker children, then show one real Codex-seat wake from -02 mail before the hold lifts.
  The waker's -root still names the frozen CS store; read-only is fine for its registration check.
- Notes:
  - (a) The iMac line's gate is an assert: a mismatch prints a traceback, not a RESULT line (fail closed). Accept it, or wrap it to print "RESULT: REFUSED".
  - (b) Confirm /usr/bin/python3 exists on the iMac; the macOS shim may pop a Command Line Tools install dialog.
  - (c) The iMac line is 12.3 KB on one physical line: paste it from a file, not by hand.

## Addendum 2026-10-28T04:14:45Z: ROOT-FOLLOWUP-v3 007feb88, D8 paste e3fd3e6e, -02 order: ADEQUATE; order CONFIRMED
- Follow-up v3: the diff from 1f9d34ea is exactly the F1 fix (installer lock checked & 0o022, as the receiver, readback and installer do; staged files keep the & 0o077 privacy check) plus note (a) (the Mac-side asserts are now require() raising RuntimeError, effective under -O). Nothing else changed.
- D8 e3fd3e6e: nested if/else, five ifs and five fis balanced. A RESULT STOP names each failing step (create dir, nodes, probe-seat, listen, pin mismatch); RESULT PASS only when all three are written; temp files removed on every path. 0 "||", 0 double spaces. The base64 still decodes to 6f1c34d2. Note (b) is closed.
- Freeze v2 4b4de745 re-fixtured under /usr/bin/python3 3.9.6: 6 pass, including the injected late writable entry. Note (2) is closed.
- Order on -02 CONFIRMED: stage and readback, check, load, archive (zmsgd stopped, F2), D8 inputs, check-nodes, acceptance print and write, reinstall. My note (c) was incomplete: check-nodes reads the nodes file the D8 write creates, so it must follow D8 as well as load. The correction is right.

## Addendum 2026-10-28T04:20:03Z: C-W successor (record 871d654f): helper 0a062d82, plist 0f52ebb1, switch lines 2a070e52, iMac APPLY 5743a041 and ROLLBACK 4ae37565: ADEQUATE
- Helper diff from 1ab8ca88: ONLY the Mac branch of the plist edit. -root and ZMAIL_ROOT go to ~/.local/share/zeo/messenger/state/no-local-mailbox, and -call-log to state/remote-client-calls.tsv (a 0700 boot-disk folder). The helper stays the only writer of the plist (Architect option b).
- Plist 0f52ebb1: semantically equal (plutil to JSON, jq -S) to the live c6ad9819 plus exactly those edits, -zmsg set to ~/.local/bin/zmsg, and ZMAIL_URL. No ZeoWork path and no frozen store. Waker source (cmd/zmsg-codex-wake, announceUnregistered): with no instances dir under -root it logs "no local mailbox store" and confirms each seat via -zmsg whoami, the designed seat-host mode, so the remote wrapper is the confirmation path.
- C-W bootstrap line: checks the plist sha 0f52ebb1, bootstraps ONLY codex-wake, and prints a RESULT on every path; zmsgd stays stopped. The doc requires old waker children to be drained and the loaded argv read back first.
- Switch lines: 12 references to 0a062d82, none to 1ab8ca88, 0 "||", 0 double spaces. Both iMac lines embed base64 that decodes to 0a062d82. They check /usr/bin/python3 and use the xcode-select developer Python, so no installer dialog (my note b is closed). They print a RESULT on every path, including a malformed or mismatched helper (note a is closed). No token= link appears in any file.
- Note (not blocking): each iMac line contains 4-space Python indents inside the exec string, which counts as a double space under the operator-paste rule. Every block is one level deep, so if his copy collapses them to single spaces the code stays valid. Prefer single-space indents so the line is the same before and after his copy.
- Still required at the sitting: the old-child drain, the loaded argv readback, and ONE real Codex-seat wake from -02 mail before the hold lifts.

## Addendum 2026-10-28T04:21:10Z: ACCEPTANCE-WRITE-LINE-v1.py 5a8a92e5: ADEQUATE with A1 and A2
Read all 26 lines. Also checked: the token= hits in my own work tree are Python source in public RasaHQ patches (token=self.adapter.ticket(...)), not credentials; my pack snapshot 7711ba9a has none.
- Holds:
  - Generator: UID 501; reads only the follow-up's private acceptance stdout (from make-acceptance 163e802e on -02) and the read-only policy observation; no SSH, writes nothing. It checks exactly 16 keys, the schema, reinstall, the host, probe zeo-rt on node mac-mini, fence absent, store_generation shape, and every hash and commit equal to the OBSERVED installed policy, with relay = zeo and the policy sha.
  - Emitted line: root on zeo-internal-production-02; at most 4096 bytes; the deploy dir root-owned and not group- or other-writable; ACCEPTANCE.json created O_EXCL|O_NOFOLLOW 0600 (no overwrite), fsynced, directory fsynced. This is what acc_eval and prot_reg need.
- A1: the operator writes a base64 blob he cannot read, but the pack says he reads the acceptance against the host. Have the generator print, next to the line, the decoded JSON and its sha256, and have the line check that sha before writing, so what he read is what is written.
- A2: the emitted CODE fails by assert, which gives a traceback, not a RESULT line. That includes an existing ACCEPTANCE.json (FileExistsError, a good refusal). Wrap it to print "RESULT: REFUSED <reason>" on every failure, and say in the pack how a leftover ACCEPTANCE.json is reconciled (read, compare, remove only by the operator).

## Addendum 04:26:39Z: iMac lines b6dcf6ea / 9a01338e (format-only) and DELIVERY-READBACK-v1 4f1a72cb

iMac apply b6dcf6ea8592d120c88f9851a16c9296f6c445fedcbcb64a57eac508a4a30f1f and rollback 9a01338e035da948dcf3bf8cbb066667f14784dfbbf13d9449b6d972b3f753df at org e12a3d4a: ADEQUATE. Method: the r3 snapshots 5743a041 / 4ae37565 with exactly six "newline + 4 spaces" outer prefixes changed to one space are byte-equal to the new files (6 replacements each, 18 bytes shorter). The embedded helper decodes to 0a062d82 in both; the outer Python indentation is consistent at one space per block. Paste rules: zero "||", zero double spaces, zero tabs, zero non-ASCII, one physical line. C-W doc 86054868 hash table matches. Nit: its 04:18 section still says "5743/4ae3 remain unchanged"; mark it superseded by the later section the next time the file changes. The C-W after-GO items stand (old-child drain, loaded argv readback, one real Codex wake).

DELIVERY-READBACK-v1 4f1a72cba54a54aab87c76b5d4205fcd3274e580cbe8b8e3157a778623145650 (33 lines): ADEQUATE as a metadata-only proof, with D1 and D2 to fold before it goes in the operator's pack.
Verified against source:
- The file name is post_id.seat.json, as in messagelog inboxID (transaction_port.go:148) and bin/zmsg ($ROOT/messages/$id.$ME.json) at baf87a46.
- post_id, to_instance and log_state are the fields that transaction.go:202-207 writes.
- uid 995 is zeo-messenger, per -02 HETZNER-READBACK at 02:20Z.
- The nodes pin 6f1c34d2 is the same as in D8 and the follow-up.
- runpy runs the caller 3b2d34ff with run_name fixed_readonly_route, and the caller guards main() with __name__, so no transfer runs.
- No body is printed, and there is no ack, send or service action.
Not verified: the actual mode of -02 message files. If they are not private, the readback fails closed.
- D1: no RESULT on the failure paths. A local pin or argument error is a traceback. An ssh failure (rc 255) gives empty stdout. A remote missing, unsafe or mismatched file is a traceback. Print "RESULT: REFUSED <reason>" or "RESULT: UNKNOWN transport rc=N" on every path, with service_effects false.
- D2: "all" mode stops at the first seat whose file is missing, with no rows, yet a missing seat is exactly what this check exists to find. Collect a row for every seat (present, missing, unsafe or mismatch), print PASS only when every seat is present, and print FAIL with the seats that lack it. The seat set must be the same as the one the all-seats test send addresses; state where the send takes its recipients from, the nodes file or the broadcast list.
- Note: the known-hosts file is checked by hash but read through any symlink. Reuse the caller's pinned_file(..., private=True).

## Addendum 04:29:00Z: CUTOVER-PACK r3 c7cdf1bc (held, non-executable predecessor); notes for r4

Read in full (35209 bytes; same bytes as CUTOVER-PACK-r3-HELD.md). The top hold is explicit: no cutover tonight; r4 by 07:00Z goes to the name; operator GO required. A scan finds no token=, signature or raw.githubusercontent URLs; the iMac links are plain blob pages at e12a3d4a.

What r3 gets right:
- The A1 freeze order is as asked: PAUSE, bootout zmsgd and codex-wake, lsof drain, freeze 4b4de745, one refused local send, then build.
- The phase order is right: stage, readback, check, load, archive, D8 e3fd3e6e, check-nodes, acceptance print and write, reinstall, remote whoami, switch, C-W bootstrap of 0f52 only, then wake and delivery.
- The point of no return is the first -02 write.
- Mode restore happens only before that write.
- Verified: the 51-seat all-send list equals the seat set of nodes 6f1c34d2, decoded from e3fd3e6e (no duplicates). That closes my DELIVERY-READBACK D2 seat-set question for r3.

Findings for r4:
- R4-1 (blocking for r4): helper 0a062d82 hard-codes URL = 'http://100.105.32.109:7743' (line 15 of the decoded helper), and plist 0f52ebb1 carries the IP too. The pack names the IP 7 times. A switch to the name needs a new helper, a new plist, new Mac/ENG lines (they pin the helper hash) and new iMac lines. My ADEQUATE on 0a062d82, 0f52ebb1, 2a070e52 and b6dcf6ea/9a01338e is bound to the IP and does not carry. Each successor needs a narrow re-read, which I'll do as a byte diff against these bytes. The name must resolve on the Mac, ENG and the iMac before the switch (C1 still holds: point only after -02 answers by name).
- R4-2: the step 7 tail still says "Only helper0a/plist0f52/commands2a070/iMac5743+4ae3 may be mixed together", but the iMac is now b6dc/9a01 (and will move again in r4). Make it one current pin list.
- R4-3: step 5 repeats a stale paragraph after the generator ("Expected RESULT: actual JSON ... never a write. Root shows it ..."). Keep one description, with the A1/A2 generator.
- R4-4: the canary and the all-seat send are p2. `zmsg wake` applies the flush rule (bin/zmsg flush_set at baf87a46), which holds a p2:
  - until 120 s quiet at a breakpoint (an unknown idle state counts as one);
  - up to BOUND_P2 14400 s while the seat is active or in a focus block.
  Either send the Codex canary as a p1 or state the expected wait and when silence counts as failure, so a 2-minute gap isn't read as a wake failure. The same applies to the 51-seat read receipts.
- R4-5: in r4, regenerate the all-send list and DELIVERY-READBACK's seat set from the NEW nodes and policy file. Show that they are equal, as here, and fold DELIVERY-READBACK D1/D2.
- R4-6: carry acceptance A1/A2 (5a8a92e5), as the pack says it will.

## Addendum 04:30:05Z: ACCEPTANCE-WRITE-LINE-v2 22e54ff8: A1 and A2 closed, ADEQUATE

Read as a diff against v1 5a8a92e5; 37 lines.
- A1 closed. The generator prints the decoded actual JSON between BEGIN and END markers, its sha256, and the one operator command. The command takes the sha as argv[2] and refuses before any write unless sha256(decoded bytes) equals it.
- A2 closed. Every failure in the operator CODE prints "RESULT REFUSED: <reason>" and exits 1. An existing ACCEPTANCE.json is refused before open, with an operator read, compare and decide note. A failure after create adds the "retained acceptance requires operator reconciliation" notice. The generator's main is wrapped the same way.
- The one-line guard checks the command for no newline and no double space. Tabs in CODE become \t escapes through repr, and the file has no "||".
- Printing is safe: json.loads rejects raw control bytes, so the printed JSON cannot carry terminal escapes.
- N1 (for r4, matches zeo-rt's own note): the generator reads TARGET-POLICY-AND-SERVICE-READONLY-20261028.json by name without a hash pin. r4 must take a fresh snapshot after the new payload and policy receipt, and either pin its sha in the generator or print it beside the JSON, so the bound snapshot can be seen.
- Nit: the docstring usage line still names v1.

## Addendum 04:34:53Z: DELIVERY-READBACK-v2 2bb01f4e and ACCEPTANCE-WRITE-LINE-v3 c84722ee, both ADEQUATE

DELIVERY-READBACK-v2 (60 lines), read in full.
- D1 closed:
  - Every remote path prints a RESULT line (PASS, FAIL or REFUSED).
  - Locally, output without "RESULT:" becomes "RESULT: UNKNOWN transport rc=N" and exits 121; a timeout becomes UNKNOWN; local errors become REFUSED.
  - service_effects is false throughout.
- D2 closed:
  - Each seat gets its own try block, producing present, missing, mismatch or unsafe.
  - The exception order is right: FileNotFoundError comes before OSError. JSON and Unicode decode errors and a non-dict document count as mismatch. An O_NOFOLLOW ELOOP, a permission error or a bad stat counts as unsafe.
  - PASS requires every seat to be present; otherwise FAIL names the failed seats.
- The known-hosts file now goes through the caller's pinned_file(private=True): uid 501, private mode, inode match and hash.
- The recipients are still the 6f1c34d2 nodes set, which I verified equals the r3 all-send list. r4 must re-pin it to the new nodes file and show that the two are equal again.
- N2 (minor): v2 no longer passes ssh stderr through. Print a bounded copy on the UNKNOWN path, so the operator can tell a host-key refusal from a network failure.

ACCEPTANCE-WRITE-LINE-v3 (diff against v2 22e54ff8): the only changes are the docstring and N1. The generator now prints the sha of the observed policy snapshot bytes and the installed raw policy sha beside the JSON. The operator CODE is unchanged. N1 closed.

## Addendum 04:39:38Z: DELIVERY-READBACK-v3 64422632 (N2), read ahead of r4

Diff against v2 2bb01f4e: only the docstring and transport_diagnostic(). On the UNKNOWN (no RESULT) path and the timeout path, it prints the first 4096 bytes of ssh stderr to stderr as JSON, with a truncation flag. json.dumps escapes control characters, so the output is terminal-safe. RESULT UNKNOWN 121 and service_effects false are unchanged. N2 closed; ADEQUATE. zeo-rt sent this as a p2 Final, so I did not reply; I will cite it in the r4 read.

## Addendum 05:18:03Z: R4 transfer tools for merged 7ab3a878, narrow read, ADEQUATE

Merge verified by API:
- PR 123 merged at 05:09:42Z as 7ab3a8780a421f9cbe6be9d5c55c5afbace95a6f.
- Tree ec9f2bad, parents baf87a46 and e13af205.
- main = 7ab3a878.
- git diff baf87a46..7ab3a878 touches only deploy/service/zmsgd.service and tests/service-install-v1.sh.

Byte diffs against the approved predecessors (snapshots in work/rt-transfer-d3/r4):
- R4-TRANSFER-RECEIVER-v1 d36ee303 vs receiver 3ce45b35: one line; the manifest source_commit pin changes from baf87a46 to 7ab3a878.
- R4-TRANSFER-READBACK-v1 9cdcc519 vs readback 218722be: one line; the same source_commit pin change.
- R4-TRANSFER-CALLER-v1 257403ea vs caller 3b2d34ff:
  - the usage line;
  - RECEIVER_PIN and READBACK_PIN changed to exactly d36ee303 and 9cdcc519;
  - the two pinned_file paths changed to the R4 file names;
  - the local manifest source_commit changed to 7ab3a878.
  Nothing else changes: SSH, known-hosts, the lock, UNKNOWN handling, one attempt and the readback logic are byte-identical.
- make-transfer-carrier ae2d1996 vs fa6e1ee1: the docstring and COMMIT changed to 7ab3a878. Nothing else.
- The source manifest 0e5afc61 matches these four hashes and says SOURCE_CANDIDATE_NOT_EXECUTED.

The D2 helper pins (loader 71e6a170, archive fac4e4d3, make-acceptance 163e802e) are unchanged. These helpers are not files in the zeomessenger tree (they come from the receiver-fixtures tools), so the merge cannot have changed them. They stay PROVISIONAL, as zeo-rt says: reconcile them against the actual rebuilt payload's tool manifest before use.
Still owed for r4:
- the new payload policy and its observed snapshot (acceptance v3 prints that snapshot's sha);
- unit_sha256 changes with PR 123;
- the name helper, plist and switch lines;
- nodes re-pinned, with the send list equal to the readback seat set.

## Addendum 05:28:56Z: ROOT-PAYLOAD-UPDATE-7AB-v1 7fef430d, policy 67055029, payload carrier c6db6f8b: narrow read, ADEQUATE

Predecessor: ROOT-PAYLOAD-UPDATE.py 4ca9b733, part of the 10-27 install pack I found ADEQUATE (fad5f130 READ). Byte diff:
- BACKUP name, temp suffix and result strings now say 7ab3.
- OLD_POLICY_SHA is now a1e6f189, the installed baf87 policy that Root observed. The old policy's source_commit check changes ae487b80 to baf87a46.
- NEW policy: source 7ab3a878, zmsgd ee8f7071, unit 3c193808. zmsg f917, zmsg-remote 6b88, zeo 12b6 and installer 2b0e are unchanged.
- New guard: all six installed payload modes must be exact (unit 0644, the other five 0755) before staging.
- Stage and restore now replace zmsgd.service (mode 0644) along with the three executables. Restore asserts the old zeo and installer bytes and restores the old unit.
Nothing else changes. The protected-ancestor checks, entry 663a493f pin, stopped-unit check, no ACCEPTANCE/UNKNOWN/IN-PROGRESS, backup, fsync and atomic replace are byte-identical.

Hashes verified independently:
- unit 3c193808 = git show 7ab3a878:deploy/service/zmsgd.service, the PR 123 unit;
- zmsg f917be97 = bin/zmsg at 7ab3a878;
- installer 2b0e0719 = deploy/service/install-service.sh at 7ab3a878;
- zmsgd ee8f7071 per zeomessenger's payload receipt v2: commit 7ab3a878, tree ec9f2bad, linux/arm64, cgo 0, two independent clone builds byte-identical. It differs from baed245c with the source unchanged, which fits a commit-stamped build.
- zeo 12b6dfc8 is Runtime's protected relay, not rebuilt; that receipt says "contains_relay false".
- The policy file 67055029 lists exactly these values.
- The carrier protected-payload-7ab.tar c6db6f8b (49909760 B) has exactly six members, root:root, with modes 0755 and unit 0644. Each member hash matches the policy. My extraction was deleted after hashing.
- 7 patched fixtures PASS (zeo-rt's own, with mocks).
Notes:
- (a) Like the accepted predecessor, every guard is an assert. Run it only as python3 -I without -O; -I already ignores PYTHONOPTIMIZE.
- (b) After placement, R4 takes a fresh actual policy readback and the acceptance v3 snapshot sha. Proposed bytes are not an installed claim, as zeo-rt says.

## Addendum 05:32:05Z: PLACE-PROTECTED-PAYLOAD-v1 304fa20c (placement caller), ADEQUATE with P-A for r4

Read in full (58 lines). It runs as UID 501 in stage or restore mode only.
- Pins: the SSH route source 3b2d34ff (SSH list byte-identical to the R4 caller 257403ea), known-hosts via pinned_file(private), updater 7fef430d via pinned_file, carrier c6db6f8b. Carrier checks: own private regular file, nlink 1, at most 64 MiB, and dev/inode/size re-checked on the open FD before hashing.
- An O_EXCL one-use INTENT file is written before SSH. Stage sends the tar on stdin; the updater reads at most 64 MiB + 1 (7fef line 87). Restore sends /dev/null.
- Transport errors are preserved, and there is no replay.
- A separate Root READBACK ALWAYS runs: under the installer lock (LOCK_SH, NB, so a still-running updater gives UNKNOWN), with protected ancestors, raw policy sha, six payload hashes and modes, unit state, markers, entry sha, installed COMMIT and base identity.
- PASS needs all of:
  - the policy sha equal to 67055029 (stage) or a1e6f189 (restore);
  - six of six payload files matching the policy;
  - the unit loaded, inactive, dead, MainPID 0 and not enabled;
  - entry 663a493f;
  - no markers.
  Anything else gives UNKNOWN 121. No install, start or repoint.
- P-A (must fix for r4): on a stage PASS the fresh snapshot is written to r4-payload-7ab3a878/FRESH-ACTUAL-POLICY-7AB-SNAPSHOT.json. ACCEPTANCE-WRITE-LINE-v3 still reads STATE/TARGET-POLICY-AND-SERVICE-READONLY-20261028.json, the old baf87 snapshot. As written, the acceptance would be checked against policy a1e6f189 and refuse (fail-closed), or would need that old file replaced. The acceptance generator successor must read the FRESH snapshot path, pinned by name, and print its sha (v3 already prints the snapshot sha).
- N-1: PASS records the payload modes but does not require them (0755, unit 0644). Add them to the PASS conditions. installed_service_commit is recorded but not required to be baf87a46 (the stopped old service) before the reinstall; requiring it would separate the new inputs from the old service explicitly.
- N-2: use one SSH route pin across r4 (the R4 caller 257403ea or 3b2d34ff, one of them).
- If the readback stdout is not JSON, the top-level handler prints UNKNOWN but writes no RESULT.json. The INTENT and stdout/stderr files remain, so this is acceptable; mention it in the pack.

## Addendum 05:34:45Z: ACTUAL placement on -02 (zeo-rt, under Architect050750): readback independently checked

zeo-rt ran PLACE-PROTECTED-PAYLOAD-v1 once in stage mode at about 05:31-05:32Z. My 304fa20c read (sent about 05:33) crossed it; the run was authorised by Architect050750 after my 7fef/6705/c6db ADEQUATE. Local evidence:
- placement-stage-RESULT.json: PASS_PROTECTED_INPUTS_READBACK_SERVICE_UNCHANGED, transport_exit 0, readback verified.
- FRESH-ACTUAL-POLICY-7AB-SNAPSHOT.json, which I copied and read:
  - raw_policy_b64 decodes to bytes with sha 67055029;
  - all six payload files match: zmsgd ee8f, zmsg f917, zmsg-remote 6b88, zeo 12b6, unit 3c193808, installer 2b0e;
  - modes are exact (0755, unit 0644);
  - unit loaded/static/inactive/dead, MainPID 0; no markers;
  - entry 663a493f; base 995:983 0700.
- installed_service_commit is still baf87a46, so the service itself was not reinstalled.
My N-1 conditions (exact modes, old commit) therefore hold in fact for this run, though they are not enforced in code. P-A: zeo-rt says acceptance v4 binds this fresh snapshot; I'll check that in r4.
State: protected inputs are staged; no install, start, store load, route or DNS change. The point of no return (the first -02 mail write) has not been crossed.
