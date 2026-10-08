# DuckTyper capacity archival #4 (2026-09-23 ~20:42Z)

**Authority:** R-31 amendment 4 (sha256 `e1693eb2…`), R-31c. The seat's standing archival permission until re-pin 2,
with the operator's go-ahead for these six superseded requests. `ducktyper-evict-v1.sh` is retired and was not used.

- **Trigger:** PR194 `e077fb2f` refused with `ci.server_source_capacity_refused` (store: 7 requests, 3,383,484,289 bytes).
- **Checks at 20:40Z:**
  - None of the six is referenced by the server report (20:39:59Z), by request id or by head.
  - The only open PR is #194. Its head has no stored request, because it is the one refused.
  - Current main is `eb136212`, request `d64e999f`, PASSED, pipeline 112: **kept**.
  - No open files in the store. In flight were #194 pipeline 118 (pending) and main pipeline 112, neither moved.
- **Moved** (rename on the same volume; every file hashed before and after, all equal):

  | Request | Head | Pipeline | Receipt | Why superseded |
  |---|---|---|---|---|
  | `47586dac` | `e2648a9a` | 103 | PASSED | previous main |
  | `d812e301` | `e2648a9a` | 103 | never executed (duplicate) | previous main |
  | `6e918aa9` | `a04e4f5a` | 106 | PASSED | PR192, closed into #194 |
  | `3a093aad` | `5c4e3f3f` | 107 | PASSED | PR193, closed into #194 |
  | `c901e123` | `fa166b06` | 108 | PASSED | PR189, closed into #194 |
  | `97a647f3` | `d39d7c48` | 110 | PASSED | PR190, merged |

- **Store:** 3,383,484,289 → 483,591,279 bytes (7 → 1 request). Limits unchanged. Nothing deleted.
- **Manifest:** `/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-history-pr194-capacity-20260923/manifest.json`,
  sha256 `25f565288b5404ac4e4f5cfc2253e50a1829059523026bf9c3479150d784b609`, copied here as `manifest.json`.
