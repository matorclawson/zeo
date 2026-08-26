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
last_head_work_repo: ducktyper@2066a9c2db3a1d39e196008ef9cccd2eb05aa8f3
resume_cost: 0
standdown_cause: GATE-CLOSED
standdown_ground: "All three operator-authorized direct-SVG blink calls are spent and visibly redraw much more than closed eyes. No retry, cleanup, vectorization, registry mapping, lip-sync wiring, or episode render is authorized pending operator eyes."
next_three_acts:
  - "Operator reviews the three source/result/difference sheets and records a per-character SAME-HAND verdict."
  - "If any candidate is accepted, request a separately bounded cleanup/vector proof; do not infer promotion from this pilot."
  - "If all three are rejected, file a decision record on an alternate blink source rather than retrying the same Recraft recipe."
restaufwand: 1
ledger:
  - claim: direct-svg-blink-pilot-ran-on-one-canonical-default-per-character
    state: FINDING
    commit: ducktyper@2066a9c2db3a1d39e196008ef9cccd2eb05aa8f3
    check: "npm run typecheck -w @sa/cast-art-pipeline; npm run lint:ci -w @sa/cast-art-pipeline; npm test -w @sa/cast-art-pipeline -> 17 files / 82 tests green. Manifest at SA_Media/tmp/recraft-canonical-blink-pilot/20260824162141/manifest.json records one image/svg+xml Recraft V3 request, source hash, request fields, provider image ID, 40-credit receipt, raw result hash, and source/result/difference sheet for each of ProfRod, Mator, and Quackster."
  - claim: blink-results-are-review-only-and-no-promotion-step-ran
    state: FINDING
    commit: ducktyper@2066a9c2db3a1d39e196008ef9cccd2eb05aa8f3
    check: "manifest.json contains promotionStatus: pending operator eyes; promotion prohibited for all three candidates. The runner performs only POST /images/imageToImage plus local source/result/difference evidence; no removeBackground, vectorize, registry, lip-sync, or renderer call exists in packages/cast-art-pipeline/src/scripts/runCanonicalBlinkPilot.ts."
---

# SOW-02 — direct-SVG canonical blink pilot: evidence filed, no promotion

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** FINDING

## Outcome

The operator authorized a narrow blink experiment after rejecting procedural
facial overlays. Exactly three Recraft image-to-image calls were made: one
direct genuine default SVG source each for ProfRod, Mator, and Quackster. The
prompt was the requested blink-only wording with only the character name
changed; fixed model `recraftv3`, direct multipart `image/svg+xml`, strength
`0.08`, `n=1`, and one recorded random seed per character were held constant.

Total spend is **120 API units / $0.12**: three 40-credit Recraft V3 calls.
There were no retries and no background removal, vectorization, registry
mapping, lip-sync wiring, or episode render.

## Evidence

All results are quarantined under:

`/Users/rodbot/Documents/SA_Media/tmp/recraft-canonical-blink-pilot/20260824162141/`

| Character | Canonical source SHA-256 | Provider image ID | Review sheet |
|---|---|---|---|
| ProfRod | `10e8f042b9419ddf36453d8d9d46369cda6a79a134844d7bd7e8b963a1585d9c` | `196d3baf-13da-4e4b-b202-8c88378d3dc3` | `profrod/source-result-difference-review.png` |
| Mator | `92b14570a84f4644b7f740799c8487627e4ba5bfd9a741571d28bee4e4489806` | `a02d6b0f-6681-48b7-8fd2-738603dd4f88` | `mator/source-result-difference-review.png` |
| Quackster | `4dc27415b7b0a3da3cb549f5b29825f492e176170dc7bab448c2b93bcb14e95d` | `a746dbf5-f208-4436-9871-fbddb0dbdce6` | `quackster/source-result-difference-review.png` |

The full source/result/request/receipt/hash record is `manifest.json` in that
directory. Source copies are preserved beside each raw WEBP response.

## Finding

Direct SVG transport does **not** establish a blink-only method at this
recipe. All three raw results visibly redraw material elements beyond the eyes:

- ProfRod changes the face, glasses, shirt/skin treatment, silhouette and pose;
- Mator changes the face, head treatment, torso geometry and palette;
- Quackster changes face treatment, cloak/staff construction, palette and pose.

This is a visual finding from the contact sheets, not an operator acceptance or
rejection on their behalf. The candidates remain `pending operator eyes;
promotion prohibited`. The evidence already falsifies the narrow hypothesis
that direct genuine-SVG input plus the blink-only prompt is sufficient to hold
character identity under Recraft V3 at strength 0.08.

## Implementation note

`ducktyper@2066a9c2` adds
`packages/cast-art-pipeline/src/scripts/runCanonicalBlinkPilot.ts`. It is
intentionally hard-gated by `ALLOW_RECRAFT_BLINK_PILOT=1`, requires exactly one
direct SVG source per configured character, records its provider receipt before
result download, and writes every derived artifact under `SA_Media/tmp`. The
runner does not contain a promotion code path.

## Resume pointer

Operator eyes decide the next branch. If any candidate is visually accepted,
seek a new bounded decision for cleanup and genuine-SVG conversion. If the
expected all-reject verdict lands, do not retry this prompt/model/strength;
design a different facial-animation source (for example, manually authored
closed-eye cels from the approved default SVG) and preserve this pilot as the
negative control.

