ZEO-RT-SOW-32. **The org CI worker cannot recover without this change, and this change cannot pass the org CI that the worker runs.** It needs the operator's merge without its required check, then a manual re-pin of the org worker (`org-worker-repin-1.sh`, in SOW-32).

**Why.**
- Before a worker starts, stops or reconciles, it proves it owns no running work. It lists the pipelines of every repository it admits, fifty per page, and reads the detail of each pipeline that is pending or running.
- Every provider response was bounded at 1 MiB. The org repo's first page is now **1,096,416 bytes**: its pipelines list many changed files, and one pipeline's detail alone is 329 KB.
- So the proof fails with `ci.worker_provider_response_invalid`, and the org worker can't reconcile or restart. Its reconcile refused this way at 13:21:12Z.
- A read-only diagnostic through the worker's own client measured each response. It printed sizes and decode results only.

**What changes:**
- The listing and detail reads of the quiescence proof (`repositoryInventory`) are bounded at **32 MiB**. Every other provider call keeps 1 MiB.
- New `authorityjson.DecodeProjectionBounded` is `DecodeProjection` with a size bound chosen by the caller, at most 64 MiB. Every other rule is unchanged: ambiguous and case-folded duplicate keys, invalid UTF-8, trailing values and excessive nesting are still refused.

**Tests:**
- The bounded decode accepts 2 MiB only under a 4 MiB bound, refuses bounds out of range, and still refuses a case-folded duplicate key.
- `providerQuiescent` reads a 1.49 MB page of fifty pipelines with changed files, and ordinary provider calls still refuse it.

**Verified read-only against the live provider:**
- Current code: `ci.worker_provider_response_invalid`.
- This change: `ci.worker_owned_execution_active`. It reads through, and the only blocker left is #152's pipeline 140, which is orphaned on agent 4.

**Qualification.** An isolated zeoci run PASSED on this exact head `8dff1ee5` (base `c5f539ee`), 2026-09-24T13:27:41Z to 13:39:24Z:
- request `881935847219636cf6f2043c8ba8e5c9f555f35619c257b1068bdd7dfb92867c`;
- plan `ci-review-8dff1ee5-v1` (digest `7d17687f…`);
- log `1ac352d8…`, `make verify GREEN`;
- `internal/authorityjson` ×5 and the inventory and admission tests ×5 under race.

The branch was pushed through `zeo publish`, bound to receipt `9be8c41d…`.

**`ci/zeo/runtime` will not run on this PR while the org worker is blocked.** The way out, per SOW-32:
1. The operator cancels pipeline 140 and sets the freeze.
2. The operator approves this head and merges it without the required check (a ruleset bypass).
3. ZEO-RT builds the merge on zeoci and stages it.
4. The operator runs `org-worker-repin-1.sh`. It signs the build, swaps the org worker slot, runs the reconcile, and waits for ENABLED. It was tested in a sandbox over five scenarios.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
