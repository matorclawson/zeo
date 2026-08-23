---
sow: quackster-variant-ingress
n: 6
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
supersedes: 5
requested_by: operator directive 2026-08-23
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
branch: stream/quackster-variant-ingress-20260823
ledger:
  - claim: measured-lower-right-rhombus-mask-proof
    state: SHIPPED
    commit: ducktyper@1e0911112df237240ec9039ac38c9e294fe70ecf
    gate: component detector before and after rasterization
    check: 'raw component bounds 1759,1761–1853,1854 area 3236; final matching
      pixels 0; final.svg contains native SVG mask, no embedded raster'
---

# SOW-06: Measured lower-right rhombus removal proof

Raw SVG raster connected-component analysis found exactly one bounded lower-right
light-magenta target: x=1759–1853, y=1761–1854, area 3,236 pixels. A vector-native
SVG mask uses an expanded measured rhombus footprint (1746,1748; 1866,1807;
1806,1867; 1746,1807) and leaves all other vector geometry intact.

The post-mask detector reports zero matching target pixels. Final candidate only:
/Users/rodbot/Documents/SA_Media/tmp/quackster-variant-ingress/recraft-proof-v4/final.svg.
Review sheet: original-webp-cleaned-raw-final-difference-review.png in the same path.
No provider call, source, catalog, registry, or type change occurred.
