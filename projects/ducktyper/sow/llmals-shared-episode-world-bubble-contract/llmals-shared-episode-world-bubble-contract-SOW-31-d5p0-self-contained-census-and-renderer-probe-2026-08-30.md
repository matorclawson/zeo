---
sow: llmals-shared-episode-world-bubble-contract
n: 31
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: SELF-CORRECTION
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "operator directive 2026-08-30 relaying Sparring MODIFY verdict msg_c32bd4b8-8b5a-4e66-a8b5-00af9c47d1a4"
branch: master/ducktyper-renderer-grounded-containment-p0-20260830
last_head_sow_repo: d051cd4b65f29a092a9a0afa77513cdbef63cc33
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 3
standdown_cause: GATE-CLOSED
standdown_ground: "D5-P0 evidence correction filed; P1 remains prohibited pending fresh Sparring exact-byte acceptance."
next_three_acts:
- Deliver published SOW-31 to Sparring and request exact-byte review
- Incorporate the next Sparring verdict
- Keep P1 held absent explicit acceptance
supersedes: llmals-shared-episode-world-bubble-contract-SOW-30-d5p0-production-cwd-correction-and-resubmission-2026-08-30.md
sow_worktree: /private/tmp/org-master-ducktyper-renderer-grounded-containment-p0-20260830
work_worktree: /private/tmp/ducktyper-master-renderer-grounded-containment-p0-20260830
---

# SOW-31 — D5-P0 self-contained census and renderer probe

**Created:** 2026-08-30 · **Last-updated:** 2026-08-30 · **Status:** HELD

This bounded correction preserves SOW-30's accepted production-CWD renders and
addresses only Sparring verdict `msg_c32bd4b8-8b5a-4e66-a8b5-00af9c47d1a4`.
No DuckTyper source/configuration or P1 work changed.

## Self-owned input and direct pinned-renderer probe

The exact two-field Episode 001 diagnostic props were copied into Master-owned
`/tmp/ducktyper-d5p0-sow31/episode001.props.json`, SHA-256
`458252f3198b645ae9d6c5a7e0c45530554ed042507bc5326423fe390783818c`.
It is byte-identical to the previously cited input but no longer depends on a
Sparring-owned receipt.

`D5-P0-PROBE-v1` launched Playwright with the exact headless-shell executable
named by SOW-30's production Remotion log, under Node 24, at 1080×1920. Its
read-only `window.devicePixelRatio` and color capability result is recorded in
`renderer-probe.json`, SHA-256
`f5a3510a7f71212c78b408b15078073623a6722f7505780e284825ebb35f761d`:

```json
{"dpr":1,"colorGamut":{"srgb":true,"p3":false,"rec2020":false},"displayP3":true}
```

This probes capability, not an OS display color profile; therefore the tuple is
`DPR=1`, `browser color-gamut=sRGB`, and **OS/profile identity UNKNOWN**. P1
may not promote the capability result into a broader color-management claim.

## Reproducible producer census boundary

The SOW-30 `D5-P0-CENSUS-v1` extraction is now specified as this executable
algorithm: read `packages/core/src/sceneEngine.ts` from `export type PropKind`
through `export interface PlacedProp`; extract every quoted union member; read
`packages/render-remotion/src/worldProps.tsx` from `export function
renderPropInner` through the depth constants; extract every `case "kind"` and
its first JSX symbol; compare the two sets; fail if either set difference is
nonempty. Under Node `v24.19.0`, it yielded 40 typed kinds, 40 renderer cases,
and empty missing/orphan sets (`census-set-diff.json` SHA-256
`c0868abe73d2d3522c3b9665f243dca23eacb88097309f1a1e5ad05ef11d3706`).

This establishes only typed-to-renderer completeness. Producer-family and
reachability are separately and honestly classified:

| Family / path | creation or mutation | renderer relation |
| --- | --- | --- |
| `VARIANT_MAP` fixed/pool recipes in `sceneEngine.ts` | declarative kinds selected by scene variant | enters `buildScene` then `renderPropInner` |
| `addOutdoorFixed` / `OUTDOOR_HORIZON` | procedural fixed outdoor elements | enters `buildScene` then renderer switch |
| `placeAnchored`, `placeSuspended`, `placeOrbital` | seeded recipe-pool placement | enters renderer switch |
| `KIND_PROPS` / `resolveKindProps` | variant/active/lit/on and branch-property resolution | changes paint branch but creates no new kind |
| `applyWorldPropPins` | mutates existing x/y/scale only | no new kind; same renderer symbol |
| legacy and partitioned build paths | alternate RNG source only | same `PlacedProp` and renderer switch |
| `resolveRuntimeEmittersAgainstCast` | runtime emitter/cast correction | outside the 40 scene-engine prop rows; feeds dispatchers/BubbleDispatcher |

Typed/renderable but recipe-unreachable is a distinct category, not silently
empty: this P0 artifact proves switch coverage but does not execute every
variant recipe; per-recipe reachability remains a P1 classification concern.
The complete source and render anchors remain `census-anchors.txt` SHA-256
`8a7be35b5294d4c5d3bc5ab3a32fd83097cd56e3a60dcb41ccc331a37d455b3a`.

## Holds

RULING-383 remains first. Fixture 994 remains rejected. P1/P2/P3, baseline
generation, checkpoint B, D6, Fixture 994, Episode 004, PR work and perceptual
acceptance remain prohibited pending fresh exact-byte Sparring review.
