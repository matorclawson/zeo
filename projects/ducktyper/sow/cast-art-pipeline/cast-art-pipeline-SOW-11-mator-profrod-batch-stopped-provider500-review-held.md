---
sow: cast-art-pipeline
project: ducktyper
n: 11
rev: 6
schema_rev: 17
incarnation: 454556c8
created: 2026-08-23
updated: 2026-08-23
supersedes: 10
requested_by: "Operator directive 2026-08-23: go ahead and also do SVG conversion for Mator and ProfRod; Master release: execute exact plan SHA-256 7f624783a8ec19c78faee95888376f36fb1bf7067c2457a2142d9eb3aa790448 with maximum 101 calls, USD 1.01 worst exposure, zero automatic retries, and stop on first provider/request/download/gate failure"
resolved_by: "ruling: 369"
status: BLOCKED
lifecycle: HANDOVER
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-cast-vector-batch-evidence-20260823
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-cast-vector-batch-20260823
branch: stream/cast-vectorization-batch-20260823
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: ffb3556ffb76ee75fd6776da0da0d284094177e3
resume_cost: 3
standdown_cause: GATE-CLOSED
standdown_ground: "The exact authorized batch stopped without retry on provider request 52 after Recraft returned HTTP 500 with error ID ec1386c4-d0db-4eae-b528-f5f5d1c716cf for ProfRod holding-trophy source hash 25bd661373761f64df4b653ac462f6b7b42fa9c72e3f1b855ddc49905d4938f8. Master then directed no retry and no further provider call. Operator eyes and a new explicit disposition are required before any continuation or live registry mapping."
next_three_acts:
  - "Operator reviews all six Mator and partial-ProfRod contact sheets, answering SAME HAND for each green mechanical pass and specifically checking that ProfRod default-right preserves its mirrored composition and Rod overlay while remaining distinct from default"
  - "Master/operator explicitly disposes failed profrod-act-holding-trophy.svg: authorize exactly one separately bounded retry of failed hash 25bd661373761f64df4b653ac462f6b7b42fa9c72e3f1b855ddc49905d4938f8 or hold it incomplete; the stream must not infer retry authorization"
  - "Only under a fresh continuation directive, resume from the durable attempt/result ledgers within a newly stated residual cap; retain all MAE rejects, complete contact-sheet review, and keep every live role/registry mapping held until individual and full-batch operator acceptance"
restaufwand: 3
ledger:
  - claim: exact-authorized-plan-and-economics-were-fixed-before-network
    state: DONE
    commit: ducktyper@c83ca9bc8d3b2ec447c841cbf77e878deb04904c
    check: "batch-plan.json SHA-256 7f624783a8ec19c78faee95888376f36fb1bf7067c2457a2142d9eb3aa790448 inventories 103 unique Mator/ProfRod wrapper identities, two in-scope preserved cache hits, 101 maximum provider calls, USD 1.01 / 1010 units worst exposure, zero automatic retries, and first-failure stop; official Recraft endpoint and USD 0.01 / 10 units per vectorize request were reverified before network"
    gate: "deterministic deduplicated no-network plan plus current official-provider contract and price verification"
  - claim: four-profrod-composites-have-transparent-canonical-flattening-and-noncolliding-provenance
    state: DONE
    commit: ducktyper@c83ca9bc8d3b2ec447c841cbf77e878deb04904c
    check: "catalog-inventory-post-flatten.json records default-right wrapper f011... to flattened 04091edf..., mouth-closed-right c264... to 2e968573..., mouth-mid-right d5ed... to b6ad63ca..., and mouth-wide-right 9484... to 190c273d...; all four flattened hashes differ from each other and ordinary default 6330a825..., and tests prove wrapper/flattened provenance plus cache noncollision. The converted default-right result later passed MAE 2.4803 while ordinary default passed 1.8069."
    gate: "transparent canonical flatten tests, distinct wrapper and source hashes, provider-input preflight, and per-identity cache keys"
  - claim: batch-stopped-exactly-on-first-provider-failure-with-no-retry
    state: BLOCKED
    commit: ducktyper@b18abdd0c597a2b606b036cf5b76f15de17604af
    check: "attempt-ledger.json records 52 requests. Fifty-one new vectors completed and were cached; request 52 for packages/assets/src/assets/profrod/profrod-act-holding-trophy.svg, source hash 25bd661373761f64df4b653ac462f6b7b42fa9c72e3f1b855ddc49905d4938f8, returned HTTP 500 and Recraft error ID ec1386c4-d0db-4eae-b528-f5f5d1c716cf. batch-stop.json states retryAttempted false, 49 provider calls unattempted, and 50 unprocessed rows including one preserved cache hit. No later provider call occurred."
    gate: "durable before-request ledger and fail-closed zero-retry execution policy"
  - claim: partial-batch-gates-and-evidence-are-complete-without-acceptance-inference
    state: FINDING
    commit: ducktyper@ffb3556ffb76ee75fd6776da0da0d284094177e3
    check: "result-ledger.json contains 52 processed rows: Mator 27 = 16 PASS pending operator review plus 11 REJECT; ProfRod 25 = 17 PASS pending operator review plus 8 REJECT; total 33 PASS pending operator review and 19 REJECT. The staging manifest contains three preserved historical cache records plus 51 new records. Every completed artifact re-passed genuine-SVG, nonzero-path, zero-image-element, and zero-embedded-raster gates. Package tests 10 files / 53 tests, typecheck, strict lint, diff-check, and media-root-lint 1569 files / 0 violations passed after the stop."
    gate: "per-asset source/SVG/absolute-difference review, MAE threshold 3.0, genuine-SVG inspection, and complete non-network final gates"
  - claim: spend-is-confirmed-separately-from-failed-request-exposure
    state: FINDING
    commit: ducktyper@b18abdd0c597a2b606b036cf5b76f15de17604af
    check: "Fifty-one successful new vectors confirm USD 0.51 / 510 units. Whether the failed HTTP 500 request was charged is unknown, so its exposure is reported separately as at most USD 0.01 / 10 units; maximum actual exposure to date is USD 0.52 / 520 units, never reported as a confirmed charge."
    gate: "attempt/result/stop-ledger reconciliation against the predeclared unit price"
  - claim: no-live-registry-mapping-and-no-quackster-write
    state: DONE
    commit: ducktyper@ffb3556ffb76ee75fd6776da0da0d284094177e3
    check: "DuckTyper diff contains pipeline source/tests/scripts only. All Mator/ProfRod vector outputs, review sheets, flattened inputs, ledgers, and provenance remain under SA_Media/tmp. No packages/assets registry or live role mapping changed, and Quackster was excluded from the plan and write set."
    gate: "branch diff and media staging boundary audit"
---

# SOW-11 — Mator/ProfRod batch stopped on provider 500; partial evidence held for review

## Resting verdict

The exact authorized plan began and stopped lawfully. It is **not a completed
catalog batch and not an acceptance claim**. Recraft request 52 returned HTTP
500; zero-retry policy fired, the failed source was fenced by hash, and Master
then prohibited both a retry and another provider call. No output has been
mapped into the live registry.

RULING-369 remains received through SOW-10 and this successor's
`resolved_by`. Seeded new-variant generation remains last and was not restarted.

## Exact execution and cost ledger

- Plan: 103 unique Mator/ProfRod wrapper identities, two in-scope cache hits,
  at most 101 provider requests.
- Provider requests initiated: **52**.
- Successful new vectors: **51**.
- Confirmed spend: **USD 0.51 / 510 units**.
- Failed-request charge: **unknown**, separately fenced at no more than
  **USD 0.01 / 10 units**.
- Maximum possible exposure to date: **USD 0.52 / 520 units**.
- Unattempted provider requests under the plan: **49**.
- Unprocessed plan rows: **50**, including one preserved cache-hit row.
- Retry count: **zero**.

The failure fence is:

- source: `packages/assets/src/assets/profrod/profrod-act-holding-trophy.svg`
- source SHA-256:
  `25bd661373761f64df4b653ac462f6b7b42fa9c72e3f1b855ddc49905d4938f8`
- HTTP status: `500`
- provider error ID: `ec1386c4-d0db-4eae-b528-f5f5d1c716cf`

No resumer may silently skip or retry this hash. It requires an explicit new
operator/Master disposition.

## Mechanical outcomes, not visual acceptance

The 52 processed rows break down as follows:

| Character | Processed | MAE pass, eyes pending | MAE reject |
|---|---:|---:|---:|
| Mator | 27 | 16 | 11 |
| ProfRod | 25 | 17 | 8 |
| Total | 52 | 33 | 19 |

The threshold remains alpha-inclusive pixel MAE `<= 3.0`. It was not relaxed.
The prior tipping-hat cache record remains rejected at `3.3594`; it was not
promoted. A green MAE result is only eligible for operator `SAME HAND` review.

The four formerly blocked ProfRod right-facing composites now have transparent
canonical flattened inputs with distinct wrapper and flattened provenance and
non-colliding cache identity. No overlay was dropped and `default-right` was
not aliased to `default`. The processed `default-right` result passed MAE
`2.4803`; ordinary default passed `1.8069`. Visual acceptance remains with the
operator.

## Durable evidence

Evidence root:
`/Users/rodbot/Documents/SA_Media/tmp/ducktyper-cast-vector-batch/20260823165142/`

Primary ledgers and their SHA-256 values:

- `batch-plan.json` —
  `7f624783a8ec19c78faee95888376f36fb1bf7067c2457a2142d9eb3aa790448`
- `attempt-ledger.json` —
  `41611141c7c6454106e919192701ef41f7965b6e7720d0ed2be048fd5638c1fc`
- `result-ledger.json` —
  `212138e30f5614cebfe78e0a95be8e33528f34cb411a4ae6492d6c9933b17ad2`
- `batch-stop.json` —
  `57d202d536d8016cf0b47b0a850e00fbabe53cdb03b5012c2dc4b3ff1e831d31`
- `cast-art-staging/.vectorize/manifest.json` —
  `85cc41c52c41621a65fbc5c7049c689b66e053d6de4e245bc8ffe4e99cf3aba8`
- `catalog-inventory-post-flatten.json` — the four-composite diagnostic with
  wrapper/flattened identities and provider-input preflight.

Per-asset evidence:

- Mator source/SVG/absolute-difference reviews:
  `reviews/mator/`
- ProfRod source/SVG/absolute-difference reviews:
  `reviews/profrod/`
- genuine staged SVGs and provenance:
  `cast-art-staging/.vectorize/`
- source paths, source hashes, SVG paths, review paths, MAE, and verdicts:
  `result-ledger.json`

Operator contact sheets:

1. `contact-sheets/mator-vector-review-page-01.png`
2. `contact-sheets/mator-vector-review-page-02.png`
3. `contact-sheets/mator-vector-review-page-03.png`
4. `contact-sheets/profrod-vector-review-page-01.png`
5. `contact-sheets/profrod-vector-review-page-02.png`
6. `contact-sheets/profrod-vector-review-page-03.png`

`contact-sheets/index.json` SHA-256 is
`27209371039609e8b0c9cd70cb5dcf4d5cd000ac325bdb6b82e4748621bd6078`.

## Exact operator questions

1. Across the three Mator sheets, do the 16 green mechanical passes look as if
   they were drawn by the **same hand** as their sources? Name every source that
   should be visually rejected; the 11 red MAE rows already remain rejected.
2. Across the three partial ProfRod sheets, do the 17 green mechanical passes
   preserve ProfRod's same-hand identity? In particular, does `default-right`
   retain the complete mirrored composition and `Rod` overlay and remain
   visibly distinct from `default`?
3. For the provider-500 `profrod-act-holding-trophy.svg`, should the failed hash
   receive exactly one separately authorized retry, or remain incomplete and
   rejected? No retry or continuation is inferred from review feedback alone.

All registry/role mapping remains held until individual evidence and the
eventual complete batch receive operator acceptance.
