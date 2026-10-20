# Comicana current paired qualification and exact successor

sow: dt-comic-slides-SOW-01

Architect ruling msg-architect-20261020T064501Z-229116 (and platform disposition ans_ef7fd31bebce76b6) authorized normal paired CURRENT qualification: exact base then candidate, same environment, default timeouts and normal hooks. Acceptance criterion is no candidate failure absent from the base. Historical 77 UNKNOWN items remain UNKNOWN; this is not a reconstruction of their missing old execution envelopes.

Executed `node packages/cli/bin/dt.mjs verify` on exact clean base e787160d51319acc2d605f28946e406fe52b9e4e, then exact 57-file base+patch 5f070f69af03514d07a1e7c9eb8230a9e2a17648f55ab6393a90fa363e26ba17. Both actual dt exits are 2 (usage-error), child make exits 2. The base reached workspace tests and reports 83 distinct failed case labels. The original candidate introduced two media-root-lint errors in the atlas generator, then stopped before lint/typecheck/tests. That exact candidate FAILS the paired acceptance criterion. Its downstream phases were not executed; neither a shared exit code nor the earlier isolated green checks is a pass.

The original candidate and all earlier source/artifact archives remain immutable. A separate one-file correction uses existing @sa/render-cli/paths requireMediaRoot/joinMediaRoot for the atlas font lookup, replacing direct environment reads. No dependency manifests, lockfile, timeouts, hooks, tests, product art or gate assertions changed. Corrected complete replacement patch SHA256 6e4b2c3250907d68ce6509a1545e131774f3b27d519f96ce3fcde3a77ef6b519 still has 57 source files. `correction-from-5f070f69.patch` applies cleanly to the frozen predecessor; use it only on that predecessor, or use the complete corrected replacement patch on the base. Never apply both full and delta patches.

Ran the same complete normal gate on this corrected successor. It passes media-root-lint, repository lint and typecheck, reaches repository tests and exits 2 (usage-error). It has the SAME 83 workspace-qualified failing cases as the base, no added or removed case, and matching assertion/exception/timeout kinds. Thus this observed successor run meets the no-additional-failure comparison criterion; the full gate remains RED. Exact successor platform receiving and independent source review remain necessary; this is no commit/push/release authorization. Source remains staged, uncommitted and unpushed.

The common baseline failure groups are @sa/studio-web 2, @sa/cast-art-pipeline 18, @ducktyper/cli 17, @sa/episode-materializer 6, @sa/render-cli 24, @sa/rigging-review 16. Ducktyper is the platform receiving/triage owner; I do not invent assignment of fixes to other seats. Per-case inventory preserves actual failure blocks/kinds and workspace runner exit 1, with actual normalized dt usage-error exit 2. Environment errors are not treated as passes.

Both worktrees use Node24.19.0/npm11.17.0, the same .env target and same lockfile SHA; the installed-version inventory has zero differences. The base was provisioned through the normal worktree command; npm's property-order-only lockfile rewrite was reverted before execution so the base was clean and exact. Both before/after source identities are unchanged. Normal host lock queued the base behind another seat, then executed the gates sequentially; no lock or hook bypass and no timeout overrides. Nonsecret environment/config/tool receipts are retained without exposing .env contents. The allowed media/output roots are unchanged. These are distinct worktree paths with isolated checkout-bound generated public views, not a claim of the same path or identical generated caches.

The corrected atlas generator also ran once under the normal host lock and exited 0. Its 206 standalone SVGs are byte-identical to the delivered book-family atlas. No provider call, source book scan or PDF was published. Existing review.html/phone previews remain applicable to the unchanged art; source review acceptance is separate.

Evidence directory: /Volumes/ZeoWork/dt-comic-slides-maintainer/comicana-20261020/paired-gate-20261020

- base-verify.log, candidate-verify.log, corrected-candidate-verify.log: unmodified complete raw logs.
- Corresponding .bound.log files: exact source/HEAD/argv on first and last lines, actual exit and unchanged-source binding, with complete raw output between.
- Corresponding -run.json: before/after identities and UTC command start/end, actual exit and raw-log SHA256.
- common-environment.json, corrected-common-environment.json, gate-environment-overrides.json, installed version inventories/comparison.
- current-failure-inventory.json: all actual current case blocks/kinds; current-comparison.json: workspace-qualified zero-added comparison.
- corrected-candidate.patch, correction-from-5f070f69.patch, corrected-source-freeze.json.
- corrected-atlas.log, atlas-byte-comparison.json and corrected-atlas/index.html.

Historical matrix 27c8e4443762ac6809782896a0793969ccb62f77b40053c2268a1a3039f53051 is untouched. Old v2 static review does not approve the 57-file successor. Story A, visual/product acceptance, source receiving, corpus admission and production publication remain separate. No commit, push, PR or deployment was performed.
