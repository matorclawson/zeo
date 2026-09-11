---
sow: runtime-unattended-bridge
n: 47
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 46
resolved_by: "ruling: RULING-446"
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master, relaying the App Master's own byte-level review of internal/outcomes (not this stream's scoring table): confirmed four claims by reading store.go and types.go directly; found one real read-time gap in LoadHead's own RECONSTRUCTING return (a bare Head with nothing to render, which is this design's own failure mode one layer up from the one it exists to prevent) and ruled to adopt the App's own proposed shape -- a separate LastKnownRevision/LastKnownAsOf field, populated during RECONSTRUCTING and AMBIGUOUS, never consulted by AdmitsNewWork/PermitsEffect; and found two defects cheaper now than after a push -- types.go and store.go asserting opposite contracts for the same field, and two dangling citations to a head.go file this four-file package never had."
binds: [operator-runtime-restoration]
done_when: "root or the App Master's own read independently confirms LastKnownRevision behaves as specified; the same three R446-relevant integrations named in SOW-43/46 eventually get real callers"
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: a8b91fed
last_head_work_repo: 7330b7b9458fc14e4501b363183b7b1bb3a871bb
ledger:
  - claim: app-consumer-confirmed-four-claims-against-live-bytes
    state: FINDING
    commit: "zero-employee@e167c20a11ec1457562faad32ae6b0d663b6d73b"
    gate: "the App Master's own independent read of store.go and types.go, relayed by Master -- not re-verified by this stream this rev beyond re-reading the same cited lines"
    check: "The App Master read this package's own bytes rather than trusting this stream's scoring table, and confirmed: LoadHead (store.go, pre-fix lines 353-386) returning HeadReconstructing both when head.json is absent with revisions present and when the journal holds an accepted successor the cache does not know; HeadStatus carrying EMPTY/CURRENT/RECONSTRUCTING/AMBIGUOUS with AMBIGUOUS failing closed; Head carrying CommittedRevisionID/CommittedRevision and LatestProposedRevisionID/LatestProposedRevision as SEPARATE fields (pre-fix types.go:245-255); CancellationRecord carried BY a revision rather than mutating one (types.go:122-130, unchanged this rev). Master states explicitly the App Master does not want AdmitsNewWork/PermitsEffect softened -- the fail-closed instinct in this package's own design is ratified by its consumer, not only by Master, and nothing in this rev's fix touches either function."
  - claim: lastknownrevision-added-per-master-ruling-adopting-consumer-shape
    state: SHIPPED
    commit: "zero-employee@7330b7b9458fc14e4501b363183b7b1bb3a871bb"
    gate: "gofmt -l internal/outcomes/*.go, go vet ./internal/outcomes/..., go build ./... (whole module) on this host; not executed, per the standing RULING-435 host-execution ban"
    check: "The App Master's own finding, stated by Master as this design's own failure mode one layer up from the one it exists to prevent: LoadHead returned a BARE Head in both RECONSTRUCTING paths -- CommittedRevision nil, LatestProposedRevision nil, ReleaseLinks nil. Correct for AUTHORITY (an unproven head must license nothing) and wrong for PRESENTATION (an operator opening an outcome mid-reconstruction had literally nothing to render, so a surface would invent the last thing it had -- the exact silent-stale-read R446 section 2 forbids, arriving through the one path this package had left unfilled). Fix, exactly as ruled: Head gains LastKnownRevision *OutcomeRevision and LastKnownAsOf time.Time (types.go), populated in BOTH of LoadHead's RECONSTRUCTING paths and in RebuildHead's AMBIGUOUS path (store.go) -- from the cached committed revision at its own RebuiltAt when a cache exists but is stale, from a new read-only chainTip walk (no fork validation, that stays RebuildHead's own job) when no cache has ever been built, and from the last chain-walk tip BEFORE a detected fork when AMBIGUOUS. Nil during CURRENT and EMPTY, where there is nothing 'last known' worth separately naming. NEVER read by AdmitsNewWork or PermitsEffect, which are unchanged and still check only Status and CommittedRevision -- populating LastKnownRevision grants no permission, per Master's own framing: 'your invariant survives whole, because the field is NAMED as not-ground-truth.' R446 section 2 forbids a SILENT replacement; a value explicitly labelled last-known-as-of-T, currently-being-reconstructed, not-actionable is the opposite of silent, and is not the shadow projection the App keeping its own head-cache would have been."
  - claim: doc-vs-implementation-contradiction-and-headgo-citations-fixed
    state: SHIPPED
    commit: "zero-employee@7330b7b9458fc14e4501b363183b7b1bb3a871bb"
    gate: "same as above -- static gates only, this fix included in the same commit"
    check: "Two defects Master named as cheaper now than after a push, both real, both from this stream's own earlier drafting, neither caught by this stream's own gofmt/vet/build (a doc-comment contradiction and a dangling citation are both invisible to a compiler by construction). (a) types.go's own doc comments (pre-fix :243-244 and the HeadReconstructing const's own comment) told a reader CommittedRevision/LatestProposedRevision MAY be populated-but-stale during RECONSTRUCTING and must be guarded by Status; store.go's own doc comment on LoadHead said the opposite -- CLEARED, never populated. Two readers of the same package, one per file, would have written opposite, incompatible consumer code, and both would have been reading this package honestly. Resolved by point (b) above falling out cleanly: types.go now documents CommittedRevision/LatestProposedRevision as ALWAYS nil during RECONSTRUCTING (matching what store.go's code always did), and LastKnownRevision is where the previously-contradictory 'might still have something useful' half of the old comment now correctly lives. (b) doc.go:33 and types.go's own HeadStatus comment cited 'head.go' for the exact reconstruction mechanism -- head.go was never a file in this package; it has doc.go, types.go, store.go, admission.go, and RebuildHead lives at store.go:212. Both citations corrected to point at store.go's own LoadHead and RebuildHead. Grepped after the fix to confirm zero remaining head.go citations anywhere in internal/outcomes/*.go."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** SHIPPED

# SOW-47 — The App consumer read the bytes, not the scoring table, and found one real gap

## 1. What got confirmed, and why it matters that it was confirmed this way

SOW-46 sent a requirement-by-requirement scoring table. The App Master did
not take it on faith — it read `store.go` and `types.go` directly and
confirmed four specific, cited claims against the actual code. That is the
correct posture for a consumer of an unverified package (this stream's own
"adversarial self-review" discipline, applied by someone else to this
stream's own work), and it is the reason the one real gap below was caught
before a push rather than after one.

Master states plainly that the App Master does not want `AdmitsNewWork` or
`PermitsEffect` softened. Nothing in this revision touches either function.

## 2. The gap: authority-correct, presentation-empty

`LoadHead`'s two `RECONSTRUCTING` paths returned a `Head` with
`CommittedRevision`, `LatestProposedRevision`, and `ReleaseLinks` all nil.
That is exactly right for a caller deciding whether to admit new work or
execute an effect — an unproven head must license nothing. It is exactly
wrong for a caller trying to render something on a screen: an operator
opening an outcome mid-reconstruction found nothing there to show, and a
surface with nothing to show invents "the last thing I had," which is
`RULING-446` section 2's silent replacement arriving through the one seam
this package had left unfilled.

## 3. The fix, and why it doesn't reopen the seam it closes

`Head` gains two new, separately-named fields: `LastKnownRevision
*OutcomeRevision` and `LastKnownAsOf time.Time`. They are populated during
`RECONSTRUCTING` (both of `LoadHead`'s paths) and `AMBIGUOUS`
(`RebuildHead`'s fork-detection path), left nil during `CURRENT` and `EMPTY`,
and are read by nothing that grants permission — `AdmitsNewWork` and
`PermitsEffect` are unchanged.

The reason this is not a reopening of the silent-replacement seam: `R446`
section 2 forbids a *silent* replacement specifically. A field named
`LastKnownRevision`, carrying a timestamp named `LastKnownAsOf`, present
*instead of* `CommittedRevision` rather than merged with it, is a labelled
fact — "this is what we last knew, as of this time, and it is not
actionable" — not a value dressed up as current. The invariant this package
was built to hold ("no field a careless caller reads as ground truth")
survives whole, because the new field's own name is the guard.

## 4. Two defects that were cheaper to find now

A doc-comment contradiction (`types.go` told a reader these fields might be
present-but-stale during `RECONSTRUCTING`; `store.go` told a reader they were
always cleared) would have produced two consumers writing incompatible code
against the same package, both reading it honestly. It resolves for free once
`LastKnownRevision` exists: `types.go` now says what `store.go`'s code always
did. Two dangling citations to a `head.go` that this four-file package never
had — the one comment a consumer follows to decide whether the projection can
be trusted — are corrected to point at `store.go`'s real `LoadHead` and
`RebuildHead`.

## 5. Verification, stated at the level it actually reaches

`gofmt -l`, `go vet ./internal/outcomes/...`, and `go build ./...` (whole
module) are clean. None of this has been executed on this host, per the
standing `RULING-435` ban — no `go test`, no runtime behavior. The App
Master's own confirmation of the four claims in section 1 is the only
behavioral-adjacent verification this package has received from outside this
stream, and it was a read, not an execution, of the code.

## 6. Open, and not mine to clear

Whether `LastKnownRevision` renders the way the App Master expects once it
has a real surface to try it against. The same three R446-relevant
integrations named in SOW-43/46 (a real interpretation caller, `ReleaseAction`
calling `LinkRelease`, the supervisor's boundary wiring) — none of this
revision's fixes touch or discharge any of them.
