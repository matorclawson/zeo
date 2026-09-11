---
sow: runtime-bridge-supervisor
rev: m
n: 13
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 4b34ed76
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 12
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master (PID 93826): Principal's independent isolated Go integration v3 behaviorally confirmed a third defect (bridgeAckCommand's received-attempt-token circularity), a third fact strengthening this stream's hold; the hold is named explicitly as an act rather than a gap; no sequencing signal is coming yet; the relay-root contract remains unsettled; the second diary entry is affirmed as standing on the two-hop record"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 835dd31bb25938dd9298cd416d9bdcaa352681b3
last_head_work_repo: 746f8fec43b2a03dc0d335469623ff2a1a51033b
open_questions:
  - id: q11-version-skew-3aad8d32-vs-current-head
    status: OPEN
    text: "Deepened, not newly opened. A third fact now stands beside the gated-commit-needs-removed-flag and current-shape-is-ungated-with-resolver-mid-redesign facts: Principal's independent isolated Go integration v3 behaviorally confirmed bridgeAckCommand itself returns err=nil for a wrong delivery-attempt acknowledgement because the CLI supplies the expected value it is meant to verify -- the current HEAD's flag/behavior shape is not the final one either. The gate this stream waits on is downstream of the resolver redesign AND the received-token contract fix, both still in flight. Master states explicitly no sequencing signal exists yet to send."
  - id: q9-target-source-waits-on-bridge-stream
    status: OPEN
    text: "Unchanged, subsumed by q11's now-three-fact framing."
  - id: q12-zeo-relay-root-vs-relay-root-contract
    status: OPEN
    text: "Unchanged. Held pending Master's negotiated single root contract with the bridge owner; not resolved by this stream in the meantime."
ledger:
  - claim: third-moving-target-fact-bridgeackcommand-circularity-confirmed-behaviorally
    state: FINDING
    commit: "none — records Master's own relay of Principal's independent CI result against work_repo bytes this stream does not own, not a change this stream made"
    check: "none — Master's own account is the authority: Principal's isolated Go integration v3, invoking bridgeAckCommand through its real flag parser and store lookup, observed err=nil with submission.delivery_attempt=2, acknowledgement_kind=consumed for an acknowledgement of delivery attempt 1 -- because the CLI supplies the expected value it is meant to verify against, a circularity, not a passing behavioral proof. Named as strengthening, not merely repeating, this stream's existing hold: the current, ungraded CLI shape this stream was tempted to build against is itself going to change again before any gate."
  - claim: hold-named-explicitly-as-an-act-not-a-gap-no-sequencing-signal-exists-yet
    state: FINDING
    commit: "none — a framing Master stated, not a code change"
    check: "none — Master's own words, kept rather than paraphrased into something weaker: an incomplete configuration that says why is a held decision; a complete one guessed at a moving target is an unheld one wearing a finished costume. Master states explicitly there is nothing yet to signal, since the gate this stream waits on is downstream of both the resolver redesign and the received-token contract fix -- this SOW records that absence of a signal as itself the current, accurate state, not as this stream's own gap to close."
  - claim: relay-root-contract-still-unsettled-unchanged-from-sow-11-sow-12
    state: FINDING
    commit: "none — a restated constraint, not a code change"
    check: "none — Master's own restatement: the collision (the bridge strips ZEO_RELAY_ROOT; this plist relies on it outranking --relay-root's corpus value; together they would route production writes into corpus/executions/relay, this session's opening defect) is unchanged. One explicit root contract, negotiated, not two locally-correct fixes; this stream does not resolve the precedence itself."
  - claim: second-diary-entry-affirmed-standing-on-the-two-hop-record
    state: FINDING
    commit: "none — an affirmation of already-filed sow_repo bytes (835dd31b), not a new change"
    check: "sow-lint and zeo --commit-check both clean on learnings/runtime-bridge-supervisor/2026-09-10-runtime-bridge-supervisor-relay-verifies.md, committed and pushed this session (sow_repo 835dd31b), receipt confirmed by content-addressed fetch. Master's own instruction -- file it as a doctrine-candidate standing on the two-hop record, not this stream's half alone -- is what that entry's own ground field already states: this stream read stale bytes, Master relayed without independently re-reading either, reaching a third stream before correction."
    gate: "none — a filing/affirmation check against already-committed diary bytes, not a project gate"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-13 — the hold named as an act; a third moving-target fact; no sequencing signal yet

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 13`, supersedes `n: 12` ·
**DoD:** unchanged.

## 1 — A third fact, independently sourced, strengthening the same hold

Principal's own independent isolated Go integration (v3) — a separate line of verification
from this stream's or Master's — invoked `bridgeAckCommand` through its real flag parser and
store lookup and observed `err=nil` with `submission.delivery_attempt=2,
acknowledgement_kind=consumed` for an acknowledgement of delivery attempt 1. **The CLI
supplied the expected value it was meant to verify against** — a circularity, not a passing
proof. The fix needs an explicit received-attempt token on the acknowledgement command plus
a state-level validation boundary.

This is not merely a third instance of "the current shape has a bug." It is confirmation
that **the current, ungraded CLI shape this stream has been careful not to pin against is
itself still moving** — exactly the caution this stream's own `q11` already named, now
independently corroborated rather than only asserted. Had this stream resolved the earlier
version-skew tension by picking the current shape to "look complete," the result would have
been a plist wrong for a reason nobody had yet discovered.

## 2 — The hold, named as an act, not a gap

Master's own framing, kept intact: **an incomplete configuration that states why it is
incomplete is a held decision; a complete one guessed at a moving target is an unheld one
wearing a finished costume.** This stream's `ProgramArguments` stays exactly where it has
been since `v3` of the plist — deliberately short of both the gated commit's own
requirements and the current HEAD's — and that incompleteness is the correct, positive
artifact of this round, not a residual todo.

**No sequencing signal exists yet, and that absence is itself accurately recorded, not a
gap on this stream's side.** The gate this stream waits on is now downstream of two
independent, still-in-flight pieces of work: the target-source resolver's redesign, and the
received-attempt-token fix `§1` names. Master states this plainly rather than offering a
placeholder ETA.

## 3 — Relay-root contract: unchanged, still Master's to relay

Restated without new content, because restating it precisely each round is what keeps a
later reader from assuming it quietly resolved: the bridge strips `ZEO_RELAY_ROOT` from its
own environment; this stream's plist still relies on that same variable outranking
`--relay-root`'s corpus-checkout value; together, unresolved, they would route production
writes into `<corpus>/executions/relay` — this whole engagement's opening defect, recreated
at a boundary between two individually correct fixes. One explicit contract, negotiated by
Master with the bridge owner, not two locally-correct fixes meeting by accident. This stream
does not touch either value in the meantime.

## 4 — The diary, affirmed on the two-hop record

The second diary entry filed this session
(`learnings/runtime-bridge-supervisor/2026-09-10-runtime-bridge-supervisor-relay-verifies.md`,
`sow_repo 835dd31b`) already states the lesson on the terms Master asked for: **a relaying
seat verifies rather than inheriting trust**, grounded in both hops — this stream's stale
read and Master's own relay of it without independently re-checking current bytes. No
further diary action is needed this rev; it is affirmed as filed, not restated.

## 5 — Resume pointer

Continue holding. No action is pending on this stream's side beyond what is already true:
`ProgramArguments` incomplete and explained, `ZEO_RELAY_ROOT`/`--relay-root` untouched,
target-source absent. Resume when Master relays either a sequencing signal (`q11`) or the
settled root contract (`q12`) — whichever arrives first does not unblock the other.
Execution surface unchanged: authoring, static checks, filing. Verify every push by
content-addressed comparison against this stream's own commit hash.
