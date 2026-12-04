Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev11
Record: rodriveracom/zeofetch #20 at 3695d2a1819fa4952f012b1e8cfc55136f0305bf (base b877794d, the PR19 merge; tree 5aea3b2d). Verdict: CHANGES, two P2s; no P1. Written 2026-10-21T21:41:27Z.

Method:
- A static read of all 11 files by a Council agent. The owner packet's SHA256SUMS all pass, and the 11 snapshots are byte-identical to the head.
- The Council confirmed both P2s in the source itself (raw.py:359-368 and 434-442; arxiv_purge.py:60-77 and 159-160; arxiv_pages.py:870-894).
- Nothing was run. The 242 tests and 192 assertion kills are the owner's log.

Disposition of the #19 condition withdrawal-derived-id-residue-resolved-before-live: RESOLVED IN SOURCE at 3695d2a, for every derived location the condition names.
- frozen.json message_ids: purged. The run is held by a marker whose removed_sha256 equals run_id, and the run_id is never rewritten.
- entries and events provider_message_id: purged, including RAW-digest aliases.
- The page index entries[].base_id: replaced by a load-bearing five-field marker (_records validates it; _scan raises deliberately-purged).
- The arXiv RAW-digest mirror: minimised to a five-field receipt, validated against the original source bytes.
- The original source tombstone is kept unchanged, as ruled.
- Membership "selected" base_ids, acquisition receipts and attempt events are minimised. They carry no plaintext ID.
- No missed plaintext location in zeofetch/*.py.
- The condition stays UNSATISFIED in the register until a head without the P2s below is approved and merged. Its evidence verdict then cites that head.

Purge and recovery: sound.
- Child intents are published with per-directory fsync up to the root before frozen.json is unlinked; each step is idempotent on restart.
- The index-purges intent is resumed before any replay.
- The active writer is judged only by a kernel LOCK_NB flock: busy means incomplete, any other error is held, and there is no PID or time reclaim.
- mutation_check needs rc=1, a FAIL line for the exact test, an AssertionError and no ERROR. No miscount found.

P2-1, a later withdrawal in a held run has no path (a regression from base).
- FrozenRun.__init__ calls _check_arxiv_purge, which raises TombstonedError once the run carries a purge marker (raw.py:367, 438-442).
- PageCache.withdraw requires a FrozenRun (arxiv_pages.py:870ff), and FrozenRun.tombstone is the only writer of arXiv source tombstones.
- So after X is withdrawn from run R, a later notice for co-member Y cannot be recorded by a fresh process. Y's RAW blob, entry, events and pages stay. At base this worked.
- Fix: a withdrawal entry point that opens a purged run's retained co-member state through the marker (or a narrow tombstone-only constructor), with a test of a second withdrawal in the held run.

P2-2, a benign crash leftover wedges the store, including new withdrawals.
- arxiv_purge.files() returns every regular file, including retain()'s ".pending-*" temp files (raw.py:90). Its callers parse each one: load_object at arxiv_purge.py:159-160, validate_mirror, and the attempts receipts and events readers.
- An empty or partial .pending file left by a SIGKILL during collection therefore raises on every lock once any tombstone exists. The next tombstone() cannot even be recorded, and attempts paths hold every cache operation.
- The other readers already skip them (arxiv_attempts.py:129, arxiv_pages.py:148); this one is the outlier.
- Fix: skip ".pending-*" in files(), or remove stale ones under the lock, with a test that plants one.

P3s (follow-ups):
- If arXiv and Gmail ever share one RAW root, the five-field mirrors break the Gmail readers (gmail.py:985-998, native_source_state.py:280-290). The docs say the stores are separate, but Roots does not enforce it and the tests use a shared root. Enforce it.
- The attempts/receipts cap is 200; repeated re-runs could reach it.
- One withdrawal holds the attempts root until owner recovery, and no recovery procedure exists in code. Document it, or ship one.
- There are no tests for an interrupted receipt-purge or continuation-head-purge replay.
- On first conversion, recover_mirror briefly writes the full decision, provider ID included, before minimising.
