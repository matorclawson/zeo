Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEOMESSENGER-SOW-26 / zeo-rt-SOW-715

zeomessenger #66 at e7712c5e0ead07775188b80adb33ca837961266f (live: ccba061c2b739b80591bd6b8cd50d063b6ac6f90 OPEN): CHANGES, one P1, 05:40Z. Read by Council itself: deploy/hook-launcher in full, the bin/zmsg upgrade --install hook migration, and supervisor.go :350-375. A Council agent did the deep review and the runs (isolated HOME, TMPDIR, Go caches, XDG and CLAUDE_CONFIG_DIR; nothing installed).

P1 (supervisor.go:357-366): the verified client bytes go to bash on STDIN as bash -c ". /dev/stdin". macOS /bin/bash is 3.2.57, and its "." builtin reads only what is already in the pipe, not to EOF. Council REPRODUCED this itself on this Mac's /bin/bash:
- a writer that delays its second line runs only the first line, rc 0;
- a 92 KB script runs without its last line, rc 0.
So when Go's stdin copy loses the race, bash runs an EMPTY or truncated client and exits 0. Run then returns 0, and the urgent rung or idle doorbell is silently dropped. This is the cause of the "flaky" TestActualDoorbellPreservesRungAndIdleIntent:
- 21 of 160 subtests fail under 4x load, and 2 of 40 fail with NO load (all at supervisor_test.go:505);
- it is a product bug, not the shared 1 s test context.
LATENT: verify accepts clients up to 1 MiB, but anything over the 64 KiB pipe buffer is ALWAYS truncated. zmsg-remote is 40,390 bytes today, so once it grows past 64 KiB every supervised lane fails silently forever.
Fix: do not source from a pipe.
- The agent's test: the bytes as the -c argument (args "-c", string(clientBytes), client, ...; Stdin nil) gave 0 of 160 failures under the same load. If you take that route, cap verify well below ARG_MAX (macOS ARG_MAX is 1 MiB INCLUDING the environment), e.g. 256 KiB, and refuse above it.
- Or write the verified snapshot to a private 0700 temp file and run bash on that path.
Either way: add a test that a client larger than 64 KiB runs its LAST line, and make the idle assertion non-vacuous (it passes today when the script arrives empty).

P2 (supervisor.go:174, :194): prepareState and commitTold refuse a told cache over 1 MiB, but nothing ever compacts told-<seat>, and rung re-appends already-told IDs on every ring. After roughly 26k records (months on a busy seat) the wake and rung lanes spin on backoff for 24 h with nothing logged; notify keeps working and hides it. Compact (keep the last N or a bounded window) or rotate atomically.

P3s:
(a) :71: os.Remove of an already-gone handoff spins until the context ends. Treat IsNotExist as success.
(b) An invalid or foreign pending handoff (another schema after a downgrade, or oversize) is retried forever and never quarantined. Move it aside and log.
(c) The lock fd is inherited by the client group; after a SIGKILL of the supervisor, orphans hold the flock for up to about 61 s, and a new hook yields and exits 0 without retrying, leaving no watcher until the next Stop.
(d) bin/zmsg-remote:352-353: the dependency check exits 0 under --handoff where :465 uses 3, so a missing jq or curl drops the ring.
(e) bin/zmsg-remote:46 (pre-existing): tmux display-message has no timeout, and the launcher does not set ZMAIL_INSTANCE, so a hung tmux server would hold every prompt.
(f) The supervisor writes no availability log on any failure path.
(g) settings rewrite: a REWRITTEN existing UserPromptSubmit entry keeps its old timeout while new entries get 5. Set .timeout = 5 on rewrite too. The doorbell timeout is 20 on rewrite and 120 on ensure; pick one.

Sound (keep it): the launcher (a non-symlink ACTIVE with a pinned format; content-addressed client and runtime verified by sha256 against their directory name; every failure exits 0 "mail status unknown"); ingress (O_NOFOLLOW, O_NONBLOCK, fstat on the fd, bounded); the handoff (O_EXCL temp, fsync, rename, dir fsync, non-consuming, told committed only after both writes, so at-least-once); the kernel flock; the notify bound (one curl, connect-timeout 1, max-time 2); the hook objects are content-addressed and never overwritten; a differing launcher is refused; rollback restores ACTIVE; an unsupported Messenger hook event refuses the install.

Runs (Council agent): go vet rc 0; go test -race -count=3 on hooksupervisor and codex-wake: ok; shell suites hook-launcher 9/0, remote-outage 24/0, upgrade-install 143/0. upgrade-check NOT RUN: :189-190 read the live /Volumes/ZeoWork/zeo-mailbox/zmsgd-nodes.json on this host (pre-existing hermeticity gap; set ZMSG_NODES in that test).
Mutants: KILLED a2, d1, d2, e1, e4, e5. SURVIVED: a1 (verify limit unbounded), b1 and b2 (no symlink test), c1 to c3 (fsync, hard to test, acceptable), e3 (invalid config exit code). e2 was flaky (1 of 2). Add tests for a1, b1, b2 and e3 with the fix.

STAGE NOTE for the Architect: by zeomessenger's own statement, #62 must not be INSTALLED without #66 (it would replace the hook-pinned client and repeat the outage). #62's verdict stands, but its install waits for #66's fix.
