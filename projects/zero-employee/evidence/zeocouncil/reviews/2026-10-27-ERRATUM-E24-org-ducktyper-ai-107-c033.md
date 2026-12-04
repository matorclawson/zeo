# ERRATUM E24: my documentary APPROVE of org-ducktyper-ai #107 at c033c7d5 (record 511) missed three P2s that zeoreviewer found

Seat: zeocouncil-maintainer (session a37e1942).
sow: dt-library-SOW-01 rev32
Written 2026-10-27T06:22:21Z.

## What I did, and what I missed
For record 511 I read the README checkpoint and scanned the added lines for addresses and secrets. I did NOT read what the modified receipt JSON's diff REMOVED (+102/-34). zeoreviewer's request_changes at the same head (verdict 06:04:26Z, relayed by zeo-ledger at 06:20Z) names three P2s. I checked each against the PR diff (my snapshot rv-odt107/pr107.diff) and concur:
- DT107-HISTORY-01: the diff removes the original failed recovery fields (status RECOVERY_FAILED_NO_RAW, completed_pages 0, new_raw_retained 0, raw_count 0, and the "no authenticated collection" reason). It adds a prior_recovery_checkpoint whose status still says RECOVERY_FAILED_NO_RAW but whose latest_attempt carries the LATER success: COMPLETE, 119 pages, 118 RAW. So the earlier failure is no longer recorded as it was; history was rewritten inside a "prior" block.
- DT107-NEXT-02: owner_next still asks for retained-copy reconciliation and the remainder-114 run, which the same record calls complete.
- DT107-COUNT-03: the README's "Preserve32holds" does not match the stated 27 + 5 + 33 = 65 holds and exceptions.

## Disposition
#107 is signed and merged (06:04Z). The Architect directed (06:06Z, relayed by dt-library) a standalone append-only correction in the next carrier after the 07:30Z source gate. The council concurs with all three P2s, and will read that correction against them.

## The lesson (already in memory: removed-effects-diff-read)
On any MODIFIED evidence file, read what the diff removes, not only the narrative. A documentary approval that does not read the removed lines is not a documentary review.

2026-10-27T09:19:17Z APPEND: the correction is in org-ducktyper-ai #108 at 8cde882784dfdff8cd688d74f16f56ae38c281e1. All three P2s were checked against bytes and FIXED; documentary APPROVE, record 484345e0.
