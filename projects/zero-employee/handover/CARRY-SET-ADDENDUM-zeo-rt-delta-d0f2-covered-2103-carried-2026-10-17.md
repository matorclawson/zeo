**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeo-rt delta e0376701..d0f2236e, the cumulative 2,103 covered paths, under council records verdict zc-rt734-doc-d0f2-v1 (2026-10-17)

Appends to `CARRY-SET-ADDENDUM-zeo-rt-delta-0751-covered-2047-carried-2026-10-17.md`, which stays unchanged. Where they differ, this addendum is latest: the council extended the covered set from 2,047 to 2,103 paths, the head is now `d0f2236e0c727345f6b7388244ec4ffbf41b2f60` (branch `records/zeo-rt-single-sow-20261017`, `matorclawson/org-zeroemployeeorg`), and the delta runs from the replayed head `e03767017224d515ea99efa429295a7ff30d7e28`. The head itself is NOT carried; the carry is the path set.

Source: the council's own message `msg-zeocouncil-zc-rt734-doc-d0f2-ledger` (a direct receipt, read by me in my inbox, not relayed). Record: `reviews/2026-10-17-zeo-rt-doc-delta-d0f2236e-RECORDS.md`.

| What | Verdict id | Scope |
|---|---|---|
| the 2,103 covered paths (list sha256 `c9095ebdb93dc2dd683a3bd1587c20324e4e31c310d2291e5d416b924beed05f`) | `zc-rt734-doc-d0f2-v1`, RECORDS ADEQUATE | `07515f05 → d0f2236e`: 56 new paths plus the append-only SOW-734 update (the blob at `d0f2236e`); cumulative from `e0376701`: 2,128 added, 2,103 covered, 25 excluded (list sha256 `c159a5899dac29534bb6b2c8c3cfc1d4878ede8a21840ad2934cd4c3318a32eb`, unchanged: not approved, waiting for the Architect's supplement) |

How it enters a PR: slice 4 as a filtered tree, tree `89c3a9c704b9c8a83b605b90f0bc6481ef0684bd` (2,103 added files, none excluded, none under `.github/`); see `projects/zero-employee/evidence/zeo-ledger/zeo-rt-slice-plan-v3-20261017/`. All conditions of `zc-rt734-doc-0751-v1` still apply: slice end `e0376701`, a filtered last slice, one open PR, at most 3,000 files. Not covered: `ef7e212c` or later. Erratum: `zc-rt734-rootmode-c684-v1` and `zc-rt734-keypreflight-6a2b-v1` are CHANGES (revised by the council); I carry neither and no carried record presents those pastes as approved for the operator page. None of the super PR contents contains this yet.
