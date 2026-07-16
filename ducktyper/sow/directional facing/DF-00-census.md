<!-- MOVED-FROM: sovereignagents-platform/docs/phase-df/DF-00-census.md
     last-code-commit: e2208b505efcd61b1a6ed4f55f3a6078ef7d6fd6
     moved-by: DOCS-SORT (SOW-02-Rev2, uid DS-02-MOVEPREP-Rev2), 2026-07-09 -->
**Created:** 2026-06-13 · **Last-updated:** 2026-06-13 · **Status:** MOVED-FROM-CODE · STALE (references retired arxiv branch — historical, not live)  (§13)

# Phase DF — DF-00 Census (byte-verified 2026-06-13, branch `feat/54-arxiv`)

Recon for the Directional Facing program (SOW Rev A). Every claim below is taken
from live bytes on the operator's checkout, not from prior reports. This file is
the standing reference for DF-01..04; corrections to the SOW are marked **⚠ SOW-FIX**.

---

## 1. The seam (verified)

Direction is computed, and assets are picked, in TWO render paths — both share
the same shape and both already place asset selection DOWNSTREAM of the mouth
cycle, so the resolver slots in without touching pose selection:

| Path | flip computation | asset pick | mount |
|---|---|---|---|
| comic-slides | `CharacterAdapter.tsx:86` — `shouldFlip = isRightSide !== (ref_.flip ?? false)` | `:147` — `resolveAsset(ref_.id, activeVariant)` | `CharacterRenderer` (`flip={shouldFlip}` at `:162`) |
| comic-episodes | `CharacterDispatcher.tsx:126` — `shouldFlip = isRightSide !== state.flip` | `:228` — `resolveAsset(state.characterId, activeVariant)` | `CharacterRenderer` (`flip={shouldFlip}` at `:245`) |

Shared mount: `packages/comic-primitives/src/CharacterRenderer.tsx:125` applies
`transform: flip ? "scaleX(-1)" : undefined` on the character `<img>`.

Mouth cycle: `resolveActiveVariantForFrame(...)` returns `activeVariant`
(closed/mid/wide cycling for the active speaker) BEFORE `resolveAsset` is
called in both paths. **DF-01 rule satisfied structurally**: replace the
`resolveAsset` call with `resolveCharacterAsset(id, activeVariant, facing)`
where `facing = shouldFlip ? "right" : "base"`, and feed the returned
`cssMirror` to `CharacterRenderer`'s `flip` prop. The `shouldFlip` computation
itself stays byte-untouched.

### Additional mirror sites (NOT claimed by this SOW — flag to master Claude)
- `packages/comic-primitives/src/ComicCover.tsx:144` — covers also
  `scaleX(-1)`; a flipped ProfRod cover prints "boЯ" today.
- `packages/image/src/covers/comicCover/designs/EnsembleStage.tsx` — static
  image covers, same family.
Candidate DF-04 rider once the resolver exists; out of DF-01 scope.

## 2. Registry & guard state (verified)

- `packages/assets/src/characters/ProfRodRegistry.ts` — `PROFROD_ASSETS` carries
  all 13 keys (9 poses + 4 `-right`); alt-texts define the convention
  (`-right` = drawn for a character standing on the RIGHT, facing left/center).
- riverar's guard hotfix **landed** (commit `3471a442`): the hand-maintained
  `_exhaustiveCheck` literal in
  `packages/render-remotion/src/profrodVariantGuard.ts` now lists all 13 keys.
  Repo-wide typecheck unblocked. DF-01 still replaces it with a derived form.
- **Latent quirk**: the guard's `KNOWN_VARIANTS` (what `toProfRodVariant` /
  `isProfRodVariant` narrow to) lists only 8 poses — `rope-jump` is absent. So
  authored `rope-jump` currently warns + falls back to `default`. DF-01's
  `ProfRodPose` type must place rope-jump deliberately (SOW says 9 authorable
  poses → include it; the narrowing then gains it as a side effect of deriving).
- **Bonus row**: `rod-rope-jump-00..04.svg` exist on disk but their imports are
  commented out; `rope-jump` maps to `_todoProfRodFallback` (= default.svg).
  Out of DF scope; operator may want a separate intake cut.
- Other registries: `MatorRegistry.ts`, `QuacksterRegistry.ts` — zero `-right`
  keys (verified by grep). `RodRegistry.ts` is the T5 VIDEO human counterpart —
  presumed not an SVG-flip concern; confirm in DF-00b.
- `packages/episode-ir/src/constants.ts.bak` exists in-tree (noise; operator
  may want to delete — not a DF concern).

## 3. Pose × directional-art census (ProfRod) — the art-production checklist

| Pose (authorable)  | base art on disk            | `-right` art | registry `-right` key |
|--------------------|-----------------------------|--------------|-----------------------|
| default            | default.svg                 | ✅ default-right.svg | ✅ |
| mouth-closed       | rod-mouth-closed.svg        | ✅           | ✅ |
| mouth-mid          | rod-mouth-mid.svg           | ✅           | ✅ |
| mouth-wide         | rod-mouth-wide.svg          | ✅           | ✅ |
| pointing           | rod-pointing.svg            | ❌ TODO      | — |
| typing             | rod-typing.svg              | ❌ TODO      | — |
| thumbs-up          | rod-thumbs-up.svg           | ❌ TODO      | — |
| poking             | rod-poking.svg              | ❌ TODO      | — |
| rope-jump          | (fallback → default.svg; frames 00–04 on disk, unimported) | ❌ TODO | — |

All other characters: directional capability **empty** (CSS mirror correct —
no garment print). `DIRECTIONAL_VARIANTS` ships ProfRod: 4 rows; others: {}.

## 4. Ledger & fixture corrections

- **⚠ SOW-FIX**: SOW §4 said "E239 is free" — **it is not**. Live ledger:
  E201–E242 contiguous, then E249–E255, E259–E265, E269–E274. First free code
  is **E243**. DF-02 takes E243 if a new compiler error is needed.
- Fixture id **916 confirmed free** (900–915 occupied). DF-03 ships
  `916-fixture-directional-facing` under `content/episodes/`, 913-shaped
  frontmatter (verified template: `content/episodes/913-…`).
- Authored-variant validation walls (DF-02 targets): the compiler's
  `03-cross-validate.ts` E208 `unknown-variant` checks against the character
  registry in `@sa/assets` ("Check the character's variant registry" hint at
  `:311`). After DF-01's type split, E208's reference set must become **Pose**,
  not AssetKey, or authored `variant: default-right` would validate. The cc
  `MomentCharacterRefSchema.variant` is a bare `z.string()` — schema-level it
  admits anything; the compiler wall is the enforcement point. Staging tables
  (`narrative-author/staging-defaults.ts`) emit camera/position only, **no
  variant emission** (verified) — one-line comment lands in DF-02.

## 5. Collision check (clean)

Dirty at recon time: `packages/render-remotion/src/worldProps.tsx` (WP program)
and `packages/assets/public/episodes/913-….actions.json` — neither overlaps DF
targets. `CharacterAdapter.tsx`, `CharacterDispatcher.tsx`,
`CharacterRenderer.tsx`, `ProfRodRegistry/Types`, `profrodVariantGuard.ts`:
unclaimed by in-flight cuts (FX tail-aim touches `comic-primitives/SpeechBubble`
only; WP touches `worldProps`/`@sa/core`). No flag raised.

## 6. DF-01 plan as grounded by this census

- New `packages/assets/src/characters/facing.ts` (or sibling): pure
  `resolveCharacterAsset(characterId, pose, facing)` + per-character
  `DIRECTIONAL_VARIANTS` map. Data-driven, registry-internal.
- `ProfRodTypes.ts` split: `ProfRodPose` (9) vs `ProfRodAssetKey`
  (= `keyof typeof PROFROD_ASSETS`).
- Guard derives from the registry; hand literal deleted.
- Two call-site patches (adapter + dispatcher): pass facing, consume cssMirror.
- Goldens: pure vitest — mapped-pose/right → `-right` + no-mirror; unmapped
  (`pointing`) /right → base + mirror (documented fallback); base → base +
  no-mirror; mator/right → mirror; type-level: `ProfRodPose` rejects
  `"default-right"`.
