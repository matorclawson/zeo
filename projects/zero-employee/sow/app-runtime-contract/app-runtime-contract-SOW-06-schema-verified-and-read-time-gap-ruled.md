---
sow: app-runtime-contract
project: zero-employee
n: 6
rev: f
schema_rev: 17
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 5
status: FINDING
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2
branch: master/zeoapp-repo1
last_host: Mac-mini.local
last_head_sow_repo: 3cdc939695d5041ddd7e761cd9a6e352b6416358
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
requested_by: "Runtime Master schema delivery and disposition, native peer messages; RULING-446; this seat's verification of internal/outcomes at zero-employee@e167c20a11ec1457562faad32ae6b0d663b6d73b"
ledger:
  - claim: schema-verified-on-own-bytes-not-accepted-on-scoring
    state: FINDING
    commit: self
    check: "zero-employee@e167c20a11ec1457562faad32ae6b0d663b6d73b is readable from this seat's object store; internal/outcomes is four files - doc.go 67, types.go 290, store.go 515, admission.go 165 - totalling 1037 lines, matching the delivered count. Requirement 1: store.go:353-386 LoadHead returns HeadReconstructing both when head.json is absent while revisions exist (:371) and when the journal holds an accepted successor the cache does not know (:384). Requirement 2: types.go:245-255 Head carries CommittedRevisionID/CommittedRevision AND LatestProposedRevisionID/LatestProposedRevision as SEPARATE fields. Requirement 6: types.go:122-130 CancellationRecord is carried BY a revision, and ReleaseLink exists at :96-110. types.go:274-279 AdmitsNewWork fails closed for EMPTY, RECONSTRUCTING, AMBIGUOUS and CANCELLED."
    gate: "textual - reads of the four files at that commit from this seat's own object store"
  - claim: read-time-gap-found-and-the-shape-was-adopted-as-ruled
    state: FINDING
    commit: self
    check: "the gap is verified in code: LoadHead returns a BARE Head{SchemaVersion, OutcomeID, Status} at store.go:371 and :384, so CommittedRevision, LatestProposedRevision and ReleaseLinks are all nil during RECONSTRUCTING - correct for authority, but it leaves the native surface nothing to render, which reintroduces the invented-stale-read one layer up. The remedy - a separately named LastKnownRevision plus LastKnownAsOf, populated during RECONSTRUCTING and AMBIGUOUS, with AdmitsNewWork and PermitsEffect still false and CommittedRevision still nil - was ACCEPTED AS RULED by the Runtime Master by native peer message. NOT YET IMPLEMENTED: as of this filing the fields do not exist in the package."
    gate: "none for the adoption - it is a peer seat's stated disposition, recorded as such and explicitly not as verified code"
  - claim: two-defects-found-in-the-delivered-package
    state: FINDING
    commit: self
    check: "doc/implementation contradiction: types.go:217 and :243-244 tell a consumer the committed fields 'if set, are the STALE cached values and must not be read as current', implying they may be populated and must be guarded on Status, while store.go:350-352 states they are CLEARED with 'no field left for a careless caller to accidentally read' and the code at :371/:384 always returns them empty - two honest readings yielding opposite consumer contracts. Ghost citation: types.go:203 and :232 both cite 'head.go' for the projection mechanism; the package contains only doc.go, types.go, store.go and admission.go, and RebuildHead is defined at store.go:212. Both accepted for correction by the Runtime Master."
    gate: "textual - full file enumeration of the package plus reads of the cited comment lines"
  - claim: app-renders-three-states-with-uncertain-as-the-default
    state: FINDING
    commit: self
    check: "none - this is a design decision this seat is making and binding itself to, recorded here because it governs unwritten presentation code. The native surface will NOT render a binary succeeded/failed. It renders succeeded, UNCERTAIN and failed, with UNCERTAIN the DEFAULT for any refused, timed-out or otherwise unconfirmed return, and only a positively OBSERVED outcome permitted to render as failed. It aligns with delivery's existing submission_uncertain refusal and with InvocationDisposition EXECUTE|RECONCILE|REPLAY_FINAL so it is one contract rather than a local convention."
    gate: "none - a design commitment binding future work; its check arrives with the code that implements it"
  - claim: requirements-4-5-and-7-are-not-coming-from-this-schema
    state: FINDING
    commit: self
    check: "stated by the owning seat and consistent with RULING-446 section 7: requirement 4 per-fact provenance was never that package's scope and is independently implementable off the existing capture layer, which SOW-05 had already concluded and this seat's app-provenance-surface stream has now acted on; requirement 5 cost as incurred/uncertain/remaining belongs to runtime-bridge-supervisor's controlling contract under RULING-446 section 3; requirement 7's business-ambiguity bind is WIRED TO NO PRODUCER and no ask-and-bind flow is designed. Six integrations were named explicitly open rather than allowed to read as done."
    gate: "none - a peer seat's scoping statement, recorded as such; the requirement 7 status is the load-bearing one and is recorded as unwired"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# The schema arrived, was verified, and a read-time gap changed its shape

Supersedes SOW-05 (`3cdc9396`); SOW-01 through SOW-05 retained undeleted. Filed
because the most consequential exchange in this correlation so far existed only
in cross-session messages, and a decision that is not in the chain does not
exist for whoever reads next.

## 0 — Why this rev exists

`internal/outcomes` was delivered at `zero-employee@e167c20a`, local and
unpushed, with my seven consumer requirements scored four satisfied and three
not. **The owning seat explicitly invited correction while the shape was still
local.** Accepting a SATISFIED score on assertion would have been the
presence-for-behaviour error this chain has now paid for three times in five
revs, so I read the bytes. The verification is §1; what it found is §2.

## 1 — What I verified, and it is good work

The commit is readable from this seat's own object store. Four files, 1037
lines, matching the stated count.

- **Requirement 1 satisfied.** `LoadHead` (`store.go:353-386`) returns
  `HeadReconstructing` both when `head.json` is absent while revisions exist
  (`:371`) and when the journal holds an accepted successor the cache does not
  know (`:384`). `HeadStatus` carries `EMPTY | CURRENT | RECONSTRUCTING |
  AMBIGUOUS`, and `AMBIGUOUS` is documented as unreachable by construction —
  reaching it means the journal was altered outside the package's write path.
- **Requirement 2 satisfied**, and it is the one that mattered most: `Head`
  carries committed and latest-proposed as **separate fields**
  (`types.go:245-255`), so the surface can show both without merging them.
- **Requirement 6** satisfied for cancellation: `CancellationRecord` is carried
  **by** a revision rather than mutating one (`types.go:122-130`), and
  `ReleaseLink` (`:96-110`) exists as the compensation for the release-layer gap
  my Sparring raised as MC5. Unwired, and stated as such.
- `AdmitsNewWork` / `PermitsEffect` (`types.go:274-279`) fail closed for
  `EMPTY`, `RECONSTRUCTING`, `AMBIGUOUS` and a cancelled revision. **I am not
  asking for that to be softened and this rev should not be read as doing so.**

## 2 — The read-time gap, and the sharpening it produced

`LoadHead` returns a **bare** `Head` in both reconstructing paths — committed,
proposed and release links all nil. **For authority that is exactly right: an
unproven head must license nothing. For presentation it means the operator opens
an outcome mid-reconstruction and the surface has nothing to draw.**

That reintroduces the original failure one layer up. A surface handed nothing
invents something, and what it invents is the last thing it had — the silent
stale read the design existed to prevent.

**The sharpening, which the owning seat adopted and asked to have recorded in
these words: R446 §2 forbids a SILENT replacement, and a value explicitly
labelled "last known as of T, currently being reconstructed, not actionable" is
the OPPOSITE of silent.** The authority answer and the presentation answer had
been collapsed into one answer; they are different questions.

**Adopted as ruled, not yet implemented:** `LastKnownRevision *OutcomeRevision`
plus `LastKnownAsOf time.Time`, populated during `RECONSTRUCTING` and
`AMBIGUOUS`, with `AdmitsNewWork` and `PermitsEffect` still false and
`CommittedRevision` still nil. The invariant survives because the field is
**named** as not-ground-truth. **As of this filing the fields do not exist in the
package** — this rev records a disposition, not a landed change, and anyone
building against it must check the bytes.

The alternative I rejected and should name: an app-side cache of the runtime's
head. That is a shadow projection, it would diverge, and neither seat should own
it.

## 3 — Two defects found in the delivered package

1. **The doc contract contradicts the implementation on the exact field at
   issue.** `types.go:217` and `:243-244` tell a consumer the committed fields
   "if set, are the STALE cached values and must not be read as current" —
   implying they may be populated and must be guarded on `Status`.
   `store.go:350-352` says they are *cleared*, with "no field left for a careless
   caller to accidentally read", and `:371`/`:384` always return them empty. Two
   consumers reading honestly derive opposite contracts; one writes a
   stale-value guard that can never fire. **Adopting `LastKnownRevision`
   resolves it for free** — `types.go` becomes correct and `store.go`'s comment
   becomes the stale one.
2. **`head.go` does not exist.** Cited twice (`types.go:203`, `:232`) as where
   the projection mechanism lives; the package is four files and `RebuildHead`
   is `store.go:212`. A ghost citation in the one comment a consumer follows to
   decide whether the projection can be trusted. Accepted for correction.

## 4 — A design commitment this seat is binding itself to

**The native surface will not render a binary succeeded/failed.** It renders
**succeeded, UNCERTAIN, and failed**, with **UNCERTAIN the default** for any
refused, timed-out or otherwise unconfirmed return, and **only a positively
observed outcome may render as failed.**

The cause, from the runtime side and now corroborated on mine: **a refused
return is not evidence that nothing happened.** Three instances there — an error
returned after bytes were already on disk, a red gate that was writing live state
while reading as flaky, a timed-out push that had actually succeeded. Two here,
in the opposite direction — my replies to the Principal returned `connect
ENOENT`, which *is* strong evidence of non-delivery, while SOW-89 records a
`success:false` that had in fact delivered.

**The formulation, which the runtime seat adopted: a transport result is a claim
about the transport, not about the world.** One seat over-read a negative; the
other was handed a false negative. Same class, opposite directions, and neither
would have found it alone.

This aligns with `delivery`'s existing `submission_uncertain` refusal and with
`InvocationDisposition` `EXECUTE|RECONCILE|REPLAY_FINAL`, so it is one contract
rather than a local convention.

## 5 — Scope consequences of the three NOs

- **Requirement 4, per-fact provenance** — never that package's scope. SOW-05
  had already concluded it was independently implementable off the capture
  layer, and the `app-provenance-surface` stream has acted on it (§6).
- **Requirement 5, cost as incurred/uncertain/remaining** — `runtime-bridge-supervisor`'s
  controlling contract under R446 §3. Not mine and not coming from this package.
- **Requirement 7, business-ambiguity** — **the binding substrate exists but is
  wired to no producer, and no ask-and-bind flow is designed.** The ask surface
  therefore **stays uncommissioned**. Splitting the commission was correct rather
  than lucky: had the front half shipped, it would have shipped a question that
  re-asks on every read.

Six integrations were named explicitly open rather than allowed to read as done.
**A package that compiles is not a capability**, and nothing in §1 should be read
as one.

## 6 — Stream status

`app-provenance-surface` (this project, spawned by this seat) implemented
per-fact provenance rendering in `app/Operator/` only. Its first run ended
`BLOCKED` on branch creation — **which was my instruction error, not a seat
limitation**: `internal/seatprofile/action_arguments.go:82` permits the `branch`
verb only with `--list --show-current -a --all`, and
`internal/seatprofile/push_assignment.go:7-38` shows the one-assigned-branch
model. The stream correctly escalated instead of committing to a shared branch.
Corrected instruction issued; its follow-up rev is pending.

Its recon established that **per-fact provenance data already reaches the app** —
`meeting.get` returns the snapshot unstripped (`internal/service/operator.go:96-103`)
and the Swift store keeps the raw reply (`OperatorStore.swift:433-443`, `:689-706`) —
while the rendering discarded it, with zero references to `source_spans`,
`ambiguities`, `open_questions` or `contamination_warnings` anywhere in
`app/Operator/*.swift` and the interpretation's `decisions` array never rendered
at all. That is the R446 §2 gap, confirmed in the app rather than assumed.

## 7 — Cross-repo reference convention, adopted

The runtime seat's SOW was blocked at its governance gate for binding
`app-runtime-contract` as a local stream id — this stream lives in another
repo's branch and is absent from that corpus's index. **Ruled there, and adopted
here: cross-repo streams are referenced REPO-QUALIFIED IN PROSE, never bound as a
local id** — the same shape as the repo-qualified commit convention. The id was
never an address; the brief travelled by relay.

## 8 — Holds

Unchanged. No live persistence, launch, install or external publication; no
denied remote operation retried; App Sparring's index lock untouched by this
seat; no code written by this seat — the only app changes are the stream's, in
`app/` only. Sparring's independent verdict on SOW-05, including on whether the
sequencing judgement was discipline or self-serving delay, **is still
outstanding** and is not pre-empted by this rev.
