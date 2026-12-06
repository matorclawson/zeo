# Runtime retained eighteen refs: full-object reconciliation

Created: 2026-09-12 · Status: SOURCE_RECONCILED_DISCLOSURE_PENDING

Compared complete positive object inventories for all 18 original heads against integration `1154a5096077f666b8cbcb96a234be01d08e7e37` plus advertised main `89bda71f293cbd571f0088fa50a3417ab508f40c`. Source union: 9,200 objects and 1,119 commits. Current union: 9,338 objects. Set difference: **195 commits, 553 trees, 6 blobs, 0 tags**. All 754 additional objects are absent from the accepted archive. Negative revision pruning was not used.

The six blobs occur only as mode 100644 Go source at four paths. Full source diffs account for them as older combinations of currently retained code. No extra Python or binary blob body is introduced by this object delta. This does not erase historical Python already reachable from current main, and does not independently approve historical disclosure.

| Additional blob | Path | Current integration blob | Source disposition |
|---|---|---|---|
| `1d41bdf0aa59655f1beae22f724081057698e82a` | `cmd/zeo-cutover/main.go` | `dc056afe8eb0ef664a546c314c77b572164ef429` | Later active implementation adds offline daemon approval and caller-envelope CLI usage. Existing daemon and CI dispatch remain. |
| `6204db30a95907b2754eeaf00209766bdc245de2` | `cmd/zeo-cutover/ci_policy.go` | `5caf8a1ef29f641a8b71fbba46d9852dfbe20616` | Later active implementation adds copied-plan offline CI approval flags and caller-envelope-sign dispatch; existing proof dispatch remains. |
| `908364330f3b4e6f6464447dcf8fb77fdcd28854` | `internal/runtimecutover/ci_policy_admission.go` | `1455123654fac9af87b641f41412edf51016c540` | Intermediate admission version predates separate observation/proof credential roles; 9083643 to a8c85c4 adds those restrictions and current 1455123 additionally validates pinned gh config contents. |
| `a8c85c471a999074348e7e0505b48e6c368e5a9f` | `internal/runtimecutover/ci_policy_admission.go` | `1455123654fac9af87b641f41412edf51016c540` | Later active implementation additionally validates pinned gh config contents after file custody/digest validation. |
| `cc5f833cb8c999d4d3bb13cccc22887f0b0ec6a1` | `cmd/zeo-cutover/ci_policy.go` | `5caf8a1ef29f641a8b71fbba46d9852dfbe20616` | Intermediate CLI version predates stage-proof/reconcile-proof dispatch; cc5f833 to 6204db3 adds that dispatch and current adds offline approval and caller-envelope dispatch. |
| `d604bab6743a2247ddba687b318cbc838ec934ec` | `internal/corpus/command.go` | `c9524e9a91ae3fad1545ec260badc74dcb2e1577` | Later active implementation adds RunWithVersion/version-aware human banner and accepts multiple ordinary lint paths. Existing Run API delegates with empty version. |

| Original branch | Exact tip | Additional commits / trees / blobs |
|---|---|---|
| `refs/heads/stream/go-only-app-support-20260911` | `0b109ee4c79326630875dd784ff7474ef744cc8a` | 21 / 58 / 0 |
| `refs/heads/stream/go-only-ci-base-retirement-20260911` | `72069c5496682d6cc2923dd40abd9a5362bd58b7` | 7 / 20 / 0 |
| `refs/heads/stream/go-only-ci-policy-20260912` | `e111491a04de3c04958a49011a431a56df4c0503` | 12 / 52 / 1 |
| `refs/heads/stream/go-only-ci-policy-callers-20260912` | `ce62f5bca2240bea0c17462e04c702c6a61e10c4` | 28 / 114 / 5 |
| `refs/heads/stream/go-only-ci-policy-pending-20260912` | `b4bd384730dc54e70d6f6754148a09702d300834` | 17 / 70 / 5 |
| `refs/heads/stream/go-only-corpus-20260911` | `1ff9a0b56e58a907ab2f8955cc46b0abd3aa2d4a` | 16 / 36 / 1 |
| `refs/heads/stream/go-only-corpus-mutations-20260911` | `5cba1aa69e128ab65c8625dba9c57597f1860a81` | 6 / 15 / 0 |
| `refs/heads/stream/go-only-cutover-readiness-20260912` | `1e481c63045e2f5690d89ea093385ddb833da7c7` | 1 / 3 / 0 |
| `refs/heads/stream/go-only-guest-boundary-20260911` | `d9e5dc52fa746b8817c6e9e28c4800cc38764398` | 7 / 24 / 0 |
| `refs/heads/stream/go-only-mcp-acceptance-20260911` | `ca15e6fbc2ee43bd32bbe7c814e89bbb9e12f41b` | 38 / 88 / 0 |
| `refs/heads/stream/go-only-offline-approval-20260912` | `3a7922f81a4811319acd22108e040fc77bfaba95` | 2 / 2 / 0 |
| `refs/heads/stream/go-only-org-preflight-20260912` | `c79ae2acd46def829305b10cc791b55eefa400e2` | 3 / 3 / 0 |
| `refs/heads/stream/go-only-orient-20260911` | `90a36aa59a619b051354e97c2c4aeabbf82871d8` | 10 / 30 / 0 |
| `refs/heads/stream/go-only-relay-20260911` | `0e81e65764598cac11b71339a689b626cba99d08` | 17 / 53 / 0 |
| `refs/heads/stream/go-only-relay-projection-20260911` | `8ce6a5474fa62a3223ed3a29284004851153f106` | 4 / 11 / 0 |
| `refs/heads/stream/go-only-retirement-binding-20260912` | `ea1bf2a36f88bdb34730aaf5aaad754629c0a2b6` | 1 / 1 / 0 |
| `refs/heads/stream/go-only-session-20260911` | `0a939c42f213ed4f788e1660a9a3faefc0ac6f33` | 5 / 17 / 0 |
| `refs/heads/stream/go-only-tooling-20260911` | `fcce962d457879ed36fddf899add4cfa01d512fb` | 11 / 27 / 0 |

Per-ref counts overlap and must not be summed. All eighteen old worktrees were already removed; these are retained local refs, with no further checkout space to reclaim.

Conditional ancestry-only eligibility: preserve every original head in ancestry while retaining exact integration tree `0c1a85e724758da6bd6855374ca1a7a8a41a7f26`. That tree has zero .py paths. Re-pin if integration advances. Before any publication, the independently commissioned disclosure review must clear the six blob bodies, 195 raw commit bodies/messages and ref metadata through the established review policy. Existing accepted archive custody does not include these additional objects. No disclosure or publication PASS is claimed here.

The existing zeo-archive-audit supports repeated exact --ref values and scans blobs, raw commit objects and tags. A complete isolated union scan can use --expected-commits 1119 and --expected-tip-files 0. Its full report must be retained and findings independently disposed; zero detector matches alone is not universal absence proof. No scanner or candidate code was executed on host by this reviewer.

Finite evidence: `/tmp/runtime-retained18-ancestry-eligibility-20260912-v1.json` records every additional OID/type/size, all six source SHA-256 values and every historical path/mode occurrence, all 195 raw commit/message hashes, both full inventory hashes, all original heads, active tree entries and archive membership.

No merge, branch deletion, worktree deletion, repository write, remote transfer, build or candidate execution performed. Private tmp reports only.
