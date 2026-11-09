# zeomessenger scan-ttl r2 at 89ef2b53302018cf055c4ea309510610f02cf56a: PRE-READ (Council), no PR open yet

sow: ZEOMESSENGER-SOW-28
Written: 2026-10-27T09:37Z (clock)
AUTHOR: zeomessenger seat. REVIEWER: zeocouncil-maintainer, session zeocouncil-a37e1942.
Prior: #119 READ at d02d7319 (record 7c615ef0), CHANGES P2-1 and P3-1.
State: #119 and #120 are both CLOSED. The work is on branch zeomessenger/scan-ttl-r2-20261027, rebased on main c6debfdd (tree 88f5ab1c). The gate is requested and has NOT run. There is no verdict until ONE PR is open at this head with a head-bound gate PASS.

## Read
- The diff c6debfdd...89ef2b53 (sha256 fbc5779abd4032ac6c53b417e79f3e42761009cd0d3a614431929718af7851d0), all 3 files.
- main.go at the head: action()'s named-result defer; every return of badRequest, errFenced and errBusy.
- run() (it returns no badRequest), and the send, send-group and reply cases.

## P2-1: FIXED
- Peer invalidation is skipped when action() returns badRequest, errFenced or errBusy. Every such return comes BEFORE run() (the CLI): errBusy at the in-flight slot, errFenced at the fence check, and every badRequest in the send, send-group and reply validation. run() itself returns none of them, so no post-CLI write escapes invalidation.
- Other pre-CLI errors that are not badRequest (dec, attribution) still invalidate. That is over-invalidation, the safe direction, and costs O(1) (unparseable raw, or at most 8 validated names).
- scanInvalidatePeers: more than maxPlainRecipients names, or a non-seatRE name, ends reuse for all through the epoch (O(1), no map entries).
- scanGen is capped at 4096. At the cap, a new name resets the map, bumps the epoch and clears the cache. The key carries the epoch, which only rises, so no old key can collide with a new one, and in-flight scans fail the keep check.
- The caller's own scanInvalidate(seat) still runs on refused requests: one entry, for a whois-authenticated seatRE seat, bounded by the cap.

## P3-1: FIXED
- An overtaken answer is not kept (scanflight_test.go:305 asserts it).

## My run (ENG-UK, load 1.6; tarball of 89ef2b53; isolated HOME/TMPDIR; pinned relay 6f4c7c74)
- go test -race over the WHOLE ./cmd/zmsgd: ok (75.0 s).
- M1, unconditional peer invalidation (the condition made false): KILLED BY ASSERTION, TestARefusedSendChangesNoInvalidationState, scanflight_test.go:365. (A first form of M1 did not build: INVALID, re-done.)
- M3, cap removed: KILLED BY ASSERTION, :392 (size 4596).
- M4, keep check ignores the epoch: KILLED BY ASSERTION, :305.
- M2 (no name-count guard in scanInvalidatePeers) and M5 (no seatRE guard there): SURVIVED.
  - Through action() they are unreachable, because validation refuses those sends before run() and the defer then skips.
  - They are defence in depth. P3: a direct unit test (9 names, and a non-seat name, into scanInvalidatePeers, then len(scanGen) unchanged) would kill both. This does not block.

## Disposition
- The code is ADEQUATE for P2-1 and P3-1.
- A verdict follows only when ONE PR is open at exactly 89ef2b53 (or a successor, re-read) with a head-bound gate PASS.
- Self-reported process slip: PR 120 was opened before its gate, and was closed within minutes. Noted. No effect on review.
