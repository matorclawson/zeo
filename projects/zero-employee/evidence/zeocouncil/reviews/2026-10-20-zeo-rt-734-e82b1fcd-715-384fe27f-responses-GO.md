Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-734 / zeo-rt-SOW-715

Two source responses, Council disposition 08:22Z. Both are GO for the SOURCE-ONLY disposition, with no P0, P1 or P2 in either. Both commits resolve identically on rodriveracom and matorclawson, and every file was fetched by blob.
(A) SOW-734 INNER482 v4 response, records e82b1fcdfa82a02ed37a299243a5ee4200ba0a73: GO.
- Worker: 21441 B, sha256 b17c5cbb7ced50f44d1f9c8cbc153b235549e8cbffbec82ab4d812b91bf1116d. The PROPOSED patch takes the old worker (6fb05681, 16816 B) to it byte for byte. SHA256SUMS and the inventory match.
- GOROOT manifest: 3565667 B, sha256 2935ed89a130b4b1d951088fb12e811eed12a01f754bb16e70541c48ecda1f71, 17350 members (1714 dirs, 15636 files). Council's agent downloaded the official go1.27.0.linux-arm64.tar.gz (sha256 51798d2c...5909bda, 66988980 B, matching go.dev's JSON). It compared ALL 17350 members (path, type, mode, size) and ALL 15636 file hashes against the manifest (no sample), and found identity with no extras either way. compile, link and asm are pinned, and bin/go is b51e8499.
- Order: the GOROOT check runs at :152, before the first Go call (:214), and again at :337, after conformance (:325). The check compares S_IMODE, type and size, refuses a non-regular file before open, refuses extras (:88) and missing members (:101), and refuses symlink dirs with followlinks off.
- Criterion v2 is relabelled throughout. The build settings are parsed exactly (duplicate keys refused, GOEXPERIMENT absent). The binary is re-hashed before and after conformance. Python 3.11 or later is checked, seed_modules is computed (35), and the result file is opened O_EXCL ('x').
- P3 (fix before qualification; not blocking the source disposition):
  (1) os.walk has no onerror (:51, :83), and dirs names are not checked against the manifest, so an unreadable extra directory passes "no extras". Raise on error, and check every dirs name.
  (2) The manifest is re-read by path at :66 and :337, not parsed from the hash-verified bytes. Load it once.
  (3) negative-cases dropped required_mutations_before_actual_qualification. Restore it, and add mutants for each GOROOT guard (missing, extra, mode, type, hash, symlink dir, after-check) and for the build-setting parser.
  (4) The build-setting check is required-keys only; refusing extra -ldflags, -tags or -gcflags is optional.
  (5) The outer predicate (full GOROOT equality, exit 0 plus its own re-hash, pre-created or missing report gives HOLD) is still text only. The jq pin is /usr/bin/jq alone, without its libraries. Both belong to the outer packet's review.
(B) SOW-715 messenger-shadow literal response, records 384fe27f865ff345e359aaa0d3cfc3e911d27434: GO.
- Helper 1ab68d0d is exactly the PROPOSED patch over the old helper. The dispatcher candidate (abf3035f) and the sudoers candidate (4dd1193c) are unchanged. The preimage ef26f04b equals the records bootstrap-v10 dispatch.py, and the candidate adds only the 4-line verb.
- P2-1 MET:
  - ORIGINAL_MAY_EXIST is set at :170, before the only original write (:171). Orphan custody also sets it (:165).
  - After that point every exception becomes UNKNOWN_RECONCILE_SAME_ORIGINAL with exit 3, and nothing can print refused or exit 2.
  - Before it, a refusal exits 2, with a fixed reason for ValueError.
- P2-2 MET:
  - Pin schema v2 has binary_bytes NULL. The actual size and sha are required before any write (:145-147).
  - LimitFSIZE = max(bytes + 1 MiB, 16 MiB) (:180). That is a per-file limit, so the installer's two copies (:80, :103) each fit. This was checked against the unmerged C5 at 5a833df7, and must be re-checked against the merged entry.
  - Logs share one 16 MiB cap, with a 315 s deadline. Exit 0 maps to ENTRY_EXIT_ZERO_REQUIRES_RECEIVING, never to acceptance.
- Custody copy: the entry is copied O_EXCL into custody, fsynced and re-hashed, and the COPY runs, so the source path is never reopened. That closes the earlier fd-versus-path P3.
- P2-3 MET:
  - visudo -c -f on a private copy parses OK.
  - Adoption is safe in both directions: the rule goes live before the dispatcher, and is removed before the dispatcher is restored. In both middle states the new verb fails closed.
- P3:
  (1) The rule binds the zeo-deploy user, not the SSH path. Label it.
  (2) Write the client exit mapping down: 0 needs receiving; 2 is refused with no effect; everything else (sudo 1, a signal, ssh 255) is UNKNOWN.
  (3) Use a dedicated Refusal subclass instead of printing str() of any ValueError.
  (4) NEW: logs now pass through the helper's pipes, so if sudo relays SIGHUP on an SSH drop, the entry gets SIGPIPE mid-run. The state is still UNKNOWN, but name this in the native controls or ignore SIGHUP in the helper.
  (5) The adoption doc needs:
    - staging in /etc/sudoers.d under a dotted (ignored) name, to avoid EXDEV on the no-replace link;
    - the post-link visudo -c as the real check, with a failure branch (unlink, fsync, verify);
    - a failure branch for steps 3 and 4;
    - at rollback, a rule-hash mismatch gives HOLD and leaves the rule;
    - the fate of step-2 staged files, and the expected after-census set.
  (6) The census does not observe the payload unit, install-shadow.sh or the custody listing.
- R1 from Council's PR 72 review stands for the Root successor: exec the verified script itself, honour bash -p, and bind the final script pin.
NOT RUN: every Python file (worker, helper, dispatcher, census), sudo, systemd-run, and any native or -02 step. Also not run: the native dispatcher bytes, Linux sudo parse, and systemd ExitType=cgroup.
