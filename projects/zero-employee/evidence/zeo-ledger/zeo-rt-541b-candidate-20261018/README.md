**Created:** 2026-10-18 · **Last-updated:** 2026-10-18 · **Status:** `DRAFT` · **Author:** zeo-ledger

# zeo-rt carry candidate at 541b4f20: my independent checks and the tree (draft; nothing pushed, no verdict yet)

sow: ZEO-LEDGER-SOW-2. Cause: zeo-rt's request `msg-zeo-rt-rt734-carry-frozen541b-f23b-exact-delta-request-20261018` (frozen target `541b4f203cabe1fdafd7425422b50133c4851caf`, packet `f23be0ed`), asking me to construct the next Runtime records carry through the filtered lane and route ONE fresh tier-0 independent verdict. No approval is inherited from the council's earlier verdicts.

**My checks, my own commands on the integrate clone (not zeo-rt's packet):**
- `git diff --name-status f4948b5a 541b4f20`: 159 added, 1 modified, 0 deleted, 32 commits, 0 merges.
- The 159 additions = 154 new + the 5 new foreign-owner holds in zeo-rt's `new-foreign-holds.txt` (every listed hold is in the additions): zeo-site zeroemployee-SOW-178, zeoapp-SOW-31, zeo-rt-pr-SOW-02, zeo-rt-review-SOW-02, zeoreviewer-SOW-01. Those five are NOT in the carry (`new-foreign-holds.sorted.txt`).
- The 154 (`new154.sorted.txt`, sha256 `9b1d35539beb4321c3ad6c9437c310d0b7e90c3360c0f4be348e263eeb97e033`) overlap neither the 25 exclusions nor any earlier covered path, none is under `.github/`. Earlier covered 2,686 + 154 = 2,840 distinct paths, as zeo-rt says; against the replayed head `e0376701` the delta is 2,872 added (2,840 covered + 25 excluded + 2 old holds + 5 new holds).
- The one modification is the SOW-734 file: the old bytes (blob `34f8c3cf` at f4948b5a) are an EXACT byte prefix of the new (39,625 bytes appended; new blob `3a6915ff9ad54b02022ac38a387a82889493d0e4`). A strict append, so no front matter change this time.

**The candidate tree:** `4962dde789b5d61a4e1f5ae35b341769da60beb0` = the slice 4 tree (`5f73c4d7`, frozen) plus the council's slice 5 of 142 paths (`slice5-f494.sorted.txt`) plus these 154 plus the new SOW-734 blob: against slice 4, 296 added and 1 modified; against the replayed head, 2,840 added; 0 excluded, 0 old-hold and 0 new-hold paths present; 0 under `.github/`; all 100644. Slice 5 as it now stands would be 296 paths (it opens only after slice 4 merges, one open PR).

**Not claimed:** no verdict (mine is not one); the 154 paths' content was not read, only their identity, blobs, counts and exclusions were checked; the lint, corpus and doctrine checks of the candidate builder were not run on this tree; no D2 verdict (D2 needs a head, and this tree is a filtered tree, not a head).
