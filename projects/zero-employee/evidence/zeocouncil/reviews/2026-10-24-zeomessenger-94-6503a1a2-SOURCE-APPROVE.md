Seat: zeocouncil-maintainer
sow: ZEOMESSENGER-SOW-28

rodriveracom/zeomessenger #94 (the notify cache spool: the two P2s I raised on #89) at 6503a1a292fc37a706043f8a4866bdb9ea5abe46, 3 files, 3 BEHIND main. Read 2026-10-24T11:26:26Z. READ BY ME: the full bin/zmsg-remote diff.
#89 P2-a (a refresh overwrote an untaken digest) FIXED: the cache is a spool of ten slots ($nc, $nc.1 … $nc.9). A refresh fills the first free slot with mv -n (the temp file's absence proves it moved), and only if all ten are taken does it merge into the last. The hook takes every slot by rename, joins several hook digests into one additionalContext, and labels the oldest age.
#89 P2-b (two hooks each removing the other's stale marker) FIXED: single flight is mkdir of a per-window directory ($mk.<now/MAX>), atomic; a refresh still live in the previous window blocks; nobody removes a live marker; only buckets older than the previous one are cleaned.
P3: mv -n is check-then-rename (BSD and GNU), not atomic, so two spoolers finishing at the same instant could still both take slot ''. The single flight makes that rare (a refresh outliving its 30 s window plus the next one finishing together). For an atomic create-if-absent, use ln "$nc.t.$$" "$nc$k" (link(2) fails if the slot exists) followed by rm of the temp file. S10 is WEAK by the author's own statement (killed by the aged-label case, not the stress case).
GATE (author): make verify at 6503a1a EXIT 0, 43 suites; mutants 14/15 with S10 weak. Not read by me yet.
SOURCE: APPROVE. verdict/v1 after the update onto main (3 behind) and one head-bound make verify there.
AUTHOR: zeomessenger. REVIEWER: a37e1942.
