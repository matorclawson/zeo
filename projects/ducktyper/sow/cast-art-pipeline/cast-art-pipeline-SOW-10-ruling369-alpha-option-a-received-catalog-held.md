---
sow: cast-art-pipeline
project: ducktyper
n: 10
rev: 5
schema_rev: 17
incarnation: 454556c8
created: 2026-08-23
updated: 2026-08-23
supersedes: 9
requested_by: "Master correction 2026-08-23: receive ACTIVE RULING-369, close SOW-06 q1-alpha-strategy, preserve existing-catalog-first sequencing, and distinguish the ProfRod tipping-hat fidelity failure from four composite-source blocks"
resolved_by: "ruling: 369"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-art-ruling369-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-art-vectorization
branch: stream/cast-art-vectorization
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: e084b785e4cfa518092dd1709db548459d9db99a
resume_cost: 3
standdown_cause: GATE-CLOSED
standdown_ground: "RULING-369 closes SOW-06 q1-alpha-strategy with Option A, but the new seeded-generation track remains sequenced after Quackster ingress and existing-catalog vectorization acceptance. The catalog is not accepted: the ProfRod tipping-hat cached vector fails fidelity and four different right-facing ProfRod wrappers are blocked before vectorization. No paid proof or broader batch is authorized."
next_three_acts:
  - "Obtain operator acceptance or rejection for the remaining existing-catalog evidence, including Mator SAME HAND review, while retaining the ProfRod tipping-hat MAE rejection and four-composite fail-closed classification"
  - "Resolve and test transparent canonical flattening and collision-free provenance/cache identity for the four BLOCKED_COMPOSITE ProfRod right-facing sources; make zero provider calls"
  - "Only after Quackster ingress and existing-catalog vectorization are accepted, implement RULING-369 Option A's seven fences, re-verify official provider facts at use, and request separate operator authorization for exactly one paid generation-plus-removal proof"
restaufwand: 3
ledger:
  - claim: sow06-alpha-strategy-question-closed-by-ruling369-option-a
    state: FINDING
    commit: org@ba39927b490a113f52f770b135673479f265241b
    check: "Full read of ruling/RULING-369-cast-art-alpha-strategy-background.md at current org truth d5ef2beb5bcdb34117b4c13d48c9a1cfa253c0d8: status ACTIVE; section 0 chooses A; section 2 retains seven pre-proof fences and separate operator authorization; section 5 explicitly permits the stream to close q1-alpha-strategy and states the next paid operation remains held"
    gate: "binding ruling reception and forward-chain resolved_by receipt"
  - claim: profrod-tipping-hat-is-a-fidelity-failure-not-a-composite-source-block
    state: FINDING
    commit: ducktyper@604567222a007adef2ff98fe141a559a454fd7ce
    check: "catalog-inventory-v1.json records packages/assets/src/assets/profrod/profrod-act-tipping-hat.svg as READY with two embedded PNGs, reusableCacheHit=true, and genuine SVG cache artifact b4a43182ea1d547f20c2d8f64218d016e118f46bfea4b6ea65f6a56339f01da3.svg at artifact SHA-256 1eb349481132c07d3d3433ce0cee1f078a8a2b828e7c15bf271cf312de13ea28, containing 479 paths, zero image elements, and zero embedded rasters. Its source/vector/absolute-difference sheet profrod-tipping-hat-vector-review-v1.png fails the predeclared alpha-inclusive pixel MAE gate at 3.3594 > 3.0."
    gate: "inventory byte evidence plus fidelity review verdict"
  - claim: four-profrod-right-facing-wrappers-are-pre-vectorization-composite-blocks
    state: FINDING
    commit: ducktyper@604567222a007adef2ff98fe141a559a454fd7ce
    check: "catalog-inventory-v1.json records default-right.svg, profrod-mouth-closed-right.svg, profrod-mouth-mid-right.svg, and profrod-mouth-wide-right.svg separately as BLOCKED_COMPOSITE with four embedded PNGs each and reusableCacheHit=false. The classifier refuses them before cache identity or network because largest-payload extraction would discard their overlay; these sources have no vector fidelity verdict and are not the tipping-hat pilot."
    gate: "deterministic no-network composite classifier"
  - claim: no-provider-call-or-spend-authorization-inferred
    state: FINDING
    commit: self
    check: "This tranche reads committed rulings, SOWs, inventory JSON, SVG, and PNG evidence and writes only this SOW. No DuckTyper file, media artifact, cache, credential, provider adapter, or network command was invoked; paid calls remain 0 of 3 and both the catalog batch and RULING-369 paid proof remain unauthorized."
    gate: "write-set and command audit"
---

# SOW-10 — RULING-369 Option A received; catalog acceptance still gates generation

## Decision receipt

`RULING-369` is ACTIVE and chooses **Option A**: one separately authorized
identity-lock generation may be followed by one separately receipted Recraft
background-removal operation. Raw opaque output remains quarantined outside the
ordinary candidate manifest. Processed output must independently pass alpha,
the unchanged palette prefilter, and operator `SAME HAND=true` beside canonical
references. Provider success, alpha, and palette are not style approval.

This filing closes `cast-art-pipeline-SOW-6` question
`q1-alpha-strategy` through the parseable forward-chain receipt
`resolved_by: "ruling: 369"`. It does not implement Option A and does not
authorize spend. The ruling itself requires stubbed isolation tests, current
official-provider verification, and separate operator authorization before one
paid proof; bulk generation remains unauthorized.

The original program sequencing also remains unchanged: seeded new-variant
generation is last, after Quackster ingress and existing-catalog vectorization
are accepted. A design fork being closed is not catalog acceptance and is not
permission to skip those predecessors.

## Exact ProfRod failure taxonomy

### 1. Tipping-hat pilot: vector exists, fidelity gate fails

Source wrapper:
`/private/tmp/ducktyper-cast-art-vectorization/packages/assets/src/assets/profrod/profrod-act-tipping-hat.svg`.

Cached genuine SVG:
`/Users/rodbot/Documents/SA_Media/tmp/cast-art/staging/.vectorize/b4a43182ea1d547f20c2d8f64218d016e118f46bfea4b6ea65f6a56339f01da3.svg`
(artifact SHA-256
`1eb349481132c07d3d3433ce0cee1f078a8a2b828e7c15bf271cf312de13ea28`,
479 paths, no `<image>`, no embedded raster).

Source/SVG/absolute-difference sheet:
`/Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-art-vectorization/profrod-tipping-hat-vector-review-v1.png`
(SHA-256
`ae3e58fd2cfcd93aed8ba9b29ab6bf7dbe7276f96a705899bef8cdaa52a240e5`).
Verdict: **FAIL**, alpha-inclusive pixel MAE `3.3594 > 3.0`. This is a
post-vectorization fidelity rejection, not an alpha or embedded-raster failure.

### 2. Four right-facing sources: blocked before vectorization

The distinct source wrappers are:

1. `packages/assets/src/assets/profrod/default-right.svg`
2. `packages/assets/src/assets/profrod/profrod-mouth-closed-right.svg`
3. `packages/assets/src/assets/profrod/profrod-mouth-mid-right.svg`
4. `packages/assets/src/assets/profrod/profrod-mouth-wide-right.svg`

Each has four embedded PNG payloads and is classified `BLOCKED_COMPOSITE` before
cache lookup or provider access. They have no produced vector and therefore no
MAE verdict. Their diagnostic is
`/Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-art-vectorization/catalog-inventory-v1.json`
(SHA-256
`167cbb9bb72890075b3c2df46be11134463ffd2b364c92432448d4fa03f2fad9`).

The two failure classes require different remedies: tipping-hat needs a better
fidelity result or operator disposition; the four composites need transparent
canonical flattening and non-colliding provenance/cache identity before any
vectorization can lawfully begin.

## Spend and channel audit

Paid calls remain **0 of 3**. Neither a catalog batch nor the single
RULING-369 proof is authorized by this filing. All decisions and ruling
receipts this session are filed in the SOW chain: yes.
