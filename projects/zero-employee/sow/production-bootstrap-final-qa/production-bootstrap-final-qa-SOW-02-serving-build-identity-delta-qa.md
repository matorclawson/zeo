---
sow: production-bootstrap-final-qa
n: 2
schema_rev: 17
project: zero-employee
incarnation: 49d99973
created: '2026-09-06'
updated: '2026-09-06'
supersedes: 1
predecessor: production-bootstrap-final-qa-SOW-01-production-bootstrap-final-independent-qa.md
requested_by: "operator directive relayed by Principal zep5 2026-09-06"
status: FINDING
lifecycle: RECON
restaufwand: 0
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /private/tmp/org-production-bootstrap-final-qa
work_repo: rodriveracom/zero-employee
work_worktree: /private/tmp/runtime-production-bootstrap-final-qa-build-id
branch: stream/production-bootstrap-final-qa/sow-01
last_host: matormini-01.local
last_head_sow_repo: 893149e0d22d2f9ca00678bab31e63c8a34cd375
last_head_work_repo: 496206d8fd4ff905584f83754084ecbbd4609519
ledger:
  - claim: dynamic-clean-serving-build-identity-chain-passes-delta-qa
    state: FINDING
    commit: zero-employee@496206d8fd4ff905584f83754084ecbbd4609519
    check: "focused go test -race for buildidentity lifecycle service and cmd/zeo -> every named build-identity and transport test GREEN; unavailable, dirty, one-bit, ancestor-shaped, descendant-shaped, mixed-triad, and different-daemon cases refuse before persistence or provider effect"
    gate: "one exact clean executable revision is carried through request, capsules, immutable receipt, reviewed plan, status, and apply"
  - claim: prior-production-bootstrap-controls-and-full-gates-remain-green
    state: FINDING
    commit: zero-employee@496206d8fd4ff905584f83754084ecbbd4609519
    check: "focused prior launchd capsule triad collision replay renewal and CLI controls GREEN; go test -race -count=1 ./... -> every Go package GREEN; make verify -> 1092 Python passed, 1 documented unrelated skip, wheel and sdist isolation GREEN, every Go package GREEN"
    gate: "serving-build repair does not regress the accepted bootstrap floor"
  - claim: implementation-sow03-and-hosted-sow04-are-truthful-at-exact-heads
    state: FINDING
    commit: 011f61a9bf8394b1d7089183372efd6639e72e66
    check: "PR 556 headRefOid and remote branch equal 011f61a9bf8394b1d7089183372efd6639e72e66 with hosted zeo SUCCESS; PR 77 headRefOid and remote branch equal 496206d8fd4ff905584f83754084ecbbd4609519 with python go macos-unit1 and zeo SUCCESS"
    gate: "append-only implementation record remains HELD and grants no merge or production effect"
---

# Production bootstrap final independent QA — SOW-02 serving build identity PASS

> **Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `FINDING`

## 1. Verdict

Immutable runtime SHA `496206d8fd4ff905584f83754084ecbbd4609519`
receives an independent **PASS for the bounded serving-build identity repair and
the full prior production-bootstrap software scope**. Runtime PR #77 and org PR
#556 were verified against live remote refs before review. The runtime head was
unchanged throughout QA. No P0 or P1 defect was found.

This PASS is not Sparring approval, a ruling, merge authority, or production
authorization. No product file was edited. No daemon, provider, actor,
production path, reservation, binding, endpoint, occupancy, supervision, or
canary was touched. Every behavioral probe used the existing test harness and
temporary fixtures.

## 2. Executable-derived clean identity

`internal/buildidentity/buildidentity.go` obtains `vcs.revision` and
`vcs.modified` from Go's executable build metadata. It refuses absent build
information, missing or duplicate provenance keys, any revision outside exact
lowercase 40-hex, and a modified build. The production coordinator defaults to
this executable source; injection exists only as the deterministic test seam.

`TestExecutableSourceDerivesCleanVCSRevision` passed. The exact named refusal
test passed unavailable, missing-modified, dirty, malformed-revision, and
duplicate-revision cases. Status remains observable even for invalid identity,
but reserve and apply both call `Validate` and fail closed.

## 3. Identity carried through every boundary

`runtime_release_sha` is required by the strict reservation request and plan.
Each capsule must carry a syntactically valid revision equal to the request.
Reservation compares the request to the clean serving executable before taking
the transaction lock or deriving any persistence path. Its immutable receipt
copies that exact value, and reservation verification compares receipt to plan.
The status endpoint reports the same current identity and its availability and
modified facts. Apply compares the reviewed plan to the current clean serving
build before reservation verification, allocation verification, plan
persistence, endpoint persistence, or provider start.

The race-enabled status/receipt test proved equality across status, receipt and
plan. The existing CLI test proved the plan, including this field, crosses
prepare-to-apply unchanged and that prepare writes no endpoint or binding.
The exact identity preservation test again traced the complete plan through
activation and immutable replay.

## 4. Adversarial refusal matrix

`TestProductionAdmissionRuntimeReleaseMutationRefusesBeforePersistence` passed
all seven named cases: unavailable provenance, dirty provenance, one-bit request
drift, ancestor-shaped substitution, descendant-shaped substitution, one-bit
capsule drift, and mixed-triad revisions. Each case also asserted that neither
reservation journal directory nor reservation-ID index exists.

`TestProductionAdmissionReplayUnderDifferentDaemonBuildRefuses` proved a
stored reservation cannot replay under a different clean serving revision and
that the prior receipt bytes remain unchanged. The service-layer apply replay
test proved the same build mismatch yields zero provider starts and no recorded
admission. The coordinator API test independently proved unavailable and dirty
serving identities refuse before reservation persistence. No ancestry
interpretation exists: all valid-looking unequal hashes are ordinary exact
inequality and refuse.

## 5. Prior bootstrap controls and full gates

The focused race run also re-executed the earlier bootstrap floor: canonical
worktree and capsule paths including parent aliases; capsule target, branch and
HEAD matching; safe Principal and Claude modes; exact subject relationships;
immutable request, receipt and plan replay; reservation-versus-generic
linearization; partial-triad visibility and control refusal; crash recovery;
ownership renewal and restore fences; held directory identity across install;
and exact plist removal/restoration after detected drift. Every selected case
passed.

`go test -race -count=1 ./...` passed every Go package, including the new
`internal/buildidentity` package. `make verify` passed formatting, lint,
release-fragment validation, 1,092 Python tests, one explicit pre-existing
sibling-org digest-hook skip, isolated wheel/sdist installation, and every Go
package.

## 6. Implementation SOW review

SOW-03 at `f4ae831d117365b48b7de5e8bf50c977713cb545` accurately
records why the fixed ancestor constant was invalid, the executable-derived
replacement, the exact identity chain, named refusal tests, full gates, and the
closed effect boundary.

SOW-04 at final org head `011f61a9bf8394b1d7089183372efd6639e72e66`
accurately records hosted status and the transient macOS Unit 1 first attempt.
The unchanged launchd path passed before, passed this independent local focused
and full run, and passed the hosted A/A rerun, so the record correctly rejects a
deterministic build-identity regression. At final review, PR #77 is hosted green
at the exact runtime SHA and PR #556 is hosted green at the exact SOW-04 head.

## 7. Resume pointer and channel audit

Principal may accept or reject exactly runtime
`496206d8fd4ff905584f83754084ecbbd4609519` and separately decide merge and
production sequencing. Any runtime-head change requires a fresh functional
review. This PASS does not float with the branch.

All decisions, ruling requests, and findings from this QA continuation are
filed in this append-only SOW chain: yes. There is no ruling request.
