PR #131 conflicted with worker-admission and transition fixes already incorporated into main. This branch merges main at `6f26535b63460b25665f5b4ea17f1dcd72e05b35`, preserving its ownership, preflight, registration, cleanup and bounded migration safeguards. All runtime code and tests match main; the remaining change updates the SOW43 document to describe the current implementation and removes obsolete activation guidance.

All GitHub Actions workflows match main and are manual-only. CI for this head uses Woodpecker and the runtime App check; historical Actions failures on the earlier head are not evidence for this revision.

Validation: clean merge/index and pre-commit static checks passed. Exact-head isolated qualification and standing App-check results will be recorded after completion. No worker policy installation, authority change or binary replacement is part of this PR.

Exact-head isolated qualification **PASSED** for `5e0ba6fb0dd65d0a3ee5db9356477bff32f29e45`: request `a5713a5393f4c41e7e49c13eb44b03db0ff8aa6e745aec5f5133d0d8dc812d11`, plan digest `1cb987a95e5586dadf7e344abf5b515bd7bc1fda9d714a4904e0e80a451b79b8`, full `make verify` green, exit 0. Published through the signed-receipt-verifying publisher. GitHub independently reports `mergeable: true`; standing Woodpecker/App checks are tracked separately.
