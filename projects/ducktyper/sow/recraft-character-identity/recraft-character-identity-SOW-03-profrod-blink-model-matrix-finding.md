---
sow: recraft-character-identity
project: ducktyper
n: 3
rev: 3
schema_rev: 17
incarnation: 009ad471
created: 2026-08-24
updated: 2026-08-24
supersedes: 2
requested_by: "operator directive 2026-08-24"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-recraft-blink-pilot-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-recraft-blink-pilot-20260824
branch: stream/recraft-blink-pilot-20260824
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: ducktyper@2edabf4dc0ed9baf0b962aedbb5a296bf79bc72b
resume_cost: 0
standdown_cause: GATE-CLOSED
standdown_ground: "One direct canonical ProfRod SVG request was made for every image-to-image model returned by live Recraft API enumeration, plus an omitted-model Automatic equivalent. None is blink-only; all visible results redraw identity, and two advertised models reject this endpoint. Promotion remains prohibited."
next_three_acts:
  - "Operator reviews the model-labelled contact sheet and confirms the negative SAME-HAND verdict."
  - "Do not retry any row of this matrix; select a non-generative source for blink cels if animation is still required."
  - "Treat live API model-list versus endpoint availability as provider-surface drift in every future budget calculation."
restaufwand: 1
ledger:
  - claim: profrod-blink-model-matrix-completed-with-no-promotion
    state: FINDING
    commit: ducktyper@2edabf4dc0ed9baf0b962aedbb5a296bf79bc72b
    gate: "repository typecheck and lint"
    check: "SA_Media/tmp/recraft-profrod-blink-model-matrix/20260824162810/manifest.json holds canonical-source hash, exact request fields, every API-advertised model, provider receipt/image ID or endpoint rejection, result hash and contact-sheet path. Runner has no registry, cleanup, vectorization, lip-sync, or render path."
---

# SOW-03 — ProfRod blink model matrix: all tested methods fail SAME-HAND gate

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** FINDING

## Scope and invariant request

This successor replaces the prior three-character pilot with the operator's ProfRod-only model matrix. Every row used the one authoritative default source `packages/assets/src/assets/profrod/default.svg` (SHA-256 `10e8f042b9419ddf36453d8d9d46369cda6a79a134844d7bd7e8b963a1585d9c`) as a direct multipart `image/svg+xml` input. No PNG authority, background removal, cleanup, vectorization, registry change, lip-sync wiring, or render occurred.

The literal prompt was identical in every request:

> Create an image of Rod with his eyes blinking, keep the same style and pose, don't change anything. The only difference must be that the eyes are blinking.

No model-specific prefix or suffix, negative prompt, style ID, system prompt, or cleanup instruction was sent. Constant fields were `strength: 0.08`, `random_seed: 24082424`, `n: 1`, and `response_format: url`.

## Live API surface and Automatic mismatch

Live `GET /v1/models` returned 14 image model IDs. The API exposes no model ID called `Automatic`; the comparable request is omission of the `model` field. Recraft documentation names `recraftv4_1` as the default, but that establishes the API default only — this stream did not access the product UI and therefore does not claim that UI “Automatic” maps to it. The two advertised style models (`recraftv4_styles`, `recraftv4_styles_pro`) returned HTTP 400 “not available” on the image-to-image endpoint, a direct model-list/endpoint mismatch.

## Evidence and economics

All source, raw provider output, result hashes, full API metadata and the model-labelled source/result/difference sheet live only at:

`/Users/rodbot/Documents/SA_Media/tmp/recraft-profrod-blink-model-matrix/20260824162810/`

The matrix made 15 requests: omitted-model Automatic plus each returned model. 13 requests succeeded; the two unavailable style rows were rejected and have no receipt. Successful receipts total **1,655 credits / $1.655** at the provider's 1,000-credit-per-dollar response convention. The manifest is the authoritative provenance record; selected receipt index follows.

| Request label | Outcome | Credits | Provider image ID |
|---|---:|---:|---|
| Automatic API default | success | 35 | `d245dd30-65ef-4d51-a3f2-40d63cd82726` |
| recraftv3 | success | 40 | `195b973c-41c0-45d0-a88e-e4f9442d440f` |
| recraftv4 | success | 40 | `ae944559-9c44-4fb0-86c2-d37d62ebf913` |
| recraftv4_1 | success | 35 | `35d8e50f-5b87-4fca-b372-ce5f35d2c168` |
| recraftv4_1_pro | success | 210 | `51bf1c62-6cec-482f-8712-f3034b891df3` |
| recraftv4_1_pro_vector | success | 300 | `333c523d-2b6e-4253-9659-122aff2f46e7` |
| recraftv4_1_utility | success | 35 | `7be6b4e7-1a9c-4c5d-9895-757a39c3d48f` |
| recraftv4_1_utility_pro | success | 210 | `c436ab72-10b5-4202-b4cb-d621499f88e7` |
| recraftv4_1_vector | success | 80 | `7fe7a7ff-df86-474c-80f6-9b22b51921d5` |
| recraftv4_explore | success | 40 | `e4099986-6c1b-481e-8339-3857d5b16b89` |
| recraftv4_pro | success | 250 | `5b4d35d4-119d-4c5f-a8a1-06a7ce362e0f` |
| recraftv4_pro_vector | success | 300 | `40729f51-8ef4-4781-a8b4-a2bb2deeee20` |
| recraftv4_vector | success | 80 | `a9583572-24f9-4002-9a6b-6031107fb08d` |
| recraftv4_styles | API rejected | 0 | — |
| recraftv4_styles_pro | API rejected | 0 | — |

## Finding

This is a failed identity-lock experiment. Operator eyes remain the acceptance authority, but the rendered evidence shows every successful model leaves Rod's eyes open while redrawing material identity elements: face, glasses, hair, linework, proportions, clothing and/or palette. Vector-labelled outputs also fail the same visual gate; “vector” is not evidence of same-hand identity.

Therefore no matrix result may be promoted. This falsifies the focused claim that a direct real-SVG canonical source, low strength, fixed seed and a blink-only literal prompt can make Recraft produce a usable eye-closed cel.

## Durable runner and next decision

`ducktyper@2edabf4d` adds `runProfRodBlinkModelMatrix.ts`, which reads the live API list, records direct source and exact request provenance, creates only temporary evidence, and has an explicit billed-call environment gate. It passed repository typecheck and lint before execution.

The minimal next experiment is **not another Recraft retry**. If the operator wants blink cels, design one manually authored closed-eye SVG cel that changes only eye paths on the approved default, then compare it by source/result/diff and SAME-HAND gate. That retains the canonical real SVG and makes the intended one-feature change mechanically inspectable.
