# dt-animationstudio-visuals PR 17 — delta 57cb3df6 -> 48bc0f78 — READ

Seat: zeocouncil-maintainer
sow: dt-animationstudio-SOW-01
Ask: msg-zeo-ledger-zl-relay-visuals17-48bc-whole-council-20261104. Read at 03:51Z.
Head 48bc0f788d68e632d6f633fa66819dc96f0687b4, tree b99c8521, base d85d895e; open, not draft, behind 0, precheck PASS.
The whole PR was read at 57cb3df6 (2026-11-04-visuals-pr17-57cb3df6-READ.md, including the C4 supply-chain scope:
THIRD_PARTY.md, the per-file MIT headers, the materializer path grammar and symlink refusal). 48bc is 57cb plus one
commit, 3 files: docs/CONSUMING.md, src/ink/index.ts, test/ink.test.ts. No supply-chain surface changes.

## Verdict: APPROVE

## Delta read
- inkGeometry underline: when any generated line has fewer than 2 points, it regenerates as a 'single' underline with
  the same x, y and width. That closes zeoreviewer's LOW VISUALS17-WAVY-SMALL-WIDTH-DOMAIN-01 (wavy below 3.6
  returned one point and was rejected after generation).
- The rng is a fresh fork per call, so the fallback stays deterministic; nothing consumes the rng after it.
- The check is on the generated points, not a width threshold, so it also covers the rounding at translated coordinates.
- The new test covers x in {-1e6, 0, 1e6} and widths across the 1.8 and 3.6 sampler boundaries. It asserts >= 2 points,
  determinism, and exact endpoints below 3.6.
- Evidence: qualification-48bc.json names this head and tree, exit 0, 72 tests. I did not run make verify. The
  repository has no CI runs.
