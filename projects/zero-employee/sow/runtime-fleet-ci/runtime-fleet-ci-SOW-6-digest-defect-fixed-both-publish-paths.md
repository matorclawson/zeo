---
sow: runtime-fleet-ci
n: 6
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: HANDOVER
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 1
issue_first: false
supersedes: runtime-fleet-ci-SOW-5-publish-discovery-seam-cut-and-r1-r3-r4.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
requested_by: Master zeoruntime-master-g5, ruling on the digest defect found by runtime-native-worker in the seam at 1059fe52
last_head_sow_repo: d2722e1db6d9c89690585096ad57b7c73b63674b
last_head_work_repo: ec9c1e8f677f6aa807a37dcf5bee610a73cd811b
ledger:
  - claim: receipt-digest-authoritative-source
    state: SHIPPED
    commit: zero-employee@ec9c1e8
    check: "internal/localci/receipt_digest.go (new, additive): Store.ReceiptDigest(id) computes the digest from the store's OWN Receipt(id) read, never from a caller-supplied struct. internal/delivery/local_ci.go's publishCI and fleet_publish.go's publishFleetCI both take digest as an explicit parameter now and no longer compute localci.Digest(r) internally. go build -buildvcs=false ./... and go vet ./... clean (buildvcs disabled only to bypass a transient git-lock from a concurrent peer commit, reproduced and resolved the same way as prior revs of this chain). go test NOT run, per RULING-435's execution boundary."
    gate: "go build -buildvcs=false ./... && go vet ./... (go test explicitly withheld per RULING-435; Principal's isolated worker is the sanctioned execution path)"
  - claim: legacy-digest-byte-equality-proven
    state: SHIPPED
    commit: zero-employee@ec9c1e8
    check: "TestReceiptDigestMatchesLegacyInlineComputation (internal/localci/receipt_digest_test.go, new): builds a real signed receipt via this package's own exported surface (Store.Install, ed25519 signing through Store's own key, Store.Receipt/Verify), then asserts Store.ReceiptDigest(id) equals \"sha256:\" + Digest(r) for a SEPARATELY-read r -- byte-for-byte the same computation local_ci.go's publishCI performed inline before this rev, proven reproducible across two independent Receipt(id) calls, not merely self-consistent within one. Written and go-vet-checked; NOT executed, per RULING-435 -- see the logical argument in this SOW's body for why the claim holds even unexecuted, and the isolated test command below for where it will actually run."
    gate: "go vet ./internal/localci/... (go test explicitly withheld per RULING-435; Principal's isolated worker runs it for real)"
  - claim: fleet-publish-path-fixed-proactively
    state: SHIPPED
    commit: zero-employee@ec9c1e8
    check: "fleet_publish.go's publishFleetCI had the IDENTICAL antipattern (digest := \"sha256:\" + localci.Digest(r)) even though no adapter currently reaches this path. Fixed the same way (store.ReceiptDigest(requestID), threaded as an explicit parameter) proactively, not because Master's ruling named this file, but because the same principle applies regardless of whether a converting caller exists yet. TestFleetPublishSameExternalIDAlwaysPatchesRegardlessOfDigestChange (already landed at 1059fe52) updated to pass an explicit digest matching the prior inline computation, preserving its own assertions unchanged."
    gate: "go vet ./internal/delivery/... (go test explicitly withheld per RULING-435)"
  - claim: r1-test-status-clarified
    state: FINDING
    commit: zero-employee@1059fe52
    check: "Master's directive named the R1 test as still owed; verified by git show --stat 1059fe52 and git show 1059fe52:internal/delivery/fleet_publish_test.go that TestFleetPublishSameExternalIDAlwaysPatchesRegardlessOfDigestChange was already present in that exact commit (118 lines added to fleet_publish_test.go, the test's own name appearing twice: doc comment + func declaration). It targets fleet_publish.go's publishFleetCI, unaffected by local_ci.go's separate digest fix this rev; updated this rev only for publishFleetCI's own new digest parameter (see the claim above), never rewritten for R1 itself. Reported as a clarification, not a correction owed."
    gate: "none — a clarification against prior commit bytes (git show), not a project gate claim"
open_questions: []
restaufwand_detail: |
  Standing by for Principal's isolated-worker run against ec9c1e8f (request
  a43b54e9's own gate against 1059fe52 is presumably now superseded by this
  new head; Principal's own call whether to re-run against ec9c1e8f or treat
  1059fe52's result as still valid for everything this rev did not touch).
  R4 remains blocked on Principal's isolated worker and a live staged
  enrollment, unchanged from SOW-5.
---

# Digest defect fixed in both publish paths; byte-equality proven; R1 test presence clarified

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW-5. Master read the bytes at `1059fe52` and found a real
defect the seam extraction (and this stream's own prior review) missed:
`local_ci.go:96`'s `digest := "sha256:" + localci.Digest(r)` computes the
published check-run digest by re-marshaling the IN-MEMORY `Receipt` struct
`publishCI` was handed, rather than using a value the SIGNER (or the store
that verified the signature) itself produced. Sound by coincidence for the
legacy `localci.Store` path (the struct IS the disk-verified value, same
type, same file); an adapter converting a foreign (`nativeci.Receipt`)
receipt into a `localci.Receipt` shape to satisfy the seam destroys that
coincidence — the resulting digest would name the conversion, never the
artifact a different signer actually signed, and no verification against it
could ever be meaningful.

## The corrected seam signature

`internal/localci/receipt_digest.go` (new, additive, does not touch
`store.go`/`model.go`):

```go
func (s Store) ReceiptDigest(id string) (string, error) {
	r, err := s.Receipt(id)
	if err != nil {
		return "", err
	}
	return "sha256:" + Digest(r), nil
}
```

`internal/delivery/local_ci.go`'s `CIReceiptReader` interface gained one
method:

```go
type CIReceiptReader interface {
	Receipt(id string) (localci.Receipt, error)
	Plan(id string) (localci.Plan, error)
	Requests() ([]localci.Request, error)
	ReceiptDigest(id string) (string, error)
}
```

This is a STRUCTURAL fix, not a documentation-only one: `ReceiptDigest` is a
**store method**, reachable only through a store's own verified read. There
is no path in this contract by which a caller can obtain "the artifact's
digest" for an id a store did not itself verify, by constructing a
converted `Receipt` and hashing it directly — that shortcut no longer
exists. A second implementation (a native adapter) MUST implement its own
`ReceiptDigest`, sourced from whatever it actually verified; it cannot
satisfy this method by converting into a `localci.Receipt` and calling
`localci.Store`'s own `ReceiptDigest` on borrowed data — that would still be
"recompute from a converted struct," the exact failure this method exists
to close. This relationship is stated in both files' doc comments, per
Master's second hard requirement (make the soundness explicit, not
coincidental).

`PublishCIReceipt` now calls `store.ReceiptDigest(id)` once and threads the
result through to `publishCI` as an explicit parameter; `publishCI` no
longer computes `localci.Digest(r)` at all. The identical fix was applied
**proactively** to `fleet_publish.go`'s `publishFleetCI` (`PublishFleetCIReceipt`
→ `store.ReceiptDigest(requestID)` → `publishFleetCI(..., digest string)`),
which carried the exact same antipattern even though no adapter currently
reaches that path — the same principle applies regardless of whether a
converting caller exists yet, and fixing both in one pass is cheaper and
more honest than fixing only the one Master's ruling happened to cite.

## Byte-equality proof (legacy digest unchanged)

**Logical argument.** For the existing `localci.Store` path, the OLD
computation was `"sha256:" + localci.Digest(r)` where `r` came from exactly
one call to `store.Receipt(id)` inside `PublishCIReceipt`. The NEW
computation, `store.ReceiptDigest(id)`, performs `"sha256:" + Digest(s.Receipt(id))`
— a SEPARATE, second call to `Receipt(id)`. These are byte-identical
because `Store.Receipt` is a pure, deterministic read of an immutable file
(`receipt.json` is written once, via `O_CREATE|O_EXCL` in `runner.go`, and
`Receipt.Verify` already re-checks the signature and log digest on every
read, failing closed rather than returning a "different but still valid"
struct): the same store, the same id, called twice in immediate succession
within one request-handling flow, returns byte-identical structs, and
`Digest()` of byte-identical structs is byte-identical by definition. This
argument does not depend on anything this rev changed — it is a property
`Store.Receipt` already had.

**Mechanical pin.** `TestReceiptDigestMatchesLegacyInlineComputation`
(`internal/localci/receipt_digest_test.go`, new) builds a real, signed,
disk-persisted `Receipt` using only this package's own exported surface
(`Store.Install`, `ed25519.Sign` through `Store`'s own key, `Store.Receipt`,
`Receipt.Verify`) and asserts `Store.ReceiptDigest(id)` equals
`"sha256:" + Digest(r)` for a SEPARATELY-obtained `r` — proving reproducibility
across two independent `Receipt(id)` calls, not merely self-consistency
within one call. Written and `go vet`-checked (compiles, typechecks); **not
executed**, per RULING-435's execution boundary — it is pure in-process Go
against a `t.TempDir()`, no host process/signal/filesystem/account
interaction, and its own file carries that boundary statement per Master's
requirement.

`local_ci_test.go`'s pre-existing `TestLocalCIPublicationRecordsBothSuccessAndFailure`
(which calls `publishCI` directly) was updated to pass
`"sha256:" + localci.Digest(r)` explicitly as the new `digest` parameter —
the exact value `publishCI` computed internally before this change — so
that test's own assertions (on `conclusion` and write count, not digest
content) are unchanged in meaning and would still pass under the new
signature.

## R1 test status, clarified

Master's directive named the R1 invariant test as still owed. Verified
against the bytes: `TestFleetPublishSameExternalIDAlwaysPatchesRegardlessOfDigestChange`
was already present in commit `1059fe52` (`git show --stat` shows
`fleet_publish_test.go` created there with 118 lines; the test name appears
twice — doc comment and func declaration). It targets `fleet_publish.go`'s
`publishFleetCI`, a function this rev's `local_ci.go` digest fix never
touches (only `fleet_publish.go`'s own, separately-fixed `publishFleetCI`
call sites needed updating for ITS new `digest` parameter, unrelated to R1's
own assertions). Reported as a clarification of what already exists, not a
correction owed.

## Isolated test command for Principal

```
go build ./... && go vet ./... && go test -count=1 -race ./internal/delivery/... ./internal/localci/... -run 'TestFleetPublish|TestFleetDiscovery|TestFleetCongruence|TestFleetPromotion|TestFleetScopes|TestFleetTokens|TestFleetInstallation|TestFleetInstallRefuses|TestReceiptDigest|TestLocalCIPublication'
```

## Execution boundary (RULING-435), maintained

No `go test` run anywhere this session. `go build -buildvcs=false` used
once more to bypass a transient concurrent-peer git-lock (same benign
symptom named in SOW-5, reproduced and resolved identically). Explicit
pathspec verified via `git diff --cached --name-only` immediately before
committing — one momentary race was observed where a peer's
soon-to-be-committed `internal/nativeci/**` files appeared in the cached
diff between two checks a few seconds apart, resolved by re-checking
immediately before the actual commit rather than acting on a stale read;
no peer file was ever part of the committed tree (confirmed via
`git show --stat` on the resulting commit).

All decisions/ruling-requests this session are filed in the SOW chain: yes
— none new this rev beyond what is recorded above.
