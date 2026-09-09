---
sow: runtime-fleet-ci
n: 5
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 1
issue_first: false
supersedes: runtime-fleet-ci-SOW-4-sparring-verdict-blockers-fixed-amendment-7-landed.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
requested_by: Master zeoruntime-master-g5, unblocking runtime-native-worker per RULING-431 s2
last_head_sow_repo: d6379585b41835b04dc55597770405affe0053f9
last_head_work_repo: 1059fe529acadf5342da187523d1327321c3d5d3
ledger:
  - claim: publish-discovery-seam-extracted
    state: SHIPPED
    commit: zero-employee@1059fe5
    check: "go build -buildvcs=false ./... && go vet ./... clean at 1059fe5 (buildvcs disabled only to bypass a transient git-lock from a concurrent peer commit in this shared worktree, not a code issue -- retried and reproduced, resolved once the peer's own commit landed). go test NOT run, per the post-incident execution boundary (RULING-435) -- this claim's real behavioral proof is that localci.Store's existing method set already matches the new interfaces exactly (verified by inspection: internal/localci/store.go's Prepare/Requests/Plans/Plan/Receipt signatures, quoted in the SOW body below), so every existing caller (cmd/zeo/ci_local.go's publish case, internal/service/local_ci.go's runLocalCI) keeps compiling and passing a concrete localci.Store value with zero source change on their side -- confirmed by the same go build succeeding across the whole module with no caller-side edits."
    gate: "go build -buildvcs=false ./... && go vet ./... (go test explicitly withheld per RULING-435's execution boundary)"
  - claim: sparring-r1-stated-and-tested
    state: SHIPPED
    commit: zero-employee@1059fe5
    check: "FleetCIPolicy.ID's doc comment (fleet_policy.go) and fleet_publish.go's file header both now state the 'one policy ID exists on exactly one host' operational invariant explicitly, and name why it cannot be code-enforced (no cross-host coordination store). TestFleetPublishSameExternalIDAlwaysPatchesRegardlessOfDigestChange (fleet_publish_test.go) pins the resulting behavior. go vet ./internal/delivery/... passes (compiles, typechecks) -- NOT run, per RULING-435. The test file carries its own one-line execution-boundary note (pure httptest fake, no host process/signal/filesystem/account interaction) as required."
    gate: "go vet ./internal/delivery/... (go test explicitly withheld per RULING-435's execution boundary; Principal's isolated worker is the sanctioned execution path)"
  - claim: sparring-r3-streaming-confirmed
    state: FINDING
    commit: zero-employee@54cd913
    check: "none — a confirmation, not a new artifact. R3's own original wording was not independently locatable on disk this session (the cited verdict document was not found at any path searched in either worktree); this confirmation is against Master's paraphrase ('confirm the streaming work closes it'). Amendment 7 (already landed at 54cd913, SOW-4) made internal/localci/frozen.go's PrepareFrozen stream via io.Reader with the byte bound enforced during the copy (writeFleetSourceStream's io.LimitReader(src, limit+1) plus a post-copy size check), and internal/delivery/fleet_freeze.go's FreezeFleetSource return a file path instead of a loaded []byte. No full in-memory buffering of a multi-hundred-MB source exists anywhere in this stream's code as of 54cd913. R3 is confirmed closed by that landed work; nothing further was built this rev."
  - claim: sparring-r4-blocked-on-principal
    state: BLOCKED
    commit: "none"
    check: "none — human_needed: R4 (a real-provider behavioral suite: exact-SHA fetch against real GitHub upload-pack, real publish + independent readback under a genuinely checks:write-only token, the PR669 fixture run live against a staged enrollment) requires Principal's isolated worker and a live staged enrollment, neither of which exists in this seat. Not attempted, not silently dropped — named exactly as Master directed."
open_questions: []
restaufwand_detail: |
  R4 remains blocked on Principal's isolated worker and a live staged
  enrollment — no action available to this stream until those exist.
  Standing by for the native stream's own implementation against the
  CIReceiptReader/CIDiscoverySource seam, and for Sparring's re-review.
---

# Publish/discovery seam cut for the native stream; R1 stated and tested; R3 confirmed; R4 named blocked

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW-4. Master relayed Sparring's native-verdict finding that a
native receipt can be signed but never published, because
`internal/delivery/local_ci.go`'s `PublishCIReceipt`/`DiscoverCI`/`discoverCI`
took the concrete `localci.Store` type rather than an interface — a file
this stream owns under RULING-431 §2, so the seam was this stream's to cut.
In the same directive, Master also assigned this stream's own remaining
Sparring items (R1, R3, R4) and imposed a binding post-incident execution
boundary (RULING-435): no `go test`, no host runtime mutation, every new
test names its execution boundary in one line.

## Unit 1 — the seam

`internal/delivery/local_ci.go` now declares two new interfaces, each named
for exactly what one call site touches:

```go
type CIReceiptReader interface {
    Receipt(id string) (localci.Receipt, error)
    Plan(id string) (localci.Plan, error)
    Requests() ([]localci.Request, error)
}
type CIDiscoverySource interface {
    Plans() ([]localci.Plan, error)
    Prepare(ctx context.Context, planID, head, base, generation string) (localci.Request, error)
}
```

`PublishCIReceipt`'s `store` parameter widened from `localci.Store` to
`CIReceiptReader`; `DiscoverCI`/`discoverCI`'s widened from `localci.Store`
to `CIDiscoverySource`. Both interfaces' method sets are copied verbatim
from `internal/localci/store.go`'s already-existing methods
(`Receipt(string) (Receipt, error)`, `Plan(string) (Plan, error)`,
`Requests() ([]Request, error)`, `Plans() ([]Plan, error)`,
`Prepare(context.Context, string, string, string, string) (Request, error)`)
— `localci.Store` therefore satisfies both with **zero changes**, confirmed
by the whole module compiling with no edit to `internal/localci` or to
either existing caller (`cmd/zeo/ci_local.go`'s `publish` case,
`internal/service/local_ci.go`'s `runLocalCI`), both of which still pass a
concrete `localci.Store` value that the Go compiler accepts against the
new, wider parameter type automatically. This is the byte-identical
widening Master's directive asked for, not a behavioral change — the
function bodies of `PublishCIReceipt`/`discoverCI` are untouched.

**The deliberate exception, decided and stated, not mechanically abstracted:**
`CIKnownPublication` and `RecordCIPublication` still construct
`localci.Store{Root: root}` inline and stay concrete. They are given a bare
root path and construct their OWN reader to check a `localci`-store-specific
on-disk idempotency marker (`local-ci/published/...`) — they CONSUME nothing
a caller hands them, so there is no caller-supplied store to abstract over.
A second store implementation with its own receipt namespace and layout
needs its own analogous bookkeeping pair, not a generalized version of
these two; forcing a native receipt through `localci`'s own directory
convention would be wrong, and the alternative (widening `root string` into
a second interface) is not something these single-purpose helpers need.
This reasoning is now in the code itself (`local_ci.go`, immediately above
`CIKnownPublication`), not only here.

**What this stream did not do, per Master's explicit instruction:** no
native-side implementation. `runtime-native-worker` implements a store
adapter against this seam in its own files; this stream did not read or
touch `internal/nativeci/**`.

### Candidate SHA and isolated test command for Principal

Candidate head: `1059fe529acadf5342da187523d1327321c3d5d3` on
`master/zeoruntime-repo2`. Suggested isolated-worker command (unexecuted by
this seat, per the execution boundary below):

```
go build ./... && go vet ./... && go test -count=1 -race ./internal/delivery/... -run 'TestFleetPublish|TestFleetDiscovery|TestFleetCongruence|TestFleetPromotion|TestFleetScopes|TestFleetTokens|TestFleetInstallation|TestFleetInstallRefuses'
```

### Execution boundary observed this session (RULING-435)

`go test` was not run at any point in this session. Verification was
`go build ./...` and `go vet ./...` only (the latter type-checks test files
without executing them). One transient failure was observed and resolved:
`go build`'s default VCS-stamping (`git status` under the hood) briefly
failed with "error obtaining VCS status" while a peer stream's own commit
was landing concurrently in this shared worktree; retried with
`-buildvcs=false` to confirm the CODE compiled correctly, then reproduced
clean with plain `go build ./...` once the peer's git operation completed.
Recorded as a benign, expected symptom of the four-stream shared worktree,
not a code defect — consistent with Master's own "expect ref-lock
contention on push" framing extended one layer down to local git-status
reads.

## Unit 2 — R1, R3, R4

**R1** (same external_id + same App, differing digest, PATCHed today):
chose Master's second option — state AND test the "one policy ID exists on
exactly one host" invariant, rather than build cross-host conflict
detection this architecture has no coordination store to support. Documented
on `FleetCIPolicy.ID` (fleet_policy.go) and in `fleet_publish.go`'s header:
a policy ID names a single host's enrollment; the same ID must never be
installed on two hosts; `FleetCIStore.Install`'s single-enrollment
invariant only ever governs one host by construction and cannot see across
hosts. `TestFleetPublishSameExternalIDAlwaysPatchesRegardlessOfDigestChange`
(new, `internal/delivery/fleet_publish_test.go`) pins the resulting
behavior — a pure `httptest`-fake unit test, its own one-line execution
boundary comment stating it touches no host process, signal, filesystem
path outside `t.TempDir()`, or account. Written and `go vet`-checked; not
executed, per the boundary above.

**R3** (confirm the streaming work closes it): confirmed. This session
could not locate the original Sparring verdict document naming R3's exact
wording (searched both worktrees; not found at any path), so this
confirmation is made against Master's own paraphrase. Amendment 7 (SOW-4,
commit `54cd913`, landed before this rev) already made
`PrepareFrozen`/`FreezeFleetSource` stream via `io.Reader` with the bound
enforced during the copy — no full in-memory buffering of a large source
exists in this stream's code. Nothing further built this rev; R3 is closed
by already-landed work.

**R4** (real-provider behavioral suite): named as blocked-on-Principal, per
Master's own instruction, not attempted. It requires Principal's isolated
worker and a live staged enrollment, neither of which this seat has.

## Open-unit list (no silent cuts)

- R4 — blocked on Principal's isolated worker + a live staged enrollment.
- `runtime-native-worker`'s own implementation against the
  `CIReceiptReader`/`CIDiscoverySource` seam — not this stream's work.
- Principal's repeat isolated `make verify` against the current head, and
  Sparring's re-review of B1-B4/R1-R5 (unchanged from SOW-4's standing
  item, now also covering this rev's seam and R1 fix).

All decisions/ruling-requests this session are filed in the SOW chain: yes
— none new this rev beyond what is recorded above.
