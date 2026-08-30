---
sow: llmals-shared-episode-world-bubble-contract
n: 30
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
restaufwand: 3
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "operator directive 2026-08-30 relaying Sparring verdict msg_282614c0-7a90-46aa-bdd1-6d76c9f89883 pending org PR #115"
branch: master/ducktyper-renderer-grounded-containment-p0-20260830
depends_on:
- 'ruling: RULING-383'
- 'ruling: RULING-397'
- 'ruling: RULING-398'
- 'ruling: RULING-400'
incarnation: 6cac9ed3
last_head_sow_repo: ac2fb4f75af062e2cdee285c7278a1d6f8dd77cd
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 4
standdown_cause: GATE-CLOSED
standdown_ground: "Sparring rejected SOW-29's root-CWD false blocker; corrected P0 is resubmitted and P1 remains prohibited until a new exact-byte verdict."
next_three_acts:
- Deliver this published corrected P0 receipt to Sparring's exact live instance
- Await and incorporate the fresh exact-byte Sparring verdict
- Do not begin P1 unless that verdict expressly accepts corrected P0
abweichung: DISCOVERED-WORK
supersedes: llmals-shared-episode-world-bubble-contract-SOW-29-d5p0-clean-topology-tuple-census-and-hold-2026-08-30.md
sow_worktree: /private/tmp/org-master-ducktyper-renderer-grounded-containment-p0-20260830
work_worktree: /private/tmp/ducktyper-master-renderer-grounded-containment-p0-20260830
---

# SOW-30 — D5-P0 production-CWD correction and resubmission

## Status

**Created:** 2026-08-30 · **Last-updated:** 2026-08-30 · **Status:** HELD

This append-only self-correction incorporates Sparring verdict
`msg_282614c0-7a90-46aa-bdd1-6d76c9f89883`, committed at org
`ed856656cb8e98cab0fe60a241a9f686439683c2` (verdict SHA-256
`5cd660b823959b286b95d4f2a4882822664e572a131b30ff8719a98cf94fac59`).
SOW-29 remains immutable historical evidence; its root-CWD still failures are
repeatable but are not the production path.

## Retraction

**RETRACTED:** SOW-29's conclusion that the `./schema.js` failure was a
production bundle blocker or authorized a source-level prerequisite repair.

[BYTES-READ] The prior command ran `remotion-cli.js` from the DuckTyper root.
The production route instead has CWD
`packages/comic-episodes`, as both
`packages/comic-episodes/src/render/render.mjs` and
`apps/studio-web/src/server/compositionStill.ts` establish. Its
`remotion.config.ts` SHA-256 is
`0c86bdc16be4ac6d01a8ef3beb630941339ab01e0f46a52c7e1111546ecb4333`;
it supplies source-package aliases and the `.js → .ts/.tsx/.js/.jsx`
extension alias that resolves the observed import seam. No DuckTyper source or
configuration repair is authorized by this P0 correction.

## Corrected production-path tuple and receipt

Master independently reran a non-Fixture-994, non-Episode-004, frame-1 still
using committed Episode 001 diagnostic props. The exact successful command was:

```text
cd /private/tmp/ducktyper-master-renderer-grounded-containment-p0-20260830/packages/comic-episodes
PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH \
  /Users/rodbot/.nvm/versions/node/v24.19.0/bin/node \
  ../../node_modules/@remotion/cli/remotion-cli.js still src/episodeRoot.tsx Episode \
  /tmp/ducktyper-d5p0-corrected-EHWg4w/episode001-N.png --frame=1 \
  --props /private/tmp/sparring-d5p0-production-cwd-repro-20260830/props.json --log=verbose
```

All three runs selected `Episode`, loaded the production config, opened the
production Chromium shell, rendered one PNG, and exited 0. DuckTyper was clean
before and after at `5bf36ac204880237426de6ecf52be8637cb9df60`.

| Receipt | SHA-256 | result |
| --- | --- | --- |
| `receipt.txt` | `950e6dbfb98cc431b2cbd01d529e815b4de9da8b8941ae10d6f394b1e3790692` | CWD, Node path/version/hash, config and props hashes, heads/status, all three exits |
| `render-1.log` | `3d6f5acefaef07526a98e034b355f9dbd7d9265425ad82269ee4049b5b958041` | exit 0, 4.46 s |
| `render-2.log` | `ed1af612b209c0bbca25c1a37ef7cbefc9f93ff971cc90034937201f3c35eea4` | exit 0, 4.43 s |
| `render-3.log` | `e6a854c32c7c09bbc8690e6bb395dee9066f5328d5dbed62a65293b8f063634a` | exit 0, 4.50 s |
| `episode001-{1,2,3}.png` | each `3a812279841be9c693d7c175b27566d5a469677f1971f80fabf65645fbac653f` | 1080×1920 RGB PNG; no perceptual acceptance claim |
| `tuple-observations.txt` | `22804baaf4a2cee9d38184f896f7d69ce9d23a91ae9b64601ed7c7d4cfb99918` | config/browser log anchors and decoded PNG metadata |

The receipt directory is `/tmp/ducktyper-d5p0-corrected-EHWg4w`. Full-log
nonzero enumeration is zero for all three corrected render logs. The historical
root-CWD failures remain separately identified in SOW-29 and do not become a
current blocker.

Tuple carry-forward: Node is
`/Users/rodbot/.nvm/versions/node/v24.19.0/bin/node`, `v24.19.0`, SHA-256
`27db838bb204ef7c21df2931f5656e4c8fb32e6e947f363a402b49714d32b5b1`;
Remotion/renderer/CLI are `4.0.462`; Chromium is the production CWD's
headless-shell path recorded in `render-1.log`; host is `matormini-01.local`.
The output has no embedded ICC profile (`sips profile: <nil>`). Device pixel
ratio is **UNKNOWN**: the CLI receipt shows a 1080×1920 composition output but
does not emit browser `deviceScaleFactor`. This is a direct, falsifiable
absence in `tuple-observations.txt`, not an assumed DPR. P1 must not consume a
DPR or color-profile assertion until its authorized harness captures it.

## Successful timing and provisional budget

Successful full one-frame production-path elapsed samples are 4.46 s, 4.43 s,
and 4.50 s (median 4.46 s). The browser was already provisioned by Sparring's
diagnostic; browser provisioning cannot be re-measured without destructive
cache eviction, which P0 did not authorize. Historical 93.5 MB provisioning
and root-CWD failures remain non-budget diagnostics only.

Provisional P1 budget: 30 s browser start, 15 s one successful single-case
capture, 45 s paired-context capture, 30 s decoded-pixel scan/hull work, and
300 s atlas attempt. This is a proposal derived from the successful 4.46 s
path with explicit headroom; it is not cadence acceptance and does not start P1.
The current CLI's monolithic timing does not separate bundle from render, so
that decomposition remains a P1 harness requirement rather than an invented
measurement.

## Explicit producer, mutation, and render-context census

Harness identity: `D5-P0-CENSUS-v1`, a read-only Node 24 extraction of the
`PropKind` union and `renderPropInner` switch. It produced 40 kind-to-symbol
rows in `producer-kind-map.json`, SHA-256
`56cccd79cf72e0abf8da9c8e16f88a49452b18c409a81f521bfea177df43f0be`.
`census-set-diff.json`, SHA-256
`c0868abe73d2d3522c3b9665f243dca23eacb88097309f1a1e5ad05ef11d3706`,
proves 40 `PropKind` members, 40 renderer mappings, and empty missing/orphan
sets. `census-anchors.txt`, SHA-256
`8a7be35b5294d4c5d3bc5ab3a32fd83097cd56e3a60dcb41ccc331a37d455b3a`,
records the reproducible source anchors.

The complete mapped kind set is: AtomicTree, OrbitalCloud, BoomerangShrub,
RollingHill, HorizonStrip, RetroHouse, GoogieTower, AutomationWorkshop,
DomeLab, RetroKiosk, OperatorDesk, ComputeStack, AtomicLamp, RetroScreen,
ModularShelf, WallPanel, DispatchBox, DataPipe, StreetLamp, RoundedBench,
PlanterPod, Signpost, BoomerangBanner, OrbitalSculpture, StarburstOrnament,
OrbitalDecoration, KidneyShape, BoomerangShape, AtomicSun, CredentialNode,
CeilingTray, GantryBeam, CeilingGrid, StampingPress, RobotArm, PatchPanel,
FumeHood, LabInstrument, FilingCabinet, and WaterCooler. Every listed kind
maps to the same-named `worldProps.tsx` render symbol.

Producer/mutation order is: `buildScene` → legacy or partitioned algorithm →
`addFixedElements` / `placeAnchored` / `placeSuspended` / `placeOrbital` →
optional `applyWorldPropPins` → `composeScene` slot split → NarrativeStage
background/foreground SVG mount → `renderElement`. NarrativeStage inputs are
budgets, pins, RNG strategy, aspect ratio and optional prop depth. It applies
`xMidYMax slice` and outer `overflow: hidden`. `renderElement` applies
placement, scale/reflection, opacity, optional CSS blur, optional lane-tint
filter, depth-derived scale/blur and a separately painted contact shadow.
`resolveRuntimeEmittersAgainstCast` feeds runtime emitter/bubble paths but is
not a mutation of the 40 scene-engine prop rows.

Per-kind temporal classification input is `static-at-world-prop-layer`: the
harness finds no direct `useCurrentFrame`, `interpolate`, `spring`, or Sequence
use in `worldProps.tsx`. This does not certify the full episode static: parent
composition and dispatchers are temporal and are explicit context blind spots.
Unknown kind still returns `null` in `renderPropInner`; the type-to-switch
set-diff proves no current typed kind takes that branch but does not prove
untyped external input cannot reach it.

## Holds and resubmission request

RULING-383 remains first; Fixture 994 remains rejected; P1/P2/P3, baseline
generation, checkpoint B, D6, Fixture 994, Episode 004, PR activity, and
perceptual acceptance remain prohibited. This receipt requests a fresh
exact-byte Sparring verdict only. All decisions and ruling-requests this
session are filed in the SOW chain: yes.
