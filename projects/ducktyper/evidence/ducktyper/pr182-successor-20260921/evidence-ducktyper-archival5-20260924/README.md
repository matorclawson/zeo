# DuckTyper CI capacity archival #5 (2026-09-24)

**Authority:** the seat's standing archival permission under R-31 amendment 4 (R-31c), until re-pin 2. The move keeps the store under its cap ahead of the next PR's admission.

- **Checks at 2026-09-24T00:05:56Z:**
  - The only candidate is main `3facc125` (pipeline 122, **running**, request `08ca6048`), which is kept.
  - None of the five moved requests is a current candidate, by request id or by head.
  - No files were open (`lsof`) and no held marker was present.
  - Each move is cross-checked against its Woodpecker pipeline, fetched read-only.
- **Moved** (renamed; hashes equal before and after; published records left in place; nothing deleted):

  | Request | Head | Pipeline | Receipt |
  |---|---|---|---|
  | `d64e999f` | main `eb136212` | 112 | PASSED |
  | `4956903e` | main `c36ac350` | 120 | PASSED |
  | `1e9d2ab4` | PR194 `e077fb2f` (merged) | 118 | PASSED |
  | `f4e85cfb` | PR195 `8f6de003` (superseded head) | 119 | PASSED |
  | `7298e401` | PR195 `8bcb4bda` (merged) | 121 | PASSED |

- **Store:** 2,897,935,714 → 481,924,852 bytes.
- **Manifest:** `/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-history-pr196-capacity-20260924/manifest.json`, sha256 `40579601e45ce397aabd4304121351388b292381de88b14059439920b98422c3`.
