---
sow: quackster-variant-ingress
n: 5
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 4
requested_by: operator directive 2026-08-23
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
branch: stream/quackster-variant-ingress-20260823
ledger:
  - claim: original-source-webp-recraft-proof
    state: SHIPPED
    commit: ducktyper@working-tree
    gate: provider proof metadata
    check: 'recraft-proof-v3 proof.json → 10+10 credits, alpha true, 1203 paths,
      no embedded raster'
---

# SOW-05: Original source WebP Recraft proof shipped

The SHA-mapped original w2ubb source was preserved and converted only in
SA_Media/tmp/quackster-variant-ingress/recraft-proof-v3. The WebP is 791,140 bytes,
2048×2048, versus the 5,087,378-byte original; decoded max channel difference is 17
and mean absolute difference is 0.574. It is inside Recraft's 5 MB / 4096px limits.

The metadata instruction says to remove only the magenta/purple canvas backdrop and
preserve Quackster, outline, lightning, and all foreground. Exactly two calls cost
20 credits/$0.02. The output has alpha; the SVG contains 1203 paths and no embedded
raster. Review: recraft-proof-v3/original-webp-cleaned-vector-review.png. No batch
or catalog/registry/type mutation occurred.
