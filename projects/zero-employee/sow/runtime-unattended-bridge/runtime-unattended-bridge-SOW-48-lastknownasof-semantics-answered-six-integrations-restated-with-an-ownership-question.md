---
sow: runtime-unattended-bridge
n: 48
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 47
resolved_by: "ruling: RULING-446"
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "Master's review point: LastKnownRevision/LastKnownAsOf are populated from three different call sites and must mean the same quantity everywhere or the field is three fields sharing a name. Specifically asked whether LastKnownAsOf is the time the value was last TRUE or the time it was last VERIFIED, to be answered in the doc comment, with instruction to produce the weakest quantity all three paths can honestly agree on if they cannot agree on a strong one. Then instructed: restate the six open integrations, in this stream's own order, with the same discipline just applied to the doc-versus-implementation fix -- each one either wired with data traced end to end, or stated open in the words already used, since the consuming Master is building against this shape now and an unwired slot must stay visibly unwired."
binds: [operator-runtime-restoration]
done_when: "Master rules on the internal/meetings ownership question in section 3 below; until then integration 2 stays open by that gap specifically, not by this stream's inaction"
restaufwand: 6
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 365fa0bd
last_head_work_repo: 6cd37e2240566868e31cdefac0b84af6255d61a8
ledger:
  - claim: lastknownasof-semantics-answered-one-quantity-across-three-sites
    state: SHIPPED
    commit: "zero-employee@6cd37e2240566868e31cdefac0b84af6255d61a8"
    gate: "gofmt -l internal/outcomes/*.go, go vet ./internal/outcomes/..., go build ./... on this host; not executed, per the standing RULING-435 host-execution ban"
    check: "Answered directly, in types.go's own Head doc comment, the question as asked: LastKnownAsOf is NEITHER the time the value was last true NOR an unqualified 'last verified' -- it is the time this package LAST EXAMINED THE JOURNAL AND FOUND LastKnownRevision TO BE THE CHAIN'S APPARENT TIP. 'Last true' is rejected because it is unknowable from inside an unproven state (RECONSTRUCTING/AMBIGUOUS exist precisely because the current truth is not yet known; the very reconstruction this field narrates through is what would establish it). A single 'last verified' was rejected too, because the three call sites do not all verify the same way: RebuildHead's own walk (feeding the AMBIGUOUS branch) validates predecessor-consistency up to the point of a detected fork; LoadHead's own chainTip walk (feeding the never-yet-built branch) performs NO such validation, only a chain-position read. Per Master's own instruction to produce the weakest quantity all three can honestly share, the field is documented and used at chainTip's weaker guarantee everywhere -- an EXAMINATION timestamp, not a validation guarantee -- so two call sites that happen to have a stronger guarantee are not documented as promising more than the third, weakest one can back. Concretely: the never-yet-built and AMBIGUOUS branches both stamp the time of the walk that just ran in that same call (time.Now); the stale-cache branch stamps the PRIOR RebuildHead call's own RebuiltAt, because no journal read happens on that call and that prior timestamp IS the last time this package actually looked. Stated once in types.go, pointed to (not restated, to prevent the exact doc-versus-implementation drift Master caught the previous round) from all three store.go call sites. AdmitsNewWork/PermitsEffect remain unchanged and untouched by this fix, exactly as instructed -- the consumer's fail-closed ratification stands."
  - claim: six-integrations-restated-with-full-rigor-none-newly-wired-this-rev
    state: PROGRESS
    commit: self
    gate: "none -- an honest status restatement, not a new check"
    check: "None of the six moved from open to wired this revision -- this ledger entry exists so that fact is stated, not implied by omission. In this stream's own priority order: (1) A REAL INTERPRETATION-PASS CALLER for AdmitInterpretationClaim -- OPEN. Nothing in this codebase calls it. Concretely missing, not just abstractly missing: meetings.ActionCandidate (internal/meetings/types.go) carries no field naming a claimed prior OutcomeID or an ExpectedPredecessorRevisionID -- the interpreter has nowhere to WRITE the revises-vs-new judgement RULING-446 section 7 says only it can make, so a caller cannot be wired even schematically until that field exists somewhere in the interpretation output. (2) meetings.Store.ReleaseAction CALLING outcomes.Store.LinkRelease -- OPEN, AND BLOCKED ON AN OWNERSHIP QUESTION this stream is not authorized to resolve unilaterally; see section 3 below, filed as a genuine escalation, not restated boilerplate. (3) runtime-bridge-supervisor's OWN admission/effect-execution boundaries calling Head.AdmitsNewWork/PermitsEffect -- OPEN, and NOT this stream's to wire under RULING-446 section 7's own ownership split ('runtime-bridge-supervisor: authorization implementation and controlling contract') -- correctly staying open on another stream's side of the line, not on this stream's inaction. (4)-(6) the reconciler's own three (real CLI reader/RebindCaller over `zeo relay`, an independently-produced ReceiptSource, controller scheduling for ReconcileOnce) -- OPEN, unchanged, a different system (decider native-session rebinding) with no bearing on R446 section 7, restated here only for the complete six, not folded into the App-facing three above."
  - claim: internal-meetings-ownership-escalated-not-guessed
    state: RULING-REQUESTED
    commit: self
    gate: "none -- an escalation, not a check"
    check: "internal/meetings is not named among RULING-446 section 7's four owners (runtime-unattended-bridge, runtime-bridge-supervisor, runtime-principal-definition, the ZEO Application), yet it is the package that would need a new call site (inside ReleaseAction, cited at store.go's own gate around lines 414-455 per SOW-23's earlier citation) for integration 2 to close. This session's own paid lesson, twice, is the cost of touching a file this stream did not clearly own: internal/authorization/* (runtime-bridge-supervisor's, in progress in this same shared worktree) and src/zero_employee/relay.py's list_active() hunk (the seating owner's, explicitly named known-wrong) both had to be excluded from every commit by explicit pathspec rather than assumed safe to edit. Rather than repeat that pattern a third time by guessing internal/meetings is fair game because no one has said otherwise, this stream ESCALATES per its own standing doctrine (a missing prerequisite -- here, a clear grant -- is the textbook case, never a self-authorized skip): is internal/meetings this stream's to modify for the purpose of wiring ReleaseAction to LinkRelease, or does it belong to a stream not yet named in this session? Until answered, integration 2 stays open BY THIS GAP specifically, not by inaction."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# SOW-48 — LastKnownAsOf answered; six integrations restated; one ownership question raised

## 1. LastKnownAsOf, answered plainly

Neither "last true" nor an unqualified "last verified." It is the time this
package last **examined the journal** and found `LastKnownRevision` to be the
chain's apparent tip — documented and used at the **weakest** guarantee any of
the three population sites can honestly back (`chainTip`'s unvalidated
read), rather than letting the two sites with a stronger guarantee
(`RebuildHead`'s own validated walk) imply more than the third can support.
Stated once, in `types.go`; the three `store.go` sites point at it rather
than restate it, specifically so the doc-versus-implementation drift Master
caught last revision cannot recur here.

## 2. The six integrations, restated at full rigor, none newly wired

| # | Integration | Status |
|---|---|---|
| 1 | Real interpretation-pass caller for `AdmitInterpretationClaim` | **OPEN** — `meetings.ActionCandidate` has nowhere to carry the revises-vs-new claim yet |
| 2 | `ReleaseAction` → `LinkRelease` | **OPEN — blocked on an ownership question, §3** |
| 3 | Supervisor's admission/effect-execution boundaries → `Head.AdmitsNewWork`/`PermitsEffect` | **OPEN — not this stream's to wire** |
| 4 | Real CLI reader/`RebindCaller` (reconciler) | **OPEN** — different system |
| 5 | Independently-produced `ReceiptSource` (reconciler) | **OPEN** — different system |
| 6 | Controller scheduling for `ReconcileOnce` (reconciler) | **OPEN** — different system |

Nothing moved from open to wired this revision. That is stated as its own
ledger claim so it is a fact on the record, not an absence a reader has to
infer.

## 3. The ownership question, asked rather than guessed

Integration 2 needs a new call site inside `meetings.Store.ReleaseAction`.
`internal/meetings` is not one of `RULING-446` section 7's four named owners.
This session already paid twice for guessing a file was fair game when
another stream's work was sitting in it — `internal/authorization/*` and
`relay.py`'s `list_active()` hunk, both excluded from every commit by
explicit pathspec rather than assumed safe. Rather than repeat that pattern
here on a package this stream has never been told it owns, this is a genuine
ESCALATE: is `internal/meetings` this stream's to modify for this one call
site, or does it belong to a stream not yet named this session?

## 4. Open, and not mine to clear

Master's ruling on section 3. The App Master's own continued build against
this shape. The same items named in SOW-46/47 that this revision does not
newly close.
