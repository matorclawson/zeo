---
sow: quackster-variant-ingress
n: 7
schema_rev: 17
project: ducktyper
status: BLOCKED
lifecycle: HANDOVER
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 6
requested_by: operator directive 2026-08-23
incarnation: 6d651809
resume_cost: 3
restaufwand: 37
abweichung: BLOCKED-EXTERNAL
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-variant-ingress
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-variant-ingress
branch: stream/quackster-variant-ingress-20260823
last_host: matormini-01.local
last_head_sow_repo: 59db339c6cea460859b289d83bec4b4563f70727
last_head_work_repo: 1e0911112df237240ec9039ac38c9e294fe70ecf
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: 'RECRAFT_API_KEY is absent from the stream process environment; zero provider calls were made and authentication must not be retried blindly'
next_three_acts:
  - verify RECRAFT_API_KEY presence without printing its value and make no call if absent
  - run the approved V4 pipeline over exactly 37 source PNG paths with the recorded 74-call ceiling
  - verify every final SVG and render batch review evidence under SA_Media/tmp before filing SOW-08
---

# SOW-07: Approved V4 batch held on Recraft authentication

## Grounded batch ledger before spend

The operator approved SOW-06's V4 sequence for every original PNG under
`/Users/rodbot/Documents/SA_Media/quackster_variants`: original PNG to measured
WebP, Recraft background removal, Recraft genuine SVG, measured lower-right
light-magenta rhombus removal, then final true SVG.

Live enumeration found exactly 37 PNG paths and 36 unique SHA-256 byte hashes. The
duplicate pair is `Gemini_Generated_Image_wcxs8mwcxs8mwcxs.png` and
`Gemini_Generated_Image_wcxs8mwcxs8mwcxs(1).png`, both with SHA-256
`10235b606434cebc60abb6961eb9dacd9622dff1a58f69866c0a8addce1bb276`.
Both paths remain distinct provenance records; no opaque filename is mapped into the
live registry before role review.

The approved batch ceiling is exact: 37 sources times two paid calls each equals 74
calls; at 10 credits and $0.01 per call, the ceiling is 740 credits / $0.74. The
required call order is one `POST /v1/images/removeBackground` followed by one
`POST /v1/images/vectorize` per source. No seeded variant generation and no other
provider endpoint is authorized.

## Authentication checkpoint

The stream process reported `RECRAFT_API_KEY=MISSING` before any call. Per the
credential checkpoint, no blind retry was attempted and provider spend remains exactly
zero calls, zero credits, and $0.00 for this batch. The approved V4 proof remains at
`/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-proof-v4/original-webp-cleaned-raw-final-difference-review.png`.

The assigned DuckTyper worktree retains the narrow predecessor WebP multipart support
edit in `recraftRemoveBackgroundAdapter.ts`; it is uncommitted and must be tested and
landed with the batch implementation after credentials become available. Existing
untracked `node_modules` directories are dependency artifacts and are not SOW evidence.

## Resume boundary and gates

Resume only after the key is present in this seat without printing it. The batch must
write originals nowhere, keep all WebP, cleaned PNG, raw SVG, masks, rasterizations,
contact sheets, and diagnostics below `SA_Media/tmp/quackster-variant-ingress/`, and
emit source-hash provenance for all 37 paths. Each final must parse as genuine SVG,
contain vector geometry, contain no `<image>` or embedded raster payload, and pass the
post-mask lower-right target detector. Review evidence must compare source, WebP,
cleaned result, raw SVG raster, final SVG raster, and difference views.

All decisions, ruling-requests, and findings from this session are filed in the SOW
chain: yes. The next seat must run `zeo --inbox quackster-variant-ingress` again; the
current inbox has no open stream questions, while its fleet binding-ruling list remains
the successor's explicit orientation responsibility.
