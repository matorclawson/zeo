---
sow: recraft-character-identity
project: ducktyper
n: 2
rev: 2
schema_rev: 17
incarnation: 009ad471
created: 2026-08-24
updated: 2026-08-24
supersedes: 1
requested_by: "operator directive 2026-08-24: Nano Banana ProfRod blink pilot"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-nano-banana-profrod-blink-pilot-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-nano-banana-profrod-blink-pilot-20260824
branch: stream/nano-banana-profrod-blink-pilot-20260824
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: ducktyper@b0428136da4c29b123754cbc6bcc649549869758
resume_cost: 0
standdown_cause: GATE-CLOSED
standdown_ground: "The sole authorized Gemini Nano Banana request reached the authenticated endpoint but returned a saved HTTP 400 configuration error. No retry, model substitution, conversion, promotion, registry, lip-sync, or episode action is authorized."
next_three_acts:
  - "Operator decides whether to authorize a fresh one-call pilot with the provider-required JPEG response format."
  - "If authorized, preserve the same canonical source and literal prompt, changing only the response format named in the saved provider error."
  - "Do not infer a visual result or cost from the failed request."
restaufwand: 1
ledger:
  - claim: nano-banana-credential-and-model-surface-were-verified-without-secret-exposure
    state: FINDING
    commit: ducktyper@b0428136da4c29b123754cbc6bcc649549869758
    gate: "live authenticated GET /v1beta/models"
    check: "GEMINI_API_KEY was present without printing it. The live list returned models/gemini-3.1-flash-image with display name Nano Banana 2 and generateContent support. Google's current image-generation documentation also names it Nano Banana 2 and recommends it as the general-purpose image model."
  - claim: one-profrod-nano-banana-attempt-stopped-at-provider-configuration-error
    state: FINDING
    commit: ducktyper@b0428136da4c29b123754cbc6bcc649549869758
    gate: "single POST /v1beta/interactions; no retry"
    check: "SA_Media/tmp/nano-banana-profrod-blink-pilot/20260824165507/provider-response.json records HTTP 400: The value image/png is not supported for response_format.mime_type. Supported values: image/jpeg. Canonical default SVG and deterministic PNG transport are preserved beside it; no generated result or contact sheet exists."
---

# SOW-02 — Nano Banana ProfRod blink pilot: endpoint configuration finding

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** FINDING

## Scope

The operator authorized one review-only Nano Banana experiment, separate from the rejected Recraft route. The authoritative source was the genuine SVG `packages/assets/src/assets/profrod/default.svg`, SHA-256 `10e8f042b9419ddf36453d8d9d46369cda6a79a134844d7bd7e8b963a1585d9c`. Its locally rendered PNG is preserved only as the carrier Google documents for image input; the SVG remains the canonical source.

The request text was exactly:

> Create an image of Rod with his eyes blinking, keep the same style and pose, don't change anything. The only difference must be that the eyes are blinking.

No suffix, negative prompt, style instruction, conversion, promotion, registry mapping, lip-sync wiring, or render was added.

## Grounded provider selection

The credential was confirmed present without revealing it. Live authenticated `GET https://generativelanguage.googleapis.com/v1beta/models` returned `models/gemini-3.1-flash-image`, display name **Nano Banana 2**. Google’s current image-generation guide identifies that model as the general-purpose image model for image editing and character consistency. This was not a guessed model alias.

## Exact stop condition

The one POST to `/v1beta/interactions` reached the authenticated provider and returned HTTP 400. The saved non-secret response is:

> The value 'image/png' is not supported for 'response_format.mime_type'. Supported values: 'image/jpeg'.

Artifacts are quarantined at:

`/Users/rodbot/Documents/SA_Media/tmp/nano-banana-profrod-blink-pilot/20260824165507/`

They contain the canonical SVG, deterministic PNG carrier, and full provider error response. There is no generated image, no source/result/difference contact sheet, no provider usage/cost receipt, and no claim of visual success.

Per the operator’s failure rule, the stream stops here: no retry, model switch, or repair call was made. A future pilot requires explicit operator authorization and may change only the provider-rejected output MIME field to `image/jpeg`.
