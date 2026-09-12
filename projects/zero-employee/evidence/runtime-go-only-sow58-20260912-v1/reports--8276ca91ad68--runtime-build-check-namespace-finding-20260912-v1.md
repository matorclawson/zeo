**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — PROPOSED FUTURE PLAN CONVENTION

# Keep build-only receipts separate from the required runtime gate

The observed v30 publication refusal follows the current supersession contract correctly. The defect is in plan authoring: a later Darwin package-input build claims the same check context as the complete runtime gate. Do not weaken supersession, retry an older receipt past the guard, publish the build-only receipt as full-gate proof, edit signed historical plans, or relabel their receipts. The Principal's admitted recovery is a fresh generation of the unchanged full v30 plan after the build finished; this report neither executes nor overrides that recovery.

## Exact collision and evidence

Source inspected read-only at fdd4b87a8f882f2402f6b58795f4bb247101c43f. internal/delivery/local_ci.go:95–104 scans every request and rejects an older receipt when repository, head SHA and plan CheckName match a later request. It does not compare plan ID, plan digest, generation, command scope or success state. That is why changing only the producer's descriptive ID or generation cannot fix this collision. The refusal occurs before OpenPolicyClient, so this source path does not obtain provider credentials or send a provider request. The Principal reported the actual ci.receipt_superseded outcome; this review independently verified its exact branch condition against stored data, not by invoking publication.

Both requests target rodriveracom/zero-employee at fdd4b87a8f882f2402f6b58795f4bb247101c43f, base89bda71f293cbd571f0088fa50a3417ab508f40c and source bundle digest23ae45a925f4e21f996736c6205e99fcddb8bb36fb0431efa12ceb5cca696e7a. Both plans name ci/zeo/runtime.

- Complete gate: request0df8023f12a58257fb5f179c6e687679f4530464fab8dded10fa615c2ffb8594, plan runtime-go-only-full-gate-20260912-v30, canonical plan digest5fd40e3d6ff6e6a6b0b6d33198dc36c826f90d791907625f02737b70247531da, generation runtime-release-and-bootstrap-fdd4b87-v1, created2026-09-12T19:45:17.641249Z. Stored receipt reports PASSED at19:51:18.724011Z. Receipt file SHA256 d2d4041e58f5162caf084050c73f37310c5fd2e333e2caf2444fe55027695367. Full38019-byte log independently hashed fb85a53726b11e0b19fae1f09dc6a03b471a079810dea5524514ddd68aea978a, matching the stored receipt.
- Build only: requestf35729ee6075dc6dcf505457fa0120ce647d4845d39468721a5a18ea16a9b386, plan runtime-fdd-darwin-package-input-20260912-v1, canonical plan digest661593a0d742aff253db60dcac9283df97ffeb454576812d7b55593cb7df3a3c, generation darwin-package-fdd-v1, created2026-09-12T20:05:01.146697Z. Stored receipt reports PASSED at20:06:10.278713Z. Receipt file SHA2565955b8997665692640fd6e6d336e1bc70025643bac244aec4dd0caeef9c6a773. Full11965-byte log independently hashed4a85d5392b10605a1fe709ff78dff9b1c4e9568d2834ce472ebd89cdf24d4163, matching the stored receipt.

Custody root is /Users/rodbot/.local/share/zeo/go-only-migration-20260911/local-ci with plans/ and requests/ as usual. This read did not independently verify receipt signatures or rerun either workload; their actual qualification was previously received by the Principal. Hash comparisons here identify exact stored evidence.

## Actual producer convention

Read complete /tmp/zeo-runtime-fdd-darwin-package-input-build-20260912-v1.sh, SHA2560c1b439b5797e2e98dbe7aed1889d1a1a595ffc30eea237db90b0ba93c88c52e, and its preparation report. This script asserts exact clean fdd, builds nine Darwin arm64 commands and Linux inspection helpers, binds Go source/OS/architecture metadata, constructs the runtime archive and alias, inspects it, checks the package input names, and writes digest/source inventory. It does not run make verify or repeat the complete test/lint/race gate. Its successful build receipt is therefore valuable distribution evidence but cannot stand for the required full runtime check. The source-version/archive checks do not change that semantic distinction.

The prior195 package plan used the same inherited ci/zeo/runtime context. Its successor preparation report explicitly lists changes to plan ID, path and script, leaving that context untouched. This is a copied plan convention, not a runtime-assigned default: Plan.CheckName is an explicit JSON field and internal/localci/model.go:54 only validates the ci/zeo/ namespace and bounds, not the meaning of commands. The publisher at local_ci.go:123 onward derives both remote check lookup and external ID from repository/head/check, so scope separation is also needed at the provider identity layer.

At this snapshot there are99 installed plans:89 use ci/zeo/runtime. Eleven plan IDs contain build or package-input; nine of those use ci/zeo/runtime, while two archive-appendix build plans already use ci/zeo/archive-appendix. This is a name-based inventory signal, not a claim that all89 contexts or all nine scripts were semantically audited. The nine candidate families are native-custody-instruments-build v2/v3, hosted-bootstrap-build v1/v2, clean-root-build three revisions, and runtime195/fdd Darwin package-input v1. Earlier chat shorthand said ten reused names; the complete parsed count is nine. Only the current fdd producer and complete v30 shell were read fully for this bounded causal finding.

## Proposed durable convention

Reserve ci/zeo/runtime for the independently admitted complete runtime gate that supports the existing required branch-protection context. Keep that context stable through source and plan revisions. Build-only plans must use a separate stable semantic context before they are installed or prepared:

| Workload | Proposed context |
| --- | --- |
| Complete runtime gate | ci/zeo/runtime |
| Darwin arm64 runtime distribution input build | ci/zeo/build/runtime-distribution/darwin-arm64 |
| Other individual platform distribution build | ci/zeo/build/runtime-distribution/OS-ARCH |
| All-platform distribution build | ci/zeo/build/runtime-distribution/all-platforms |
| Hosted helper-only build | ci/zeo/build/hosted-bootstrap |
| Native custody proof-instrument build | ci/zeo/build/native-custody-instruments |
| Clean-root proof-instrument build | ci/zeo/build/clean-root-instrument |

Dates, source commits and execution attempts belong in the immutable plan ID, source binding and generation, not the remote check name. Revisions of the same workload should still supersede older evidence for that same context. Distinct proof purposes must not supersede each other merely because they share a source commit. A platform-specific receiving gate should use a separately admitted receiving context, not promote its build context to evidence of execution.

For the next Darwin build, create a new versioned plan with the reviewed check_name change and new ID; preserve all commands/toolchain/source pins unless separately changed. Capture its new canonical digest and fresh request/receipt. Do not mutate v1, reuse its signature, or publish f357 under a new name. New build contexts are supplementary and must not be added to or substituted for existing required full-gate checks without an explicit policy decision.

The durable authoring checklist belongs with the private org plan generator/runbook: require an explicit workload purpose and reviewed context mapping before local-ci plan installation; never derive authority by scanning for a make verify substring or accepting a candidate's self-declared full-gate flag. If a mechanical authoring guard is later commissioned, compare admitted plan/context pairs and refuse a build-purpose plan assigned the reserved context. Such a guard is not implemented by this finding and is not needed to alter the product source merely to author the next plan correctly.

A future behavior test should create an older full-gate request and a newer build request for the same repo/head: a distinct build context must leave full-gate publication eligible; a newer true full-gate request must still supersede it; build receipt publication must retain only its own context. Check these through the existing CIReceiptReader and provider fixture, not by weakening timestamps or stubbing away the guard. Existing receipts remain immutable inputs throughout.

## Scope

No source, plan, request, receipt, branch, provider rule, check run, installation or credential state was changed; no candidate program ran. This report creates only a new immutable /tmp finding. The Principal separately reports PR114 merged at07238c919d865e40e75d1f55e5b308ebe81066f8 and current PR115 atfdd; that newer main does not change the frozen local collision predicate and is not revalidated by this audit. Actual rerun/publication results belong in their new receipt records.
