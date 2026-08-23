---
sow: quackster-variant-ingress
n: 3
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 2
requested_by: operator directive 2026-08-23
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
branch: stream/quackster-variant-ingress-20260823
ledger:
  - claim: one-recraft-cleanup-and-vectorization-proof
    state: SHIPPED
    commit: ducktyper@1e0911112df237240ec9039ac38c9e294fe70ecf
    gate: package lint/typecheck/test plus proof artifact checks
    check: 'Recraft proof.json → removeBackground 10 credits, vectorize 10 credits,
      alpha true, zero connected-matte residual, 1136 paths, no embedded raster'
---

# SOW-03: Recraft cleanup and vectorization proof shipped

One representative imported residual case was selected without changing the 37-file
catalog: quackster-import-3746f1e7ea442655-7c3608d3.png (4,985,524 bytes,
under Recraft's documented 5 MB input cap).

The proof made exactly two paid provider calls: POST /v1/images/removeBackground
(10 credits, $0.01) then POST /v1/images/vectorize (10 credits, $0.01), total
20 credits / $0.02. Outputs and provenance are under
/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-proof/.
The cleaned PNG has alpha and zero edge-connected purple residual pixels. The SVG has
1,136 path elements and no embedded raster. Review order is source | cleaned PNG |
vector SVG rasterization | difference in source-cleaned-vector-difference.png.

The code adds a fail-closed multipart removal adapter (rejects >5 MB before a call),
plus genuine-vector and residual-alpha checks. No imported PNG, registry, or type was
overwritten. Proposed bounded batch: 37 pairs × $0.02 = $0.74, subject to operator
approval after reviewing this proof; large inputs must be individually rejected or
prepared under the provider cap, never silently resized.
