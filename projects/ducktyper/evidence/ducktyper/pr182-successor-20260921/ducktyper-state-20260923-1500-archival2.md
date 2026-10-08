# DuckTyper seat state, 2026-09-23 (~14:45 BST): second capacity archival, PR187 merge halt

Follows [ducktyper-state-20260923-1520.md](ducktyper-state-20260923-1520.md). The operator
authorized this archival for the five named requests only.

## Events

- PR188 (`c19b5444`, pipeline 100) was blocked at the server with `ci.server_source_capacity_refused`.
  The store held 7 requests, 3,384,742,543 bytes, against the 4 GiB cap and the 1 GiB
  per-admission allowance.
- The operator merged PR187 at 13:40:55Z as `4b6d3e4e`. That merge landed during a server pass,
  which failed closed with `ci.github_source_observation_changed`, wrote the held marker and exited
  0. The server has not run since. The seat reported this immediately.

## Archival (operator step: the same procedure as the first archival)

- **Pre-move:** server not running; no open files in the store (`lsof`); no containers in the
  zeoci VM; the worker had only its persistent tunnels (one transient ssh child had already
  exited). All five had terminal PASSED receipts. The script refused any request without a
  terminal receipt.
- **Moved** (renamed on the same volume; hashes compared before and after, all equal):

| Request | Head | Pipeline | What it was |
|---|---|---|---|
| `a47866fa` | `9d6a18dc` | 90 success | main, superseded |
| `d431a5d2` | `bf29bacf` | 92 success | PR183, merged |
| `e6c064df` | `b30e5ccb` | 94 success | PR185 superseded head |
| `5a911bf4` | `4836d17a` | 95 success | main after PR183, superseded |
| `673b614b` | `66561ca1` | 96 success | PR185, merged |

- **Manifest:** `/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-history-pr187-pr188-capacity-20260923/manifest.json`,
  sha256 `dc39fcc28e9d603ff4b4e4340ea3bdacb9a53dba2167e4b8588a8c8ef23725e0`. It uses the pr171/pr173
  shape: reason, at, `retain_until` 2026-12-22, and per record request, `trusted_receipt` (published
  records, left in place), `provider_pipeline` from the Woodpecker API, and `files{bytes, sha256}`.
- **Retained:** `5397bc7f` (main `3c6c03d7`, pipeline 98) and `e33f4db6` (PR187 `82e1930f`, pipeline 99).
- **Store:** 3,384,742,543 → 967,185,964 bytes (2 requests). Headroom under the cap is
  3,327,781,332 bytes (3.10 GiB). ZeoWork volume: 511 GiB free.
- Limits unchanged. Nothing deleted.

## Operator rulings recorded

- **The seat does not restart the server or clear the held marker.** ZEO-RT records and clears it.
  The re-pin 1 run starts the server on the new binary, where a source change during a pass no
  longer causes a hold (PR 142). (The morning's restart was the operator's own act.)
- Store capacity is fixed by PR 144 (retention), which goes live with re-pin 2. This should be the
  last manual archival.
- A persistent npm cache is the right fix for the lane budget. The seat prepares it as a
  policy-change proposal **after re-pin 1 is verified**. It changes the pinned CI configuration,
  so applying it is the operator's act.

## Also done

- The #721 reply was posted as the seat, pointing to `51c6977e`:
  https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5796044448

## Waiting on

- ZEO-RT clears the hold, and re-pin 1 starts the server. Then PR188 and main `4b6d3e4e` should be
  admitted on the first pass, and the seat reports their checks.
