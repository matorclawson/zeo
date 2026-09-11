---
sow: runtime-unattended-bridge
n: 52
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 51
resolved_by: "ruling: RULING-446"
status: PROGRESS
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master, two-round ruling on the ReleaseLinks staleness gap this stream named rather than silently fixed in SOW-51: round one (never populate ReleaseLinks from LoadHead's own cache) was rejected on sharpening -- an absent or empty field cannot substitute for freshness when a consumer expects data, since a consumer cannot distinguish no releases exist from this path does not serve them, and omitempty erases even the Go-level nil-versus-empty distinction once it crosses into JSON. Instructed to fold releases/ into LoadHead's own staleness detection (Option 1) or find an explicit-signal shape for Option 2, carry the same positive-recovery-control standard the AMBIGUOUS fix set, and separately state plainly in this chain which of the six named-open integrations the internal/service/coordinator.go wiring (accepted at CI-66, confirmed against unchanged CI-62/CI-63 probes reversing their verdict) actually closes and which remain -- not letting a full-gate green spread past what it graded."
binds: [operator-runtime-restoration]
done_when: "the Principal's own isolated rerun confirms the new staleness-detection tests; a real interpretation caller (integration 1) eventually exists so integration 2's own remaining half has something to close against"
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 150dbe01
last_head_work_repo: 549efae75f7cdc82a8fd6322eccb7350eb60ddb7
ledger:
  - claim: ci61-ci62-ci63-accepted-at-ci66-unchanged-adversarial-probes-reversed-verdict
    state: SHIPPED
    commit: "zero-employee@5e44c2d38e06fe90fa438d35ba453c322fc4a83c"
    gate: "Master's own relay of CI-66: full make verify as nobody with a required nonzero UID -- registry, Python format/lint/release-fragment, 1330 Python passes, distribution coexistence, a 325-file static host-safety scan, Go format/vet, and the full race suite including outcomes -- followed by the UNCHANGED CI-62 and CI-63 probes injected and run as nobody with race detection: legitimate same-scope admission, both cross-scope refusals with an unchanged chain, valid claimed release, cancellation refusal, nil-store refusal, both cross-scope release refusals, and clock-advanced replay, ALL PASS"
    check: "The specific, decisive fact stated in these words because it is the strongest form of acceptance this stream can be given: the SAME probes that failed against 91f1090 (a pin this stream's own SOW-49 shipped honestly as incomplete) now pass, unchanged, decoded and matched byte-for-byte to the originals, against the repaired pin 5e44c2d3. Not this stream's own tests agreeing with its own fix -- an adversary's tests reversing their verdict. Request d660a5507392078b3e09cfb3bb645fa9bdd333d84aa091d434bfdde4e3d8711c, log 36720 SHA256 a905c5e60f67b0c04d7a50f49150f9574aa5b65f372b1f8686756db7c8833603, relayed by Master, not independently re-verified by this stream this rev beyond re-reading the same identifiers."
  - claim: what-ci66-does-not-grade-stated-so-a-full-gate-green-does-not-spread
    state: FINDING
    commit: self
    gate: "none -- a coverage-boundary disclosure, per Master's own explicit instruction not to let a full-gate green spread past what it graded"
    check: "Stated in Master's own words, verbatim, because they are exact: CI-66 does NOT grade the later release-link freshness changes (this SOW's own subject, committed after CI-66's own pin); does NOT grade real interpretation producer wiring (integration 1, still unbuilt); does NOT grade the App's own render; does NOT grade Option B; does NOT grade live retirement. Package acceptance is not whole working-day acceptance."
  - claim: releaselinks-staleness-closed-option-1-chosen-on-the-merits-after-option-2-was-ruled-out
    state: SHIPPED
    commit: "zero-employee@549efae75f7cdc82a8fd6322eccb7350eb60ddb7"
    gate: "gofmt -l, go vet, go build ./... across internal/outcomes, internal/meetings and the whole module, on this host; not executed, per the standing RULING-435 ban -- delivered as exact committed source for an independent rerun"
    check: "Round one's fix (LoadHead never populates ReleaseLinks; a caller wanting it calls ListReleaseLinks or RebuildHead) was REJECTED on sharpening: a missing or current-empty field cannot silently substitute for freshness when the consumer expects data -- a nil or empty slice, and omitempty erasing even the Go-level distinction in JSON, cannot tell no releases exist apart from this path does not serve them. Chose Option 1 on the merits Master named: folding releases/ into the staleness check does not carry that hazard, because CURRENT already means every other field is proven fresh, and ReleaseLinks now shares that SAME signal rather than inventing a field-specific one. Mechanism: a new Head.ReleaseLinkCount field, RebuildHead's own analogue of the existing RevisionCount, always set together with ReleaseLinks. LoadHead's existing staleness check (previously: does the journal have an accepted successor to the cached tip) now ALSO compares a cheap listJSONNames count of the releases/ directory against cached.ReleaseLinkCount -- directory entries only, never file content, so the added check costs the same order of magnitude as the existing single os.Stat. EITHER mismatch forces the same RECONSTRUCTING result the chain check alone used to produce, with ReleaseLinks nil exactly like CommittedRevision in that state -- one shared not-current signal for the whole struct, not two. When both checks pass, Status is genuinely CURRENT and ReleaseLinks is served AS VERIFIED FRESH, never nil, never stale, never ambiguous with zero releases. Added Store.ListReleaseLinks as the cheaper, no-chain-walk, no-staleness-concept alternative for a caller who does not need the full head, and refactored RebuildHead to call it rather than duplicate the read, so there is exactly one implementation behind both callers. New test proves the full arc: a release linked after the cache was built forces RECONSTRUCTING with ReleaseLinks nil on BOTH the release and committed-revision fields (RECONSTRUCTING licenses nothing on any field, not only the one that actually went stale); the positive recovery control, matching the standard the AMBIGUOUS fix already set: after an explicit RebuildHead, a SUBSEQUENT LoadHead call serves the release link directly from its own now-accurate cache -- proving the recovered path genuinely works, not merely that the stale path was suppressed."
  - claim: coordinator-wiring-closes-half-of-integration-2-not-integration-2-itself-six-restated
    state: PROGRESS
    commit: self
    gate: "none -- an integration-status restatement, per Master's own explicit instruction to state this plainly rather than let a green suite imply more than it proves"
    check: "internal/service/coordinator.go's own outcomes.Store construction and meetings.Store.Outcomes wiring (accepted at CI-66, see the claim above) makes ONE of integration 2's own TWO gating conditions real in production -- Store.Outcomes is no longer nil in the running coordinator. It does NOT close integration 2 as a whole: ReleaseActionRequest.ClaimedOutcomeID is still never populated by any real caller, because nothing upstream produces an OutcomeID to put there. Restated precisely, in this stream's own established order, unchanged from SOW-48/49/51 except for this one half-closure: (1) a real interpretation-pass caller for AdmitInterpretationClaim, AND a real caller populating claimed_outcome_id on a real meeting.action.release RPC call -- OPEN, nothing in this codebase produces or threads that value; (2) meetings.Store.ReleaseAction calling outcomes.Store.LinkRelease -- WIRED AND VERIFIED (CI-63/CI-66) at the code level, its Store.Outcomes half now REAL in production, but OPEN as an integration overall since it has no real caller until (1) exists; (3) runtime-bridge-supervisor's own admission/effect-execution boundaries calling Head.AdmitsNewWork/PermitsEffect -- OPEN, a different stream's own call site, not this stream's to wire; (4) a real CLI reader/RebindCaller for the principal-rebind reconciler -- OPEN, a different system; (5) an independently-produced ReceiptSource for the same reconciler -- OPEN, a different system; (6) controller scheduling for ReconcileOnce -- OPEN, a different system. Five of six remain fully open; the sixth (2) is now HALF real rather than fully theoretical, and that half-step is named as exactly that, not rounded up."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** PROGRESS

# SOW-52 — ReleaseLinks staleness closed on the merits; CI-66 acceptance recorded with its limits; six integrations restated precisely

## 1. CI-66 accepted the CI-61 through CI-63 repair, and its limits are stated so the green does not spread

Master's own words, kept verbatim because they are exact and this stream
will not paraphrase them into something less precise: the decisive part of
CI-66 is not the full gate, it is that the **unchanged, adversarial CI-62
and CI-63 probes were re-run against the repair and reversed their own
verdict** — the same code that failed those exact probes at `91f1090` now
passes them at `5e44c2d3`. What CI-66 does **not** grade: the later
release-link freshness changes (this SOW's own subject), real interpretation
producer wiring, the App's own render, Option B, or live retirement.
Package acceptance is not whole working-day acceptance.

## 2. The ReleaseLinks staleness gap, closed on the merits Master named

Round one's fix — never serve `ReleaseLinks` from `LoadHead`'s own cache —
was rejected because absence is not a signal a consumer expecting data can
read correctly. Option 1 was chosen: fold the `releases/` directory into
the *same* staleness check the committed chain already uses, via a new
`Head.ReleaseLinkCount` field mirroring `RevisionCount`. Either the chain or
the release count going stale now forces `RECONSTRUCTING` — one shared
signal for the whole struct, not a second, field-specific one. When
`CURRENT`, `ReleaseLinks` is verified fresh, never an ambiguous empty slice.
The positive control matches the standard the `AMBIGUOUS` fix already set:
a test proves a fresh `LinkRelease` is invisible under `LoadHead` until an
explicit `RebuildHead`, and then genuinely visible on the very next
`LoadHead` call — recovery proven reachable, not merely asserted.

## 3. The six integrations, restated precisely because the list is what keeps this honest

Coordinator wiring makes `Store.Outcomes` real in production — that is
**one of integration 2's two gating conditions**, not integration 2 itself.
`ClaimedOutcomeID` still has no real producer. Five of six integrations
remain fully open; the sixth is now half-real, stated as exactly that:

| # | Integration | Status |
|---|---|---|
| 1 | Real interpretation caller for `AdmitInterpretationClaim` + a real `claimed_outcome_id` on a real RPC call | **OPEN** |
| 2 | `ReleaseAction` → `LinkRelease`/`Head` checks | **Wired and verified at the code level; `Store.Outcomes` now real in production; still open overall — no real caller without (1)** |
| 3 | Supervisor's admission/effect-execution boundaries | **OPEN — not this stream's to wire** |
| 4 | Real CLI reader/`RebindCaller` (reconciler) | **OPEN — different system** |
| 5 | Independently-produced `ReceiptSource` (reconciler) | **OPEN — different system** |
| 6 | Controller scheduling for `ReconcileOnce` (reconciler) | **OPEN — different system** |

## 4. Open, and not mine to clear

The Principal's own isolated rerun of this round's new staleness-detection
tests. Integration 1, the root gap behind every "wired but unexercised"
finding in this SOW and its predecessors. The four items CI-66 explicitly
did not grade, named in section 1.
