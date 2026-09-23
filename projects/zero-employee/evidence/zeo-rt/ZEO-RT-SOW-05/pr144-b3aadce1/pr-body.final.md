Ruling R-31c: capacity is managed, not queued for a human.

DuckTyper PRs 183 and 185 were refused with `ci.server_source_capacity_refused` for more than 8 hours, and nothing said so:
- `server-runtime/local-ci/requests` holds a full source copy per request, about 462 MiB each, against a 4 GiB cap.
- Nothing ever released a stored request.
- The check said "awaiting fresh evidence".

This PR makes the priority fixes the operator listed: (a) evict, (b) stop storing a full copy per request, (c) make a refusal loud.

**(a) Evict finished, superseded or merged requests, oldest first, before refusing.**
Before fetching a new candidate's source, the controller checks both quotas: stored requests, and stored source bytes (a new source must fit under `max_stored_source_bytes - max_source_bytes`). While a new source would not fit, it:

- moves the **oldest stored request whose exact (head, base) source no live candidate of the current pass uses** from `local-ci/requests/<id>` to `local-ci/evicted/<id>`.
  - That covers finished runs of closed or merged PRs, heads superseded by a push, and bases superseded by a main merge while the PR stays open.
  - It is a rename inside the same runtime root. **Nothing is deleted**; deletion beyond declared retention stays the operator's (R-31e.6).
- never moves a request whose run lock is held by a live run;
- records each move as a `source.evicted` event (request, head, base, created time, bytes, destination) in a new append-only runtime event log, `events/<UTC date>.jsonl` (R-31a.4), plus an `evict` progress line.

The changed-base check reads moved requests too. It decides that a pipeline which ran for an old base must be dispatched again. Without that, releasing the old-base request could let an old-base pipeline stand for the new base.

Whole request directories are moved, because `Store.SourceSize` stats every stored request's bundle.

**(b) Requests reference the mirror instead of holding a full copy.**
Yes, for the server lifecycle, which is the path DuckTyper and the org controller use:

- The server venue clones from the forge. After the freeze, nothing reads the stored bundle's objects. It is the frozen witness of the exact tuple, and its digest is bound into the receipt.
- Server sources are now frozen **thin**: `git bundle create … HEAD ^base`. That is the head's own objects (what a force-push could make vanish), with base as the bundle's prerequisite.
- Full history lives once in PR 141's persistent mirror (and upstream on the target branch), not once per request.
- A head that adds nothing over base is still frozen in full.
- In the test fixture, the thin bundle is under a tenth of the full one. For a typical PR it is the PR's commits only, instead of about 462 MiB.
- The fleet and policy-pending paths send their bundles to workers that clone them, so they keep full bundles.

Mirror-only references with no bundle at all would need a new receipt contract, because the source digest is signed. That is out of scope here.

**(c) Loud refusal.**
A refusal happens only when the policy opts out (`source_retention: "refuse"`) or nothing is evictable. Each refused cycle then:

- prints an R-27b progress line naming the quota:
  `zeo-ci at=… phase=capacity policy=… quota=max_stored_source_bytes stored_bytes=… max_stored_source_bytes=… max_source_bytes=… requests=… max_requests=… retention=evict outcome=refused reason=ci.server_source_capacity_refused`
- writes one `quota_unsatisfiable` notification per policy per hour (R-31d);
- sets the check summary to `refused: source store full (max_stored_source_bytes: N stored bytes, limit L); every stored source is in use, nothing evictable`, not "awaiting fresh evidence". Other blocked checks now name their diagnostic code; wrapped error text is never shown.

The quota values stay policy; DuckTyper's are the operator's (R-9). `source_retention` is `omitempty`, so installed policies keep their digests, and `validate()` rejects an unknown value.

**Tests.**
- `TestServerRetentionEvictsOldestUnreferencedAndRecords`: four 100-byte sources over a 200-byte ceiling, with the second-oldest live. Exactly the 1st and 3rd are moved, their bundles survive under `evicted/`, and two events are recorded with head, base and bytes.
- `TestServerRetentionReleasesSupersededBaseAndKeepsItsHistory`: the old-base request of a still-open head is released. The changed-base check sees it only because moved requests are read.
- `TestServerRetentionRefusesWhenOptedOutOrNothingEvictable`: the `refuse` policy, and the case where every source is live. Both produce the capacity progress line on every cycle and one notification per hour.
- `TestFreezeServerSourceIsThin`: the thin bundle lists only HEAD, requires exactly base, is at most a tenth of the full size, and falls back to full when head adds nothing.
- `TestConcurrentInitialServerChecksCreateOneProviderRun`: the pending, blocked and capacity summaries.
- Also `TestEvictionOrderOldestFirstSkippingLive` (tuple liveness), `TestEvictRequestMovesWholeRequestAndSkipsLiveRuns` and `TestAppendEventIsAppendOnly`.
- The full `internal/delivery`, `internal/localci` and `internal/publish` packages pass on the host, and `go vet ./...` is clean.

Qualification: isolated zeoci run PASSED on this exact head `b3aadce1`, 2026-09-23T12:00:33Z to 12:08:20Z. Request `91d7584c1a9f0f917c3951429b4190d42f66901eac725ddb0765497b5c0dcf88`, plan `ci-review-b3aadce1-v1` (digest `a923bc44…`), base `e0892043`, log digest `981718a5…`, retired receipt `sha256:3f40176ab16f1895df8c67cff88f346fe39d6f2909f8dd21370135a3d3cca052`. The run covered the retention, thin-freeze, summary, eviction and event tests ×5 under race, race tests of ten packages, darwin/arm64 cross-compiles, and `make verify GREEN`. It was pushed through `zeo publish` bound to that receipt. (The first revision, `60fb9318`, passed the same gate as request `fed56864…`, receipt `605b0531…`.)

`internal/localci/events.go` is also carried, byte-identical, by the `zeo ci supervise` PR (R-31a.3), so either can merge first.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
