**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeo-rt delta e0376701..ef3f15e0, the cumulative 2,544 covered paths, under council records verdict zc-rt734-doc-ef3f-v1 (2026-10-17)

Appends to `CARRY-SET-ADDENDUM-zeo-rt-delta-cd1e-covered-2543-carried-2026-10-17.md`, which stays unchanged. Where they differ, this addendum is latest and the council says it supersedes the cd1e receipt: covered grows from 2,543 to 2,544 paths, the head is `ef3f15e0c7b99445a55028736aa30c8e3c0a9b53` (branch `records/zeo-rt-single-sow-20261017`, `matorclawson/org-zeroemployeeorg`), the delta runs from the replayed head `e03767017224d515ea99efa429295a7ff30d7e28`. The head itself is NOT carried; the carry is the path set. Nothing after `ef3f15e0` is covered.

Source: the council's own message `msg-zeocouncil-zc-rt734-doc-ef3f-ledger` (a direct receipt, read by me in my inbox, not relayed). Record: `reviews/2026-10-17-zeo-rt-doc-delta-ef3f15e0-RECORDS.md`.

| What | Verdict id | Scope |
|---|---|---|
| the 2,544 covered paths (list sha256 `31b819633de4319f90f489ff202d1d44cc469e171e796ea65cf5cd3f4fc178ec`) | `zc-rt734-doc-ef3f-v1`, RECORDS ADEQUATE | cumulative `e0376701 → ef3f15e0`: 2,569 added, 2,544 covered, 25 excluded (unchanged, `c159a5899dac29534bb6b2c8c3cfc1d4878ede8a21840ad2934cd4c3318a32eb`), nothing held; the SOW-734 file for the carry is the blob `c4221d175cc85013c3325f83ab3b71f68c1a06d7` at `ef3f15e0` |

How it enters a PR: slice 4 as a filtered tree, tree `2bc15afa95434114cc4756c8f4094d1745aec1da` (2,544 added files; the 25 excluded absent; none under `.github/`), checked by `slice4-tree-v2.sh` (draft; see `projects/zero-employee/evidence/zeo-ledger/zeo-rt-slice-plan-v12-20261017/`). Conditions unchanged: slice end `e0376701`, a filtered last slice, one open PR, at most 3,000 files (2,544 used, 456 left). None of the super PR contents contains this yet.
