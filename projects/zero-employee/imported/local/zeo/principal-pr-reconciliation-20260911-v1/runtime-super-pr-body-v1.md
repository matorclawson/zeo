Consolidates runtime recovery and the native Operator work into one review, including the runtime commits that had remained unpublished behind this PR. The combined tree retains the native workspace, local component management, financial preparation, document editing and capture publication, together with runtime ownership, durable outcomes, delivery and CI work. Companion governance and evidence review: [org-zeroemployeeorg#676](https://github.com/rodriveracom/org-zeroemployeeorg/pull/676).

| Source | Included commit |
| --- | --- |
| #109 runtime source, including 84 previously unpublished commits | `15c8fe7c24c3fc3a9c4ed2af9f4bf105ddbd96fa` |
| #108 native local components and workspace | `702098f3377a0f130cc168c21dc3a05aad019abb` |
| #110 internal operations and capture publication, including its three-commit continuation | `2d2728e48b7893ecd0cb835283704b9b1caa42c8` |
| Combined-gate authorization fixture repair | `7bb472db77f1f5ca345347cdd0243cefdc34a0e4` |

Aggregate: `ca268b7c15ac8a0c66bfbc425a8b9537c302d641`, containing current main `35b7d99f29d065c33f9df055dfa4d5051e94f57b`. All source histories remain reachable. Content reconciliation independently checked every changed source path. The shared Makefile preserves both runtime checks and the later App scripts and test suites; its reviewed blob is `2f3fe7fb47c1dabba88c8554f77319f500cbec82`. Eight App paths from #108 use their exact #110 descendants.

The first combined gate exposed three incorrectly initialized authorization fixtures: they claimed to test current outcomes without building a current head. The bounded repair initializes those fixtures through the real API, verifies cancellation explicitly, and adds separate unreconstructed and stale-head refusal controls. Production authorization behavior is unchanged.

Validation is bound to the combined work. Full isolated nonroot `make verify` must pass on `ca268b7`; its signed receipt is the prerequisite for publication. `make verify-operator-shell` passed all seven Swift suites, the full native build and strict local signature checks on `b824994`; the only subsequent difference is `internal/authorization/authorization_test.go`, with all App and Makefile inputs identical. Required GitHub checks are `ci/zeo/runtime` from the authorized delivery App and `macos-unit1` from GitHub Actions. Old individual PR approvals and checks do not approve this new combined head.

This is the operator-requested code consolidation for one runtime approval. Existing visual/accessibility, accountant qualification, real enrollment, runtime activation and launch/install holds remain explicit. No live daemon, seat authority, existing installation or protected main was changed by this reconciliation. The App owner's later uncommitted continuation is outside the agreed batch. Original PRs #108 and #110 close only after retained-content review and final checks; their branches and review history remain available.
