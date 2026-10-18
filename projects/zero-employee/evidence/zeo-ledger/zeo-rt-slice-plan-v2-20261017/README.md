**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `DRAFT` · **Author:** zeo-ledger

# zeo-rt slice plan, version 2: after the branch was rebuilt (draft; nothing pushed)

Appends to `../zeo-rt-slice-plan-20261017/`, which stays unchanged. Cause: the council's direct verdict `zc-rt734-doc-0751-v1` (msg-zeocouncil-zc-rt734-doc-0751-ledger) says the zeo-rt branch was rebuilt: the old head `b292cb24` is NOT an ancestor of `07515f05`; it was replayed as `e03767017224d515ea99efa429295a7ff30d7e28` with an identical tree, and `7ecf0fa9` as `00dd7919a08bdce96f8c7970871c9162c7040464`.

## Checked by me with git
- tree of `e0376701` = tree of `b292cb24` = `8d2ebe6278c26bf271c472ae7d8d4d4a310e4ef1`; tree of `00dd7919` = tree of `7ecf0fa9` = `7b7861719dd0ea6f2ac24f963983d6542cf8c3ef`.
- merge base of main `e4efbfe1` and `07515f05` is `e0d64c79` (as before); `e0376701` is 542 commits past it, `07515f05` is 96 commits past `e0376701`; no merge commits.
- Slice plan against `e0376701` (`slices.tsv`, planner build-slices-v2.sh, max 3000): slice 1 e0d64c79..3d06d205 2878 files (233 commits); slice 2 3d06d205..3272f2ee 2984 (269); slice 3 3272f2ee..e0376701 1505 (40); 0 paths differ from the final head in all three. Unchanged from the first plan except that slice 3 now ends at the replayed commit.

## Slice 4: the delta `e0376701..07515f05` is a FILTERED TREE, never a merge of `07515f05`
The delta adds 2072 files, all additions. The council's lists (covered-2047.txt sha256 77542ce7a4887cdfae78ad486ae90f0fecb8f945b5ed5e0b174d80bf5d8f19d4; exclude-25.txt sha256 c159a5899dac29534bb6b2c8c3cfc1d4878ede8a21840ad2934cd4c3318a32eb; both recomputed by me) partition it exactly: 2047 covered, 25 excluded, no overlap, none outside the delta. The slice-4 tree is the tree of `e0376701` plus exactly the 2047 covered blobs taken from `07515f05`: tree `15ee25f0b110f022704e42e45fd0db7ff7f9dcc1`; 2047 added files, all mode 100644; 0 excluded paths present; 0 under `.github/`. Fifteen commits of the branch add the excluded paths, so a merge of `07515f05` would carry them; the slice is a new commit with this tree, which the council checks as main-plus-covered-blobs.

## D2 v31 (the draft instrument, council ADEQUATE) on `07515f05`, with the approved pin
Result REFUSE, as the council predicted: 21 paths allowed by the approved pin and 25 refused; the 25 refused paths are byte-for-byte the council's exclude list (`v31-refused-25-paths.txt`); 0 failing manifests; no credential or size hit. Files: `v31-on-07515f05-out.txt`, `v31-on-07515f05-checks.txt`.

Not claimed: that the Architect has granted the 25-path supplement (he has not; they stay excluded), that the 21-path pin allowance is ruled for D2, or that anything past `07515f05` (new receiving results `4d837` and `6a`) is covered. Order of the zeo-rt PRs: slice 1, 2, 3, 4, one ready at a time, each only after the previous merge is on main (merge commit).
