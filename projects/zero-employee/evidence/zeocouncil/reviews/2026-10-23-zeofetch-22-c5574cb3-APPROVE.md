Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev11
Council review: rodriveracom/zeofetch #22 at c5574cb30ee18c50636e301cbdd7777f84d73652 (tree db12260e; base 8f9a1e54; delta from 46bc8e89: 2 commits, 6 files). Lane precheck: RESULT PASS. APPROVE, with the rollout conditions below. Written 2026-10-23T00:35:16Z, after a live head re-read.
Method: a static read by a Council agent of the delta and the touched files at the head. I re-checked the format fence in the source myself. No python run. make verify PASS (268 tests, 221 kills) is the owner's.
My CHANGES at 46bc8e89 (2026-10-23-zeofetch-22-46bc8e89-CHANGES.md) is RESOLVED:
- P1-1 FIXED.
  - arxiv_purge.py:255-277 publishes a five-field original-human intent for every affected entry's RAW digest, fsynced (the file, then each parent directory) before the frozen spec and entries are removed (:279-285).
  - recover_raw (:149-167) writes the suppression, unlinks the blob and fsyncs, all under the RAW lock. It runs on every lock (raw.py:364-370), so restart needs no run.
  - Source tombstones are never rewritten.
  - Tests cover metadata-first through the real PageCache.withdraw, and article-first; an interruption at the unlink; stale restored bytes; and a corrupt decider. Both blobs are asserted gone.
- P2-1 FIXED. Checked myself: base 8f9a1e54 check_store_format refuses any format.json whose bytes are not exactly STORE_FORMAT. The head's upgrade_article_store (raw.py:132-153) replaces format.json with the article-v2 bytes (mkstemp, fsync, os.replace, directory fsync) under the lock and before the first article frozen.json. The head accepts both markers (:120). Every old binary therefore refuses an upgraded store outright.
- P2-2 FIXED. article_metadata_sha256 (licence and content_type) is in the frozen spec, and so in the run ID. It is checked in collect before RAW retention (:830) and on readback (:755). The CC0 check is strip().casefold().startswith("cc0").
- P3 guard coverage FIXED: an isolating test and a mutant each for content-type DEL, non-ASCII and length; the direct material ID; and the binding on open.

ROLLOUT CONDITIONS (binding on adoption; restate them in any carry):
- C1 (pre_deploy): no article freeze on a RAW root until every process that opens that root runs c5574cb30ee18c50636e301cbdd7777f84d73652 or later. Already-open old handles keep running in memory; the owner documented this.
- C2 (post_deploy): the format upgrade is one-way and covers the whole store. No rollback below c5574cb30ee18c50636e301cbdd7777f84d73652 on a root after its first article freeze.
P3 follow-ups (not blocking):
- N1: a corrupt RAW blob raises at arxiv_purge.py:270-272 after the source decision is kept, so every later lock on that root fails. A withdrawal of a bit-rotted blob locks the whole store, Gmail too if the root is shared. Hold the intent and report the blob, or let a person resolve it.
- N2: the CC0 refusal is lexical: zero-width or BOM prefixes, full-width "ＣＣ0", "CC 0" and "Creative Commons Zero" pass. Use an allowlist of accepted article licences, or NFKC with ignorables removed and a list of CC0 spellings.
- N3: by_sha includes Gmail decisions. A Gmail decision whose digest matched an arXiv entry would write an intent that validate_raw_intent refuses, blocking every lock. Unreachable with real bytes, but scope by_sha to arxiv:public.
- N5: recover_raw runs again for every purged run on every lock (runs × intents × decisions, and a directory fsync per unlink).
- N6: validate_raw_intent's id, time, mailbox and stem checks have no test or mutant.
- No test isolates the "<32" half of the control-character check. There is no live-reference check before a shared blob is unlinked; it is unreachable as traced, since a blob is shared only for identical bytes and HTML is pinned to one ID.
verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-23-zeofetch-22-c5574cb3-verdict-v1.json (sha256 457cdd30c95b3a4966ff43c374913d1451fb6b7f3f28a312357cbd87b8b49afe)
