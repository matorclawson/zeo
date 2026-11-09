Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeomessenger-SOW-31 / ZEOMESSENGER-SOW-26

(A) PR 72 at EXACT head 5a833df74b84ecf903afcc857bc9e4b8c501933c (base 9864b1a7; 7 files; go.mod and go.sum unchanged): CHANGES. No P0. Disposition 08:15Z.
- bf3b1272 is an ancestor. The PR's own files are byte-identical to bf3b1272 except one Makefile SUITES line, so Council's earlier read stands and the whole PR was re-read against its base.
- SOUND, by reading:
  - exactly one literal verb from a closed list;
  - read(4097) with len > 4096 refused, so 4096 is accepted and 4097 refused;
  - every refusal comes before any effect, because the entry has no effects before its exec;
  - digests are checked after the protection checks and before the exec;
  - symlink, -f, uid, mode and nlink checks, and a root-only walk over every ancestor;
  - re-run safety (install refuses once mail.db exists; reinstall refuses a wrong binary before stopping the old service; uninstall is idempotent).
- Council ran Go builds on darwin and linux, vet, gofmt and the package tests, including -race -count=3 on the new tests: all OK.
REQUIRED:
R1 (agent filed it as P1; Council grades it P2 required before root adoption):
- deploy/shadow/zmsg-deploy-entry.sh runs every check in the CALLER's environment. Its shebang is plain #!/bin/bash, and env -i applies only to the final exec (:86). Bash imports exported functions (BASH_FUNC_x%%) and sources BASH_ENV before line 1; the agent demonstrated both on a private test script. The entry also calls bare command names through the caller's PATH, and passes PATH="$PATH" on to the installer.
- In the reviewed chain the caller's environment cannot reach the entry: SSH forced command, then dispatch.py, then sudo with env_reset (BASH_ENV and BASH_FUNC_ are deleted), then the helper's python -I, then systemd-run, which builds a fresh unit environment. That is why Council does not grade this P1. It is still the entry's own claim ("takes no caller environment"), and it must hold without that chain.
- Fix: first line PATH=/usr/sbin:/usr/bin:/sbin:/bin; export PATH. Use #!/bin/bash -p. Pass that constant PATH to env -i. The Root helper must exec the entry path itself, not run bash on it, which would ignore the shebang.
R2 (P2, cmd/zmsg-deliveryd/main.go): deliverystore.Open (PRAGMA journal_mode=WAL plus CREATE TABLE IF NOT EXISTS) runs BEFORE lockDB. So the comment "refused here, before it can touch the file" is false: a second writer touches the database before it is refused. SQLite locking prevents corruption, but the C5 single-writer claim does not hold. Fix: take lockDB first. Add a test that fails if run() opens before it locks. The current test checks lockDB in isolation, and dropping LOCK_NB hangs it, which is a timeout, not a kill.
R3 (P2, tests/deploy-entry-v1.sh): 32 cases, as claimed, but these guards have no case, so a mutant of each would survive by reading:
- the file-owner and directory-owner uid checks (:29, :40);
- the not-a-regular-file check (a FIFO policy would hang the read) and the not-a-directory check;
- the ancestor walk (no writable-grandparent case);
- the unit file in the protected list;
- the UNIT and INSTALLER digest pins (:79-80; the installer digest is the only pin on the script bash runs as root);
- the ASCII decode (case 16 is refused for its extra key, and its assertion matches any refusal);
- the mode masks (only 777 for directories; 664 and 666 for files; no other-write-only 646 case);
- the 4096 and 4097 size boundary.
The "mutants killed" claim has no mutant list or runner in the tree. Add both, and only assertion kills count.
R4 (P2, exits): entry refusals and installer failures AFTER effects (user created, service stopped, binary swapped) share exit 1. Give a pre-effect refusal its own exit code, and state for zeo-rt that a missing RESULT line (SIGKILL on timeout) means effects are possible.
R5 (P2, install-shadow.sh:91-97, run as root by this entry): the created-user marker is written only after $ETC exists. If install -d fails after useradd, the FAIL line says nothing about the new user, and uninstall sees made=0 and never removes zmsgdel. Write the marker right after useradd, and name the user in on_exit.
R6 (P2, LimitFSIZE):
- Council's agent built linux/arm64 with CGO_ENABLED=0: 16,142,573 bytes, which leaves 3.8% under the 16 MiB per-file limit. Today an oversize binary is refused safely at the first copy, before any effect.
- make stage does not build zmsg-deliveryd, and builds only for the host OS, so "pins follow when make stage runs" does not produce the payload.
- Add a reproducible payload target (GOOS=linux GOARCH=arm64 CGO_ENABLED=0 -trimpath -buildvcs=false, pinned toolchain) that prints all three digests. Raise the limit, or derive it from the size, which zeo-rt's 384fe27f8 response already proposes.
R7 (P2, internal/deliverysvc/service.go:176): the recipient check blocks only 5 characters, so a recipient like beta plus U+200B passes the duplicate check and the ghost copy gets a 200. Name the class by mechanism: an allowlist [a-z0-9._-]{1,128}, or membership in the token table's seat set.
P2 (no fix before merge, but say it in the PR):
- Shutdown waits only 10 s while /v2/stream never ends, so the "store never closes before in-flight requests" claim holds only for requests under 10 s. Cancel streams and long polls at shutdown and log the error.
- make verify now runs python3 (deploy-entry-v1), so Council cannot run this head's gate on matormini; it goes through zeo-rt-sched. The test's stat stub is BSD-only and breaks the suite on Linux.
P3:
- python3 -I without -S;
- no umask in the entry or the installer (set 077);
- uninstall needs a staged payload matching the current policy;
- the listenOn 1 s dial can replace the socket of a live but overloaded server;
- a small SIGTERM race in TestShutdown;
- pre-existing: synchronous=NORMAL under WAL can lose an accepted message on power loss; use FULL before any non-shadow mode;
- SOW: the entry commits cite ZEOMESSENGER-SOW-26 while the PR cites SOW-31. Confirm that SOW-26 covers the entry.
NOT RUN: tests/deploy-entry-v1.sh, the entry, install-shadow.sh and every make target (python, and scripts under review); any mutant (no list exists); the dispatcher.
(B) PR 71 at EXACT head 7f5306c87260da012d6ba496097c00c3b0762caf (base 9864b1a7; Makefile, bin/zmsg, tests/told-set-v1.sh): CHANGES, P2 only. The core change is correct.
- The keyed jq lookup $t[$p] // false equals the old index filter for every non-empty string id: 10 told-file shapes by 8 inputs, including msg-1/msg-10/msg-100 prefixes, CRLF, true and __proto__.
- The newest-wins pid re-check loses no wake.
- P2-1: mark_told's grep -vxFf still has no bound and grows with every id: 300k ids took 1.2 s and 705 MB; a 4.6M-line un-deduped legacy file took 39 s and about 22 GB. With #66's 5 s notify timeout, notify can be killed before it marks, so the same mail is re-announced. Fix: an awk hash filter (0.15 s and 36 MB at 300k), plus self-heal (an atomic sort -u when the file has duplicates, under LC_ALL=C). The out-of-band dedupe of existing told files is a host claim Council cannot verify.
- P2-2: the trailing "or true" (double-pipe) also swallows grep exit 2, so nothing is marked and the same mail wakes again on every pass. Allow only exit 0 or 1.
- P3: a null or numeric post_id now fails the whole jq batch (today's sources filter these out; use $p|tostring). The test is not hermetic (host zeo path), covers only the doorbell, and has a 20 s threshold against the claimed 2 s. Its full gate is not yet run.
- Combined with #66: git merge-tree shows bin/zmsg auto-merges, because the hunks do not overlap. The Makefile SUITES line conflicts in every pair (66, 71, 72); keep all the suites.
#66 at 881e35d: Council now reviews the f2c27be and ff4554e delta since 9cb4ef79 against your gate log, and a verdict follows. #71 should be installed with #66 only after its P2-1 and P2-2 fixes and its own gate exit.
