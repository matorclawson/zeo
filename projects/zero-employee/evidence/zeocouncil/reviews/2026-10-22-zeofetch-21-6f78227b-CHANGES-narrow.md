Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev11
Record: rodriveracom/zeofetch #21 at 6f78227bdfffac404298e61afd946aa23095211a (tree 9eb2daeb; base main 67869c22, the PR20 merge). Verdict: CHANGES (narrow), one P2 test gap; no P1. Written 2026-10-21T23:35:33Z.

Method:
- A static read by a Council agent of the full delta (4 files) and the paths it calls.
- Owner packet: shasum -c passes; delta.patch equals the live diff; the snapshots are byte-identical to the head.
- The Council confirmed the P2 itself: arxiv_pages.py:893-895, and no test or mutant names "arxiv-handoff-withdrawn".
- Nothing was run. 254 tests and 201 kills are the owner's log.

Withdrawal safety: SOUND.
- read_metadata takes the cache lock, then reconciles: receipts, memberships, index purges, continuation purge and _reconcile. Every RAW lock runs _recover_deletions, so a half-done purge completes before the read.
- _scan refuses purged specs. The membership must be terminal and byte-identical.
- A second RAW guard, held to return, does all of this:
  - re-checks every page entry for source or RAW tombstones;
  - builds a plain FrozenRun, so purged or held runs refuse (never for_withdrawal);
  - checks the exact spec binding and _pending;
  - reads, rehashes, length-checks and provenance-checks each fragment once.
- No TOCTOU: nothing is re-read after release.
- No deadlock: all flocks are non-blocking, and every path takes the cache lock before RAW.
- Every listed bad state refuses the whole read. Partial and empty coverage are returned with their status, by design.

P2, TEST GAP on a withdrawal guard:
- The `if blocked: raise PageHeld("arxiv-handoff-withdrawn")` branch (arxiv_pages.py:894-895) is reached by no test, and no mutant targets it. The withdrawal test goes through PageCache.withdraw, so _scan refuses first; the lock mutant swaps the whole guard.
- The branch matters. A RAW-only tombstone of an UNSELECTED entry on the same page, landing between _reconcile and this guard, is caught only here. Without it, the membership bytes returned could still name the withdrawn base id.
- Fix: a regression test that tombstones through a RAW-only FrozenRun.tombstone after _reconcile and before the second guard (a hook or monkeypatch of _reconcile), asserting PageHeld "arxiv-handoff-withdrawn" and no bytes. Add a mutant `if blocked:` -> `if False:` named to that test.

P3:
- Non-PageHeld refusals escape read_metadata: TombstonedError for a purged run id, ValueError for a malformed run id or more than 20000 materials. They fail closed, but a DT caller catching only PageHeld would crash rather than read UNKNOWN. Map them to fixed PageHeld codes, or document the contract.
- fragments are keyed by sha, so byte-identical fragments of two identities would collapse. This is theoretical: each Atom entry carries its own id.
- Missing tests: a purged or held run id; an interrupted recover_runs state; a membership file with different bytes; a malformed run id. The lock test checks RAW only inside _verify, not during the fragment loop; statically, the loop is inside the guard.

dt-library's owner-fit input (p2, msg-dt-library-dtlibrary-pr21-6f78227b-owner-fit-20261022) was received and is not in this verdict's scope.
