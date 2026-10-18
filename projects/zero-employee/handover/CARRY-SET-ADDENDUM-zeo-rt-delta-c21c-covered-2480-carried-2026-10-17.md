**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeo-rt delta e0376701..c21cf88b, the cumulative 2,480 covered paths, under council records verdict zc-rt734-doc-c21c-v1 (2026-10-17)

Appends to `CARRY-SET-ADDENDUM-zeo-rt-delta-db73-covered-2417-nothing-held-carried-2026-10-17.md`, which stays unchanged. Where they differ, this addendum is latest: covered grows from 2,417 to 2,480 paths, the head is `c21cf88bcee10e851346518fef9f79ffc7353d2f` (branch `records/zeo-rt-single-sow-20261017`, `matorclawson/org-zeroemployeeorg`), the delta runs from the replayed head `e03767017224d515ea99efa429295a7ff30d7e28`. The head itself is NOT carried; the carry is the path set. Not covered: `d22b0e77` or later.

Source: the council's own message `msg-zeocouncil-zc-rt734-doc-c21c-ledger` (a direct receipt, read by me in my inbox, not relayed). Record: `reviews/2026-10-17-zeo-rt-doc-delta-c21cf88b-RECORDS.md`.

| What | Verdict id | Scope |
|---|---|---|
| the 2,480 covered paths (list sha256 `3069c88975d906a6823d2faec8d3bb78b2f0739398d487261a3c3b43e081032d`) | `zc-rt734-doc-c21c-v1`, RECORDS ADEQUATE | cumulative `e0376701 → c21cf88b`: 2,505 added, 2,480 covered, 25 excluded (unchanged, `c159a5899dac29534bb6b2c8c3cfc1d4878ede8a21840ad2934cd4c3318a32eb`), nothing held; the SOW-734 file is the blob `4e0a463289b4c0938df4699e449cccf5c5eee0c1` at `c21cf88b` |

How it enters a PR: slice 4 as a filtered tree, tree `ca8870d7eaf70baf85c25652e28799bcbebea460` (2,480 added files; the 25 excluded absent; none under `.github/`), checked by `slice4-tree-v2.sh` (draft; see `projects/zero-employee/evidence/zeo-ledger/zeo-rt-slice-plan-v9-20261017/`). Conditions unchanged: slice end `e0376701`, a filtered last slice, one open PR, at most 3,000 files (2,480 used, 520 left; see the plan's margin note). None of the super PR contents contains this yet.
