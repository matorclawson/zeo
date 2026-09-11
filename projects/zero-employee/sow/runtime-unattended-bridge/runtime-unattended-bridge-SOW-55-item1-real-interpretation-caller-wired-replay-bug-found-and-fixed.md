---
sow: runtime-unattended-bridge
n: 55
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 54
resolved_by: "ruling: RULING-446"
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master cleared the proposed order (1 to 2 to 3) with item 4 held pending runtime-principal-definition's own ReceiptSource delivery, praised the comment sweep as closing a class of drift rather than an instance, and instructed to keep that discipline going forward: an integration that becomes real should close its comment in the same commit that closes the gap. This SOW is that discipline applied to item 1: a real interpretation caller into outcomes.AdmitInterpretationClaim."
binds: [operator-runtime-restoration]
done_when: "an independent CI run confirms decide_outcome_test.go passing; item 2 (ReleaseAction's own ClaimedOutcomeID producer) is taken next per the cleared order"
restaufwand: 3
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 8d890888
last_head_work_repo: 38a4e85df209e8a89c225f74230573907d33fef2
ledger:
  - claim: item1-real-interpretation-caller-wired
    state: SHIPPED
    commit: "zero-employee@38a4e85df209e8a89c225f74230573907d33fef2"
    gate: "gofmt -l, go vet, go build ./... across internal/meetings, internal/outcomes and the whole module, on this host; not executed, per the standing RULING-435 ban -- delivered as exact committed source for an independent rerun"
    check: "meetings.ActionCandidate gains ClaimedOutcomeID (*string) and ExpectedOutcomeRevisionID (string), the interpreter's own claim about cross-meeting outcome sameness -- carried on the candidate because only the interpreter, with transcript context across meetings, can judge it; this package never infers it. meetings.ActionDecision gains OutcomeID and OutcomeRevisionID, set by Decide itself. Decide now calls outcomes.AdmitInterpretationClaim for every CONFIRMED action when Store.Outcomes is set (nil-safe, same optional-dependency shape ReleaseAction's own Store.Outcomes already uses -- existing behavior for any Store without it is completely unaffected), using the candidate's own claim to open a new outcome or revise a named one. The revision's Summary and SourceSpans reuse the candidate's own already-grounded ProposedOutcome/SourceSpans directly, its Links name the real meeting/interpretation/action/decision, and its Provenance is HUMAN_ATTESTATION (an operator confirmation backed by a real authority receipt is still a human assertion, not a mechanically re-derived fact -- the exact distinction this package's own Provenance type exists to preserve, per the live registry incident it was built against). Deadline is deliberately left unset, named rather than approximated: DeadlineProposal is a free-form interpretation-time string with no parser or evidence trail, and inventing one risks a confidently wrong date the same design exists to prevent. REFUSED and CORRECTION_REQUESTED decisions never reach the admission call at all -- only a decision about to be persisted for the FIRST time as CONFIRMED does, since both of Decide's own existing replay checks return earlier for anything already on disk."
  - claim: replay-normalization-bug-found-while-writing-the-replay-test-and-fixed
    state: SHIPPED
    commit: "zero-employee@38a4e85df209e8a89c225f74230573907d33fef2"
    gate: "gofmt -l, go vet, go build ./... on this host; not executed -- found by reasoning through the test before it could run anywhere, not by an executed failure"
    check: "OutcomeID/OutcomeRevisionID are assigned SERVER-SIDE, after both of Decide's own replay-detection blocks -- a genuinely replayed request can never carry them (a caller cannot know an id minted on the call it is only now repeating), while the record already persisted from the first call does. Decide's own existing equalJSON comparison had a normalization step for DecidedAt (copy the existing record's own value across before comparing) but none for these two new fields, so a legitimate replay of any decision that had reached outcomes admission would see existing.OutcomeID populated and v.OutcomeID empty, fail the byte-identity check, and be refused as ErrConflict instead of recognized as the same decision -- a caller retrying a successful confirmation would have gotten a hard failure on the SECOND call. Fixed by adding the same normalization DecidedAt already used, in both of Decide's own replay-detection blocks (the decisionPath check and the by-action index check), before the equality comparison in each. New TestDecideReplayDoesNotDoubleAdmitOutcome proves the fixed behavior: an identical replay returns the SAME outcome fields as the first call and the outcomes store shows exactly one revision, not two."
  - claim: doc-closed-in-the-same-commit-per-masters-instruction-second-drift-caught-in-the-same-sweep
    state: SHIPPED
    commit: "zero-employee@38a4e85df209e8a89c225f74230573907d33fef2"
    gate: "none -- a documentation correction, verified by re-reading the corrected text against the shipped code"
    check: "doc.go's own integration-1 paragraph rewritten in the SAME commit that closed the gap, per Master's own instruction not to let the list go stale the moment it improves. Stated precisely, not rounded up: the OPENS-NEW path is fully live today (every confirmed action mints a real outcome); the REVISES path is admitted correctly and proven by decide_outcome_test.go but exercised by nothing real yet, since no interpretation-PRODUCING step in this codebase sets ClaimedOutcomeID -- that remaining gap belongs to whatever eventually produces MeetingInterpretation content, not to this package or to Decide, which only admits a claim, never infers one. Integration 2's own paragraph is explicitly marked unchanged by integration 1 closing, so the two cannot be conflated. The same sweep for this SOW's own review caught a SECOND, independent drift not part of item 1's own change: doc.go's ownership note for the reconciler's ReceiptSource still named runtime-bridge-supervisor after Master's own later message reassigned it to runtime-principal-definition (the interface sits over instance provisioning, a concept supervisor's domain does not have). Corrected in the same commit, with the reassignment's own reasoning preserved so a future reader understands why the note changed."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** PROGRESS

# SOW-55 — Item 1 closed: a real interpretation caller, a bug caught before it could ship, and the comment discipline carried forward

## 1. What item 1 actually closes, stated precisely

`meetings.Store.Decide` is now a genuine production caller of
`outcomes.AdmitInterpretationClaim` — not a test fixture. Every confirmed
action mints or revises a real, durably tracked outcome today. The
**opens-new path is fully live**; the **revises path is correctly admitted
but exercised by nothing real yet**, because no interpretation-producing
step in this codebase currently sets `ClaimedOutcomeID` on a candidate —
that gap belongs to whatever eventually produces `MeetingInterpretation`
content, not to this integration, which only admits a claim per RULING-446
section 7's own boundary.

## 2. A bug found before it could ship

Writing the replay test surfaced a real defect: `OutcomeID`/
`OutcomeRevisionID` are assigned after `Decide`'s own replay checks, so a
genuine replay's request never carries them while the persisted record
does — without normalizing them the way `DecidedAt` already was, every
legitimate replay of a decision that reached outcomes admission would have
been refused as a conflict on its second call. Fixed by extending the same
normalization pattern already in use. Caught by reasoning through the test
before any execution, the discipline this whole session has run on.

## 3. The comment discipline, carried forward and applied to a second drift

`doc.go`'s own integration-1 paragraph closed in the same commit as the
gap, worded so the default path's liveness cannot be misread as the revise
path being exercised. The same review pass caught an unrelated drift: the
`ReceiptSource` ownership note still named `runtime-bridge-supervisor`
after Master's own reassignment to `runtime-principal-definition` — fixed
in the same commit, with the reassignment's own reasoning preserved.

## 4. Open, and not mine to clear

An independent CI run of `decide_outcome_test.go`. Item 2 next, per the
cleared order: wiring `ActionDecision.OutcomeID` into a real
`meeting.action.release` call's own `ClaimedOutcomeID`. The remaining,
deeper gap named in section 1 — a real interpretation-producing step that
sets `ClaimedOutcomeID` — which is not one of this stream's four owned
integrations and is not assumed into scope here.
