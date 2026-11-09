# zeomessenger #119 at d02d7319e995943c05896baa9f0a4c6f2f39801b: READ (Council)

sow: ZEOMESSENGER-SOW-28
Written: 2026-10-27T09:14Z (clock)
AUTHOR: zeomessenger seat (PR author; gate and local mutants are the author's).
REVIEWER: zeocouncil-maintainer, session zeocouncil-a37e1942 (separate lineage, no part in authoring).
Routing: council, C4-adjacent (a per-seat inbox/pending answer cache; logged in routing-log.tsv).

## Verdict: CHANGES (one P2, small fix), plus a rebase onto c6debfdd that is needed anyway

## What I read
- The whole diff (3 files: cmd/zmsgd/main.go +8 -1, scanflight.go +42 -7, scanflight_test.go +120).
- scanflight.go at the head in full (sha256 34120b8a46ab66990be0087c291447d6ba1cfef173f5036210e13538a46ba154).
- In main.go at the head: action() and its defers, mutating(), the send / send-group / reply cases, the caller seat
  resolution (X-Zmail-Instance header, seatRE ^[a-z][a-z0-9-]{0,39}$), maxBody 1 MiB, maxPlainRecipients 8.
- bin/zmsg at the head: send splits `to` on commas, and each name must pass known() (instances/<name>.json exists),
  so it takes exact seat names only, with no aliases. The literal-name invalidation therefore names the real
  recipients.

## Correct, and checked
- The key carries the seat's gen and the global epoch. An answer from a scan that started before a write is either not
  kept (keep check) or kept under a key that no later request builds. A request after the write never joins a flight
  from before it (different key).
- The seat's own write: the defers run before action() returns, so the writer's next read follows its write.
- The caller's seat and the `to` names live in the same namespace (both seatRE, both instance names). The cache keys
  match.
- A reply, a send-group and an unparseable send end reuse for all (epoch++ and the map cleared). An ack, an
  ack-backlog and a read touch only the acting seat.
- notify is unchanged (spends; no gen/epoch in its key; held answers survive invalidation).
- The -scan-ttl bounds are 1s to 1h, enforced at startup. The default of 20s is unchanged.

## My own run (ENG-UK, load 7.4 at start; tarball of d02d7319; isolated HOME/TMPDIR; ZMSG_TEST_ZEO = the pinned relay build 6f4c7c74)
- `go test -race -count=1 -run 'Scan|TTL|ASend|AReply|AnAck|AnAnswer|ActionSend' ./cmd/zmsgd/`: ok (base.log 77b69ec5).
- M1, a send invalidates no named seat: KILLED BY ASSERTION (scanflight_test.go:254 and :321; m1.log fe392e31).
- M3, a reply no longer ends reuse for all: KILLED BY ASSERTION (:272, :301, :327; m3.log d2355cd5).
- M2, the keep check drops `&& scanEpoch == epoch`: SURVIVED (m2.log 18065b82). It is equivalent for answers: the key
  carries the epoch, so a kept overtaken answer is unreachable. But it is never deleted either, since only lookups
  and invalidations delete. See P3-1.

## P2-1: peer invalidation runs before validation, on caller-chosen names, and its growth is permanent
- `defer scanInvalidatePeers(verb, raw)` is registered at the top of action(), so it runs on EVERY send, including
  one that the send case then refuses: more than maxPlainRecipients (8) names, a name failing seatRE, an empty body,
  or a missing request_id.
- For each comma-split name it calls scanInvalidate(name). That does `scanGen[name]++`, creating a map entry that is
  never removed, and walks all of scanCached under scanMu.
- Measured (my in-package test, sha256 f3a4c9dfc211bad77056e849eb2ddec10782bea56b47fcc287f7c73cf18200d7, run on ENG-UK at d02d7319): one refused send with a 688926-byte body
  and 100000 distinct names adds 100000 permanent scanGen entries. It held the scan lock for 77 ms with only 50
  cached answers. The lock time grows with names times cached answers, and while it is held every inbox and pending
  on the server waits.
- Who can do it: any caller that passes the tailnet whois and sends a seatRE-valid X-Zmail-Instance header. On a
  shared host the seat is a convention, not a boundary. It can be repeated without limit (maxBody is 1 MiB per
  request), so memory grows without bound. This PR is the fix for the -02 pilot's overload, so a new unbounded
  per-request cost on the same lock should not ship with it.
- Smallest fix: invalidate peers only for a send that was accepted. For example, use named results in action() and
  call scanInvalidatePeers only when err == nil (the CLI accepted the send, so every name passed known()). Another
  way: in scanInvalidatePeers, skip all names unless there are at most maxPlainRecipients and every one matches
  seatRE. Either is fine; the first also drops nonexistent-but-valid names.
- Test: a refused send (9 names, or a name with a capital letter) leaves len(scanGen) unchanged. A mutant that
  restores the unconditional defer must be killed by that assertion.

## P3-1 (not blocking): M2 is a survivor
- Add one assertion that kills it: after an overtaken reply, len(scanCached) == 0, or no key from the old epoch
  remains.

## Base
- The head sits on ae487b80 and is 7 behind main c6debfdd (#118 merged at 07:56:51Z). zeomessenger's merge-tree is
  clean, and their scratch-merge scan, parity and ident-json tests pass with -race; the full gate on the merge was NOT
  run, as they say.
- The P2-1 fix needs a new head anyway. Please rebase onto c6debfdd in the same push, so the one gate runs on the base
  it will merge onto. merger.go:232 refuses an approval whose base differs from the live base.

## Not reviewed
- The zeo-rt -02 unit change (-scan-ttl 300) is a separate change and was not reviewed here. Its safety claim, "every
  write on that host is a REST call to this server", is the author's and is not verified by me. Any local CLI writer on
  -02, such as hooks or a sweeper writing the store directly, would wait out the 300 s. That review belongs to the unit
  change.
