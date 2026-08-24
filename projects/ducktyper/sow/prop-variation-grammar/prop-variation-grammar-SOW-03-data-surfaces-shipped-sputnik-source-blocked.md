---
sow: prop-variation-grammar
project: ducktyper
rev: c
n: 3
schema_rev: 17
created: 2026-08-24
updated: 2026-08-24
supersedes: b
requested_by: "operator directive: prop data-region integration"
status: HELD
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-world-prop-registry-integration-20260824
branch: stream/world-prop-registry-integration-20260824
last_host: matormini-01
last_head_sow_repo: f094a69
last_head_work_repo: b9c4af08
issue_first: true
done_when: "Operator eyes the data-surface proof and gives Master a genuine-SVG Sputnik source location or accepts an explicit later vectorization decision; no relay asset is generated"
restaufwand: 1
next_three_acts:
  - "Operator eyes the surface proof and accepts/rejects the registry tranche."
  - "Master decides whether to integrate b9c4af08 without a Sputnik registry entry."
  - "Only after a genuine Sputnik source is supplied/located may a successor wire OrbitalProp to it."
ledger:
  - claim: robot-arm-bolt-exclusion-is-promoted
    state: VERIFIED
    check: "robot-arm-display registry region {x:.425,y:.08,w:.25,h:.16}; still shows text within screen and clear of four orange bolts"
    gate: "data-surface-proof.png + focused test"
  - claim: archivist-crt-and-bitcount-are-wired
    state: VERIFIED
    check: "BitcountFont is mounted in EpisodeComposition; Dispatcher wraps Archivist data content in rounded CRT style and PropRenderer clips it to frozen region"
    gate: "source trace + data-surface-proof.png"
  - claim: seven-departures-rows-are-preserved
    state: VERIFIED
    check: "the-departures-board has seven explicit dataRegions taken from frozen geometry; source/result/difference/provenance captured"
    gate: "registry + focused test + proof still"
  - claim: sputnik-orbit-is-wired-to-a-genuine-asset
    state: BLOCKED
    check: "all located supplied Sputnik SVGs are embedded-raster wrappers; repo ref/tree search found no genuine-SVG Sputnik prop asset; OrbitalProp/deterministic dynamics are implemented but no registry entry is fabricated"
    gate: "supply or locate genuine SVG source"
---

# SOW-03 — Data surfaces shipped; Sputnik source blocked

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** HELD

## Delivered

DuckTyper branch `stream/world-prop-registry-integration-20260824`, commit `b9c4af08`, promotes
four genuine SVG assets without embedded raster: Archivist, Periscope Placard, Robot Arm Display and
Departures Board. The direct imports preserve the accepted Archivist/Periscope prior work; Robot Arm
and Departures each consumed exactly one pre-authorized Recraft vectorization call. Receipt:

`SA_Media/tmp/world-prop-registry-data-region-20260824/vectorization-receipt.json`

Cost was exactly 20 credits / $0.02, zero retries. Each has source, genuine SVG, rendered SVG,
difference and provenance in that temporary directory.

- Robot arm's frozen region is `{x:.425,y:.08,w:.25,h:.16}`, deliberately inside the screen,
  below the upper bolt line and above the lower bolt/arm clamp.
- Archivist content is wrapped as a rounded teal CRT and Bitcount Single is registered at the
  composition root before frame capture.
- Departures retains all seven physically generated flap rows as explicit regions rather than
  pretending the unexpected seventh row does not exist.
- `PropRenderer` supports one envelope or a fixed list of clipped regions; `OrbitalProp` uses the
  new pure `@sa/dynamics` bounded orbit helper, with no RNG, accumulation, noise or glitch path.

## Eyes checkpoint

Review:

`/Users/rodbot/Documents/SA_Media/tmp/world-prop-registry-data-region-20260824/data-surface-proof.png`

Focused tests are green: five assertions across prop-region and bounded-orbit tests. Assets and
dynamics typecheck clean. The broader comic-episodes typecheck remains baseline-blocked by unrelated
missing/changed exports and `shiki` on current main; this stream did not change those paths.

## Sputnik blocker, deliberately fail-closed

The operator requested reuse of an existing converted genuine-SVG Sputnik variant. No such asset
was found in the active registry, reachable Git refs, or media-vault search. The two supplied
`sputnik-variant-*-1x1.svg` files are raster wrappers (two `<image>`/data URI elements each), so
importing them would violate the genuine-SVG rule. I did not generate Relay Satellite and did not
mislabel a raster wrapper as a prop. The deterministic generic `OrbitalProp` is ready, but must not
be bound until a genuine-SVG Sputnik source path is supplied or a later explicitly priced
vectorization decision is made.
