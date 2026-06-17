# SOW — Phase DF: Directional Facing & Character Asset Resolution (Rev B — As-Built Closeout)

**Repo:** `sovereignagents-platform`, branch `feat/54-arxiv` · **Supersedes:** Rev A.
**Status:** Phase DF **COMPLETE** through DF-04 tooling. The "boЯ" defect is dead, structurally impossible to reintroduce, and fixture-guarded. Remaining work is the recurring, operator-driven art intake (DF-04) — steady-state, not open scope.

This revision records what was actually built against Rev A's plan, the places the recon overruled the plan (and why), and the standing backlog. It is the reference for anyone resuming this work.

---

## 0. Headline outcome

Right-side ProfRod no longer mirrors its shirt print. The fix shipped exactly as Rev A ruled: dedicated directional artwork selected by **one resolver seam**, every other character keeps the cheap CSS mirror, authoring a directional key is now a hard compile error, and a dedicated fixture renders the proof. Verified by the `916` contact sheet: beats 02 and 05 (right-side speaking ProfRod) read "Rod" un-mirrored; beat 06 (`pointing`, no `-right` art yet) reads the labelled mirrored fallback exactly as predicted.

`make verify-full` is green, including the repo-wide typecheck that the old hand-maintained exhaustive guard used to break.

## 1. What shipped (the cut ledger, as-built)

All cuts are idempotent stage-then-swap `.tar` bundles, `.sa-applied-tarballs.log` as the oracle, applied and operator-confirmed.

**DF-00 — `phase-df-00-census`** (recon). Byte-verified the ⚠ list. Key findings that shaped everything downstream:
- The resolver seam **already existed** as `resolveAsset(id, variant)` in `packages/comic-primitives/src/assetRegistry.ts`, called from BOTH render paths (`comic-slides/CharacterAdapter.tsx` and `comic-episodes/CharacterDispatcher.tsx`), already downstream of the mouth-cycle. One seam, two callers — exactly the shape Rev A wanted, already present.
- `shouldFlip = isRightSide !== flip` computed at the two adapters; CSS mirror (`scaleX(-1)`) applied in `comic-primitives/CharacterRenderer.tsx`.
- The riverar guard hotfix had landed (commit 3471a442).
- Fixture id `916` confirmed free; the four `-right` SVGs confirmed on disk; `pointing`/`typing`/`thumbs-up`/`poking` confirmed missing `-right` art.
- **Collision note (carried forward):** a third, unclaimed mirror site exists at `ComicCover.tsx` + `packages/image/.../EnsembleStage.tsx` — covers can still print "boЯ". Flagged out of scope (see §4).

**DF-01 — `phase-df-01-facing-resolver`** (+ `phase-df-01a-goldens-lint-hotfix`). The core cut. 7/7 resolver goldens, operator-confirmed `make verify-full` green.
- New pure `resolveFacing(characterId, pose, facing) → {assetKey, cssMirror}` + data-driven `DIRECTIONAL_VARIANTS` map (profrod: 4 rows; others: empty), in `packages/assets/src/characters/facing.ts`.
- Type split landed as Rev A §3.3 specified: `PROFROD_POSES` (9, const array) → `ProfRodPose`; `PROFROD_DIRECTIONAL_KEYS` (4) → with poses → `ProfRodAssetKey`; back-compat `ProfRodVariant = ProfRodAssetKey` alias.
- **The exhaustive guard now derives** from the registry's mapped type instead of a hand-maintained literal — the Rev A §7.1 lesson made structural. A registry addition can never break repo-wide typecheck again.
- Both call sites pass `shouldFlip ? "right" : "base"` and feed `cssMirror` to the renderer's `flip` prop; the `shouldFlip` computation itself is byte-untouched (Rev A §3.2 honored).
- 01a hotfix: a strict-lint `no-duplicate-string` failure in the goldens, extracted to consts; shipped as a separately-named follow-on (naming doctrine).

**DF-02 — `phase-df-02-authoring-quarantine`**. The validation wall. Operator-confirmed `make verify-full` green.
- **Recon overruled the plan on the error code.** Rev A §4 said "take the next free E-code, E239 is free." The bytes said otherwise: **E208 (`unknown-variant`) already existed** in `errors.ts` — declared, error-level, default-on, but **never emitted**. The live variant check was the permissive `isLikelyKnownVariant` regex emitting only a soft **W016** warning, which happily accepted `default-right`. DF-02 therefore **activated the dormant E208** at the existing W016 site rather than allocating a new code. (E239 would also have collided with an E238–E239 intent-block reservation discovered in the same recon. The plan's specific code guidance was stale; the architecture was right.)
- **Detection is structural, not registry-backed.** `@sa/assets` is NOT a dependency of `@sa/episode-compiler`, and the purity boundary forbids adding it. So directional keys are detected by their frozen suffix (`AUTHORED_DIRECTIONAL_SUFFIXES = ["-right","-left"]`) — zero new coupling. The gate fires E208 before the W016 fallthrough.
- Negative fixture `tests/fixtures/protocols/error-cases/e208-directional-key-authored.md` (authors `variant: default-right`), auto-discovered by the existing `error-catalog-coverage.test.ts` — no new test file needed.
- One-line invariant comment on `staging-defaults.ts` recording that the cinematographer table proposes camera/scene/position/size only, never a `variant` (Rev A §4 requirement satisfied).

**DF-03 — `phase-df-03-facing-fixture`**. `content/episodes/916-fixture-directional-facing.md`, 9 beats, full eyeball table. Operator-confirmed via 9 contact-sheet stills.
- Beats: 01 left/base, 02 right/speaking (money shot), 03 center, 04 `flip:true` override, 05 right/speaking (money shot), 06 `pointing` right (labelled expected-mirrored fallback), 07 mator left, 08 mator right, 09 hold.
- **Compile fix during bring-up:** mator beats originally borrowed profrod's `explainer` register → E209 (mator's `voice.yaml` only declares default/confused/realising/excited). Corrected to `register: default`; verify.sh now structurally guards against borrowed registers. The "no borrowed fixtures" doctrine bit and was absorbed. `make` uses the numbered slug `916-fixture-directional-facing`.
- **Verdict: all beats match the eyeball table.** The boЯ bug is dead in the mapped beats; beat 06 is the labelled fallback.

**DF-04 — `phase-df-04-art-intake-tooling`** (the recurring-intake machinery, **redesigned from Rev A**).
- Rev A §4 imagined DF-04 as a series of per-pose tarballs (`phase-df-04x-art-intake-<n>`). The operator ruled instead for a **permanent, repo-integrated tool**, mirroring the existing `scaffold-video-variant.mjs → make new-video-variant` convention. Shipped accordingly.
- Installs `scripts/df-intake-directional-art.mjs` (**Convention Enforcer #3**: same idiom as the repo's existing enforcers — `#!/usr/bin/env node`, `// sa-tarball: convention-enforcers` tag, repo-root via `fileURLToPath`, `arg`/`flag` from `@sa/render-cli`, `--dry-run`, exit codes 0/1/3, per-run `.bak`, present→skip / anchor-present→apply / anchor-absent→fail-loud).
- Patches the Makefile with a `make df-art-intake POSE=<pose>` target (inserted after its sibling `new-video-variant`) + a help line.
- Each intake is three additive edits: registry import + entry, `DIRECTIONAL_VARIANTS` row, and (for `pointing`) the 916 beat flip. The resolver, the derived guard, and the goldens need NO change — DF-01's data-driven payoff.
- Validated in sandbox: dry-run, real apply, idempotent no-op, exit 3 (missing art / bad pose), exit 1 (bad args), Makefile byte-identical after uninstall, verify.sh live fail-loud exercises pass.

## 2. Acceptance (Rev A §5, checked)

- [x] `make verify-full` green, incl. the previously-broken repo-wide typecheck (now structurally safe via the derived guard).
- [x] Resolver goldens (7/7).
- [x] `916` contact sheet reviewed by operator = shipped. Money-shot beats 02/05 read "Rod" un-mirrored.
- [x] Authoring `variant: default-right` fails loudly (E208), negative-fixture-guarded.
- [ ] Cross-fixture regression on `913` (right-side ProfRod beats) — **optional/unrun.** The 916 fixture is the dedicated instrument and already proves the fix; a 913 midpoint render is a nice-to-have confirmation, not a gate. Run `make episode-midpoints episode=913-...` if a second eyeball is wanted.

## 3. Where the recon overruled Rev A (for the record)

1. **The resolver seam pre-existed** (`resolveAsset`, two callers, already post-mouth-cycle). DF-01 extended it rather than introducing a new one. Rev A assumed it might need building.
2. **E208, not E239.** The error code Rev A proposed to allocate already existed dormant; DF-02 activated it. Rev A's code guidance was stale and would have collided with an intent-block reservation.
3. **Structural suffix detection, not registry import.** The purity boundary forbade the compiler depending on `@sa/assets`; directional keys are caught by frozen suffix instead.
4. **DF-04 is a permanent tool, not per-pose tarballs.** Operator ruling; matches the repo's own `new-video-variant` convention.

None of these changed the architecture (Rev A §3) — they're the bytes refining the plan, exactly as the grep-first doctrine intends.

## 4. Standing backlog (operator-driven, NOT open Phase DF scope)

1. **Remaining `-right` art.** `pointing`, `typing`, `thumbs-up`, `poking` lack directional SVGs. Each is one command when its art lands:
   `make df-art-intake POSE=<pose>` (drop `rod-<pose>-right.svg` at `packages/assets/src/assets/rod/` first). Only `pointing` has a dedicated 916 fallback beat to flip; add beats for the others if explicit eyeball coverage is wanted (the tool notes when there's none).
2. **Cover mirror sites (`ComicCover.tsx` / `EnsembleStage.tsx`)** — the third, unclaimed mirror path found in DF-00. Covers can still print "boЯ". A candidate future cut (`phase-df-05-cover-facing` or similar) if cover prints matter; out of scope here.
3. **`rope-jump`** has frames on disk but commented-out imports — a separate non-facing concern, not a directional intake.

## 5. Open flag at closeout (needs operator confirmation)

At DF-04 apply time, `git status` showed `packages/comic-primitives/src/SpeechBubble.tsx` modified. **No Phase DF cut touched this file.** It is an FX-program file (`phase-fx-bubble-style-1` per the DF-00 collision check) and the edit is almost certainly a concurrent FX cut landing in the working tree — but per the grep-first / flag-don't-assume doctrine it is recorded here for the operator to confirm it's an expected FX change and not an unintended rider. Phase DF's own footprint at closeout: `Makefile`, `.sa-applied-tarballs.log`, `scripts/df-intake-directional-art.mjs` (new), plus the DF-01/02/03 source edits from earlier cuts.

## 6. Out of scope (unchanged from Rev A)

Redrawing base art; counter-transform/inline-SVG approaches (banked, ruled out); other characters' directional art unless a print appears; any compiler/IR schema change (direction never enters the IR; SCHEMA_VERSION untouched).

## 7. Lessons (Rev A §7, confirmed in practice)

1. **Derive, don't duplicate** — the hand-maintained exhaustive guard broke the build; DF-01 made it derive from the registry. Lesson made structural.
2. **Freeze asset-name semantics in a doc-comment where the assets live** — done in `facing.ts` / the registry; `-right` means "drawn for the right side of the stage" once, not re-deduced per Claude.
3. **Suspect the probe before the fixture; replay/verify before theorizing; stills are the spec** — borne out twice: the E208-already-exists discovery and the mator-register compile fix both came from trusting live bytes over the plan's prose.
