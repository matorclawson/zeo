---
sow: runtime-fleet-ci
n: 4
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
restaufwand: 2
issue_first: false
supersedes: runtime-fleet-ci-SOW-3-pr-opened-release-fragment-fixed.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
requested_by: Master zeoruntime-master-g5, relaying Sparring verdict at org@bbbaa786
last_head_sow_repo: 6741cd054b015f8ab17390df8e7d875b7625610d
last_head_work_repo: 2032f196d31155e3e1178c796c4cffe146d63c28
ledger:
  - claim: sparring-verdict-b1-live-base-ref
    state: SHIPPED
    commit: zero-employee@54cd913
    check: "TestFleetDiscoveryUsesLiveBaseRefNotPRObjectField (fleet_discovery_test.go) -- fixture deliberately diverges the PR object's base.sha from the live base-ref lookup and asserts the frozen request uses the live value. go test ./internal/delivery/... -run TestFleet -> 21/21 pass."
    gate: "go test ./internal/delivery/... -run TestFleet"
  - claim: sparring-verdict-b2-ticker-logs-held-findings
    state: SHIPPED
    commit: zero-employee@54cd913
    check: "internal/service/fleet_ci.go runFleetCI now logs every report.Held entry individually and persists the full report via FleetCIStore.RecordDiscoveryReport; fleetci.status surfaces it. go build/go vet clean; behavioral proof of the ticker itself is not independently tested here (no existing internal/service fleet_ci_test.go harness to extend within this session's remaining time) -- the logging/persistence code path is exercised only by inspection and by the underlying FleetDiscoverCI/RecordDiscoveryReport unit tests, not an end-to-end ticker test. Named honestly as a narrower proof than the code claims."
    gate: "go build ./... && go vet ./..."
  - claim: sparring-verdict-b3-live-ruleset-enumeration
    state: SHIPPED
    commit: zero-employee@54cd913
    check: "VerifyFleetCongruence now calls fleetListBranchRulesetIDs (GET /repos/{owner}/{repo}/rulesets) and reports RULESET_NOT_ENROLLED for any live active enforced ruleset a policy's own bindings never named. Existing 7 congruence tests still pass unmodified in behavior (their fixtures declare no undeclared rulesets); go test ./internal/delivery/... -run TestFleet -> 21/21 pass."
    gate: "go test ./internal/delivery/... -run TestFleet"
  - claim: sparring-verdict-b4-promote-plan-availability
    state: SHIPPED
    commit: zero-employee@54cd913
    check: "FleetCIStore.Promote now takes localci.Store and refuses (FleetCongruencePlanUnavailable, blocking) when a check binding's plan does not resolve locally or its Repository disagrees. TestFleetDiscoveryPlanUnavailableIsExplicitlyHeld covers the discovery-time companion finding (FleetHeldPlanUnavailable)."
    gate: "go test ./internal/delivery/... -run TestFleet"
  - claim: sparring-verdict-r2-fleet-wide-bounds-consistency
    state: SHIPPED
    commit: zero-employee@54cd913
    check: "FleetCIStore.Install refuses a second policy declaring a different MaxConcurrentRunsGlobal or MaxAggregatePendingSourceBytes than any other installed policy (fleetci.global_bounds_mismatch). TestFleetInstallRefusesMismatchedGlobalBounds. The MaxPendingRequests-vs-MaxConcurrentRunsGlobal unreachability this same verdict named is documented in code and pinned by TestFleetDiscoveryConcurrentGlobalBoundFiresBeforePendingBound, not silently left for a future reader."
    gate: "go test ./internal/delivery/... -run TestFleet"
  - claim: amendment-7-streaming-source-budget
    state: SHIPPED
    commit: zero-employee@54cd913
    check: "internal/localci/frozen.go's PrepareFrozen now takes io.Reader + maxBytes, streaming through a new writeFleetSourceStream (abort-during-read via io.LimitReader(src, limit+1) plus a post-copy size check, never a full in-memory buffer); internal/delivery/fleet_freeze.go's FreezeFleetSource now returns a file path + cleanup instead of []byte, with an explicit FetchTimeoutSeconds-bounded git-fetch step. FleetBounds gained MaxAggregatePendingSourceBytes and FetchTimeoutSeconds, validated per RULING-432 (1 GiB per-request ceiling, 8 GiB aggregate ceiling as a configured field). fleetPendingSourceBytes + a pre-fetch conservative admission check enforce the aggregate budget. TestFleetDiscoveryAggregatePendingBytesBoundHoldsExplicitly. Legacy internal/localci/blob.go's writeBlob/maxSourceBytes (256 MiB) is byte-for-byte untouched -- verified by inspection, no diff against that file this session."
    gate: "go build ./... && go vet ./... && go test ./internal/delivery/... ./internal/localci/... -run TestFleet"
  - claim: pr-brief-rewritten-and-pr-comment-posted
    state: SHIPPED
    commit: zero-employee@99bebe3
    check: "docs/fleet-ci-enrollment-policy-pr-brief.md rewritten: accurate two-unit scope (fleet CI + native macOS worker, path-disjoint, listed explicitly), states Sparring's verdict covers the fleet unit only, names B1-B4 and R1-R5 status, corrects the Ducktyper size claim (456.3 MiB now fits the new 1 GiB per-request ceiling; it is simply not yet enrolled). Since this seat's grant profile supports gh pr create/comment/review/merge but NOT pr edit, the live PR description (a snapshot from creation time) could not be updated directly -- a correction comment pointing to the rewritten file was posted instead: https://github.com/rodriveracom/zero-employee/pull/109#issuecomment-5609446482, body committed at zero-employee@2032f19 (docs/pr-comments/pr109-scope-correction-2026-09-09.md), byte-verified against git cat-file blob HEAD before posting."
    gate: "none — editorial completeness, human-verified; gh pr comment exit 0 with a real comment URL is the mechanical evidence"
  - claim: sparring-verdict-r1-cross-host-conflict-detection
    state: FINDING
    commit: "none — deliberately not built this rev"
    check: "none — R1 is explicitly named by Master as binding before enrollment acceptance, not before this merge. Not attempted this session; recorded as an open item in the PR brief and this ledger rather than silently deferred."
open_questions: []
restaufwand_detail: |
  R1 (cross-host same-external_id conflict handling, code-level) and R3/R4
  (the real-provider behavioral suite: exact-SHA fetch against real GitHub
  upload-pack, real publish + independent readback under a genuinely
  checks:write-only token, B1's base.sha semantics already closed by the
  live-ref fix, the PR669 fixture run live against a staged enrollment) are
  explicitly named, not-yet-built, pre-enrollment-acceptance items. Standing
  by for Principal's repeat isolated make verify against 2032f196, and for
  Sparring's re-review of the B1-B4/R2 fixes.
---

# Sparring verdict B1-B4/R2 fixed; amendment 7 (streaming source budget) landed; PR brief corrected

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** HELD

Continues SOW-3. Master relayed Sparring's committed verdict on `54dd794`
(`org@bbbaa786`, `ruling/SPARRING-VERDICT-FLEET-CI-FIRST-UNIT-54dd794-2026-09-09.md`)
— APPROVE WITH BLOCKERS, meaning no acceptance while B1/B2 stand — plus R2's
fleet-wide-bounds finding and R5's ruling that the PR brief must describe
the actual two-unit branch snapshot. In the same directive Master unheld
amendment 7 against RULING-432's numbers. All addressed in one pass since
the fixes and amendment 7 touch the same functions in `fleet_discovery.go`.

## B1 — live base ref, not the PR object's base.sha

Sparring read `fleet_discovery.go`'s then-current lines 379/390/399/413 and
found every one keyed off `pull.Base.SHA` — the PR object's own reported
field, which GitHub does not document as tracking the live base branch tip
— while the SAME package's `live_candidate.go:182` already reads the live
ref instead. Worse, the test at the time hardcoded an identical SHA on both
the PR-object field and the (nonexistent) live-ref check, making the
assertion provably circular.

Fixed: `fleetProcessCandidate` now reads `liveBaseSHA` once per candidate
via `c.RefSHA(ctx, p.Repository, "refs/heads/"+pull.Base.Ref)` — the
discovery client's own `contents:read`-scoped method — and every downstream
use (dedup key, supersede detection, freeze, `PrepareFrozen`) uses that
value, never `pull.Base.SHA`. The test fixture (`fleetPull.LiveBaseSHA`) now
deliberately diverges the two fields (PR object base.sha is a distinct `c`x40
constant; the live-ref default is `b`x40) so a regression back to the PR
field produces a visibly wrong assertion instead of a coincidental pass.
`TestFleetDiscoveryUsesLiveBaseRefNotPRObjectField` is the direct proof.

## B2 — every held finding logged, and persisted

`internal/service/fleet_ci.go`'s `runFleetCI` ticker logged only the
top-level `err` from `FleetDiscoverCI`, discarding `report.Held` — the typed,
never-silent taxonomy the whole B-genre of fixes exists to guarantee —
every single tick. Fixed: every held candidate is now logged individually
(`c.Logger.Warn`, repository/policy/PR/reason/detail), and the full report
is persisted via a new `FleetCIStore.RecordDiscoveryReport`/`LastDiscoveryReport`
pair, surfaced through `fleetci.status`. Honestly noted in the ledger: this
is proven by inspection and by the underlying unit tests, not by a new
end-to-end ticker test — building one was out of reach this session without
an existing `internal/service` fleet-ticker test harness to extend.

## B3 — congruence enumerates live rulesets, not only self-declared ones

`VerifyFleetCongruence` previously only ever read rulesets a policy's own
`Checks[].RulesetID` bindings named — Sparring's point: a live, active,
enforced ruleset the policy never mentions contributes nothing to the
report, so `Congruent()` can pass while an uncoverable required check sits
on the repository. Fixed: a new `fleetListBranchRulesetIDs`
(`GET /repos/{owner}/{repo}/rulesets`) enumerates every live branch ruleset;
any one not already covered by a declared binding is checked the same way
and reported `RULESET_NOT_ENROLLED` (blocking) for each of its required
checks.

## B4 — Promote verifies plan availability, not only the live ruleset

`FleetCIStore.Promote` now takes `localci.Store` and, for every check
binding, confirms the named plan resolves locally with a matching
`Repository` — refusing promotion (`FleetCongruencePlanUnavailable`,
blocking) otherwise. `fleetProcessCandidate` already had the discovery-time
companion (`FleetHeldPlanUnavailable`, this same rev) so the same condition
is now visible at both promotion time and every discovery tick, never only
one or neither.

## R2 — fleet-wide bounds are enforced fleet-wide

`MaxConcurrentRunsGlobal` and the new `MaxAggregatePendingSourceBytes` are
declared per policy but meant as ONE number for the whole fleet; `Install`
now refuses a second policy declaring a different value for either field.
The separate, narrower R2 point — that `MaxPendingRequests >=
MaxConcurrentRunsGlobal` plus a single unified in-flight counter makes
`FleetHeldBoundsPending` structurally unreachable — is documented in code
and pinned by `TestFleetDiscoveryConcurrentGlobalBoundFiresBeforePendingBound`
rather than silently re-derivable-only-from-reading-the-code.

## Amendment 7 — streaming source acquisition against RULING-432

`internal/localci/frozen.go`'s `PrepareFrozen` now takes `io.Reader` +
`maxBytes` instead of a pre-loaded `[]byte`, streaming through a new
`writeFleetSourceStream` that aborts DURING the copy
(`io.LimitReader(src, limit+1)` plus a post-copy size check) rather than
after a full in-memory load — never buffering a multi-hundred-MB source
whole. `internal/delivery/fleet_freeze.go`'s `FreezeFleetSource` now returns
a file path and a cleanup function instead of bytes, with an explicit,
configured `FetchTimeoutSeconds` bounding the git-fetch step independently
of the caller's ambient context. `FleetBounds` gained
`MaxAggregatePendingSourceBytes` (8 GiB, RULING-432) and
`FetchTimeoutSeconds`; `MaxSourceBytes`'s ceiling raised from the legacy
256 MiB to RULING-432's ruled 1 GiB per request — the legacy
`internal/localci/blob.go` `writeBlob`/`maxSourceBytes` (256 MiB) is
byte-for-byte untouched, confirmed by inspection (no diff against that file
this session). `fleetPendingSourceBytes` sums on-disk frozen-source size
across every non-terminal request; a new pre-fetch admission check refuses
(`FleetHeldBoundsAggregatePending`) a candidate whose conservative
worst-case size (existing pending bytes + the policy's own
`MaxSourceBytes`) would exceed the aggregate budget, before a fetch is ever
spent on it.

Consequence for Ducktyper, corrected in the PR brief: its measured 456.3 MiB
now fits comfortably under the new 1 GiB per-request ceiling. It is simply
not yet enrolled (no policy/plan installed) — a bulk-enrollment sequencing
question, not a size blocker of this unit.

## R5 — PR brief rewritten; live description corrected via comment

`docs/fleet-ci-enrollment-policy-pr-brief.md` rewritten to describe the
actual branch snapshot: both units named, native paths listed explicitly as
`runtime-native-worker`'s own (no claims made about that code), Sparring's
verdict stated as covering the fleet unit only, B1-B4/R1-R5 status named.
This seat's `propose` grant supports `gh pr create/comment/review/merge` but
not `pr edit` — the live PR description is a creation-time snapshot this
seat cannot rewrite in place — so a correction comment pointing at the
rewritten file was posted instead:
https://github.com/rodriveracom/zero-employee/pull/109#issuecomment-5609446482.

## Verification

`go build ./...`, `go vet ./...`, `gofmt` clean across every changed
package at `2032f196`. `go test ./internal/delivery/... -run TestFleet` —
21 of 21 pass (17 prior + `TestFleetDiscoveryUsesLiveBaseRefNotPRObjectField`,
`TestFleetDiscoveryPlanUnavailableIsExplicitlyHeld`,
`TestFleetDiscoveryAggregatePendingBytesBoundHoldsExplicitly`,
`TestFleetDiscoveryConcurrentGlobalBoundFiresBeforePendingBound`, plus
`TestFleetInstallRefusesMismatchedGlobalBounds` in a new
`fleet_policy_test.go`). `make verify`/the real git-plumbing path in
`fleet_freeze.go` remain unverifiable in this seat, per every prior SOW in
this chain — that finding is unchanged by this rev.

## Standing

R1 and R3/R4 are explicitly named, not-yet-built, pre-enrollment-acceptance
items per Master's own classification — not silently dropped, not
attempted this session. Standing by for Principal's repeat isolated
`make verify` against `2032f196` and for Sparring's re-review. All
decisions/ruling-requests this session are filed in the SOW chain: yes —
none new this rev beyond what is recorded above.
