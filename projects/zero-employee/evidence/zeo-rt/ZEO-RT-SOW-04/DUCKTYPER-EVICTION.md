# DuckTyper source quota: one-time eviction for PRs 183 and 185 (R-31c, run once by the operator)

**Why:** DuckTyper's server refuses new candidates with `ci.server_source_capacity_refused` once
stored bundles exceed `max_stored_source_bytes - max_source_bytes` = 4 GiB − 1 GiB = 3,221,225,472
bytes. It stores 7 requests, 3,376,869,137 bundle bytes. Admitting both 183 and 185 (about 482 MB
each) needs ≤ 2,738,769,455 before the first. Evicting the three below (bundles 482,387,950 + 482,393,328 +
482,399,922) leaves 1,929,687,937 bundle bytes (4 requests), which admits both PRs and one
further candidate.

**Why move whole directories, not delete bundles:** `Store.SourceSize` stats every stored request's
`source.bundle` and returns an error if one is missing, and admission fails the candidate on that
error (`internal/localci/frozen.go` `SourceSize`; `internal/delivery/server_lifecycle.go` capacity
loop). Removing only bundles would block every future candidate. Moving the request directory out
of `local-ci/requests/` removes it from `Requests()` cleanly. **A move, not a delete:** the
directories stay intact on AIPEMedia1, and moving one back restores it. Deleting them later is the
operator's decision (R-31e.6).

**Selection:** oldest first, among stored requests whose head is **not** a live candidate. Live
candidates at 11:17:32Z: 185 `b30e5ccb`, 183 `bf29bacf`, main `9d6a18dc`. The one live request,
`a47866fa…` (main `9d6a18dc`), is **kept**.

| # | request id | created (UTC) | head | PR | files | bytes | source.bundle sha256 |
|---|---|---|---|---|---|---|---|
| 1 | `3f5405965b4c749fa640d5795b7b6239e34322491057c5382c668c467a8b56af` | 2026-09-21 19:52:46 | `cdbc4f45` | 181 (superseded head, never run) | 2 | 482,388,487 | `7c61f272d4bd532af5fb1ea491ea357b56a1fddc538aab3b64cba936f0a9426a` |
| 2 | `e2160ec0ff11041f4d235b6fa570e3ba50149c4e86f97d0f947dfac74cb52b43` | 2026-09-21 20:12:00 | `9cd656f0` | 181 (superseded head, never run) | 2 | 482,393,865 | `7d3ab7ba11ce57b9e99ea6bda1a724ecd623a37889caa59588bd53f4b697e019` |
| 3 | `0014708e82251b6953b154d9b23b4f371ccd829ecb2def68097b41d98bbcd0dd` | 2026-09-21 22:11:46 | `92e5ed91` | 182 (PASSED, PR merged) | 6 | 483,424,192 | `4c428b124cec2ba9b8d3cd6f9c59bb4bd10bcae322b25ab229bd111e67cbb80a` |

Kept, not live but newer: `c861563e…` (183's old head `6b360cc5`, FAILED), `d2bceeb3…` (main
`663fa548`, FAILED), `c4b01f1d…` (184 `e0088c47`, PASSED).

## Command (run once, from any directory)

```
R=/Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime/local-ci/requests
A=/Volumes/AIPEMedia1/zeo-archive/ducktyper-evicted-requests-20260923
mkdir -p -m 0700 "$A" && for id in 3f5405965b4c749fa640d5795b7b6239e34322491057c5382c668c467a8b56af e2160ec0ff11041f4d235b6fa570e3ba50149c4e86f97d0f947dfac74cb52b43 0014708e82251b6953b154d9b23b4f371ccd829ecb2def68097b41d98bbcd0dd; do ditto "$R/$id" "$A/$id" && cmp "$R/$id/source.bundle" "$A/$id/source.bundle" && rm -r "$R/$id" && echo "moved $id"; done
```

Each directory is copied with `ditto`, its bundle is compared byte for byte, and only then is the
source removed. A failed copy or compare leaves that request in place.

## Readback

```
ls "$R" | wc -l
shasum -a 256 "$A"/*/source.bundle
```
→ `4`, and the three digests in the table.

Within one server cycle (60 s), DuckTyper's report should show 185 and 183 no longer
`ci.server_source_capacity_refused`:
`jq -c '[.at, (.candidates[]|{pull_request,state,reason})]' /Volumes/ZeoWork/runtime/ducktyper-ci-migration-20260919/server-runtime/server-ci/reports/ducktyper-production-20260919-v2.json`

## Undo

`ditto "$A/<id>" "$R/<id>"` for any request, then compare the bundle's sha256 with the table.
