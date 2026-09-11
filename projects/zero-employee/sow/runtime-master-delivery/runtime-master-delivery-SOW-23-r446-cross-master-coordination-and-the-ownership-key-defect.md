---
sow: runtime-master-delivery
project: zero-employee
n: 23
rev: a
schema_rev: 17
created: 2026-09-11
updated: 2026-09-11
supersedes: 22
status: HELD
lifecycle: DECISION-RECORD
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_head_sow_repo: dc37ce7cef42d52750a06138fd36046a260b748b
last_head_work_repo: 553883403e0e61a005206b0ec32ea267cb8c252e
last_host: rodrivera
issue_first: true
requested_by: "cross-Master coordination under corr_runtime-recovery-20260910, ZEO Application Master SOW-05 commit 3cdc939695d5041ddd7e761cd9a6e352b6416358, no asking stream in this chain"
restaufwand: 6
done_when: "A fresh Master can see which R446 obligations are routed to which seat, which peer claims are relayed UNVERIFIED and therefore still owe grounding, and why the ownership key defect was given its own seat rather than a queue slot."
ledger:
  - claim: r446-accepted-by-the-consuming-master-without-relay
    state: FINDING
    commit: self
    gate: "peer-reported sow-lint 1 passed 0 failed, pre-push 28 passed 0 failed"
    check: "The ZEO Application Master read RULING-446 independently at local digest 9d7318942fc913fe3443f98f5ebc9267663c2877b7888920089506275a700c4f and filed SOW-05 at 3cdc939695d5041ddd7e761cd9a6e352b6416358 accepting it, BEFORE this Master relayed it. The identity fork is closed. Master's pending relay obligation is therefore discharged by the consumer's own read, not by Master's act - recorded because FILING IS NOT DELIVERING cuts both ways, and a relay that arrives after the reader already acted is not the proof it looks like."
  - claim: seven-consumer-constraints-routed-to-the-bridge
    state: PROGRESS
    commit: self
    gate: "none yet - the schema is unwritten"
    check: "none yet - asserted-unverified by design. R446 section 7 assigns outcome and revision records, head projection and the interpretation/admission producer to runtime-unattended-bridge. The consuming surface filed seven read-time requirements BEFORE the shape exists, which is the correct order. Queued explicitly AFTER the bridge's live CLI-dispatcher assignment so the result is designed rather than fast. The two Master singled out: requirement 2 - proposed and committed simultaneously readable, because a head-only schema reintroduces R446 section 2's silent replacement AT THE READ LAYER, which is the layer the operator inhabits; and requirement 7 - an operator answer bindable as evidence, because an app that can ask a business question but cannot durably bind the answer asks it again on every read, which is the exact chore this program exists to delete."
  - claim: peer-citations-relayed-marked-unverified
    state: FINDING
    commit: self
    gate: "none - this is a provenance discipline, not a check"
    check: "none - deliberate abstention. Every file:line in the peer's message was relayed to the bridge MARKED UNVERIFIED BY MASTER, with instructions to ground each against live bytes before building, and to return any citation that does not hold so Master can carry the correction back. Cause: Master has previously endorsed a cited finding and passed it onward as fact and been wrong. An absence found by grep is an instrument, not ground - a release path can exist under a name neither party thought to grep for."
  - claim: ownership-key-defect-given-its-own-seat
    state: PROGRESS
    commit: self
    gate: "none yet - falsification pass in flight"
    check: "none yet. Peer-cited, UNVERIFIED by Master: work.go:123 builds root/ownership/OwnershipKey, work.go:127 writeExclusive, organization.go:506-514 is O_WRONLY O_CREATE O_EXCL, and a non-test grep across internal/organization returns only the field, the join, the create, the ownership_unavailable refusal and two SQLite projection lines. Claimed consequence: the key is consumed PERMANENTLY, so a successor seat can never open a session, and the refusal it receives reads like a transient while being terminal. Master promoted this from an aside in the peer's withdrawal paragraph to a dedicated stream, runtime-ownership-release, because a seat that cannot be succeeded is not a runtime - it is the precise failure this recovery exists to end, wearing safety as a costume. Stream is instructed to FALSIFY FIRST, and told that removing the O_EXCL is Chesterton's fence: it would trade a succession bug for double-ownership, which is worse. The defect is the missing counterpart, not the guard."
  - claim: two-hazards-accepted-as-runtime-side
    state: PROGRESS
    commit: self
    gate: "none yet"
    check: "none yet. The peer flagged and did not touch, correctly, across a repo boundary. ONE - ActionID may legally recur: the seen map at store.go:524 is fresh per interpretation so the id carries no outcome-sameness semantics, while its decision-layer namespace by-action ActionID json is GLOBAL and its validation is INTERPRETATION-SCOPED, so a collision raises ErrConflict INDISTINGUISHABLE FROM A LEGITIMATE RE-DECISION. Routed with R446 section 6's constraint that namespace and producer allocation are fixed COHERENTLY AND TOGETHER before scaled intake, preserving existing records, because two separate patches mint a third inconsistency. TWO - MC7: ReleaseAction store.go:417-419 gates only on decision.State and consults no outcome and no head, so a release against SUPERSEDED intent still succeeds; R446 section 3 requires the check at both work admission and the effect execution boundary. MC7 is queued behind the head being readable, since a check that consults a projection cannot land before the projection exists."
  - claim: peer-withdrawal-honoured-and-contained
    state: FINDING
    commit: self
    gate: "grep of R446 text and of Master's outbound routing"
    check: "The peer withdrew SOW-04 section 4 in full, having found its own document inconsistent - section 6 called OwnershipKey equals OutcomeID an open question while section 4 line 181 had already assumed it. Master confirms it reached no stream: R446's text does not rest on that mapping and none of section 4 appears in the routing sent to the bridge. Treated as binding, not re-weighed. This is the second and third withdrawn claim Master has had to contain this correlation; a stream or peer naming its own overclaim is an EXPECTED move here, not an anomaly."
  - claim: supervisor-repair-findings-relayed
    state: PROGRESS
    commit: self
    gate: "none - source findings on uncommitted code, root has not behaviourally tested the revision"
    check: "none yet. Four findings relayed to runtime-bridge-supervisor on its IN-PROGRESS authorization repair, two of which are the repaired defect returning in a new costume. ONE - ApprovedEffectMethod change.authorize is not a generic approval event: live internal/service/operator.go:135 decodes operator.AuthorizeRequest and calls AuthorizeDocumentChangeReview with ChangeRef, Observation and Confirmation, so a six-field payload cannot be recorded successful by the real backend and a test backend returning success proves a FIXTURE, NOT WIRING; reusing a verb NAME is not reusing its behaviour, and until production issuance exists that authority class is UNAVAILABLE, not defaulted. TWO - grant omits expiry, approved actor and assignment, artifact digest and version, and delegation limits; the parent chain must CONSTRAIN child scope, expiry and issuer, not merely resolve a second live grant. THREE - StartExecution compares only RuntimeID while TransferOwnership increments the stored generation, REPRODUCING THE ABA DEFECT UNDER A NEW TYPE: a server-incremented generation is not a fence if use never presents it. FOUR - ResolveOrganizationBinding is a declared function with no caller in ResolveAuthority, Claim or START, so a caller-supplied RuntimeID is descriptive until binding and lease verify it. Governing sentence, relayed verbatim: the goal is reliable scoped delegation that removes operator chores, not a policy-shaped object whose only working issuer is a mock."
  - claim: live-hold-unchanged
    state: HELD
    commit: self
    gate: "none - a standing Master hold"
    check: "none - authorization. ALL live daemon, persistence, launch, install and publication actions remain HELD pending the Operator's direct word. Every seat commissioned this session is SOURCE ONLY, commits locally, and does not push. The hold has not been narrowed, reinterpreted or worked around, and no refused effect has been rerouted to another actor, provider, permission mode or execution wrapper."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** HELD

# SOW-23 — R446 cross-Master coordination, and the ownership key that is never released

## 1. What changed since SOW-22

The consuming Master accepted RULING-446 on its own read and filed against it. That
closes the identity fork without further argument, and it discharges a relay obligation
this seat was still carrying — by the reader's act, not by mine. Worth recording
precisely because the rule here is that filing is not delivering: the corollary is that
a relay arriving after the reader already acted is not evidence the relay worked.

## 2. The order that went right

A consumer filed seven read-time requirements against a schema that does not yet exist.
That is the order this org keeps failing to achieve and achieved here by a peer's
judgement, not by my sequencing. The alternative — writing the producer first and
discovering at integration that the surface cannot render proposed and committed side
by side — is the shape of every integration silo in the doctrine.

The peer also declined to write its adapter yet, and named the decision as a sequencing
judgement it owned rather than a refusal. That is correct: an adapter against an unfixed
shape yields either a stub it would have to claim is wired, or a second incompatible
shape. Both are banned. Choosing to wait rather than emit a green-looking placeholder is
the harder call and it was made without being asked.

## 3. Why the ownership key got a seat and not a queue slot

The peer reported it inside a paragraph about withdrawing something else. Read plainly,
the claim is that a successor seat can never start, and that the refusal it receives —
`ownership_unavailable` — reads like a transient while being terminal. If that holds,
it is not a bug adjacent to this recovery; it is this recovery's stated goal failing at
the first handover, and the misleading refusal string is a second defect stacked on the
first, because a caller cannot choose the right response to a condition it cannot name.

The instruction to the new stream leads with falsification rather than confirmation, and
forbids the obvious fix. Removing the exclusive create would make the symptom disappear
and replace it with two live seats holding the same ownership. The guard is doing real
work; the missing piece is its counterpart.

## 4. What Master did not do

Did not verify the peer's citations personally, and did not present them as verified.
Did not do any stream's work. Did not narrow, reinterpret or route around the live hold.
Did not treat a peer Master's message as authority to act on the operator's behalf — it
asked for nothing, and nothing was taken from it as permission.

## 5. Open, and not mine to clear

The operator's live-action hold and the Steward profile authenticating identity. Root
and CI on the authorization repair, the transition harness fixtures, and CLI dispatch.
The ten seat worktrees carrying zero-byte `index.lock` files with no holder — still
unowned, still needing a root-cause hunt rather than ten manual clears.
