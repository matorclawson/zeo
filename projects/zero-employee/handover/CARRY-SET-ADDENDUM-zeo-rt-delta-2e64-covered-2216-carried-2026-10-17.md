**Created:** 2026-10-17 · **Last-updated:** 2026-10-17 · **Status:** `ACTIVE` · **Author:** zeo-ledger

# Carry set addendum: zeo-rt delta e0376701..2e64ff75, the cumulative 2,216 covered paths, under council records verdict zc-rt734-doc-2e64-v1 (2026-10-17)

Appends to `CARRY-SET-ADDENDUM-zeo-rt-delta-d0f2-covered-2103-carried-2026-10-17.md`, which stays unchanged. Where they differ, this addendum is latest: the council's `zc-rt734-doc-04d0-v1` P1 is closed, the covered set grows from 2,103 to 2,216 paths, the head is now `2e64ff7534360769fbba53c42f61baf9f1ba0155` (branch `records/zeo-rt-single-sow-20261017`, `matorclawson/org-zeroemployeeorg`), the delta runs from the replayed head `e03767017224d515ea99efa429295a7ff30d7e28`. The head itself is NOT carried; the carry is the path set.

Source: the council's own message `msg-zeocouncil-zc-rt734-doc-2e64-ledger` (a direct receipt, read by me in my inbox, not relayed). Record: `reviews/2026-10-17-zeo-rt-doc-delta-2e64ff75-RECORDS.md`.

| What | Verdict id | Scope |
|---|---|---|
| the 2,216 covered paths (list sha256 `b0456e32f86b6c13866b13f1b5e045507bf0b4c300d3971f27ec296d445765c3`) | `zc-rt734-doc-2e64-v1`, RECORDS ADEQUATE | cumulative `e0376701 → 2e64ff75`: 2,241 added, 2,216 covered, 25 excluded (list sha256 `c159a5899dac29534bb6b2c8c3cfc1d4878ede8a21840ad2934cd4c3318a32eb`, unchanged: not approved, waiting for the Architect's supplement); the SOW-734 file is the blob `ce16191e87e399c81b1ea01b5213cb3650992141` at `2e64ff75` |

How it enters a PR: slice 4 as a filtered tree, tree `eada37d7a84ca82342c11303bc35be38cb64d75f` (2,216 added files, none excluded, none under `.github/`); see `projects/zero-employee/evidence/zeo-ledger/zeo-rt-slice-plan-v4-20261017/`. Conditions unchanged: slice end `e0376701`, a filtered last slice, one open PR, at most 3,000 files. Not covered: `a179ee96` or later. The two revised operator pastes (`zc-rt734-rootmode-c684-v1`, `zc-rt734-keypreflight-6a2b-v1`, CHANGES) are not carried. None of the super PR contents contains this yet.
