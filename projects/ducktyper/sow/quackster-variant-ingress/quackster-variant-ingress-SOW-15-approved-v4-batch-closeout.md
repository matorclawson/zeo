---
sow: quackster-variant-ingress
n: 15
schema_rev: 17
project: ducktyper
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 14
requested_by: 'operator ruling 2026-08-23: quackster ingress is approved. Go ahead.'
incarnation: 6d651809
resume_cost: 0
restaufwand: 0
abweichung: DOD-MET
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-quackster-variant-ingress
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-quackster-variant-ingress
branch: stream/quackster-variant-ingress-20260823
last_host: matormini-01.local
last_head_sow_repo: c27348cd935542dd7f9ccf3a85ea696d7c47938c
last_head_work_repo: 0ebe14c7903fb5fc3c939b496c373b081c0b0b7e
issue_first: true
done_when: 'all 37 source paths / 36 unique hashes complete the approved V4 chain as genuine final SVGs with provenance, full review evidence, exact economics, and no opaque registry mapping'
standdown_cause: DOD-MET
standdown_ground: 'batch-final-audit.json passes 37 sources, 36 unique true-SVG outputs, zero embedded rasters, zero final targets, exact 72 successful calls / 720 credits / $0.72, five inspected review pages, and no QuacksterRegistry mapping'
ledger:
  - claim: operator-approved-source24-intended-potion-disposition
    state: SHIPPED
    commit: ducktyper@03e8567b
    gate: exact content-address and component approval plus cast-art-pipeline full gate
    check: 'source24 raw SHA 1b041c1e... matches only approved component area 9153 bounds 1727,1653-1916,1786; npm run typecheck && npm run lint:ci && npm test -> 58 tests PASS; final remains byte-identical genuine SVG with intended potion art preserved'
  - claim: quackster-v4-complete-true-svg-batch
    state: SHIPPED
    commit: ducktyper@0ebe14c7903fb5fc3c939b496c373b081c0b0b7e
    gate: content-addressed final audit, genuine-vector gate, final detector, package gates, and paginated visual inspection
    check: 'batch-final-audit.json -> PASS sources=37 uniqueSourceHashes=36 uniqueFinalOutputs=36 calls=72 credits=720 embeddedRasterOutputs=0 finalTargetsRemaining=0; @sa/assets typecheck strict lint and 16 tests PASS; five review pages inspected'
---

# SOW-15: Approved Quackster V4 batch closeout

## Operator disposition and source 24

The operator ruled verbatim: **“quackster ingress is approved. Go ahead.”** Source 24's boxed
magenta potion spiral is therefore intended art, not a removal target. Commit `03e8567b`
records that disposition by exact raw-SVG SHA and exact component area/bounds. It does not
relax the detector globally: an approval mismatch by one pixel still throws, and every other
ambiguous material component remains fail-closed. Source 24 finished from its cached genuine
raw SVG with zero new provider calls, byte-identical final output, and preserved potion art.

## Complete batch result

All 37 PNG source paths, representing 36 unique source hashes, completed the approved V4
chain. The one duplicate pair reuses one content-addressed result and records two distinct
source-path provenance entries without extra spend. Final disposition counts are 26 measured
rhombus removals and 11 exact target-absent results. The imported staging directory contains
36 genuine SVG outputs plus the vector provenance manifest at commit `0ebe14c7`.

The independent final audit reread every source, measured WebP, raw SVG, and final SVG by
recorded SHA. It reran genuine-vector/no-embedded-raster verification and the final target
detector over all 37 provenance entries. Result: 36 unique genuine SVGs, zero embedded rasters,
zero final targets, 37 source hashes/path records validated, and one explicit reuse record.
`QuacksterRegistry.ts` contains no opaque imported filename, so semantic role mapping remains
deferred to role review.

## Exact economics

The successful-call ledger is exactly 72 calls, 720 credits, and $0.72: 36 unique hashes times
one background-removal and one vectorize call. The duplicate path adds zero calls. The earlier
source-10 HTTP 500 returned no successful result and its billing state remains unknowable;
if the provider billed that failed request, worst-case account exposure is 73 requests /
$0.73. There were no other failed provider requests, retries, cost deviations, or auth calls.

## Review and provenance artifacts

Evidence root:
`/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-batch-v4-20260823/`.

- `batch-final-audit.json` — SHA-256
  `8cf2762dd211952c18e62b2d8afcf5e56b9ad4e3aa580cebc44a87d6dd6d817d`.
- `quackster-v4-full-review.png` — all 37 six-stage reviews, SHA-256
  `1d18e20611760d17635ab69888b183f64c4cc65bcdf0c03d226b1b329b29176f`.
- `quackster-v4-review-page-01.png` through `-05.png` — manageable full-batch pages inspected
  this session; source, measured WebP, sanitized/cleaned raster, raw vector, final vector, and
  amplified raw-final difference are visible per row.
- committed `vector-manifest.json` — SHA-256
  `5e7cf36d44f42b9770d35426b2dc53d3a736fa1d00490067c85ecb0ed1664e44`,
  including source hashes, provider economics, raw/final hashes, target disposition,
  operator-approved intended component, and duplicate reuse provenance.

All five review pages were inspected. Character and intended prop art remain visually coherent;
the amplified difference column is empty for target-absent entries and isolates the named
lower-right removal for removed entries. Per doctrine, later semantic role assignment remains
an operator-eyes decision rather than an automated registry promotion.

The cast-art pipeline gate passes typecheck, strict lint, and 58 tests. The assets package passes
typecheck, strict lint, and 16 tests. Both isolated stream branches are pushed; shared main and
the live registry were not touched.

All decisions, ruling-requests, and findings from this session are filed in the SOW chain: yes.
