---
sow: comic-slides-bubbles
project: ducktyper
n: 5
rev: 1
schema_rev: 17
incarnation: 832259e4
created: 2026-08-19
updated: 2026-08-19
supersedes: 4
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-comic-slides-ground-plane
branch: feat/comic-slides-ground-plane
last_host: rodbot
last_head_work_repo: e8228c2c
requested_by: "ruling: 310"
resolved_by: null
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
done_when: |
  Same as SOW-4's own done_when (RULING-310 s4 steps 1-2), unchanged here —
  this rev records recon findings and the concrete implementation plan
  before code lands, per this stream's own discipline of checkpointing
  step 1 before step 2 starts. Step 1's own done_when: GroundPlane +
  resolve() + lane z-order in @sa/core/staging; characters (comic-slides
  pipeline only) and props wired through it; the comic-primitives 3-row
  H_STYLE/positionRow grid deleted from that call path; a real grep-based
  test confirms zero `position` field remains on comic-slides' own
  CharacterRef IR (schemas/index.ts + content-collections.ts's Legacy
  schema in lockstep). Step 2's own done_when: lane + 5 x-slots wired into
  the solver, H9-H12 landed as real filters, revised 8-term cost formula,
  S1/S3/S4 re-rendered and viewed directly per RULING-310 s3's bar, S2
  re-confirmed unaffected.
restaufwand: 2   # step 1, step 2 -- unchanged count, this rev is recon+plan only
next_three_acts:
  - "build content/staging/ground-plane.yaml + packages/core/src/staging.ts
     (GroundPlane type, resolve()) + packages/core/src/staging-loader.ts
     (Node-only YAML read, mirrors anchors.ts's readFileSync pattern) --
     commit as step 1 part A"
  - "migrate the comic-slides IR: CharacterRefSchema (comic-slides schemas)
     + content-collections.ts's LegacyCharacterRefSchema from `position`
     enum to `lane`+`x` fields; migrate the 974 fixture + CharacterAdapter.tsx
     + charRectInPanel to consume resolve() instead of position strings;
     delete positionRow/H_STYLE's row axis from characterLayout.ts; land
     the grep-based zero-position test -- commit as step 1 part B, then
     re-render 974 S1-S4 as step 1's own proof per RULING-310 s4"
  - "step 2: widen solver.ts's candidate space with lane x 5 x-slots, land
     H9-H12, revise cost to 8 terms, re-render S1/S3/S4 for real and view
     directly, re-confirm S2 unaffected"
ledger: []
---

# SOW — comic-slides-bubbles, Rev 5 (recon + implementation plan, RULING-310 steps 1-2)

## Why this revision exists

SOW-4 (rev 1, MASTER) chartered this dispatch from RULING-310 but did no
recon of its own — this rev records the real recon done before writing any
code, and the concrete plan that recon produced, per this stream's own
established discipline (SOW-1/2 also recorded recon before/alongside
landing). No code has landed yet in this rev; `restaufwand` is unchanged
from SOW-4 (2: step 1, step 2).

## Recon findings (byte-grounded)

**The real, merged `solver.ts`'s `characterBox` mechanism** (read in full):
confirmed RULING-310 §1's claim exactly — `resolveCharacterBox` computes a
SINGLE characterBox from `(xSlot, scale)` where `scale` is `s1`/`s2` (a
2-way choice, ~0.5/0.39 of frame short side), with no lane/depth concept.
The render-pipeline integration path (`solverBridge.ts`) doesn't even use
this from-scratch search — it overrides with `characterBoxOverride` from
`charRectInPanel` (`packages/core/src/bubblePlacementUtils.ts:113-135`),
which computes size from a `SIZE_FACTOR` keyed only by `sm/md/lg` (a
per-slide AUTHORED size, not a derived depth/scale), confirming the "always
one large near-camera size" defect at its real source.

**The IR sprawl** (four independent `position`-shaped types found across
the repo): `packages/core/src/types.ts` (`CharacterPosition`/`CharacterRef`),
`packages/comic-slides/src/schemas/index.ts` (`CharacterPositionSchema`/
`CharacterRefSchema`), root `content-collections.ts` (`CharacterPositionEnum`/
`LegacyCharacterRefSchema` — a SECOND, independent schema copy that actually
validates `content/protocols/*.md` frontmatter at build time; a
position-field migration done only in the comic-slides package schema would
NOT flow through to this file and would leave it still enforcing the old
enum). Confirmed these three are the real, in-scope blast radius for
comic-slides. Confirmed SEPARATE and OUT of RULING-310's scope: `episode-ir`
`PositionSchema`, `episode-compiler`'s validate/types.ts, `composition-canvas`'s
`Position`-typed `PlacedCharacter`, `comic-episodes`'s `characterStates.ts` —
zero shared import with the comic-slides `CharacterRef`/`CharacterPosition`
confirmed by direct grep (episode-ir/episode-compiler import nothing from
`@sa/core`; comic-episodes/composition-canvas import unrelated `@sa/core`
utilities only, never `CharacterRef`/`CharacterPosition`). RULING-310 §5's
own "does not touch the episode-scene-director's own layout path" is
respected by construction, not merely intended.

**A field-name false positive, resolved**: `DialogueSchema.position`
(`top|bottom|auto`) is a literally-`position`-named field that survives this
migration untouched. Read RULING-310's own binding language precisely
before treating this as in scope: §2.2 says `resolve()` becomes the only
producer of a **character's** screen coordinates, and names the concrete
failure mode as "a floating character or a front-of-character **prop**" —
never bubble vertical placement. `DialogueSchema.position` is a bubble-
placement hint already superseded functionally by the solver's own placement
for single-speaker panels (S1/S3/S4) and left alone for the still-legacy
two-speaker path (S2) that this dispatch does not touch. Decision: leave
`DialogueSchema.position` as-is. Flagging this explicitly rather than
silently reinterpreting the ruling's scope.

**The two-speaker tension, resolved**: `charRectInPanel` /
`placeBubble` (the legacy push-based path, `bubblePlacementUtils.ts`) is
what S2 (two-speaker, untouched by RULING-310) still runs through, and it
currently reads `ref_.position`. RULING-307's own H3/H4/H5 stubs and the
two-speaker path stay unbuilt this dispatch (step 3's scope) — so
`charRectInPanel` cannot simply lose its input. Resolution: `resolve()`
becomes `charRectInPanel`'s OWN new implementation (same call signature at
the `SpeakerSpec`/`Rect` boundary, internally computing via
`(lane, xSlot)` instead of the old string-prefix math) rather than a
solver-only helper bypassed by the legacy path — this is what makes
"no `position` field anywhere in the slide IR" literally true for BOTH the
solver path and the still-legacy two-speaker path, and is why `resolve()`
is chartered at the `@sa/core/staging` layer (shared by both), not inside
`@sa/comic-primitives/layout` (solver-only).

**`@sa/core` subpath pattern confirmed**: `packages/core/package.json`
already grants any `packages/core/src/<name>.ts` as `@sa/core/<name>` via
its wildcard export (`"./*": {"default": "./src/*.ts"}`) — `staging.ts`
lands there with zero package.json edit needed; `staging-loader.ts`
(Node-only, mirrors `anchors.ts`'s `readFileSync` pattern from SOW-1) is a
sibling file, same wildcard, kept separate so nothing importing `@sa/core`
in a browser/Remotion-bundled context accidentally pulls in `node:fs` (the
exact boundary `packages/covers/src/coverFrame/gate/relevance.ts` already
established for its own YAML-backed tag tables: "PURE and DATA-DRIVEN...
this module never reads them from disk itself... a module doing
fs.readFileSync at import time breaks that bundle").

**`content/staging/` confirmed absent** — real green field, direct search.

**974 fixture confirmed real** (`content/protocols/974-fixture-...md`):
S1/S3/S4 single-speaker (`position: center`, `size: lg`), S2 two-speaker
(`position: left`/`right`, `size: md`). Every character in the fixture
today authors `position:` directly — the fixture itself needs migrating to
`lane`/`x` alongside the schema, or it fails to parse post-migration.

## The plan (steps 1-2, RULING-310 §4 order, unchanged from SOW-4)

**Step 1**: `content/staging/ground-plane.yaml` (descriptor data: horizon,
3 lanes' feet-Y/scale, 5 x-slot fractions, z-order) +
`packages/core/src/staging.ts` (pure: `GroundPlane`, `Lane`, `XSlot`,
`Placement`, `ResolvedPlacement`, `resolve()`) +
`packages/core/src/staging-loader.ts` (Node-only YAML load + parse into
`GroundPlane`). Migrate `CharacterRefSchema` (comic-slides schemas) and
`LegacyCharacterRefSchema` (content-collections.ts) from `position` to
`lane`+`x`. Migrate the 974 fixture. Rewire `charRectInPanel` to call
`resolve()` internally. Delete `positionRow`/`H_STYLE`'s row axis from
`characterLayout.ts`, replaced by lane-driven CSS. Land a real, binding
grep-based test asserting zero `position` field exists on comic-slides'
character IR. Re-render 974 S1-S4 as step 1's own proof.

**Step 2**: widen `solver.ts`'s `enumerate()` with `lane` (3) x `xSlot` (5,
widened from 3) x bubble-slot x textWidth (3) x split (1-2). Land H9-H12 as
real filters alongside the unmodified H1/H2/H6/H7/H8 (H3/H4/H5 stay stubbed,
step 3's scope). Revise `costOf` to the 8-term formula. Re-render S1/S3/S4,
view directly, confirm mid/far lane chosen, upper-band bubble, ≤35% body
overlap, tail never at frame edge. Re-confirm S2 unaffected.

## What NOT touched (restated)

RULING-307 §1 (`anchors.ts`)/§3 (`bubble/index.ts`) — unchanged this rev,
confirmed by not having edited either file. `packages/covers/`,
`packages/screenwriter/`, `content/definitions/story/` — confirmed zero
touch. The episode-scene-director's own pipeline (`episode-ir`,
`episode-compiler`, `comic-episodes`, `composition-canvas`) — confirmed zero
shared type/import with what this rev's plan edits.

## Resume pointer

Code for step 1 (part A: staging module; part B: IR migration + rewire +
grid deletion + grep test + 974 re-render) lands next, each as its own
commit per this stream's own small-checkpoint discipline. Step 2 follows
only after step 1's own re-render passes RULING-310 §3's bar.
