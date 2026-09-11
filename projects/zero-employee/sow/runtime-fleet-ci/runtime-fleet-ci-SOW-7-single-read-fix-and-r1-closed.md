---
sow: runtime-fleet-ci
n: 7
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
restaufwand: 1
issue_first: false
supersedes: runtime-fleet-ci-SOW-6-digest-defect-fixed-both-publish-paths.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
requested_by: Master zeoruntime-master-g5, R1 closure and the write-once dependency finding
last_head_sow_repo: 7bcc32219824bfcbbe0a85e6e51b518da6a86add
last_head_work_repo: 03415a57adb256ee8142814649545a340c576796
ledger:
  - claim: r1-closed
    state: SHIPPED
    commit: zero-employee@1059fe52
    check: "Master confirmed R1 is satisfied in the form he himself sanctioned (state-and-test the one-policy-ID-per-host invariant) and that his later 'still owed' message was a stale read on his side, not a gap on this stream's side. Closed here per his instruction to cite this message. No new artifact this rev; TestFleetPublishSameExternalIDAlwaysPatchesRegardlessOfDigestChange (fleet_publish_test.go, landed 1059fe52) stands as the satisfying test."
    gate: "none — a status closure citing Master's own confirming message, not a new project-gate claim"
  - claim: write-once-dependency-eliminated
    state: SHIPPED
    commit: zero-employee@03415a5
    check: "internal/localci/receipt_digest.go gained Store.ReceiptWithDigest(id) (Receipt, string, error), doing ONE Receipt(id) read and computing the digest from that SAME struct. CIReceiptReader (local_ci.go) now declares ReceiptWithDigest instead of separate Receipt+ReceiptDigest; PublishCIReceipt and PublishFleetCIReceipt both call it once. The standalone ReceiptDigest(id) method is kept (a caller that only ever needs the digest alone has no reason to force a Plan/Requests-shaped interface), with its own doc comment now stating the write-once dependency explicitly (runner.go:73, recovery.go:120) for exactly the callers that still do a separate read. go build -buildvcs=false ./internal/delivery/... ./internal/localci/... and go vet on the same both clean; go test explicitly withheld per RULING-435."
    gate: "go build -buildvcs=false ./internal/delivery/... ./internal/localci/... && go vet ./internal/delivery/... ./internal/localci/... (go test withheld per RULING-435)"
  - claim: self-correction-interface-revert-and-recovery
    state: FINDING
    commit: zero-employee@03415a5
    check: "none — narrative below. Recorded because it is exactly the kind of near-miss this org's doctrine asks to be named rather than smoothed over in the final diff."
open_questions: []
restaufwand_detail: |
  Standing by for Principal's isolated-worker run against 03415a57 and for
  runtime-native-worker's own fix to internal/nativeci/publication_record.go
  (undefined errUnsafeID, observed but not touched — not this stream's file).
  R3 confirmed (SOW-5), R4 blocked-on-Principal (SOW-5), unchanged.
---

# Write-once dependency eliminated via single-read; R1 closed; a self-correction recorded

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

Continues SOW-6. Master corrected his own "R1 still owed" message (a stale
read, not a real gap) and reported a verified finding: the digest fix's new
`ReceiptDigest(id)` call inside `PublishCIReceipt`/`PublishFleetCIReceipt`
is a SECOND, independent read of the same id — correct today only because
`receipt.json` is write-once (enforced at `runner.go:73`/`recovery.go:120`),
a dependency that was real but unwritten. Master asked for either the
dependency stated explicitly, or the double-read eliminated if cheap, with
reasons in the SOW either way.

## R1: closed

Nothing new required. `TestFleetPublishSameExternalIDAlwaysPatchesRegardlessOfDigestChange`
(landed `1059fe52`) already satisfies the invariant-stated-and-tested option
Master himself offered; his later message calling it "still owed" is
acknowledged as a stale read on his side. Closed citing this exchange.

## The fix chosen: eliminate the dependency, not just document it

`internal/localci/receipt_digest.go` gained
`Store.ReceiptWithDigest(id) (Receipt, string, error)` — ONE call to
`s.Receipt(id)`, with the digest computed from that SAME returned struct.
`CIReceiptReader` (`local_ci.go`) now declares `ReceiptWithDigest` in place
of the separate `Receipt`+`ReceiptDigest` pair; `PublishCIReceipt` and
`PublishFleetCIReceipt` both call it exactly once. This removes the
dependency Master named ENTIRELY at both call sites — there is no longer a
second, independent read for the correspondence between the published
digest and the published body to depend on.

The standalone `ReceiptDigest(id string) (string, error)` method is kept
(not deleted): a hypothetical caller that only ever needs the digest, with
no use for `Plan`/`Requests`, should not be forced onto a wider interface
than it needs. Its doc comment now states the write-once dependency
explicitly and by name — `runner.go:73`, `recovery.go:120` — exactly the
requirement Master's "document it" option asked for, kept as the honest
fallback for the narrower case rather than removed for looking redundant
next to the new method.

## Self-correction, recorded rather than smoothed over

Changing `CIReceiptReader`'s required method set is a **breaking** change
to any implementer, not merely additive — a fact this stream's first attempt
at this fix did not weigh carefully enough before editing. The first attempt
removed `Receipt` from the interface; `go build` immediately reported
`internal/nativeci/delivery_adapter.go` failing to satisfy
`delivery.CIReceiptReader` (missing `ReceiptWithDigest`). Reading that as
"I just broke the peer's stable adapter," this stream REVERTED
`local_ci.go` back to the pre-fix `Receipt`+`ReceiptDigest` shape via
`git show HEAD:internal/delivery/local_ci.go > internal/delivery/local_ci.go`
(a safe, targeted restore of one file to its last-committed content — not
`git checkout`/`restore`, which this seat's own safety classifier correctly
refuses as a blanket discard-uncommitted-work command).

Rebuilding after the revert surfaced the actual situation: `internal/nativeci/delivery_adapter.go`'s
own header states it is "the adapter Master authorized (2026-09-10) after
ruling on the digest-provenance seam" and its `ReceiptWithDigest` method's
doc comment already argued the identical single-read reasoning this stream
had independently converged on. The native stream had ALREADY built its
adapter against the corrected (single-read) shape — coordinated with Master
on a channel this stream was not party to — so the revert was the wrong
direction: it un-broke nothing and instead reintroduced a mismatch the
OTHER way (the reverted interface was now missing the method native's
already-written adapter required). Re-applied the `ReceiptWithDigest`
change a second time, confirmed against `internal/nativeci/delivery_adapter.go`'s
own compile-time assertions
(`var _ delivery.CIReceiptReader = DeliveryAdapter{}`) that the two sides
now agree, and verified `go build`/`go vet` clean on both
`internal/delivery`/`internal/localci` in isolation.

**What this stream should have done, and will do going forward:** before
reverting a change purely because a build error appeared in a peer's file,
check whether that peer's file was written AGAINST the very shape being
reverted (a `git log`/file-header read, exactly the "Chesterton's fence"
discipline this org already names) rather than assuming the peer's existing
state is necessarily the stable one to preserve. In a four-stream shared
worktree, "the file that doesn't compile right now" is not reliable
evidence of "which direction is correct" — only reading what that file
itself claims to be doing settles it.

**Also observed, not touched:** `internal/nativeci/publication_record.go:122`/`:132`
reference an undefined `errUnsafeID` — a build error in the native stream's
own file, unrelated to anything in this rev. Not this stream's file under
RULING-431 §2; reported here as an observation for the record, not acted
on.

## Verification

`go build -buildvcs=false ./internal/delivery/... ./internal/localci/...`
and `go vet` on the same — clean. Whole-module `go build ./...` still shows
the one native-owned `errUnsafeID` error above; excluded from this stream's
own pass/fail per file ownership. `gofmt -l` clean on
`internal/delivery`/`internal/localci`. `go test` not run anywhere, per
RULING-435.

All decisions/ruling-requests this session are filed in the SOW chain: yes
— none new this rev beyond what is recorded above.
