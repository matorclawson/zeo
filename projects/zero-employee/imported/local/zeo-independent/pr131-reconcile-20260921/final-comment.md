**PR131 conflicts and remaining checks resolved.** Published head 5e0ba6fb0dd65d0a3ee5db9356477bff32f29e45 through signed-receipt verification. GitHub now reports MERGEABLE, REVIEW_REQUIRED. All current checks pass; no failing/pending check remains on that head.

| Check | Result | Execution |
|---|---|---|
| ci/woodpecker/pr/runtime-go-v1 | success | pipeline51/workflow130/agent4 |
| ci/woodpecker/manual/runtime-go-v1 | success | pipeline53/workflow133/agent4 |
| ci/zeo/runtime | success | check106192464500, App4796237 |

Fresh pipeline53 has rerun_count0 and full make verify GREEN. Signed runtime request ee7cb06a6a52df4afbecedf37adb1c3fca3d08f1863bd66c97c4d206b2db23e8 is PASSED/exit0. GitHub check output.summary and runtime publication receipt_digest both equal sha256:05c873f1133ada0427daa41c30544233b7790955909c8cd122856c168933cb62; signed evidence log digest35ed0e0b304b09d8b7fa762980694dbb6f2545cb31d0b5f6f1d81b8560b980d0.

Pipeline52 also passed but was a provider rerun (rerun_count1). The runtime correctly refused attestation with ci.server_outcome_unavailable under server_policy.go126. A fresh runtime request, generation priority-fixed-attest-20260921-1, produced53; no verifier predicate or receipt was bypassed. Provider restarts repaired legacy status contexts, while fresh runtime execution supplied admissible attestation.

PR132 also remains attested on exact58d06c7aed009c90b3fdf3458827a10d5e42e2a1: pipeline49/workflow127/agent4; check106192438470, App4796237, success; request1ab14decb7343f13e587da2ec9ef34ec1c16eb3d93f1e9ac6dbffa12b6c251bf; receipt digestsha256:cb402f0c9c5cd5c2538586264906dd7ff0d5e595942ab1688f1123240132d847 matches GitHub. Controller report02:57:35.233862Z records both PRs and main PASSED.

The PR131 merge preserves main's newer worker safeguards; all code/tests/workflows match main. Its sole remaining source diff is the corrected SOW43 document. All nine Actions workflows are manual-only; historical failures on8305fd3c were not rerun or falsified.

Operational delta: active worker plist remains the retained worker-priority-fix/worker.plist (SHA7ff73bfe7370777a13e8d7557c6bc00138b0eaec6e28eddef64e1ca04f5b2a13), with Standard scheduling and LowPriorityIO=false. Same binary54800dd4, policy5253385d, guest limits, pinned volumes, reserves and10s identity timeout. Worker stayed active across successful51,52,53; no further park observed after this change. Scheduling delay remains a supported hypothesis, not a recovered original error. F-21 diagnostics and C-1 remain required engineering work. Independent observer completed480 reads in~21min,0errors,max311ms and exited.

No merge, ruleset edit, credential change, bootstrap revocation or DuckTyper action. Act8 is evidenced for PR132; Act9 still outstanding, so SOW01 is not declared SHIPPED. R-21's current-binary limitation remains: later main movement with another admitted stale-base PR can re-hold discovery. No source-discovery code patch has been smuggled into this repair.
