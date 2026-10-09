# Runtime archived patch review

Created: 2026-10-09. Status: FINDING. Comparison: Runtime main `8ab0e44ce54bc0a82c1a5eafbdd3c9040c354b85`.

All **301 previously unmatched commits** have an individual disposition, preserving ref, changed-path list, patch-family identifier and current-source evidence in [the CSV inventory](disposition-inventory-v1.csv) and [the JSON inventory](disposition-inventory-v1.json). They contain **251 distinct patch bodies**; the other **50 instances repeat archived patches**, rather than representing 50 additional features. These are stable patch identities, not a claim that every two different patch identities implement different behaviour.

The review identifies two confirmed Runtime source gaps and ten owner-scoped candidates. It does not establish that 301 useful features are missing. It also does not claim behavioural equivalence for evolved code merely because a function or test still exists.

## Complete accounting

These primary dispositions are mutually exclusive and sum to 301. Duplicate instances remain in their original disposition and retain their own provenance.

| Disposition | Commits | Decision |
| --- | ---: | --- |
| Complete final file state already in main | 32 | No source port. All changed paths have identical Git blobs, including deletions. |
| All identified changed Go functions identical | 22 | Keep current functions; imports, types, globals, deletions and non-Go changes are outside this proof. |
| Manually reviewed successor | 8 | Preserve current implementation and regression intention; do not restore obsolete surrounding code. |
| Evolved source and regression lineage | 147 | Keep archive and current successors; no additional port established. Specific behavioural differences require further bounded review. |
| Historical records | 78 | Retain exact documentary history; no old grant, script or receipt becomes current authority. |
| Owner review | 10 | Four Pomar CI commits and six App commits; preserve and obtain current owner comparison. |
| Confirmed source gap | 2 | Prepare narrow Runtime ports with current regressions and fresh qualification. |
| Superseded policy | 2 | Do not restore old retry/worker policies. Retain their history. |

Across all categories, 32 commits have complete final-state blob identity, and 51 have all identified changed Go functions token-identical. Those counts overlap; they must not be added. Of 2,133 changed historical Go function instances, 1,449 are token-identical in the current package. Eighty commits are documentary-only by path/component classification, including two already counted under complete final-state identity; the historical-records row therefore contains 78.

## Small ports worth doing

### Shared native source bound — `4b9e0f84e4dc`

Current `internal/cibounds/source.go` defines the existing complete-source ceiling as 1 GiB; `internal/nativeci/blob.go` consumes it and `internal/nativeci/source_bound_test.go` checks it. However, `internal/nativecontroller/protocol.go` still defines `MaxSourceBytes = 256 << 20`. That constant gates protected `Request.Validate` and file intake. A host-admitted source between 256 MiB and 1 GiB cannot pass the receiving controller's admission.

The archived patch makes the protected controller use the shared constant. Preserve its `TestProtectedSourceRequestBounds` intention. A narrow port should test 256 MiB, 256 MiB plus one, a representative 456 MiB request, 1 GiB and one byte above it, with zero rejected for a run and zero retained for observation. Request/framing tests can establish the boundary without allocating a GiB. Continue checking the complete source size; do not weaken digest, ownership, admission or log limits.

This is a **source-confirmed discrepancy**, not a newly executed failing test. Altering source does not authorise a larger live job, protected controller installation or renewed capacity packet.

### Safe slash-containing base refs — `21d4087d237c`

Current `internal/nativeci/model.go`, `internal/nativeci/store.go` and `internal/nativecontroller/protocol.go` reject slash-containing short branch names. The archived patch adds a shared conservative validator and regressions proving exact base/request identity and workflow destination. A legitimate stacked base such as `codex/native-app-extraction-20260918` remains unsupported.

Port the shared validation into today's request shape, retaining the ASCII/length bound and rejection of `HEAD`, arbitrary `refs/` destinations, revision expressions, empty or hidden components, `..`, trailing dots and `.lock` components. Keep workflow destinations exact and safely quoted. Tests should prove host/controller agreement, unsafe-ref refusal and differing request identities for differing bases. Do not hardcode `main` or weaken the release check.

Both ports belong in a small new Runtime PR based on verified current main. Historical gate results cannot qualify that new head; use the current shared host-lock qualification and trusted publisher. No source change or test run was made by this inventory review.

## Owner-scoped work to preserve

**Pomar CI: `e06710f97778`, `1b602e3f5f51`, `88e8266ba360`, `d17aa747b276`.** The old server-lifecycle/localci executor is absent: `processPomarCandidate`, the plan adapter and start/result-recording integration do not survive. The current `internal/pomarci` client does survive, with pinned signed results and signature, tamper, binding, conflict-resume and capacity controls. Existence of that client is not evidence that the old executor is invoked. Preserve same-attempt restart, commit-reach refusal, signed log/result verification, non-verdict refusal and old-receipt compatibility test intentions. Pomar has been asked whether the old candidate-to-Pomar route is still required or superseded by the current native delegate route. Restore no route until that question is answered; any port must follow the present contract and retain uncertainty rather than retry an unknown start.

**App inference prototype: `7e5345143acd`, `af435d78fb29`.** These preserve an unfinished local model/helper substrate, not a usable inference release. Model weights/signing are absent and the model-unavailable outcome remains explicit. Useful salvage includes rejecting corrupt model bytes before invoking the loader and helper isolation. App has been asked for current source/test anchors or a specific missing regression. Do not put the retired App tree back into Runtime.

**App installer venues and hygiene: `8828a4201a73`, `f3d4c781f787`, `f9a7e79957b3`, `8bb2c6aabee1`.** Preserve owned APFS alias controls and venue test intention for comparison with App's current source. Keep release staging artifacts outside tracked Runtime source. The separate artifact-removal commit `634abc75c497` has complete final-state identity with main and needs no port. Owner reports and historical venue receipts remain distinct from fresh Runtime reproduction.

## Apparent gaps already resolved by successors

The old doctrine-local path resolver at `d462c0188d7d`/`adc098f277d2` moved to `internal/physicalpath`. Doctrine calls it; present tests cover physical symlink prefixes across absent components, dot-dot, repeated links and cycles. Restoring a second resolver would duplicate existing machinery.

Private provider-custody functions in `072544f8aff1` now exist as exported `Custody` methods. Their projections distinguish pending transitions, incarnation mismatch, stop reconciliation and observed provider exit with tool termination unknown. Current native continuity and peer tests retain the fence/independence intent.

The old absence function in `087be47acf60` is split between local custody absence and deadline-bound external-volume observation. Continuation still requires the exact proven pre-supervision refusal. Current controls reject lost replies, uncertain exit, different failures and supervised custody. No general acquisition retry should be restored.

`5247aeb19d3e`'s checkpoint schema opt-in and 36-schema count survive in current contracts; service/standing-recovery tests evolved. The function-index audit was corrected to include contracts and all other tracked non-vendor Go packages. The first index's false absence for the contracts test is not carried into the inventory.

Python-era envelope/poll/batch patches `f61fe7b5ba4f`, `1087451d5662`, `85a15f6b7d38` have Go successors. Present controls cover hollow outcome/subject refusal, draft allowance confined to generation, installed poll-version diagnostics, per-target batch verdict parity, duplicate targets and missing-target preflight. Their old timing figures are not current Go benchmarks. Preserve these intentions within the current Runtime/Messenger and governance ownership boundaries.

## Policies to keep historical

`f3940157a511` holds after a second transient discovery failure. Current R-28a/R-29a explicitly requires transport backoff and notification without transport-induced hold; `TestServerTransportNeverHolds` exercises repeated failures. Restoring the older policy would regress today's policy.

`065be68d63d7` changes CI to four workers. The present shared-host route is constrained to two. An old performance experiment is not authority to change that route.

## Preservation and review limits

The fourteen exact `archive/branches/20261009/<old-branch>` tags were read back again from the provider. All 444 outside-main commits remain reachable; every one of the 301 inventory entries names a containing tag. Remote Runtime still has only `main`. The working head `0794dd024f306a1e8ddbd66dd6386ee1ebaa23c9` has the same tree as main `8ab0e44c`; it remained clean. Earlier independent restoration/full strict fsck and 24 dirty-file hash checks remain historical preservation evidence, not newly rerun behavioural gates.

The 147 evolved-source rows include custody, shutdown, startup/reseating, standing recovery, canonical checkpoint admission, supervision, native acquisition and org support tools. Their inventory contains individual changed functions and current same-name/exact-token locations. Representative source reviews confirm that the current shutdown retains unresolved owners, native recovery reserves/fences incarnations and rechecks authority after I/O, and current tests retain interruption, lost-ack, budget and unrelated-project control intentions. These observations do **not** establish full behavioural equivalence for every historical hunk. Types, globals, removals and non-Go changes require review if a specific port is proposed. Those rows remain preserved; they are not approved for deletion.

Historical acceptance packet, transcript-like log and old operation-script **contents were not re-inspected or copied**. Their documentary paths/OIDs/titles are sufficient to preserve them here. Any canonical records successor needs a bounded sanitisation review; no archived grant is refreshed by this inventory.

Current-source comparison and metadata checks used `GIT_OPTIONAL_LOCKS=0`. No heavy verification, provider execution, credential-store access, source merge, deployment, restart or runtime admission occurred. The useful immediate sequence is the two bounded Runtime regression ports, owner disposition of the ten App/Pomar candidates, then any specific behavioural delta identified in the retained evolved-source groups.
