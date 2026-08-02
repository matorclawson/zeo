# SOW — Phase DF: Directional Facing & Character Asset Resolution (Rev A)

**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv` · **Roles:** architect/reviewer (master Claude) rules forks; implementing Claude (DF Claude) recons, builds, ships idempotent stage-then-swap `.tar.gz` cuts; operator (riverar) applies, renders, judges — and supplies artwork.
**Mission in one line:** characters that face the other way stop mirroring their shirt print — ProfRod gets *dedicated directional artwork* selected by a single resolver seam, every other character keeps the cheap CSS mirror, and the "boЯ" class of defect becomes structurally impossible and fixture-guarded.

---

## 0. Doctrine (inherited, non-negotiable)

- Grep-first / live-bytes-win; header comments and prior reports are leads, not facts. Anchor on signatures and test-backed symbols, never prose.
- Installers: idempotent, stage-then-swap atomic, fail-loud anchors on current bytes, `.sa-applied-tarballs.log` sole oracle, delta-on-HEAD.
- `lint:ci` = `ESLINT_STRICT=1 --max-warnings=0`; gate against the repo's real `tsconfig.base.json` (strict-only).
- **Fixture doctrine (operator law):** every feature ships with a dedicated fixture that renders end-to-end. No borrowed fixtures. "Gates green" ≠ "shipped"; shipped = the fixture's stills reviewed.
- Stills are the verdict; `episode-midpoints` is the instrument.

## 1. Why this phase exists

The renderer's auto-flip is **intentional design**: `shouldFlip = isRightSide !== state.flip` mirrors a character so they face the action when standing on the right. The defect is that mirroring an `<img>` mirrors *everything*, including ProfRod's "Rod" shirt print → "boЯ", visible in production stills for weeks. The FX program's recon (banked, do not re-derive) proved the cheap fixes are unreachable: characters mount as **`<img src={assetSrc}>`** (no DOM to counter-transform at render time) and the SVG sources have **flattened hashed path ids** (no addressable label group). Ruling already made: the fix is **dedicated directional artwork + registry selection**. The operator has now shipped the first four right-side ProfRod SVGs (`default-right`, `mouth-closed/mid/wide-right`) and committed to producing the remaining poses. This phase builds the machinery those assets plug into — once, correctly, for every character forever.

## 2. Current state (verified vs. to-verify)

**Verified (operator paste + FX recon):**
- `packages/assets/src/characters/ProfRodRegistry.ts` — `PROFROD_ASSETS` map now carries the four `-right` keys; `ProfRodVariant` union extended to 13 values; asset files live under `../assets/rod/` (directory name deliberately legacy).
- Alt-text semantics define the convention: **`-right` = art for a character standing on the RIGHT side of the stage, facing left/center, print drawn correctly.** Base art is the left-side/default facing.
- `packages/render-remotion/src/profrodVariantGuard.ts:48` — an exhaustive-check literal that **broke repo-wide typecheck** when the union grew (riverar hotfix adds the four keys; this SOW's DF-01 makes the guard derive so a registry addition can never break the world again).
- `shouldFlip = isRightSide !== state.flip` (CharacterRenderer ~line 125 per FX recon IB1); mouth-state variants (`mouth-closed/mid/wide`) are cycled by the speaking animation.
- Other characters (mator, quackster, video-rod): no garment print → CSS mirror is correct and stays. Directional assets are a **per-character capability**, not a fleet requirement.

**⚠ To verify in DF-00 (never assume):**
- The exact mount + flip site(s): `CharacterDispatcher` vs `CharacterRenderer`, which package(s), whether comic-slides has a second render path that flips.
- Where the speaking mouth-cycle chooses its variant id (the resolver must sit *after* pose selection — one seam, not three).
- Where authored `variant` is validated (the per-character `@sa/assets` registry validation the LS census recorded) — DF-02's quarantine target.
- Whether anything (compiler, schemas, fixtures, suggester staging tables) could currently emit or accept `variant: default-right` as authored source.

## 3. The architecture (three rules)

1. **Direction is renderer-derived, never authored.** Authors (and the LS suggester) write poses (`default`, `pointing`, `mouth-wide`…) and positions; *facing* falls out of position + the authored `flip` boolean exactly as today. The `-right` keys are **asset-registry internals**, not authoring vocabulary. An episode `.md` containing `variant: default-right` is a validation error.
2. **One resolver seam.** A pure function in `@sa/assets` (or alongside the registries), shape approximately:
   `resolveCharacterAsset(characterId, poseVariant, facing: "base" | "right") → { assetKey, cssMirror: boolean }`
   Data-driven from a per-character `DIRECTIONAL_VARIANTS: Partial<Record<Pose, AssetKey>>` map (ProfRod: 4 entries today, grows as art lands; other characters: empty). Logic: facing `right` + mapping exists → `{-right key, cssMirror: false}`; facing `right` + no mapping → `{base key, cssMirror: true}` (today's behavior, mirrored print accepted as the documented fallback); facing `base` → `{base key, cssMirror: false}`. The renderer's only change: call the resolver where it currently picks `PROFROD_ASSETS[variant]` and applies `scaleX(-1)` — the `shouldFlip` *computation* is untouched; what changes is what flipping *means* (swap asset when possible, mirror when not).
3. **Types split: authorable poses vs. asset keys.** `ProfRodPose` (the 9 authorable values) and `ProfRodAssetKey` (poses ∪ directional keys). `PROFROD_ASSETS` keys on AssetKey; authoring validation keys on Pose; the exhaustive guard derives from the registry (`keyof typeof PROFROD_ASSETS`) so adding art is a one-file change. The convention freezes in a doc-comment on the registry: *suffix names the stage side the art is drawn for; base art is left/default; never author a directional key.*

## 4. Cut ledger

**DF-00 — `phase-df-00-census`** (recon, small): the ⚠ list above, byte-verified; a census table of every pose × character × directional-art-availability (the operator's art-production checklist falls out of this for free); confirm the riverar guard hotfix landed (if not, carry it as a rider); file-collision check against in-flight cuts (FX `phase-fx-tail-aim-1`/`bubble-style-1` touch `@sa/core` + `comic-primitives/SpeechBubble` — expected clean; `CharacterDispatcher`/`CharacterRenderer` currently unclaimed; **flag master Claude if any overlap appears**).

**DF-01 — `phase-df-01-facing-resolver`** (the core cut): the resolver + `DIRECTIONAL_VARIANTS` map + type split + derived exhaustive guard (replacing the hand-literal that broke the build) + renderer call-site change. **Mouth-cycle correctness is the heart:** a right-side speaking ProfRod must cycle `mouth-*-right` assets, un-mirrored — verify the resolver sits downstream of mouth selection. Goldens (pure, no render): resolver returns `-right`+no-mirror for mapped poses facing right; base+mirror for unmapped poses facing right (pin `pointing` as the documented-fallback example); base+no-mirror facing base; per-character — mator facing right → mirror (empty map). Plus one type-level test: `ProfRodPose` does not admit `"default-right"`.

**DF-02 — `phase-df-02-authoring-quarantine`**: the validation walls. Authored `variant` validates against **Pose**, not AssetKey, wherever the DF-00 census found validation (assets registry check, any zod schema, compiler error if one exists — take the next free E-code if a new one is needed; check the LS ledger, E239 is free). Negative fixture case: an episode authoring `variant: default-right` fails loudly with a named error. Also: confirm the LS `stagingDefault` tables and suggester schema can never emit directional keys (they shouldn't — staging emits position/size, not variant — but the census proves it and a one-line comment records it).

**DF-03 — `phase-df-03-facing-fixture`**: **`916-fixture-directional-facing`** (916 verified free in the 900–919 coverage block; confirm in DF-00). Beats: ProfRod speaking at left (base art, print "Rod"), right (`-right` art, print "Rod", *not* mirrored), center; a `flip:true` authored-override beat; a fallback beat exercising an unmapped pose (`pointing`) on the right — mirrored print *expected and labeled* in the eyeball checklist until its art lands; mator left+right proving the plain-mirror path; one hold. Short TTS lines, 913-shaped frontmatter, eyeball table mapping each beat to the rule it proves. **Ship gate: `episode-midpoints` contact sheet shows "Rod" reading correctly in every mapped beat.** This is also the regression instrument for every future art drop.

**DF-04 — recurring, art-driven (`phase-df-04x-art-intake-<n>`):** as riverar delivers remaining right-side SVGs (pointing, typing, thumbs-up, poking, eventually other characters if any gain prints), each intake is a tiny additive cut: import + registry entry + `DIRECTIONAL_VARIANTS` row + the 916 fallback beat for that pose flips from "expected-mirrored" to "expected-correct" in the checklist. The DF-00 census table tracks remaining gaps.

## 5. Oracles & acceptance

`make verify-full` green (incl. the previously-broken repo-wide typecheck, now structurally safe); resolver goldens; the 916 contact sheet reviewed by riverar = shipped. Cross-fixture regression: one 913 midpoint render — beats 02/04/06 (right-side ProfRod) should show the print correct for the first time, which is the phase's money shot.

## 6. Out of scope (fenced)

Redrawing/replacing the base character art (separate operator art program); counter-transform/inline-SVG approaches (ruled out by recon — banked, don't relitigate); other characters' directional art unless a print appears; any compiler/IR schema change (direction never enters the IR — it remains a render-time derivation; SCHEMA_VERSION untouched).

## 7. Lessons imported as standing fixtures

1. The exhaustive-guard break is the lesson in miniature: **hand-maintained mirrors of a registry break on every registry change — derive, don't duplicate.** (Same family as the triple PROP_GRAMMAR duplication in WP's census.)
2. Asset-name semantics must be frozen in a doc-comment where the assets live — "what does `-right` mean" answered once, not re-deduced per Claude. (This SOW exists because the flip semantics confused three programs.)
3. Suspect the probe before the fixture; replay/verify before theorizing; stills are the spec.