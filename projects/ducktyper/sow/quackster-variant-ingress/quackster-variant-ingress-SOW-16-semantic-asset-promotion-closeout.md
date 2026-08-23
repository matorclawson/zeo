---
sow: quackster-variant-ingress
n: 16
schema_rev: 17
project: ducktyper
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 15
requested_by: 'operator role approval 2026-08-23: quackster v4 ingress approved, move the svg to the assets and do the registry mapping and wire them such that we can start using them'
incarnation: 4bf238a7
resume_cost: 0
restaufwand: 0
abweichung: DOD-MET-WITH-INHERITED-GATE-EXCEPTION
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-v4-registry
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-v4-registry
branch: stream/quackster-v4-registry-20260823
last_host: matormini-01.local
last_head_sow_repo: 3ec0e6414659cf01da03b379b5647532580483f8
last_head_work_repo: 4bf238a7656309a64fa3b63da38423a1f6346c78
issue_first: true
done_when: 'all 36 approved Quackster V4 genuine SVGs have unique semantic asset paths, hash-bound provenance, runtime registry and authoring mappings, no opaque or raster imports, and focused affected-workspace gates'
standdown_cause: DOD-MET
standdown_ground: 'ducktyper@4bf238a7 promotes 36 unique vectors to semantic paths and maps all 36 plus three preserved mouth-cycle assets; byte/hash/genuine-vector/raster-free and runtime gates pass; branch is pushed; make verify inherited-red is A/A-proven against clean base 0ebe14c7'
ledger:
  - claim: quackster-v4-semantic-asset-promotion
    state: SHIPPED
    commit: ducktyper@4bf238a7656309a64fa3b63da38423a1f6346c78
    gate: one-to-one content address, immutable ingress ledger reconciliation, genuine-vector and runtime resolution tests
    check: '36 semantic ids = 36 unique source hashes = 36 unique vector hashes = 36 unique promoted paths; 37 distinct source paths retained with the astronomy duplicate reused once; 21 assets tests and 35 focused comic-primitives tests PASS'
  - claim: inherited-full-gate-exception-a-a-proven
    state: SHIPPED
    commit: ducktyper@4bf238a7656309a64fa3b63da38423a1f6346c78
    gate: clean-base versus promotion make verify comparison with worktree-local installs
    check: 'base 0ebe14c7 and promotion 4bf238a7 fail identically at gate 1f media-root-lint on batchQuacksterV4.ts line 286; 1579 to 1581 scan delta is exactly the two new TS proof/catalog files; zero removed scanner surfaces and zero predecessor-file diff'
---

# SOW-16: Quackster V4 semantic asset promotion closeout

## Operator disposition and scope

The operator ruled verbatim: **“quackster v4 ingress approved, move the svg to the assets and
do the registry mapping and wire them such that we can start using them.”** This closes SOW-15's
explicit role-review hold. The promotion changes Quackster assets and Quackster-facing authoring,
runtime, metadata, and tests only. No Mator or ProfRod file changed. No production render and no
provider call occurred. SOW-15's economics therefore remain exactly 72 successful calls, 720
credits, and $0.72, with worst-case $0.73 only if the already-recorded HTTP 500 was billed.

## Promotion and semantic mapping

Commit `4bf238a7656309a64fa3b63da38423a1f6346c78` mechanically renames the 36
content-addressed true SVG finals from opaque ingress names to stable
`packages/assets/src/assets/quackster/quackster-<semantic-id>.svg` paths. The immutable ingress
`vector-manifest.json`, imported PNG evidence, and every artifact below `SA_Media/tmp` remain
unchanged. `QuacksterVariantCatalog.ts` is the bridge: each semantic id and promoted filename is
bound to its original source path or paths, full source SHA-256, and approved final-vector
SHA-256.

Cardinality gates prove:

- 37 distinct source-path provenance records;
- 36 unique source hashes;
- 36 unique final-vector hashes;
- 36 unique semantic ids and promoted paths;
- the identical astronomy source pair retains two named source paths and one vector result;
- no duplicate id, path, source hash, or vector hash is silently accepted.

The registry now explicitly imports and maps all 36 semantic vectors. `QUACKSTER_VARIANTS`, the
puppet completeness assertion, the render-boundary variant guard, Node-safe metadata, and the
Quackster tag-selection catalog derive or cover those keys. The three existing mouth-cycle assets
remain intact and independently mapped, yielding 39 resolvable Quackster registry keys in total.
The old pilot `default.svg` remains untouched as cast-art-pipeline evidence; runtime `default`
now resolves to the approved V4 `quackster-default.svg`.

## Provenance and asset gates

`packages/assets/tests/quackster-v4-promotion.test.ts` rereads the immutable ingress ledger and
every promoted file. It verifies the exact approved hash, a real SVG root and native vector
element, absence of `image` and `foreignObject`, absence of raster/data-image references, unique
semantic cardinality, the two-path duplicate provenance, semantic metadata paths, and absence of
opaque `quackster-import-` or `/imported/` imports in the live registry. Runtime tests additionally
prove all 36 semantic keys resolve to 36 distinct nonempty assets rather than the default
fallback. Selector tests prove all 36 semantic ids participate in Quackster's validated tag
catalog. Mirrorability stays explicitly false because no individual composition was certified
safe to flip.

The external review and diagnostics remain at:
`/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-batch-v4-20260823/`.
No file in that directory was moved, rewritten, or deleted.

## Verification

Affected workspaces are green after a worktree-local lockfile install, avoiding the false test
ground produced when workspace symlinks resolve back into shared main:

- `@sa/assets`: typecheck PASS, strict lint PASS, 21 tests PASS;
- `@sa/comic-primitives`: typecheck PASS, strict lint PASS, 35 focused tests PASS;
- `@sa/render-remotion`: typecheck PASS and strict lint PASS;
- `@sa/studio-web`: corrected dedicated-casting catalog assertion, typecheck PASS, strict lint
  PASS, 3 focused catalog tests PASS;
- `@sa/content-lint`: typecheck PASS, strict lint PASS, 24 tests PASS;
- full workspace `npm run lint:ci` PASS and `npm run typecheck` PASS before the test sweep;
- Prettier check and `git diff --check` PASS.

`make verify` is inherited-red, and Master authorized this commit only after A/A proof. A clean,
detached worktree at approved base `0ebe14c7903fb5fc3c939b496c373b081c0b0b7e` with its own
lockfile install fails at `[1f/6] media-root-lint` on exactly:

`packages/cast-art-pipeline/src/scripts/batchQuacksterV4.ts:286 [ENV-READ outside resolver]`

with `const mediaRoot = resolve(process.env.SA_MEDIA_ROOT ?? "");`, then the same exit-1 / make
exit-2 chain as promotion commit `4bf238a7`. The base scan is 1579 files; promotion is 1581. A
direct set difference accounts for exactly the two added scanner surfaces,
`QuacksterVariantCatalog.ts` and `quackster-v4-promotion.test.ts`, with zero removed surfaces. The
failing batch script has identical bytes at base and promotion, no diff, and lies outside this
registry-only promotion. Per Master's explicit ruling, it was not edited.

The DuckTyper branch `stream/quackster-v4-registry-20260823` is pushed, clean, and matches origin
at `4bf238a7`. RULING-007's standing durability requirement is satisfied. Shared main was not
touched.

All decisions, ruling-requests, and findings from this session are filed in the SOW chain: yes.
