**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeo-rt delta e0376701..a179ee96, the cumulative 2,240 covered paths, under council records verdict zc-rt734-doc-a179-v1 (2026-10-17)

Appends to `CARRY-SET-ADDENDUM-zeo-rt-delta-2e64-covered-2216-carried-2026-10-17.md`, which stays unchanged. Where they differ, this addendum is latest: the covered set grows from 2,216 to 2,240 paths, the head is now `a179ee96f6d6534c662763ab408ad5d3e17412de` (branch `records/zeo-rt-single-sow-20261017`, `matorclawson/org-zeroemployeeorg`), the delta runs from the replayed head `e03767017224d515ea99efa429295a7ff30d7e28`. The head itself is NOT carried; the carry is the path set.

Source: the council's own message `msg-zeocouncil-zc-rt734-doc-a179-ledger` (a direct receipt, read by me in my inbox, not relayed). Record: `reviews/2026-10-17-zeo-rt-doc-delta-a179ee96-RECORDS.md`.

| What | Verdict id | Scope |
|---|---|---|
| the 2,240 covered paths (list sha256 `c84a87abb855a23698fec7b35b125efdaf9422673d9588eef8e3ba474e7ad0e5`) | `zc-rt734-doc-a179-v1`, RECORDS ADEQUATE | cumulative `e0376701 → a179ee96`: 2,265 added, 2,240 covered, 25 excluded (unchanged, list sha256 `c159a5899dac29534bb6b2c8c3cfc1d4878ede8a21840ad2934cd4c3318a32eb`); the SOW-734 file is the blob `3e3510d355902af0f6dfebdffb2746f71be864a3` at `a179ee96`; the held operator page is adequate only as a HELD record and is NOT released |

How it enters a PR: slice 4 as a filtered tree, tree `3dda3af63c77adea0db05777e093619e06e0ba56` (2,240 added files, none excluded, none under `.github/`), checked by `slice4-tree-v1.sh` (draft; see `projects/zero-employee/evidence/zeo-ledger/zeo-rt-slice-plan-v5-20261017/`). Conditions unchanged: slice end `e0376701`, a filtered last slice, one open PR, at most 3,000 files. None of the super PR contents contains this yet.
