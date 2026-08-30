---
sow: llmals-shared-episode-world-bubble-contract
n: 29
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: RECON
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
restaufwand: 4
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: ruling/RULING-400-renderer-grounded-painted-containment.md (section 4.2 D5-P0 and section 8)
branch: master/ducktyper-renderer-grounded-containment-p0-20260830
depends_on:
- 'ruling: RULING-383'
- 'ruling: RULING-396'
- 'ruling: RULING-397'
- 'ruling: RULING-398'
- 'ruling: RULING-400'
incarnation: 6cac9ed3
last_head_sow_repo: 8727a33e6dd423fdb8cd04483dc8c000a3dd75d3
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 5
standdown_cause: GATE-CLOSED
standdown_ground: "D5-P0 discovered a real production Remotion bundle failure before raster output; P1 remains prohibited pending fresh Sparring byte review."
next_three_acts:
- Resolve a live Sparring instance, deliver this exact org commit and request byte review
- Obtain Sparring acceptance or a ruling on the production bundle failure and P0 receipt
- Do not begin P1 unless that review explicitly accepts the receipt
supersedes: llmals-shared-episode-world-bubble-contract-SOW-28-ruling-400-activation-and-successor.md
sow_worktree: /private/tmp/org-master-ducktyper-renderer-grounded-containment-p0-20260830
work_worktree: /private/tmp/ducktyper-master-renderer-grounded-containment-p0-20260830
---

# SOW-29 — D5-P0 clean topology, tuple/census receipt, and hold

## Status and topology correction

**Created:** 2026-08-30 · **Last-updated:** 2026-08-30 · **Status:** HELD

This is the append-only successor to SOW-28. It supersedes only SOW-28's
historical worktree/head instructions; RULING-400's execution boundary remains
unchanged. The Master seat is AGENT mode and the live relay identity is
`master-ducktyper-renderer-grounded-containment-p0-20260830`.

The authoritative clean topology at P0 start and finish was:

| Repository | Owned worktree / branch | local HEAD = origin/main | status |
| --- | --- | --- | --- |
| org | `/private/tmp/org-master-ducktyper-renderer-grounded-containment-p0-20260830` / `master/ducktyper-renderer-grounded-containment-p0-20260830` | `8727a33e6dd423fdb8cd04483dc8c000a3dd75d3` | clean before filing |
| DuckTyper | `/private/tmp/ducktyper-master-renderer-grounded-containment-p0-20260830` / `master/ducktyper-renderer-grounded-containment-p0-20260830` | `5bf36ac204880237426de6ecf52be8637cb9df60` | clean before and after P0 |

The retired A4 tree is neither recreated nor used. Its immutable archival ref
remains `origin/archive/dormant/master-ducktyper-production-platform-661cc819-20260830`
at `661cc81937c8692b2d607e2bd1483d2268fcfddb`. The three historical untracked
A4 files were explicitly abandoned in the prior operator-authorized
reconciliation, so SOW-28's instruction to preserve predecessor dirt is
historical and non-operative.

## Occupancy and evidence clock

`zeo relay status --json` and `zeo relay resolve --seat sparring --json` at
P0 start found no registered instance. A fresh Master identity was registered;
no Sparring identity was invented or impersonated. This receipt is the durable
occupancy record bound to both exact heads. Active window start:
`2026-08-30T18:21:23Z`; intended packet: D5-P0 only. The active packet stopped
with this held receipt well inside the first 60-minute heartbeat deadline.

Fresh Sparring review is required before P1. Relay delivery is currently
blocked only by the absent live Sparring recipient, not treated as acceptance.

## D5-P0 renderer-process tuple

[BYTES-READ] The actual production Remotion CLI process was launched with
`/Users/rodbot/.nvm/versions/node/v24.19.0/bin/node` against
`node_modules/@remotion/cli/remotion-cli.js`. It opened Remotion's Chromium
headless shell before bundle failure. This is a renderer-process receipt, not a
login-shell inference and not a visual acceptance claim.

| Field | Receipt |
| --- | --- |
| logical / physical host | `matormini` / `matormini-01.local` |
| OS / architecture | macOS 26.3, build 25D125 / Darwin 25.3.0 arm64 |
| Node executable / version / SHA-256 | `/Users/rodbot/.nvm/versions/node/v24.19.0/bin/node` / `v24.19.0` / `27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1` |
| Remotion / renderer / CLI | `4.0.462` / `4.0.462` / `4.0.462` |
| Playwright / Sharp / libvips | `1.62.1` / `0.34.5` / `8.17.3` |
| Chromium path / SHA-256 | `node_modules/.remotion/chrome-headless-shell/mac-arm64/chrome-headless-shell-mac-arm64/chrome-headless-shell` / `b469d05c698ccf9f4ae3dc43fb194fbdcf56f9da1fc46dcc19f2bf9fe2aa20b8` |
| browser mode / backend | headless shell / `gl = null` (the actual `openBrowser()` log) |
| DPR / color profile | not emitted by the failed bundle path — **UNKNOWN, P1 blocked from assuming either** |
| lockfile SHA-256 | `45df37ec5f659ff23d96cfd35d40a072bc3a3dfc6a8e4a5de4e3254d5d5d793c` |
| repository font inventory | 0 tracked `ttf/otf/woff/woff2` files under `packages`; aggregate SHA-256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| public asset inventory | 184 files under `packages/assets/public`; aggregate SHA-256 `8525202caae98a6b400bd79641ec137d849c867c027de1a66c3c8b00c61eafa7` |
| sanitized environment | variable-name set and redacted-value digest `9dc9e1c0497a2b93ddc4992b47e40fe41bba585a779e360d41ea547b145b529b`; no secret values recorded |

The diagnostic command was deliberately neither Fixture 994 nor Episode 004:

```text
PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH \
  node node_modules/@remotion/cli/remotion-cli.js still \
  packages/comic-episodes/src/episodeRoot.tsx Episode \
  /tmp/ducktyper-d5p0-BI9HSH/p0-tuple-diagnostic.png --frame=1 --log=verbose
```

It exited **1** after Chromium opened and the bundle reached 100%; no PNG was
created. The exact failure is `Can't resolve './schema.js'` from
`packages/brand-descriptor/src`. The three full failing logs and the successful
warm browser-ensure log are under `/tmp/ducktyper-d5p0-BI9HSH/`:

| Receipt | SHA-256 | exit |
| --- | --- | ---: |
| `tuple-pre.txt` | `4de0b793f2f8f3a9af882613cd58e460e24fd6b6138b68051c6446944941956d` | 0 |
| `tuple-digests.txt` | `87eb9ff42b584ccb302eeed9def774b96cbbeac0492c19b72094f95189e4a285` | 0 |
| `remotion.log` | `c9db2aaf8487a1b0fb2da50410d88ebac36eb1f713b7d8be154a764359490597` | 1 |
| `browser-ensure.log` | `1318833e4d658f8d8220f359fb855b17ac426cb7add620a7a84042138bb908cd` | 0 |
| `remotion-warm-2.log` | `5b3650720d399d5b358d8885042d93dd1d6670c7d64c63db72cac2de1e57514c` | 1 |
| `remotion-warm-3.log` | `a4c0a9cf6d3c6e0b57e1daa3f0b94139416bfc297486eff9d640c895dcbebde8` | 1 |

Full-log nonzero enumeration: each of the three still logs has one terminal
bundle error and exit 1; browser ensure has no error match and exit 0. No other
command in P0 exited nonzero. The missing `schema.js` is a blocker receipt,
not authorization to repair source or configuration in P0.

## Symbol-resolved producer and paint-context census

[BYTES-READ] `packages/core/src/sceneEngine.ts:937-1647` is the producer chain:
`buildScene` selects legacy or partitioned generation; each builds fixed,
anchored, suspended and orbital elements, then applies optional pins. It emits
`PlacedProp` values consumed by `composeScene` and
`packages/comic-primitives/src/NarrativeStage.tsx:356-520`.

[BYTES-READ] `NarrativeStage` resolves `worldPropBudgets`, `worldPropPins`, and
`worldPropRngStrategy`; it splits `SceneSpec` into background/foreground, sorts
the depth-enabled background layer, and paints separate full-stage SVGs with
`preserveAspectRatio="xMidYMax slice"`. The outer stage has `overflow: hidden`
at `NarrativeStage.tsx:441-448`.

[BYTES-READ] `packages/render-remotion/src/worldProps.tsx:3651-3738` maps all
current `PlacedProp.kind` values through `renderPropInner`; the same file
exports 39 primitive producers from `AtomicTree` at line 127 through `DataPipe`
at line 3586. An unknown kind returns `null` at line 3740: this is a
completeness blind spot, not a containment pass.

[BYTES-READ] `renderElement` at `worldProps.tsx:3894-3970` applies the real
paint context: local placement, uniform scale/reflection and opacity through
`Prop`; CSS blur; optional lane-tint SVG filter with a 140% region; and, on
depth-enabled grounded props, derived scale/blur plus a separately painted
contact-shadow ellipse. Its order is therefore context-sensitive and cannot be
replaced by an A4 local geometry parser.

Runtime mutation is separately bounded: `EpisodeComposition.tsx:134-221` calls
`resolveRuntimeEmittersAgainstCast` from
`helpers/runtimeEmitterObstacles.ts:233`; its result feeds visual dispatchers
and `BubbleDispatcher`. P0 found no evidence that this runtime-emitter contract
contains scene-engine fixed elements, projection envelopes, or the final
viewport. That is consistent with, but does not replace, RULING-397.

Observed paint-context inventory: SVG filters (stage grain and lane tint), CSS
blur, `overflow: hidden`, `xMidYMax slice`, static-file fonts/assets in the
episode root, depth/contact-shadow compositing, frame-driven EpisodeComposition
and dispatcher paths, and global-but-incrementing lane-tint IDs. No direct
world-prop `mask`, `clipPath`, blend, backdrop-filter, external `<image>`, or
CSS containment hit was found in the scoped files.

**Explicit blind spots:** this read-only symbol census does not prove all
runtime variants or props reach paint; does not prove browser-computed resource
resolution, DPR, color profile, font fallback, temporal paint, effect bounds,
or cross-module CSS; and cannot distinguish invisible from clipped pixels. The
bundle blocker prevented raster capture, so support hull, AABB, isolated versus
production comparison, DPR, and temporal classification remain UNKNOWN.

## Timing evidence and proposed P1 budget

Measured from the exact Node 24 process: cold browser provision plus failed
bundle was 17.47 s (including the initial 93.5 MB headless-shell download);
warm `browser ensure` was 0.16 s; two warm failed bundle samples were 0.76 s
and 0.77 s. The latter are failure-path bounds only, not raster-case timings.

Proposed reviewable P1 ceiling, deliberately provisional: reserve 30 s per
browser startup, 60 s per single raster case, 120 s for paired-context capture,
30 s for decode/scan/hull construction, and 300 s for any atlas attempt. A
P1 receipt must replace each estimate with successful production-raster samples
before any cadence acceptance. This proposal accepts neither P1 nor a cadence.

## Hold and non-authorizations

No DuckTyper source/configuration, dependency, lockfile, A4 manifest, baseline,
Fixture 994, Episode 004, D6, checkpoint B, PR, or perceptual acceptance was
created or changed. P1 remains prohibited until a newly resolved Sparring seat
byte-reviews and accepts this exact receipt and resolves whether the observed
bundle failure is a prerequisite blocker. RULING-383 remains first and all
RULING-397 holds remain active.
