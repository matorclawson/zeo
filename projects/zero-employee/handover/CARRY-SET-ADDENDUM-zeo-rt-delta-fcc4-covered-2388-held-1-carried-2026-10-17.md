**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeo-rt delta e0376701..fcc41171, the cumulative 2,388 covered paths and one HELD path, under council records verdict zc-rt734-doc-fcc4-v1 (2026-10-17)

Appends to `CARRY-SET-ADDENDUM-zeo-rt-delta-1dc9-covered-2318-carried-2026-10-17.md`, which stays unchanged. Where they differ, this addendum is latest: covered grows from 2,318 to 2,388 paths, the head is `fcc41171f5d8d144da42066e40be96c69e5be0c3` (branch `records/zeo-rt-single-sow-20261017`, `matorclawson/org-zeroemployeeorg`), the delta runs from the replayed head `e03767017224d515ea99efa429295a7ff30d7e28`. The head itself is NOT carried; the carry is the path set.

Source: the council's own message `msg-zeocouncil-zc-rt734-doc-fcc4-ledger` (a direct receipt, read by me in my inbox, not relayed). Record: `reviews/2026-10-17-zeo-rt-doc-delta-fcc41171-RECORDS.md`.

| What | Verdict id | Scope |
|---|---|---|
| the 2,388 covered paths (list sha256 `98c605f052d500315b5aab1ac5142d7d47a3d1e266cd3f3cc1d98c2b428f6bb1`) | `zc-rt734-doc-fcc4-v1`, RECORDS ADEQUATE | cumulative `e0376701 → fcc41171`: 2,414 added, 2,388 covered, 25 excluded (unchanged, `c159a5899dac29534bb6b2c8c3cfc1d4878ede8a21840ad2934cd4c3318a32eb`), 1 held; the SOW-734 file is the blob `37e0c3341e77c18fffe7d11113c52503f4f9add2` at `fcc41171` |
| HELD, NOT carried (list sha256 `04bdcbdc27da539fae316ba63ead83f97bcf979383d38d41f868f3ab25b56a19`) | the same verdict | `projects/zero-employee/evidence/zeo-rt/sow734-20261017/rasa-private-preview-original-v5/actual-native/source-delta.bundle`: the owner's private source delta, held until Rasa confirms it may be in records. It enters no slice until the council says so in a direct receipt |

How it enters a PR: slice 4 as a filtered tree, tree `59bc29edc8392189adc615ec03217ac65354c3c1` (2,388 added files; the 25 excluded and the held path absent; none under `.github/`), checked by `slice4-tree-v2.sh` (draft; see `projects/zero-employee/evidence/zeo-ledger/zeo-rt-slice-plan-v7-20261017/`). Conditions unchanged: slice end `e0376701`, a filtered last slice, one open PR, at most 3,000 files (2,388 of 3,000 used). None of the super PR contents contains this yet.
