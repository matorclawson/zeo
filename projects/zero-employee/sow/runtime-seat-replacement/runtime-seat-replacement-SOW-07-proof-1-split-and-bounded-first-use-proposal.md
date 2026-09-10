---
sow: runtime-seat-replacement
n: 7
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-08-implementation-candidate-b80221b.md
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-06-launch-id-cardinality-threat-boundary-and-proof-plan.md
restaufwand: 5
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 relaying Principal's finding that SOW-06 s5 proof 1 contradicted SOW-06 s3 and would pass for the wrong reason, plus Principal's invitation to propose a bounded first-use progression gated on verified survivor liveness"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 32918acb4d0c367df2ca9a4a6e7fa005a5c717e5
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
issue_first: true
ledger:
  - claim: proof-1-self-contradiction-owned-a-convenient-still-live-survivor-would-have-masked-the-hazard
    state: FINDING
    commit: none
    check: "re-read my own SOW-06 s3 and s5 side by side: s3 correctly states old-35's advanceGeneration reads only restoration.Specs()'s ORIGINAL identities and has zero awareness of the sibling ledger. s5 proof 1(b) then claimed the SAME unmodified function would refuse 'because the check is against the successor's actual state via this design's read path' - a read path old-35 does not have and cannot acquire. The refusal proof 1 predicted is real but for an UNRELATED, mundane reason: with Master's original identity alive and unretired, old-35's existing, unmodified check already refuses on that fact alone, with or without any replacement anywhere in the picture - a single-cause-required assertion cannot discriminate that from ledger-awareness, and I asserted the wrong cause"
    gate: "re-read of my own two prior sections against each other, no code involved"
  - claim: proof-1-split-into-two-scenarios-with-opposite-expected-outcomes-and-a-discriminating-control
    state: DRAFT
    commit: none
    check: "see s1 - Scenario A (original survivor alive, successor alive) expects REFUSE, attributed by an explicit control case (an unreplaced baseline project also refuses identically) to the survivor's own non-retirement, never to ledger visibility old-35 cannot have. Scenario B (both original identities retired, successor alive) expects old-35 to ADVANCE - the actual hazard, demonstrated occurring, not merely asserted possible - followed by an assertion that OrphanedSeatReplacements flags the resulting orphaned record. A test whose expected result is the same in both scenarios would not have understood the mechanism; these two do not share an expected result"
    gate: "design proposal, not yet coded; this stream cannot run go test or a second binary revision regardless"
  - claim: bounded-first-use-proposed-with-the-three-required-statements-none-omitted
    state: DRAFT
    commit: none
    check: "see s2 - exact operational boundary (a single ReplaceSeatIdentity call, gated on a survivor-liveness check performed immediately before that one call, using the same processidentity.Verify mechanism already inside ReplaceSeatIdentity for the OTHER seat); the stopping mechanism named as a point-in-time gate, not a standing guarantee, with the specific limitation stated (nothing monitors the interval between invocations; a survivor retired one minute after the gate passes is not caught by it); and the remaining supported-writer defect (Scenario B) named as DEFERRED, not fixed, by this proposal, with OrphanedSeatReplacements as the sole, after-the-fact backstop once the survivor is ever later retired for any reason. Explicitly labeled a bounded first use, not the general replacement mechanism, per the standing scope-reduction bar"
    gate: "design proposal, awaiting Principal's judgment, not self-approved"
---

# SOW-07 — proof 1 split into two opposite-outcome scenarios; a bounded first-use progression proposed with its limits stated

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD (lifecycle: DESIGN-MEMO)

Supersedes SOW-06 (append-don't-revert). Binds `operator-runtime-restoration`.
**No Go source written or modified this round; still HOLD.**

## 0 — The error, owned exactly as it happened

SOW-06 §3 and §5 disagree with each other, and §3 is the one that is true. §3
correctly derives that old-`35`'s `advanceGeneration` reads only
`restoration.Specs()`'s **original** identities and has **no path** to the
sibling ledger - that is the entire premise of naming it an uncloseable-in-
code gap. §5's proof 1(b) then wrote an expected outcome ("refuses ...
because the check is against the successor's actual state via this design's
read path") that requires old-`35` to have exactly the awareness §3 proves
it cannot have. Both cannot be true, and I wrote both in the same document.

**Why it would have passed anyway, which is the actual danger:** in any
fixture where Master's own original identity is left alive (the natural
default, since that is the whole point of this recovery), old-`35`'s
existing, unmodified retirement check refuses **on that fact alone** -
before it ever gets far enough to matter whether a successor exists. A test
asserting only "refuses" cannot tell that mundane, pre-existing refusal
apart from the hazard-relevant one. It would have gone green while proving
nothing about compatibility, and green-for-the-wrong-reason is worse than
red, because nothing about the result invites a second look.

## 1 — Proof 1, split into two scenarios with opposite expected outcomes

**Scenario A - original survivor alive, successor alive (the state this
whole recovery is actually for).**
- Fixture: Master's original identity `Activated`, never retired. Sparring's
  original identity retired; `ReplaceSeatIdentity` run; successor
  provisioned and `Activated`.
- Old-`35` `project rotate` against this store: **expected REFUSE**
  (`project.previous_generation_not_retired`).
- **Discriminating control, required, not optional:** the same test also
  runs old-`35` `rotate` against a **second, unreplaced** fixture - two
  original seats, one alive, one retired, no ledger anywhere - and asserts
  the **identical** refusal there. Only this control makes the Scenario A
  result mean anything: it shows the refusal is the survivor's own
  liveness, present with or without a replacement in the picture, never
  evidence old-`35` saw anything about the sibling ledger.

**Scenario B - both original identities retired, successor alive (the
hazard, demonstrated rather than argued).**
- Fixture: Master's **original** identity retired too (a later, separate,
  hypothetical incident this test constructs directly against a disposable
  store - it does not require, imply, or rehearse retiring the real, live
  Master). Sparring's original retired and replaced; successor `Activated`,
  unretired.
- Old-`35` `project rotate` against this store: **expected ADVANCE** -
  old-`35` succeeds, writes a real pair-advance record, with zero awareness
  the successor exists or that it is still running. This is the actual
  failure mode SOW-05 §3 named, produced on purpose so it can be observed
  rather than asserted.
- **Required follow-up assertion:** immediately after, `OrphanedSeatReplacements`
  (or the `projectStatus` surface it feeds) is called against the **same**
  store and **must** report the successor's now-orphaned ledger entry. This
  is the whole point of naming detection as the backstop in SOW-05/06 - a
  design that only claims detection works must show it firing against the
  exact scenario it exists for.

**The rule this leaves standing:** a proof whose expected result does not
change between "the mechanism is absent" and "the mechanism is present" has
not tested the mechanism. Every future proof in this chain is held to that
bar explicitly, not only these two.

## 2 — A bounded first-use progression, proposed with its limits stated in full

Principal's opened door is taken, on the reasoning that Scenario A's hazard
is **categorically absent**, not merely unlikely, for as long as the
original survivor is independently verified alive at the moment of a single
`ReplaceSeatIdentity` call - old-`35` cannot advance past a live original
identity regardless of anything about a ledger, which is exactly what proof
1's Scenario A now demonstrates on purpose rather than by accident.

**The exact operational boundary it holds within:** authorization for
**one** `ReplaceSeatIdentity` call, for one named seat, gated on a
liveness check of the **surviving** seat's original identity performed
**immediately before that one call** - the same `processidentity.Verify`
mechanism `ReplaceSeatIdentity` already runs against the surviving seat's
`Binding` as part of its own precondition set (SOW-01/02). No standing
authorization, no session, no window longer than the single call's own
critical section under `generation.lock`.

**What stops on survivor loss - the mechanism, named plainly, not implied:**
nothing continuous. The gate is a **point-in-time** check: it proves the
survivor was alive at the instant it ran and says nothing about any moment
before or after. If the original survivor were retired one minute after a
bounded first use completed, no code from this proposal would notice, flag,
or prevent anything about that fact by itself - only a **later**
`ReplaceSeatIdentity` or `AdvanceGeneration` call would independently
re-run its own preconditions against whatever is true **then**. There is no
mechanism that revokes or expires a "bounded first use" the way a lease or
a lock would; there is only ever the next call's own, freshly-run gate.
Stated as starkly as the finding requires: **this proposal does not create
a standing safety property. It creates one correctly-gated act.**

**The remaining supported-writer defect, named for Principal's judgment, not
minimized:** this proposal does not fix, close, or reduce Scenario B. It
narrows the WINDOW in which Scenario B can occur to "after the original
survivor is ever, for any reason, in any future and unrelated incident,
retired" - which is exactly the same defect SOW-05/06 already named as
uncloseable in code, now simply confirmed to lie entirely **outside** the
one bounded act this proposal authorizes rather than inside it. The instant
that later retirement happens, `OrphanedSeatReplacements` remains the
**only** defense, and it remains detection, never prevention. **This
proposal is a bounded first use, not the general replacement mechanism -**
approving it authorizes exactly the one act described above and nothing
about the standing defect changes because of it.

## 3 — What this round still does not authorize

No Go source touched. No `go test`, no host runtime mutation, no live-store
write. `0efec35` unchanged, refused not reverted. SOW-06 remains with the
independent `runtime-replacement-design-review` stream; this round does not
supersede that coordination, only this stream's own proof-plan and
bounded-first-use design ahead of it.

## 4 — restaufwand

1. Reconcile s1/s2 with `runtime-replacement-design-review`'s own findings.
2. Principal's ruling on whether the bounded first-use progression (s2) is
   accepted, and if so under exactly which single act.
3. Implement everything designed across SOW-03 through SOW-07 once settled.
4. Write proofs 1a, 1b (this round) and the three carried from SOW-06 (2-4)
   as actual Go test source once implementation lands.
5. Land the SOW-06 runbook paragraph and this round's "point-in-time, not
   standing" framing together, since an operator reading one without the
   other could mistake a bounded first use for a closed defect.
