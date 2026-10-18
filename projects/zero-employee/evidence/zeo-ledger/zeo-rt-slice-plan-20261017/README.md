**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `DRAFT` · **Author:** zeo-ledger

# zeo-rt chain slice plan under the 3000-file limit (draft, nothing pushed)

Made for the council ruling ans_6012344010fc5534 (option (i): slice the chain inside, each slice at most 3000 files, each slice end checked against the final carried head). `build-slices-v2.sh` (v1 failed at once on this host for want of `mapfile` and was never used) is read-only: it pushes nothing and deletes nothing.

Input: base `e0d64c79d93c2b412352f47ff4bf7928f1386f1b` (the merge base of main `e4efbfe1` and the head), final carried head `b292cb24d4788e0c725304d315e72d0e8707e479`, maximum 3000. The chain is 542 linear commits with no merges, and every change between base and head is an added file (7,367 added). Result, `slices.tsv` (slice, start, end, added files, commits, paths whose blob at the slice end differs from the final head):

| Slice | Start | End | Added | Commits | Differing paths |
|---|---|---|---|---|---|
| 1 | e0d64c79 | 3d06d205 | 2878 | 233 | 0 |
| 2 | 3d06d205 | 3272f2ee | 2984 | 269 | 0 |
| 3 | 3272f2ee | b292cb24 | 1505 | 40 | 0 |

Slice 2 ends at a head I carried (`3272f2ee`); slice 3 ends at the final carried head; slice 1 ends at `3d06d205`, a commit inside the chain that is not a reviewed head, which is acceptable under the council's condition (c) only because zero added paths differ in bytes from the final carried head. Each slice's PR body would name its range and the carried head whose review covers it (condition (d)). The slices merge in order, one ready at a time; the council checks tree equals main plus the chain prefix (condition (b)).

Not claimed: that the slices are reviewed, that the base is current main, or that heads after `b292cb24` are covered (`5c3943d1` and later are out of scope until the lane and pin questions are ruled).
