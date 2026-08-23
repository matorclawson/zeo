---
sow: quackster-variant-ingress
n: 12
schema_rev: 17
project: ducktyper
status: BLOCKED
lifecycle: HANDOVER
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 11
requested_by: operator directive 2026-08-23
incarnation: 6d651809
resume_cost: 0
restaufwand: 23
abweichung: BLOCKED-EXTERNAL
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-variant-ingress
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-variant-ingress
branch: stream/quackster-variant-ingress-20260823
last_host: matormini-01.local
last_head_sow_repo: 6dfde5e65b718417e262072dc67affab6ac6a741
last_head_work_repo: 6d0eaf4b28ef12aa3852f1d3cc5c282520a21ec4
issue_first: true
standdown_cause: GATE-CLOSED
standdown_ground: 'source 14 returned 923,382 edge-connected measured-magenta pixels with maximum alpha 255; the approved sanitizer cannot touch material-alpha pixels, so the batch stopped after persisting removal call 27 and before vectorization'
next_three_acts:
  - Master reviews the source-14 persisted cleaned output and rules retry, alternate measured treatment, or terminal rejection
  - if and only if Master authorizes continuation, resume the existing manifest without repeating any of the 27 confirmed successful calls
  - after all 36 unique hashes pass, produce the complete contact sheets and provenance before any registry mapping
ledger:
  - claim: approved-source12-sanitation-integrated
    state: SHIPPED
    commit: ducktyper@6d0eaf4b28ef12aa3852f1d3cc5c282520a21ec4
    gate: cast-art-pipeline typecheck strict lint full tests and source12 decoded round-trip gate
    check: 'npm run typecheck && npm run lint:ci && npm test -> 55 tests PASS; source12 manifest -> sanitized cleared 13,459, strict residual 0, decoded round-trip max channel difference 0, genuine SVG no raster final target clear'
---

# SOW-12: Source-14 material residual blocks V4 batch

## Durable sanitation integration

Commits `020a48e4`, `28addcbe`, and `6d0eaf4b` wire the accepted sanitizer into the
resumable batch. Provider output remains untouched as `cleaned.png`; a separate local
sanitized transport is created only after the original residual components prove all
edge-touching with maximum alpha at most 4. The sanitizer must clear exactly the measured
pixel count and the strict detector must read zero afterward.

The first lossless PNG transport was 5 MB-plus and correctly stopped before vectorization.
Sharp's lossless WebP path then failed decoded-byte identity because it canonicalized hidden
transparent RGB, also before a provider call. The final transport uses
`cwebp -lossless -exact`; the runner decodes it and requires maximum channel difference zero
against the sanitized raster. These were local gate failures, not paid requests.

## Source 12 and 13 completed

Source 12 resumed from its persisted removal call. Its sanitized WebP is 2,586,926 bytes,
SHA-256 `5c1dbb32a91cb45ec9dbdcfd8aaa38beeca941b47b9e08ba82efbfd5dd2056cf`,
with exactly 13,459 alpha changes, zero RGB/outside-mask changes, strict residual zero, and
decoded round-trip difference zero. Vectorization produced 2,155 genuine path elements and
no embedded raster. The lower-right target was exactly absent, so raw and final SVG are
byte-identical at SHA-256
`8a80033f35d681ac59f55c9aa11308035fcb98d13e75097d2a621f9094b25ad2`.

Source 13 (`Gemini_Generated_Image_fzyv1cfzyv1cfzyv.png`, source SHA-256
`e3cf84489d004e5c903bbc10c5cd4e671ec0e9e09f66774490edae9f66a86834`)
completed both calls. Its sanitizer changed 44 alpha-only fringe pixels and the lossless
WebP round-trip is exact. The final has 1,393 genuine paths, no embedded raster, and the
measured rhombus was removed; final SHA-256 is
`d6a9477c16f5b582ae6d4062da31e026e227c5cf0047e8e5cdb4ad39c409202d`.

## Exact source-14 stop

Source 14 is `Gemini_Generated_Image_g94e9tg94e9tg94e.png`, source SHA-256
`a9674da86155668a3d8b3037eca9ab04e6f6cb8a4850a4e38e45ce316881cd20`.
Its removal call succeeded with provider id `a3314768-6505-4eda-a55c-41729ef36790` and
persisted cleaned WebP SHA-256
`70870b2ce71130830b800601f1ea1173569a434cf60a72bbf8edf5ecce4ef9de`.

The strict detector measured 923,382 edge-connected magenta pixels: 921,240 partial-alpha
and 2,142 opaque. The dominant component covers the full 2048-square canvas bounds, area
923,374, and maximum alpha 255; one additional eight-pixel component has maximum alpha 1.
This directly falsifies the approved sanitizer's alpha-at-most-4 precondition. No sanitation
mutation was applied, no source-14 vectorize call occurred, and no later source was requested.
There was no retry.

The no-spend visual diagnostic is
`/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/source14-material-residual-proof-v1/source14-material-residual-review.png`;
`source14-material-residual.json` beside it records the exact hashes, response metadata,
and both component ledgers. Checker/black/white composites show a visually useful cutout,
while the amplified heatmap exposes the large connected partial-alpha field. The explicit
falsifier is: if the opaque residual is the original connected magenta background, provider
removal failed materially. If operator eyes identify it as intended art, connectivity alone
is too broad and a narrower art-aware classification requires a new ruling before mutation.

## Economics and artifacts

The manifest now records 27 confirmed successful calls / 270 credits / $0.27 and 13 final
unique SVG candidates. Worst exposure is $0.28 if the earlier source-10 HTTP 500 was billed.
Twenty-three unique hashes remain unfinished, counting source 14. The exact manifest and
item evidence remain under
`/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-batch-v4-20260823/`;
source 14 is `items/a9674da86155668a-c49a9d1a/`. Generated SVG candidates remain
untracked, uncommitted, and unmapped pending the full-batch and role-review gates.

All decisions, ruling-requests, and findings from this session are filed in the SOW chain: yes.
