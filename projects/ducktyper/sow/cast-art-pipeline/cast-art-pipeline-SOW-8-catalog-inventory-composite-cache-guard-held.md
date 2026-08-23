---
sow: cast-art-pipeline
project: ducktyper
n: 8
rev: 3
schema_rev: 17
incarnation: 454556c8
created: 2026-08-23
updated: 2026-08-23
supersedes: 7
requested_by: "operator directive 2026-08-23: continue accepted existing-catalog vectorization with source/SVG/difference evidence and no-embedded-raster gates; inventory exact economics before spending; retain the three-call cap and do not start the full batch without authorization"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-art-vectorization-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-art-vectorization
branch: stream/cast-art-vectorization
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: 60456722
resume_cost: 4
standdown_cause: GATE-CLOSED
standdown_ground: "The deterministic inventory finds 107 eligible raster-bearing wrappers, but four layered ProfRod right-facing wrappers are refused before network because the historical largest-embedded-PNG source strategy discards their visible overlay and collapses default-right onto default's cache identity. The full batch is also explicitly unauthorized. Paid calls this session: 0 of 3."
next_three_acts:
  - "Operator reviews /Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-art-vectorization/mator-celebrating-vector-review-v1.png and answers only whether the middle vector panel preserves Mator's intended same hand; ProfRod is already mechanically rejected at MAE 3.3594 > 3.0"
  - "Design and test a transparent canonical-flattening source for the four BLOCKED_COMPOSITE ProfRod right-facing wrappers, with wrapper hash plus flattened-source hash in provenance and a default-versus-default-right non-collision proof; make zero provider calls until green"
  - "After operator/Master authorizes a broader batch, re-run the deterministic inventory, state the then-current cache/cost ledger, and execute only the authorized bounded tranche; never raise the three-call cap implicitly"
restaufwand: 3
ledger:
  - claim: catalog-source-classifier-and-deterministic-inventory-shipped
    state: SHIPPED
    commit: ducktyper@60456722
    check: "cd /private/tmp/ducktyper-cast-art-vectorization/packages/cast-art-pipeline && npm test && npm run typecheck && npm run lint:ci && git diff --check -> 10 test files / 52 tests green, typecheck clean, strict lint clean, diff-check clean. vectorizationSource.test.ts includes the load-bearing same-body case: ordinary default is accepted while a right-facing wrapper sharing its body PNG plus an overlay is refused as CompositeVectorizationSourceError before any cache key or network call."
    gate: "@sa/cast-art-pipeline complete package gate"
  - claim: exact-catalog-economics-recorded-before-spend
    state: FINDING
    commit: ducktyper@60456722
    check: "SA_MEDIA_ROOT=/Users/rodbot/Documents/SA_Media npx tsx src/scripts/inventoryVectorizationCatalog.ts /Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-art-vectorization/catalog-inventory-v1.json /Users/rodbot/Documents/SA_Media/tmp/cast-art/staging/.vectorize/manifest.json -> ProfRod 76 + Mator 27 + Quackster 4 = 107 eligible; cold 107 calls / $1.07; three structurally genuine cached vectors; remaining 104 calls / $1.04; 103 ordinary sources READY and four layered sources BLOCKED_COMPOSITE; paidCallsMadeByInventory=0. Direct final rerun produced SHA-256 167cbb9bb72890075b3c2df46be11134463ffd2b364c92432448d4fa03f2fad9."
    gate: "deterministic no-network inventory"
  - claim: all-three-cached-vectors-pass-true-svg-structure-gate
    state: FINDING
    commit: ducktyper@60456722
    check: "catalog-inventory-v1.json re-reads each cached SVG from disk: Quackster 1072 paths, Mator 457, ProfRod 479; every one has containsImageElement=false, containsEmbeddedRaster=false, genuineVector=true. Artifact SHA-256 values are 8e4a7c1d8f635191f1da65d0c600f39cdf6a015d7bc72a05f21a3b11d7a95819, d0ea3103f666bf6c957a9e56d0b20e13bac0acce7360ce3bae9ace2f90751ec0, and 1eb349481132c07d3d3433ce0cee1f078a8a2b828e7c15bf271cf312de13ea28 respectively."
    gate: "direct cached-artifact byte inspection"
  - claim: cached-cross-character-fidelity-evidence-produced-with-honest-rejection
    state: FINDING
    commit: ducktyper@60456722
    check: "renderVectorizationReview.ts with max MAE 3.0: Quackster recheck PASS 2.8067; Mator celebrating PASS 2.1071; ProfRod tipping-hat FAIL 3.3594 and exits nonzero after emitting the inspectable difference sheet. No threshold was raised after the ProfRod failure. Review artifacts are under /Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-art-vectorization/."
    gate: "source | vector | absolute-difference review, alpha-inclusive pixel MAE"
  - claim: zero-paid-calls-and-generation-fence-held
    state: FINDING
    commit: ducktyper@60456722
    check: "No provider command or credential-backed adapter was invoked this session. Inventory reports paidCallsMadeByInventory=0; every produced image came from three already-cached SVGs. Seeded new-variant generation, SOW-6's alpha-strategy fork, registry promotion, and the Quackster-variant ingress tree were untouched."
    gate: "command and write-set audit"
---

# SOW-8 — catalog inventory and composite-cache guard shipped; full batch held

## Outcome

The accepted Quackster pilot now has a safe catalog-preparation successor on
`ducktyper@60456722`, pushed to `origin/stream/cast-art-vectorization`. No paid
call was made. The work inventories every existing cast source deterministically,
validates the three cached SVGs from their actual bytes, renders cross-character
source/vector/difference evidence, and closes a cache-key defect before it can
spend money on the wrong source.

Exact economics before further spend:

- 107 eligible catalog files: ProfRod 76, Mator 27, Quackster 4.
- Cold full catalog: 107 vectorize calls, 1,070 API units, $1.07 at the
  already-recorded Recraft price of $0.01 / 10 units per vectorization.
- Existing reusable cache: three structurally genuine vectors, one per cast
  member.
- Remaining provider work if every currently uncached asset is authorized:
  104 calls / $1.04.
- Current session spend: **0 calls / $0.00 out of the three-call cap**.
- Full batch authorization: **absent**.

The deterministic inventory lives at
`/Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-art-vectorization/catalog-inventory-v1.json`.
It carries, per asset, the canonical wrapper path and SHA-256, selected source
SHA-256 where safe, source byte count and strategy, wrapper structure counts,
cache status, and actual cached-vector SHA/paths/image-element facts where a
cache entry exists. It writes no cache entry and imports no provider adapter.

## The defect caught before spend

The historical proof scripts selected the largest embedded PNG and keyed the
cache on that payload. That works for the catalog's 103 ordinary wrappers (one
visual payload, with at most its mask companion), but not for these four layered
ProfRod composites:

1. `packages/assets/src/assets/profrod/default-right.svg`
2. `packages/assets/src/assets/profrod/profrod-mouth-closed-right.svg`
3. `packages/assets/src/assets/profrod/profrod-mouth-mid-right.svg`
4. `packages/assets/src/assets/profrod/profrod-mouth-wide-right.svg`

Each carries four embedded PNGs: body mask/body visual plus overlay mask/overlay
visual. The largest-payload strategy discards the overlay. Worse,
`default-right.svg` and `default.svg` both select body hash
`6330a82512f5702c6d237194c95b06fae875429193d9316e64aeef4c2f310edc`,
even though the right-facing wrapper applies a mirror and a separate text-region
overlay. A batch would therefore return the ordinary default cache entry for a
visibly different right-facing asset.

`inspectVectorizationSourceWrapper()` now fails closed on more than two
embedded PNGs. Both the paid proof path and the review renderer use this shared
classifier. The catalog inventory marks the four files `BLOCKED_COMPOSITE` and
records their distinct wrapper hashes. The regression test recreates the exact
same-body-plus-overlay shape and proves the composite refuses rather than
sharing the ordinary source identity. This does not solve transparent canonical
flattening; it makes the unsolved work impossible to spend through silently.

## Cached evidence and verdicts

All three existing cached vectors pass the strict structural gate by a fresh
read of their SVG bytes:

| Character/source | Paths | `<image>` | Embedded raster | Artifact SHA-256 |
|---|---:|---:|---:|---|
| Quackster default | 1,072 | 0 | 0 | `8e4a7c1d8f635191f1da65d0c600f39cdf6a015d7bc72a05f21a3b11d7a95819` |
| Mator celebrating | 457 | 0 | 0 | `d0ea3103f666bf6c957a9e56d0b20e13bac0acce7360ce3bae9ace2f90751ec0` |
| ProfRod tipping hat | 479 | 0 | 0 | `1eb349481132c07d3d3433ce0cee1f078a8a2b828e7c15bf271cf312de13ea28` |

Fidelity review at the predeclared alpha-inclusive pixel-MAE ceiling of 3.0:

- Quackster: `quackster-default-vector-review-recheck-v1.png`, PASS 2.8067.
  This mechanically reproduces the accepted operator pilot; it does not replace
  that operator verdict.
- Mator: `mator-celebrating-vector-review-v1.png`, PASS 2.1071. Mechanical
  pass only; operator SAME HAND review is still required.
- ProfRod: `profrod-tipping-hat-vector-review-v1.png`, **FAIL 3.3594**. The
  review script emitted the inspectable difference artifact, then exited
  nonzero. The threshold was not relaxed after seeing the result. This cached
  vector is genuine SVG but not promotion-eligible under the stated fidelity
  gate.

All three sheets live under
`/Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-art-vectorization/`.

## Verification boundary and instrument finding

The correctly anchored package gate is green: 10 files / 52 tests, typecheck,
strict lint, and diff-check. An attempted `npx dt verify` from the isolated
worktree printed `Git: main@46507b36`, resolved every workspace path under
`/Users/rodbot/code/zeroemployeeorg/ducktyper`, and ran the old cast-art suite
with 45 tests. It was stopped and its output is **not** counted. This is the
RULING-292 posture: a gate's authority is not inferred from its name; its actual
bytes and target must match the claim. The full-repo gate is therefore honestly
unverified for this commit, while the directly anchored changed-package gate is
green.

## Operator-eyes checkpoint

Please inspect
`/Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-art-vectorization/mator-celebrating-vector-review-v1.png`.
Exact question: **does the middle vector panel preserve Mator's intended same
hand closely enough to retain as a reusable catalog vector?** The ProfRod sheet
does not ask for an approval override; it already fails the mechanical gate.

## Boundaries held

- No paid call; the credential was not used or read.
- No batch-cap increase and no full batch.
- No canonical asset or registry promotion.
- No Quackster ingress file touched.
- No seeded generation restarted; SOW-6's alpha strategy remains fenced pending
  Sparring/Master disposition and remains LAST in the operator's sequencing.
- All temporary JSON and review images are under `SA_Media/tmp`; nothing was
  written under `SA_Media/renders`.

All decisions/ruling-requests this session are filed in the SOW chain: yes. The
only live decision is external and explicit: operator/Master authorization is
required before any broader paid batch, and a transparent canonical-flattening
strategy must be represented and tested before the four composite sources can
consume even a bounded call.
