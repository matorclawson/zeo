---
sow: recraft-character-identity
project: ducktyper
n: 4
rev: 4
schema_rev: 17
incarnation: 009ad471
created: 2026-08-24
updated: 2026-08-24
supersedes: 3
requested_by: "operator correction 2026-08-24: corrected Nano Banana JPEG pilot and credit-gated Recraft vector proof"
status: FINDING
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-nano-banana-profrod-blink-pilot-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-nano-banana-profrod-blink-pilot-20260824
branch: stream/nano-banana-profrod-blink-pilot-20260824
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: ducktyper@29b0087794ddd186106186828c79599b35702519
resume_cost: 0
standdown_cause: GATE-CLOSED
standdown_ground: "The corrected one-source Nano Banana JPEG result and one credit-gated Recraft genuine SVG result are fully evidenced but remain review-only. Operator eyes alone can accept or reject; promotion, registry, lip-sync, and episode wiring are prohibited."
next_three_acts:
  - "Operator reviews both contact sheets and records SAME-HAND acceptance or rejection."
  - "On acceptance, request a separate promotion/wiring scope; do not infer it from this evidence run."
  - "On rejection, preserve this as a negative/selection control and stop provider retries."
restaufwand: 1
ledger:
  - claim: canonical-svg-to-png-to-nano-banana-jpeg-blink-result-is-proven
    state: FINDING
    commit: ducktyper@29b0087794ddd186106186828c79599b35702519
    gate: "exact-prompt provider artifact plus source/result/difference contact sheet"
    check: "SA_Media/tmp/nano-banana-profrod-blink-pilot/20260824170422/manifest.json records canonical SVG SHA-256 10e8f042b9419ddf36453d8d9d46369cda6a79a134844d7bd7e8b963a1585d9c, deterministic 1600x1600 PNG transport hash, exact literal prompt, model gemini-3.1-flash-image, JPEG result hash and 1024x1024 dimensions. source-result-difference-review.png is present."
  - claim: jpeg-was-vectorized-on-affirmative-credit-gate-to-structurally-genuine-svg
    state: FINDING
    commit: ducktyper@29b0087794ddd186106186828c79599b35702519
    gate: "live Recraft balance check then structural vector verification"
    check: "Manifest records 5,005 pre-call credits, one 10-credit Recraft receipt image ID 035b0b0f-501a-484e-a7bf-4e2af586f50d, SVG SHA-256 b0b9f31a818c01e05c375a802e88800972743514d7ead55f434162fc38c07fb9, 141 path elements, embedded-raster false and image-element false. vector-source-result-difference-review.png is present."
---

# SOW-04 — ProfRod blink: Nano Banana JPEG and genuine-SVG proof await eyes

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** FINDING

## Result

The corrected run retained the authoritative genuine ProfRod SVG and rendered
one measured **1600×1600 PNG** only as the documented Nano Banana carrier. The
same live-verified `gemini-3.1-flash-image` model received exactly:

> Create an image of Rod with his eyes blinking, keep the same style and pose, don't change anything. The only difference must be that the eyes are blinking.

With the provider-required `image/jpeg` output field, it returned one
**1024×1024 JPEG**. No other prompt, source image, model, style instruction, or
generation call was used. Gemini's response did not expose a usage or dollar
receipt, so no dollar cost is inferred.

## Vector proof

Immediately before vectorization, authenticated Recraft user information
reported **5,005 credits**. One and only one `POST /images/vectorize` call used
the Nano Banana JPEG; it charged **10 credits** and returned provider image ID
`035b0b0f-501a-484e-a7bf-4e2af586f50d`. The downloaded SVG has 141 real path
elements, zero embedded raster data and no `<image>` element.

## Review artifacts

All provisional artifacts remain under:

`/Users/rodbot/Documents/SA_Media/tmp/nano-banana-profrod-blink-pilot/20260824170422/`

- `source-result-difference-review.png` — canonical-SVG rendered transport,
  Nano Banana JPEG result, and difference.
- `vector-source-result-difference-review.png` — JPEG, rendered Recraft SVG,
  and difference.
- `vectorized/nano-banana-profrod-blink.svg` — genuine SVG proof only.
- `manifest.json` — source/transport/result hashes, request, provider IDs,
  credit receipt, and structural gate record.

## Decision boundary

The review sheet appears to preserve pose, silhouette and closed-eye expression,
but that is a finding from render evidence, not acceptance on the operator's
behalf. The candidate has **not** been promoted, placed in the registry,
connected to lip-sync, or wired into an episode. Operator eyes must make the
SAME-HAND decision first.
