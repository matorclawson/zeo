---
sow: llmals-shared-episode-world-bubble-contract
n: 23
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
done_when: "Sparring accepts D5-E and explicitly authorizes the baseline-only checkpoint A; resolver checkpoint B remains separately held."
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling/SPARRING-VERDICT-DUCKTYPER-D5D-2026-08-29.md"
depends_on:
  - "ruling: RULING-383"
  - "ruling: RULING-397"
  - "ruling: RULING-398"
  - "ruling/SPARRING-VERDICT-DUCKTYPER-D5D-2026-08-29.md"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-22-d5d-bounded-render-baseline-correction-2026-08-29.md
---

# SOW-23 — D5-E branch matrix and baseline chronology fence

## Binding state

D5-D received **MODIFY** through relay `msg_2a2ed9537da4473a`; its durable verdict is `4b0c92c808f295a618dc5080357749faa9429dee` (artifact SHA-256 `781b19a0b73b77997b43b7fd44f9915d0a44522cbc116cb21883c340d4185135`). This successor is D5-E, the only authorized read-only item. RULING-383, Fixture 994 rejection, D5 source, D6, rendering, E04 and PR holds remain in force.

DuckTyper remains a clean no-source-diff ground at `661cc81937c8692b2d607e2bd1483d2268fcfddb` and equal live remote.

## Two distinct completeness counts

The policy/resolver table is exhaustive over **40 PropKind members**. It must use a TypeScript `satisfies Record<PropKind, ...>` check and therefore has 40 keys exactly. That count is not the baseline count.

The baseline is a separate finite **renderer-effective case matrix**. It expands every JSX conditional/geometry-changing input passed by `renderPropInner`, using the exact current `KIND_PROPS` domains at `sceneEngine.ts:651-720`, component defaults where the engine does not pass a field, and continuous-domain boundary/rotation representatives. Cases with color-only changes are equivalent only after the baseline explicitly asserts unchanged geometry attributes.

| kinds / conditionals | matrix domain |
| --- | --- |
| AtomicTree; OrbitalCloud; GoogieTower; WallPanel; RetroKiosk; FilingCabinet | 3; 3; 3; 4; 3; 2 enum cases respectively |
| RetroHouse | `home/workshop × lit false/true` = 4 |
| OperatorDesk | `screens 1/2/3 × active false/true` = 6 |
| ComputeStack | `units 3/4/5/6 × active false/true` = 8 |
| RetroScreen | `graph/dashboard/text/blank × active false/true` = 8; `blank` is included because renderer accepts it although current RNG does not emit it |
| AutomationWorkshop, StampingPress, RobotArm, PatchPanel, FumeHood, LabInstrument | each `active false/true` |
| AtomicLamp, WaterCooler, StreetLamp | each `on false/true` |
| DispatchBox | `hasMessage false/true` |
| Signpost | `signs 1/2/3` |
| DataPipe | `pipeWidth 110/230 × active false/true`; the two generator interval endpoints are the required numeric cases |
| RollingHill | `near/far × height 62/115`; width is fixed at 1080 in current engine |
| StarburstOrnament | `size 13/28`; all three colors are geometry-equivalent and baseline records that equality |
| OrbitalDecoration; AtomicSun; CredentialNode | numeric endpoint pairs `24/46`, `38/68`, `22/38` |
| BoomerangShape | rotation `0/45/90/135/180/225/270/315`; color is geometry-equivalent and is asserted as such |
| KidneyShape | one geometry case; both accepted colors are geometry-equivalent and asserted |
| BoomerangShrub, DomeLab, ModularShelf, RoundedBench, PlanterPod, BoomerangBanner, OrbitalSculpture | one default case each; ignored declared fields are not falsely expanded |
| HorizonStrip, CeilingTray, GantryBeam, CeilingGrid | one dispatch-effective default case each: renderer receives only opacity and uses y=420/96/92/70 respectively |

The matrix manifest is generated from a checked-in `EffectiveCase` list and asserts: each of the 40 kinds appears at least once; every conditional branch named above appears at least once; every equivalence declaration compares generic parsed geometry and fails if color starts affecting a geometry-relevant attribute. No prose count substitutes for the manifest's explicit case IDs.

## Generic, fail-closed baseline parser

Checkpoint A's static SVG/DOM capture enumerates all element local names from emitted markup before applying any allowlist. It then rejects unknown elements, unknown geometry-relevant attributes, unknown transform functions and unknown path commands. The currently permitted set is evidence, not a preselected grep: elements `circle, defs, ellipse, feBlend, feComponentTransfer, feComposite, feFlood, feFuncA, filter, g, line, path, polygon, rect`; drawing path commands `M/L/C/Q/Z`; transforms `translate`, `scale`, `rotate`; and explicitly handled `strokeWidth`, `strokeLinecap`, filter/CSS blur, opacity and SVG group transform. Any novel byte fails baseline generation and later comparison until a separately reviewed parser extension lands.

## Exact historical Fixture path

The exact `buildScene("lab",4040168956,"9x16",..., partitioned-layers, budgets 2/1/0)` record at `661cc819` is the clock WallPanel:

```text
x=746.867461464554; y=316.8706000619568; scale=.9615145881474019
zLayer=background; blur=undefined; variant=clock
```

It is suspended item `i=0`; `resolveSuspendedLayer` cannot promote it and
`applyPromotionCure` returns by its `!wouldPromote` branch. It never calls
`stillCollidesAfterRepulsion`. The accepted conservative candidate remains
`dx=-8.15538263046949`, `x=738.7120788340845`, with projected right exactly
1080. The candidate must preserve y, scale, flip, opacity, variant and
background z-layer byte-for-byte, prove no CSS blur, and assert that the
foreground-only CharacterBand predicate is **not applicable**.

## Single-correction sequencing and preserved contracts

Viewport correction occurs after `placeSuspended` has already invoked the cure.
It must never invoke `applyPromotionCure` again. For an already-foreground
result, it runs only existing `stillCollidesAfterRepulsion(finalX,y,scale,band)`
with unchanged `PROP_FOOTPRINT_W/H * scale`; it then reruns viewport containment
and fails closed. For a background result such as the Fixture clock, it skips
that foreground-only predicate. No second search or second x relocation exists.

Anchored props retain current generation semantics exactly: `dispersedX` and
`dispersedXWidthAware` may take their existing documented 20-attempt fallback,
so D5 does not claim universal spacing. It preserves the generated x/y and
checks only that the viewport move did not alter y/floor relation. It introduces
neither universal painted-overlap rejection nor a new collision policy.

Contain props with nonzero CSS blur still fail typed `ViewportBlurUngrounded`
before relocation; a browser measurement at `1x1`, `4x5`, and `9x16` is a
separate future authorization. Explicit bleed stays deliberate and unmoved.

## Mechanical chronology: A before B

**Checkpoint A — baseline only, first and independently reviewable.** Root a
clean DuckTyper commit at exact `661cc819`. Add only the generated case manifest,
static SVG/DOM baseline fixtures, source/blob SHA headers, fixture hashes, and a
compare-only baseline test. Capture can write only through an explicit dedicated
regeneration command; the normal Node-24 test refuses fixture overwrite and
fails on drift. Publish A and obtain Sparring review. A includes no resolver,
plane, correction, verifier, dependency edit or renderer change.

**Checkpoint B — resolver/correction, only after A approval.** It consumes A's
committed fixtures read-only, adds the bounded shared stage plane, 40-key
policy/bounds resolver, one draw-neutral correction, verifier and focused tests.
It cannot regenerate baseline bytes. Existing renderer components/primitives
remain untouched. `@sa/core: "*"` remains the sole package metadata correction
in render-remotion and lockfile; no external dependency. B ends in a return to
Sparring; D6 and `make verify` remain held.

Both stages use complete Node 24 command scope:

```bash
export PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH; node --version; npm test --workspace @sa/render-remotion -- worldPropBaseline
```

The command is compare-only after A; it must print `v24.19.0` and zero changed
fixtures. No DuckTyper mutation is authorized by this design packet.

## Handoff

D5-E is ready only for Sparring review. All decisions and findings in this session are filed in this SOW chain: yes.
