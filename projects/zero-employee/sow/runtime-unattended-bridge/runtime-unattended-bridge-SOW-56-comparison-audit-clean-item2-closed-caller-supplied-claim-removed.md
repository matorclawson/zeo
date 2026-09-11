---
sow: runtime-unattended-bridge
n: 56
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 55
resolved_by: "ruling: RULING-446"
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master: the replay-normalization bug this stream caught by reasoning had a twin found by an executed counterexample in another stream's own retirement wrapper -- an expected-before raw key set compared against an expected-after serializer shape that adds fields on save, the same class of defect (a comparison that includes fields one side cannot have). Instructed to check every comparison in this stream's own packages that spans a request and a persisted record, or a before and an after, for the same shape mismatch before it needed an executed counterexample too. Separately, cleared to proceed on item 2: wiring ActionDecision.OutcomeID into a real ReleaseAction call's ClaimedOutcomeID, closing the half-real integration and making MC5/MC7 consume real data."
binds: [operator-runtime-restoration]
done_when: "an independent CI run confirms release_outcome_test.go passing against 0ee4c9c; item 3 (a real CLI reader/RebindCaller for the reconciler) is taken next per the cleared order"
restaufwand: 2
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 12798300
last_head_work_repo: 0ee4c9cf1593018ef08710579f0658a4efd6eaed
ledger:
  - claim: comparison-audit-of-the-same-defect-class-complete-clean
    state: FINDING
    commit: self
    gate: "none -- a manual audit, reading every call site directly, not an executed check"
    check: "Enumerated every equalJSON call site in internal/meetings (the only package in this stream's own portfolio that uses this before/after replay-detection pattern; internal/outcomes uses a different byte-identity idempotency shape, audited separately below): 8 non-test sites total. Decide's own two sites (the bug Master named) are already fixed. AdmitInterpretation's one site normalizes AdmittedAt only -- checked MeetingInterpretation's full field list, every other field is caller-supplied content, none server-assigned after persist, safe. AuthorizeInvocation's one site normalizes AuthorizedAt only -- checked InvocationAuthorization's full field list, same result, safe. RecordInvocationReceipt's two sites and ReconcileInvocation's two sites compare InvocationReceipt/InvocationReconciliation with NO normalization at all -- checked whether either type carries a field mutated after initial write; grepped for every assignment to InvocationReceipt.Reconciled specifically, since it is read as a state-transition guard elsewhere (ReconcileInvocation refuses receipt.Reconciled), and found it is NEVER set to true anywhere in this codebase's own source -- it is caller-supplied on the original RecordInvocationReceipt call and never mutated by this package afterward, so a legitimate replay resupplies the same value it always did; no server-side addition exists for these two types. Spot-checked internal/organization's own writeWork byte-identity check (used by AdmitPacket, OpenSession, and others ReleaseAction depends on transitively): compares canonical(value) against the file's exact prior bytes, with no read-merge-then-compare step in between, so there is no seam for a server-added field to hide in. internal/outcomes' own idempotency (OpenOutcome, LinkRelease) was already audited and fixed in an earlier round (LinkRelease's own LinkedAt normalization, CI-63). No new defect of this class found this round."
  - claim: item2-releaseaction-claim-derived-from-decision-caller-supplied-field-removed
    state: SHIPPED
    commit: "zero-employee@0ee4c9cf1593018ef08710579f0658a4efd6eaed"
    gate: "gofmt -l, go vet, go build ./... across internal/meetings, internal/outcomes and the whole module, on this host; not executed, per the standing RULING-435 ban -- delivered as exact committed source for an independent rerun"
    check: "ReleaseActionRequest.ClaimedOutcomeID REMOVED, not deprecated -- a caller-suppliable claim was a second source of truth that could disagree with decision.OutcomeID, item 1's own output, and this design does not tolerate two sources of truth for the same fact. ReleaseAction now derives its own claim solely from the decision it already loads: a nil claim means Decide never admitted this action (Store.Outcomes unset at decide time, or the decision predates integration 1), and MC5/MC7 stay inert exactly as before; a real OutcomeID means both now consume genuine data end to end. The cross-scope defensive check (MC7's own scope guard) is now structurally UNREACHABLE via the normal flow, since Decide's own admission always matches the release's own scope by construction -- kept anyway as a defense against a tampered or corrupted on-disk decision record, and release_outcome_test.go proves it still fires by directly tampering a decision's OutcomeID, the only remaining way to reach it. Rewrote the whole test file around the new design: the fixture wires Store.Outcomes before Decide runs, so every decision carries the real fields production now produces; the cancellation test cancels the REAL outcome through the real producer (AdmitInterpretationClaim), not a synthetic replacement; a new test proves a decision that never touched outcomes at all still releases normally with no claim and no check at all (the honest default); the missing-dependency test now covers Store.Outcomes becoming unavailable BETWEEN Decide and ReleaseAction, the only shape that design can still produce. doc.go's own integration-2 paragraph closed in the same commit, per Master's own instruction that an integration becoming real should close its comment in the same commit that closes the gap."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** PROGRESS

# SOW-56 — The comparison audit came back clean; item 2 closed by removing the second source of truth

## 1. The twin-bug audit

Master's own replay bug and a wrapper stream's retirement bug shared one
shape: a comparison including a field one side structurally cannot carry.
Every `equalJSON` call site in `internal/meetings` (8, non-test) was read
directly against the full field list of the type it compares, checking
specifically for a server-assigned field with no normalization step before
the comparison. `Decide`'s two sites are already fixed. The other six —
`AdmitInterpretation`, `AuthorizeInvocation`, and the four in
`RecordInvocationReceipt`/`ReconcileInvocation` — carry no such field:
`InvocationReceipt.Reconciled` was checked specifically, since it reads as a
state-transition guard elsewhere, and is never set to `true` anywhere in
this codebase's own source, so a legitimate replay always resupplies the
same value. `internal/organization`'s own byte-identity check and
`internal/outcomes`' own idempotency (already fixed at `LinkRelease` in the
CI-63 round) were spot-checked too. No new defect of this class found.

## 2. Item 2, closed by removing the second source of truth rather than wiring around it

The obvious fix would have copied `decision.OutcomeID` into
`ReleaseActionRequest.ClaimedOutcomeID` at some call site and left the field
in place. Instead the field was removed: a caller-suppliable claim
competing with the decision's own authoritative claim is exactly the
two-sources-of-truth shape this whole design exists to close. `ReleaseAction`
now has exactly one place to learn what outcome it concerns — the decision
it already loads. The cross-scope defense that CI-63 added stays, now
provably reachable only through a tampered record, which the tests prove
directly rather than asserting.

## 3. Open, and not mine to clear

An independent CI run of the reworked `release_outcome_test.go`. Item 3
next, per the cleared order: a real CLI reader/`RebindCaller` for the
principal-rebind reconciler — a different, unrelated system.
