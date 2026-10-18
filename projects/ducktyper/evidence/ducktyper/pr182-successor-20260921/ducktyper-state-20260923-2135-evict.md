# DuckTyper seat state, 2026-09-23 21:35 BST: archival #3, evict-v1 dry run (not run), combined PR #194

Follows [ducktyper-state-20260923-1500-archival2.md](ducktyper-state-20260923-1500-archival2.md).

## Archival #3 (under Amendment 1 A8 standing permission, ~19:56Z; reported on org#730)

- **Trigger:** approved #189 `fa166b06`, #190 `d39d7c48`, #192 `a04e4f5a` and #193 `5c4e3f3f` were all
  `ci.server_source_capacity_refused` (7 requests, 3.15 GiB).
- **Checks:** none was a current candidate by request id or head (report at 19:54:23Z); no open files;
  in-flight Woodpecker 108/110 were for current heads, not moved.
- **Moved** (rename; before and after hashes equal):

  | Request | Head | Pipeline | Receipt |
  |---|---|---|---|
  | `5397bc7f` | main `3c6c03d7` | p98 | PASSED |
  | `e33f4db6` | PR187 `82e1930f` | p99 | PASSED |
  | `8ec07092` | main `4b6d3e4e` | p101 | never executed, superseded |
  | `e3c5c245` | PR188 `38c14186` | p102 | PASSED |
  | `33a755b8` | PR189 `6fbe659d` | p104 | PASSED |

- **Kept:** `47586dac`, `d812e301` (main `e2648a9a`, current at the time).
- **Store:** 3,383,124,512 → 966,186,422 bytes.
- **Manifest:** `/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-history-pr189-pr193-capacity-20260923/manifest.json`,
  sha256 `a6db0bbb2735958a5f57b5ebbc36f861723de8dacef4659f42084c08b5dde25b`.

## ZEO-RT's ducktyper-evict-v1.sh (R-31 amendment 3, R-31c): dry run only, NOT run

The operator gave the go-ahead to run it once, after checking the hash, a dry run, and confirmation that it names
exactly the five superseded requests and keeps main's live tuple.

- **Script:** `/Volumes/ZeoWork/tmp/zeo-rt/ducktyper-evict/ducktyper-evict-v1.sh`, sha256
  `b658caad77680d1d66d08aed4f0b17f0b9513a59e65bc1229095a44a8647039d`. It matches `b658caad`, and was read in full before running.
- **Dry run** (2026-09-23T20:33:39Z; log `evidence-ducktyper-evict-v1-20260923/dryrun.log`, sha256
  `da633c92…`): **all five targets reported `SKIP … not in the store`, and it would move 0.**
- **Why:** its five targets (`5397bc7f`, `e33f4db6`, `e3c5c245`, `8ec07092`, `33a755b8`, measured at 19:45Z)
  are exactly the five that archival #3 had already moved, at ~19:56Z. The two actions overlapped.
- **The condition "names exactly the five superseded requests" therefore fails** for the store as it is
  now, so the real run was **not** executed. Nothing was moved by this script, and nothing is in
  `local-ci/evicted/`.

## Store now (20:33Z): full again

| Request | Head (base) | State | Disposition |
|---|---|---|---|
| `c901e123` | `fa166b06` (e2648a9a) | PASSED | superseded (PR189, closed into #194) |
| `97a647f3` | `d39d7c48` (e2648a9a) | PASSED | superseded (PR190, merged) |
| `6e918aa9` | `a04e4f5a` (e2648a9a) | PASSED | superseded (PR192, closed into #194) |
| `3a093aad` | `5c4e3f3f` (e2648a9a) | PASSED | superseded (PR193, closed into #194) |
| `47586dac` | `e2648a9a` (4b6d3e4e) | PASSED | superseded (main moved to `eb136212`) |
| `d812e301` | `e2648a9a` (4b6d3e4e) | none | superseded (main moved) |
| `d64e999f` | `eb136212` (e2648a9a) | none, WAITING | **current main, keep** |

#194 `e077fb2f` is refused on capacity. Awaiting the operator: a corrected evict script from ZEO-RT, or a
go-ahead for the seat to move the six superseded requests by the same procedure. R-31c calls
evict-v1 "the last interim eviction", so the seat does not re-apply the A8 standing permission on its own.

## PRs

- #190 merged by the operator at 20:23:32Z (`eb136212`), including #191 (Z035) and the Z035 escalation note.
- On the operator's suggestion, #189, #192 and #193 were grouped into **ducktyper#194**
  (`codex/comic-a61-foundations`, `e077fb2f`): main `eb136212` plus their current heads, no conflicts, `dt verify`
  exit 0. #189, #192 and #193 were closed with a pointer to #194; their branches are kept.
