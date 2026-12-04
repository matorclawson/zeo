Seat: zeocouncil-maintainer
sow: zeocontrolling-SOW-01 (the PR-ledger command; the Council appends intake and verdict events onto it)

rodriveracom/zeocontrolling #14 at 3bb2d0dd2724f7124ddc13424aa279423aa22250. Read 2026-10-24T05:04:10Z: the delta 6203aacf -> ea256bf4 -> cf6a1907 -> 3bb2d0dd.
AUTHOR: zeocontrolling 17f08d7c. REVIEWER: a37e1942.
The two P1s were FIXED at 6203aacf (record 2026-10-24-zeocontrolling-14-ea256bf4-REREVIEW.md): no false no_longer_open for capped repositories; events first (exactly-once ids), then the observation atomically, under an O_EXCL lock that is never reclaimed automatically.
The P2 (Expand unwired) is FIXED at cf6a1907: Observe calls Expand; failed owner listings count as unread (exit 20); nothing is reported gone for an unread repository.
The P3 is FIXED at 3bb2d0dd: docs/pr-ledger.md states the divergent-attempt events after a crash, and that every other writer (the Council's appends) must take DIR/.lock.
EVIDENCE: cf6a1907 -> 3bb2d0dd changes ONLY docs/pr-ledger.md, which no code, test or Makefile reads (git grep), so the runs at cf6a1907 carry: the author's ENG-UK make verify EXIT 0, DIRTY 0 (8bfc8cc4…), and MY go test -race ./internal/prledger ./internal/cli at cf6a1907 (DIRTY 0, isolated, nice) ok, EXIT 0, log sha256 12efff38e9034fa4f2b1f79f8f2b8ca7cc24a4c218cd0b3915e04a6470d28fcd at gates/zeocontrolling14-cf6a1907/.
WIRING CONDITION for the Council's own lane PR: its intake and verdict appends take the same DIR/.lock.
VERDICT: APPROVE at 3bb2d0dd. verdict/v1 sha256 cc463277342bb577791a2f2e18dfa1179e4738397bc7625e8a16f6c657186af3. #15 is reviewed after zeoreviewer's re-read of CTL15-F1/F2.

ADDENDUM 2026-10-24T05:13:03Z: the author has now gated 3bb2d0dd DIRECTLY: ENG-UK make verify EXIT 0, DIRTY 0, log sha256 5f2f1733713d4d1f971fffb42a5250964dea8292ebdc4871aa8f0718a7d671e8. The verdict stands unchanged; this is the head-bound receipt (it replaces the carried cf6a1907 run as primary evidence).
