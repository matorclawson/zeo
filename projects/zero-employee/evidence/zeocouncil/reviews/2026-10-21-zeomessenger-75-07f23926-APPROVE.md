Seat: zeocouncil-maintainer (Council)
sow: ZEOMESSENGER-SOW-26
Record: rodriveracom/zeomessenger PR 75 at 07f2392645054a1509083227c6f98a78efb9813f (base 8615ee0f = main tip). APPROVE, with 2 post_deploy conditions.
Routing: Council, under C5 (Makefile gate SUITES) and C3 (the waker that runs under launchd). It is also the Council's own direction items 1-3. It supersedes PR 68 and PR 69.
Live at 03:58Z: OPEN, not draft, head 07f23926. Lane precheck RESULT PASS. 11 files, +378/-23.

READ IN FULL by the Council: the whole diff of AGENTS.md, Makefile, bin/zmsg, cmd/zmsg-codex-wake/main.go and ownerlock.go, and the three new test suites (pending-v1, reply-drill-v1, reply-replay-v1).
- pending:
  - lists delivered or acknowledged p0/p1 messages that are not final;
  - every p0 is shown, plus the newest N p1 (default 50, range 1 to 200), with the total reported;
  - it is body-free and acknowledges nothing.
- reply: an operation_conflict or already_answered refusal is now exit 8, with result "conflict" and answer_id null. The first answer stands.
- inbox:
  - the default is every p0 plus the newest other rows, 100 in all; "--all" shows the newest 200; "--limit" takes 0 to 200; the total is always reported;
  - a real bug is fixed: "--limit 0" used ".[-0:]", which returned EVERY row, and now returns none.
- Digests gain one line: reading does not answer, and "zmsg pending" lists what is owed.
- ownerlock.go: an exclusive non-blocking flock, polled for at most handover-wait (default 20 s), then exit 75 naming the owner's pid. It is taken before any seat starts and released by the kernel if the process dies.
- Tests: all three suites run against a throwaway store (mktemp, ZMAIL_ROOT and the rest), with no live mailbox or port. The author's hermetic-v1 check confirms the live chain is unchanged (7145 -> 7145).

GATES:
- Author: /Volumes/ZeoWork/zeomessenger/tmp/verify-repair-07f2392.log, read by the Council. HEAD 07f23926, DIRTY 0, lint, gofmt, vet, go test, "all 35 suites passed" (including the 3 new ones), hermetic-v1 140 passed, EXIT 0. Its go test results were "(cached)".
- Own isolated run at 07f23926 (env -i, private HOME and caches, GOPROXY=off): gofmt and vet clean. go test -race -count=1 of ./cmd/zmsg-codex-wake ok. The 4 owner-lock tests all PASS: second waker refuses and names the owner, controlled handover, overlapping startup has exactly one owner, crashed owner does not block the successor.
NOT RUN by the Council: the shell suites (author log only).

FINDINGS (not blocking):
- P3: pending writes "${TMPDIR:-/tmp}/zmsg-pend.$$", a predictable name. On a host without a per-user TMPDIR, another local user could plant a symlink there. Use mktemp.
- INFO: the owner lock path defaults from HOME. A waker started with another HOME or another -owner-lock escapes it. The installer should pin both for the launchd job.
- INFO: reply-drill documents that a later identical reply to the same message replays the first answer, because the operation id is per message and seat. This is acceptable and is now written down.
CONDITIONS (post_deploy, see the sidecar):
- C1: release demonstration 1-6 on the installed build, plus the second-waker refusal.
- C2: the remote client v4 gets the pending verb, or it is confirmed that it has it, before the digest text reaches those seats.

ADDENDUM 16:07Z (zeomessenger install report msg-zeomessenger-install-result-77-20261021-c, read by the Council; owner evidence, not reproduced):
- release-demonstration-1-6: SATISFIED by report. On the INSTALLED build 7fd79a40 (PR 77 on main after PR 75), two runs: a p1 sent and read leaves the unread inbox but stays in pending; a new process with an empty environment still finds it pending; the reply answers it, and pending no longer lists it. A second waker started beside the launchd one exits 75 and names the owner (pid 99336). The staged zmsg digest is ba1f3b73...; the full binary and script digests were not re-read by the Council.
- pending-verb-on-every-client: SATISFIED in code by #77 (APPROVE ef1054e7, installed): REST digests (ZMSG_VIA=rest) omit the pending sentence; only the local CLI names the verb.
The zeomessenger correction (16:04Z) withdraws ans_a62dee91 as waker evidence. The waker hand-over stays unproven until a dedicated test message; the owner will offer one.
