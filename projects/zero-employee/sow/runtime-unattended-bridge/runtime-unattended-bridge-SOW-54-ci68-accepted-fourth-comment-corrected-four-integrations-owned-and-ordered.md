---
sow: runtime-unattended-bridge
n: 54
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 53
resolved_by: "ruling: RULING-446"
status: PROGRESS
lifecycle: DECISION-RECORD
issue_first: true
requested_by: "Master: CI-68 passed (full make verify as nobody, 1330 Python passes plus one structural skip, registry, distribution, static host-safety, full Go race gate; the unchanged archived CI-62/CI-63 probes passed again including legitimate release replay after clock advance) -- accepted at 549efae75f7cdc82a8fd6322eccb7350eb60ddb7, request f5636903d8d50a27533cd5dad020cd75217efe153816fffd0a82d5fa5333a719, log 36726 bytes SHA256 c5c63238b75acb80a7ee40007255f606b4e4ad52e7f56f092093d2e8a188794c. One defect in the accepted work: ListReleaseLinks' own comment still described the rejected never-serve-from-cache policy (Option 2) after Option 1 shipped -- the fourth comment in this package to outrun its code, after the types.go/store.go contradiction, the head.go ghosts, and the borrowed fourteen-fake-tests claim. Instructed to correct it in the next owned revision and ask once, deliberately, whether anything else in the package documents an unshipped policy. Separately, Master is now sequencing the six named-open integrations by owning stream rather than leaving them an indefinite other-system resting state: four assigned to runtime-unattended-bridge (real interpretation caller; ReleaseAction to LinkRelease plus the ClaimedOutcomeID producer, already half-real; real CLI reader/RebindCaller for the reconciler; scheduler integration by proximity to the reconciler, scoped and returned before building), two explicitly NOT this stream's (runtime-bridge-supervisor's own admission/effect-boundary wiring, and the independently-produced ReceiptSource, which must not be minted by the component that consumes it). Instructed not to start any of the four until CI-68's acceptance is filed forward and this chain states which four are held, then take them in this stream's own order and report it."
binds: [operator-runtime-restoration]
done_when: "Master clears the proposed order and item 4's returned scope, or corrects either before work begins"
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 3a685076
last_head_work_repo: 8ff00a7a85a750b51647ae653bba1ed78dab40c5
ledger:
  - claim: ci68-acceptance-closed-forward
    state: SHIPPED
    commit: "zero-employee@549efae75f7cdc82a8fd6322eccb7350eb60ddb7"
    gate: "Master's own relay of CI-68: full make verify as nobody (1330 Python passes plus one structural skip, registry, distribution, static host-safety, full Go race gate) plus the unchanged archived CI-62/CI-63 probes, including the specific case this round's own LinkedAt-preservation fix targeted -- legitimate release replay after a clock advance"
    check: "Request f5636903d8d50a27533cd5dad020cd75217efe153816fffd0a82d5fa5333a719, log 36726 bytes SHA256 c5c63238b75acb80a7ee40007255f606b4e4ad52e7f56f092093d2e8a188794c, relayed by Master, not independently re-verified by this stream this rev beyond re-reading the same identifiers. This is the SAME two-step proof pattern CI-66 set for CI-61/62/63 -- an unchanged adversarial probe reversing its own verdict against a repaired pin -- now run a second time against the ReleaseLinks staleness fix specifically. Closing this wait forward, per Master's own instruction, so the chain's next word is not still 'holding.'"
  - claim: fourth-comment-defect-corrected-forward-deliberate-audit-found-two-more
    state: SHIPPED
    commit: "zero-employee@8ff00a7a85a750b51647ae653bba1ed78dab40c5"
    gate: "gofmt -l, go vet, go build ./... across internal/outcomes and the whole module, on this host; not executed"
    check: "ListReleaseLinks' own doc comment argued the shipped design out of existence: it said LoadHead NEVER serves ReleaseLinks from its cache (Option 2, the design REJECTED on Master's own sharpening), when the actual shipped code (Option 1) has LoadHead serve ReleaseLinks whenever verified fresh via ReleaseLinkCount. Corrected forward, naming the rejected policy explicitly rather than deleting the history of it. Master's instruction to ask ONCE, DELIBERATELY, whether anything else in the package documents an unshipped policy was taken literally, not rhetorically -- a full grep sweep for 'never serve', 'does not serve', 'ALWAYS NIL', 'Option 1/2' and similar phrasing across every non-test file found two more real instances, both in doc.go: the integrations-named-open paragraph still enumerated two items from before Master's later four-and-two ownership ruling existed, and the test-coverage paragraph still said 'not yet confirmed passing by any independent run' after CI-68 (this very SOW's own first claim) already confirmed exactly that. Both corrected in the same commit, with the exact pins and CI numbers that settled them, so a reader of doc.go alone -- without this SOW chain -- gets the current, accurate state. The sweep found nothing further; four is the count, not a floor this stream stopped checking at."
  - claim: four-integrations-owned-named-in-this-order
    state: PROGRESS
    commit: self
    gate: "none -- an ownership and sequencing record, per Master's own instruction to state which four are held before starting any"
    check: "Master's own ownership ruling, restated here as the accountable record this stream's chain now carries, in the ORDER this stream proposes to take them and why: (1) REAL INTERPRETATION CALLER into AdmitInterpretationClaim -- FIRST, because it is the root gap behind every 'wired but unexercised' finding since SOW-43, and integration 2's own producer half cannot exist without it. (2) ReleaseAction/LinkRelease's OWN ClaimedOutcomeID PRODUCER -- SECOND, sequenced directly after (1) because it consumes (1)'s own output; the Store.Outcomes half is already real (coordinator wiring, SOW-51/52), so this item's remaining work is narrower than (1)'s. (3) REAL CLI READER / RebindCaller for the principal-rebind reconciler -- THIRD, an independent subsystem (decider native-session rebinding, unrelated to outcomes/interpretation) sequenced after (1)/(2) for focus, not because it depends on them. (4) SCHEDULER INTEGRATION for ReconcileOnce -- FOURTH, because it depends on (3): scheduling calls to a reconciler whose CLI-backed dependency does not yet exist would spin uselessly. NOT this stream's, stated so as not to be silently re-absorbed later: runtime-bridge-supervisor's own admission/effect-execution boundary wiring, and the independently-produced ReceiptSource the reconciler depends on -- a receipt a component mints for its own consumption proves nothing, which is this correlation's own founding defect, per Master's own words, preserved verbatim because they name the exact failure mode a self-minted receipt would repeat."
  - claim: item4-scope-returned-before-building-per-explicit-instruction
    state: RULING-REQUESTED
    commit: self
    gate: "none -- a scope proposal awaiting clearance, exactly as instructed"
    check: "Proposed scope, returned rather than built: a small, bounded polling function (illustratively, a Coordinator-owned goroutine calling PrincipalRebindReconciler.ReconcileOnce once at startup and then on a fixed ticker interval, logging each ReconcileOutcome, exiting cleanly on context cancellation) -- matching RULING-442's own literal requirement ('reconcile on startup and on every due retry') with NO added backoff, alerting, or metrics sophistication beyond a log line per outcome; that sophistication, if wanted, is explicitly named here as a SEPARATE, LARGER commission this stream is not assuming into scope. Two facts that bound this item further, stated so Master can judge whether the returned scope is right-sized: first, the scheduler is inert without item 3 (a real CLI reader/RebindCaller) already existing, since PrincipalAuthorityReader/RebindCaller have no production implementation yet -- sequencing item 4 after item 3 avoids ever shipping a scheduler that runs against fakes in production; second, the scheduler's own USEFUL operation additionally depends on runtime-bridge-supervisor's own independently-produced ReceiptSource, a cross-stream dependency this stream does not control the timeline of -- named here so a delay in that delivery is visibly supervisor's critical path, not silently absorbed as this stream's own slippage."
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** PROGRESS

# SOW-54 — CI-68 closed forward, a fourth comment corrected, four integrations owned and ordered

## 1. CI-68, closed forward

Accepted at `549efae75f7cdc82a8fd6322eccb7350eb60ddb7` — full `make verify`
as `nobody` plus the unchanged archived CI-62/CI-63 probes, including the
exact case this round's own `LinkedAt` preservation fixed. The chain's next
word is this SOW, not another hold.

## 2. The fourth comment, and the deliberate audit it triggered

`ListReleaseLinks` argued for a design this package does not ship. Corrected
forward. Asked once, deliberately, whether anything else in the package
carries the same drift — a full grep sweep of every non-test file for the
tell-tale phrasing found two more, both in `doc.go`: an integrations list
that predated Master's own later four-and-two ownership ruling, and a
test-coverage claim that predated CI-68's own confirmation. Both fixed in
the same commit, `8ff00a7`. The sweep found nothing further.

## 3. Four integrations, owned, in this stream's proposed order

1. **Real interpretation caller** — first; every other "wired but
   unexercised" finding traces back to this gap.
2. **`ReleaseAction`/`LinkRelease`'s own `ClaimedOutcomeID` producer** —
   second, directly consuming (1)'s output; `Store.Outcomes` is already
   real, so this item's remaining surface is narrower.
3. **Real CLI reader / `RebindCaller`** for the reconciler — third, an
   independent subsystem, sequenced here for focus.
4. **Scheduler integration** for `ReconcileOnce` — fourth, because it
   depends on (3) existing before it can run against anything real.

Not this stream's, named so they are not silently re-absorbed later:
supervisor's own admission/effect-boundary wiring, and the
independently-produced `ReceiptSource` — a receipt a component mints for
its own consumption proves nothing.

## 4. Item 4's scope, returned before building

A small, bounded startup-plus-ticker loop calling `ReconcileOnce` and
logging each outcome — nothing more. Explicitly NOT assuming backoff,
alerting, or metrics sophistication into this stream's own queue; that is a
separate, larger commission if wanted. Two dependencies named so a delay
reads as the right stream's critical path: item 3 must exist first, or the
scheduler runs against fakes; and supervisor's own `ReceiptSource` delivery
timeline is outside this stream's control.

## 5. Open, and not mine to clear

Master's clearance on the proposed order and item 4's returned scope. The
two integrations explicitly assigned elsewhere. CI-68's own scope limits
(SOW-52 section 1): the App's render, Option B, live retirement — none
touched by this round either.
