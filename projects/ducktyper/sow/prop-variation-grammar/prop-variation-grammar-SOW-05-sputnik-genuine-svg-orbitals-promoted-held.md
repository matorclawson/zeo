---
sow: prop-variation-grammar
project: ducktyper
rev: e
n: 5
schema_rev: 17
created: 2026-08-24
updated: 2026-08-24
supersedes: d
requested_by: "operator correction: unblock supplied Sputnik wrappers"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-world-prop-registry-integration-20260824
branch: stream/world-prop-registry-integration-20260824
last_host: matormini-01
last_head_sow_repo: bb8d465
last_head_work_repo: 95f6fb54
issue_first: true
done_when: "Operator eyes both source/result identity proof and deterministic orbit proof; Master decides integration with no PR/merge action by this stream"
restaufwand: 1
next_three_acts:
  - "Operator reviews the contact sheet and phase proof."
  - "Master integrates the dedicated branch only after acceptance."
  - "Later scene authors select sputnik-orbital-1 or sputnik-orbital-2 through OrbitalProp; no Relay generation is needed."
ledger:
  - claim: two-wrapper-conversion-pipeline-is-complete
    state: VERIFIED
    check: "both wrappers retained with source hashes, extracted PNG transport, Recraft result, genuine SVG render, difference and provider receipt; two calls/20 credits/$0.02, no retries"
    gate: "SA_Media/tmp/sputnik-genuine-svg-promotion-20260824/receipt.json"
  - claim: promoted-assets-are-genuine-svg
    state: VERIFIED
    check: "Sputnik orbital SVGs have paths and no image/data:image/foreignObject; hashes frozen in per-variant provenance"
    gate: "structural scan"
  - claim: selectable-deterministic-orbital-decorations-are-wired
    state: VERIFIED
    check: "95f6fb54 registers sputnik-orbital-1/2 as backdrop IDs; OrbitalProp resolves only registry backdrop IDs and uses boundedOrbitAtFrame"
    gate: "focused registry/orbit tests (7 assertions)"
---

# SOW-05 — Sputnik genuine-SVG orbitals promoted, held for eyes

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** HELD

## Delivered

The operator-authorized wrapper conversion is complete. Both raster-wrapper sources were retained
under `SA_Media/tmp/sputnik-genuine-svg-promotion-20260824/`, rendered into measured PNG transport,
and each vectorized exactly once with Recraft. The receipt records 20 credits / $0.02 total and zero
retries. Both output SVGs passed `svg + path` and no-embedded-raster/data URI/foreignObject gates;
alpha is non-empty for both.

DuckTyper commit `95f6fb54` on `stream/world-prop-registry-integration-20260824` adds:

| Registry ID | Role | Genuine SVG SHA-256 |
| --- | --- | --- |
| `sputnik-orbital-1` | backdrop | `dd742051750fd43c1a357f8416c0db7c068861d1ba1eea9532ec51b74e2a5eca` |
| `sputnik-orbital-2` | backdrop | `90db4a990dd14ec0e34368dd0c3166eeed385e11420ecc596ef7c3ca6aa3abce` |

`OrbitalProp` now accepts a registry backdrop ID rather than arbitrary art URL. Its position remains
the pure bounded dynamics function: deterministic from frame/period/centre/radius, no provider
asset generation, no RNG, no accumulated physics, and no glitch path.

## Operator-eyes proof

- Source/result contact sheet:
  `/Users/rodbot/Documents/SA_Media/tmp/sputnik-genuine-svg-promotion-20260824/sputnik-genuine-svg-review-contact-sheet.png`
- 0/25/50/75/100% deterministic phase proof:
  `/Users/rodbot/Documents/SA_Media/tmp/sputnik-genuine-svg-promotion-20260824/sputnik-orbit-phase-proof.png`

Focused registry and orbit tests are green (7 assertions). Assets typecheck is green. The full
comic-primitives typecheck remains baseline-blocked by absent `QuacksterVariantCatalog` on current
main, not by this tranche. No Episode 004 file, Relay Satellite, PR, or merge was touched.
