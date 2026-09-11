---
sow: runtime-bridge-supervisor
rev: aq
n: 43
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: a2e6458a
resume_cost: 0
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 42
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826): CI-54 recovered and independently verified against pin 3e70d4133805bc01d909f9b11f4c18ae0ba03039, the true valid baseline delivered, including legitimate narrowing, passed. CI-55 running now against current head 22b62bd with root's v4 harness adapting only the AuthorityDeps parameter and versioned names. Current-head acceptance still pending -- 3e70d413 is evidence at its own pin, not acceptance of 22b62bd. Invited this stream's own judgement on whether q34 (ResolveOrganizationBinding wiring) can land without stacking ahead of CI-55, or whether to say so and keep holding."
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: ba55c54c
last_head_work_repo: 22b62bd
open_questions:
  - id: q34-authentication-overclaim-audited-and-removed
    status: RESOLVED
    text: "Judged this rev: implementing q34's wiring NOW would stack a fifth significant shape change onto the core EffectAuthorization/AuthorityDeps types in one session, before CI-55 has returned on the fourth (22b62bd, the invariant-4 fix). Same reasoning Master validated for q37 applies, more strongly: q34's wiring is a STRUCT-SHAPE change (new EffectAuthorization fields), not a parameter reorder, so its blast radius on digest computation, Validate(), and every test fixture is larger than q37's proposed collapse. Deferred for CODE; a concrete design sketch is recorded below in section 1 (no .go file touched this rev) so the required work makes real progress without stacking. Implementation follows once CI-55 confirms 22b62bd."
  - id: q37-expected-record-id-collapse-deferred
    status: OPEN
    text: "Unchanged from SOW-41/42. Master: CI-55 will shortly make this either moot or actionable. No action this rev."
  - id: q33-production-issuer-for-operator-device-event-undecided
    status: OPEN
    text: "Unchanged. Ruled; sequencing is Master's; this stream does not start the producer."
ledger:
  - claim: ci54-true-valid-baseline-passed-at-its-own-pin
    state: FINDING
    commit: "none -- root's own CI run, recovered and independently verified by Master, not a landing this stream produced"
    check: "none -- Master's own citation (log 12869, SHA256 ffa0c0c3c293c71c7774f4228c21160f03fdb25b1b477f62114b3e2c6a553419, pin 3e70d4133805bc01d909f9b11f4c18ae0ba03039) is the record. This stream cannot independently re-verify a remote CI artifact or a pushed ref by the same RULING-007 mechanism recorded in SOW-40 -- accepted on Master's authority as the party for whom that read is real, not re-derived here. Explicitly NOT read forward onto 22b62bd, per Master's own instruction and the Principal's own ruling that a historical check is evidence at its pin, never acceptance of a newer head."
  - claim: q34-wiring-design-sketch-no-code-touched
    state: DESIGN-MEMO
    commit: "none -- prose only, this SOW, no .go file in work_repo touched this rev"
    check: "none -- a design sketch, not a runnable claim. See section 1 below."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# runtime-bridge-supervisor SOW-43 — CI-54 passed at its pin, CI-55 pending, q34 judged to stack

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 43`, supersedes `n: 42`.
No `.go` file touched this rev. CI-54's result recorded faithfully at its own pin; q34
judged and deferred for code with a concrete design sketch recorded instead of silence.

## 1 — q34 design sketch: how `ResolveOrganizationBinding` would actually wire in

Recorded so "required work" makes real progress this rev without stacking a fifth
struct-shape change onto an unconfirmed head. Not implemented; a sketch for the
implementation that follows once CI-55 returns.

**The gap today:** `ClaimantRuntimeID` is an opaque, caller-chosen string with no
verification against anything real (the `authentication overclaim` audit, SOW-37,
established this honestly rather than implying otherwise). `ResolveOrganizationBinding`
already wraps `organization.Store.ValidateEffect` correctly but has zero callers.

**The shape that would close it:**

- `EffectAuthorization` gains two new fields describing what the CURRENT claimant must
  prove, independent of TrustRoot: `RequiredCapsuleID string` and
  `RequiredGitHubSubjectID int64` -- the exact two identity parameters
  `organization.Store.ValidateEffect` requires beyond `seat` (`ApprovedActorSeat`, already
  present) and `Project` (`OrganizationID`/`ProjectID`, already present).
- `AuthorityDeps` gains `Organization *organization.Store` and an `organization.Project`
  (or a small accessor), following the existing `Operator *operator.Store` nil-means-
  absent convention.
- `Claim` and `TransferOwnership` stop accepting a bare, caller-chosen `claimantRuntimeID`
  string as the SOLE identity input for organization-bound grants; instead, for a grant
  whose `RequiredCapsuleID` is set, the caller presents `(capsuleID, observedSubject)` and
  `ResolveOrganizationBinding` is called to obtain a real `organization.Receipt` BEFORE any
  `OwnershipRecord` is appended -- `ClaimantRuntimeID` becomes DERIVED from that receipt
  (e.g. `auth.ApprovedActorSeat + ":" + receipt.ReceiptID`) rather than accepted verbatim,
  closing the actual authentication gap the earlier audit named honestly rather than
  papering over.
- This check is ADDITIVE to whichever `TrustRoot` issues the grant (operator-event or
  standing-mandate still proves the SPECIFIC scope was approved); organization-binding
  liveness proves the CURRENT claimant is a genuine, live seat -- two different questions,
  matching this package's own established pattern of layering independent checks
  (Boundary 1's trust-path resolution is separate from Boundary 2's ownership fence; this
  would be a third, independent layer, not a replacement for either).
- `RequiredCapsuleID` empty means "no organization-binding requirement for this grant" --
  additive and optional, so it does not force every existing test fixture to acquire a
  real `organization.Store` to keep passing.

**Why this is deferred for CODE, not for THINKING:** implementing the above touches
`EffectAuthorization`'s own struct (affecting `AuthorizationIdentityDigest`'s canonical
bytes and `Validate()`), `AuthorityDeps`, `Claim`'s and `TransferOwnership`'s signatures,
and every test fixture that constructs a grant -- a larger blast radius than `q37`'s own
deferred parameter collapse, which Master already validated deferring for exactly this
reason ("a fourth unverified signature change before root's CI has confirmed the third").
Landing this now would be a fifth, bigger one, before the fourth (`22b62bd`) has even come
back. Judged: **it stacks.** Holding.

## 2 — CI-54: true valid baseline delivered, at its own pin

Recorded faithfully, not extended forward: CI-54 (log `12869`, SHA256
`ffa0c0c3c293c71c7774f4228c21160f03fdb25b1b477f62114b3e2c6a553419`) confirms the package at
`3e70d4133805bc01d909f9b11f4c18ae0ba03039` passes root's own v3 positive and negative
controls, **including legitimate narrowing** -- the sentence that proves something passes
because it is right, not because everything is refused. This is evidence at `3e70d413`'s
own pin. `22b62bd` (the invariant-4 fix + unreadable-record quarantine, `SOW-41`) is a
LATER commit CI-54 never ran against; **current-head acceptance remains pending**, per
Master's own instruction and the Principal's own ruling that a historical check is
evidence at its pin, never acceptance of a newer head.

## 3 — Resume pointer

Holding for CI-55 (in progress against `22b62bd`, root's v4 harness adapting only the
`AuthorityDeps` parameter and versioned names -- a pass there is a pass on invariant-4
wiring specifically, not a loosened harness). `q33` unchanged. `q34`'s design is sketched
above; implementation waits for CI-55. `q37` unchanged, pending the same result. No source
change this rev. No push attempted, per RULING-007 -- commit locally, Master publishes.
