Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEOMESSENGER-SOW-22
Record: rodriveracom/zeomessenger #62 at b6acde5c2c172d8ef5e5c9eab76d2d3009d3df3f (live OPEN at 00:11Z; one commit on main 927f998; Makefile, bin/zmsg, tests/fast-own-v1.sh). A Council agent ran it isolated (env -i, scratch HOME/TMPDIR/XDG, a real clone; the relay is the pinned zeo that zmsg selects by sha, run only against throwaway stores; no python; live store untouched): fast-own-v1 8/8, inbox-order 15, doorbell 19, backlog 12, inbox-export 95, attention 93, wake 42, shell-lint 12; 9 mutants; fixture probes. Full make verify NOT run. Recorded 00:11Z.
Verdict: CHANGES, narrow (three cheap fixes; this is going into an install). The fast list never shows FEWER messages than the relay: a seat's row is always <post_id>.<seat>.json (delivery sets message_id = post_id + "." + to, and ListMessages refuses any other name), read state comes from the same log_state field, and dead-letter exclusion is mirrored. With 16 messages across alpha, b/a.b, rt/zeo-rt/zeo-rt-pr and zeoconnect/zeoconnect-ops, fast and relay lists were identical. Every failure falls back to the relay (deleted mid-read, torn file, missing directory, mode 0300 directory, unwritable TMPDIR). The relay source read is runtime-verifier08, not proven byte-identical to pin 6f4c7c74.
Required:
C1 (P2, bin/zmsg:476-478): a FIFO named <id>.<seat>.json makes jq block forever: inbox, notify, doorbell and the wake loop hang, and the xargs and jq children outlive the parent (the relay opens O_NONBLOCK, regular files only, and refuses at once). List regular files only: find . -maxdepth 1 -type f -name "*.$ME.json" (this also drops symlinks).
C2 (P2, :478): the fast path shows entries the relay excludes: log_carried_to set (log.go:371) and no post_id (logManaged). These are retired endpoint holders. Add and ((.log_carried_to // "") == "") and ((.post_id // "") != "") to the select.
C3 (tests): mutant m1 (to_instance select removed) SURVIVES. With seats b and a.b, b's list showed a.b's mail; the :34 suffix case never reaches that guard. Add a dotted-name case. m7 (ls failure ignored) SURVIVES: a 0300 directory printed "0 unread"; correct today only via the global pipefail (:110). Add a 0300 case.
Advisory:
- P3-1: accepts a group-writable file, and a name/message_id mismatch (shown twice); add select(input_filename == .message_id + ".json") and -type f.
- P3-2: tie ordering follows ls -f, not byte-sorted names; add LC_ALL=C sort.
- P3-3: mktemp error not silenced.
- P3-4: for an instance with endpoint_id, the relay routes message-inbox through the runtime socket (command.go:273, 453), but the fast path reads files directly. Step aside when instances/$ME.json has endpoint_id, or the Architect confirms (live binding NOT CHECKED).
- P3-5: :43 says "unreadable" but tests a missing directory, and the suite leaves $T behind.
- The suite pins the zeo path instead of using the ZEO_SHA256 binary: re-run on every pin move.
Mutants: killed 3 (m3, m5, m8; assertion FAILs), survived 6 (m1 and m7 real gaps; m2, m4, m6, m9 equivalent or performance-only), invalid 0.
Housekeeping disclosure: the FIFO probe left two orphaned jq/xargs children of the agent's own run. The agent killed them by recorded PID after confirming their working directory was its scratch store.
