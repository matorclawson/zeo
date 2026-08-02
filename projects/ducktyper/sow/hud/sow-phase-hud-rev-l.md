# SOW — Phase HUD · hud-sm-shorts: Consolidate, Finish, Elevate — Rev L

**Status:** 🟢 ACTIVE. **Arc 2 underway: HUD-4 done; HUD-5 (living-backgrounds) scoped on master's rulings, ready to cut against a now-clean, atmospherics-bearing tree.** This rev records three significant events since Rev K: (1) the **cross-track integration merge** — hud took `feat/54-arxiv` (29 commits) to gain WP's `@sa/atmospherics`, the machinery HUD-5 *adopts* rather than rebuilds; (2) a **lint-debt cleanup** (`e2388da0`) clearing latent warnings from HUD-4 + RH-3, with the banked lesson **verify runs `lint:ci`, not just tsc**; (3) the **`.sa-backup` tracked-shadow flag** routed to WP with cross-track urgency. HUD-5's rulings (Q1/Q2) are resolved (§0.L); the cut waits only on being written.

**Rev K delta (recap):** HUD-4 done (`9eac9e24`), first Arc-2 cut, inverted-gate workflow proven; banked the lying-error-message + proxy-guard lessons; gate driver fixed (render-gate v2).

**Rev L delta:**
1. **The integration merge (the cross-track unblock).** HUD-5 is "adopt the unused atmospherics" (Rev E §VI). Discovery found that machinery is WP's scene-director work — `@sa/atmospherics` (`LivingBackground` + `renderLivingBackground` Remotion adapter + `WeatherField` + 9 primitives + the variant enum), already merged to `feat/54-arxiv` via `b5e39453` ("Merge WP scene-director set… unblocks HUD-5 atmospherics"). hud was 29 commits behind; it **took the integration merge** — empty conflict surface (hud's work in `packages/hud-sm-shorts` + `render-diagnostics`; atmospherics in its own tree; disjoint), verified **tsc clean + lint clean + `@sa/atmospherics` linked + HUD-1..4 intact**. So HUD-5 now recons against a tree that *contains* the live atmospherics — the collision (HUD-5 building what WP already built) is structurally averted. The merge-first sequencing is why HUD-5 is a clean adoption, not a duplicate.
2. **Lint-debt cleanup (`e2388da0`) + the banked lesson.** A post-merge `lint:ci` (run as part of clearing the `.bak` cruft) surfaced warnings the lint *cache* had hidden — and the eslint config was unchanged by the merge (confirmed: `git log …-- '*eslint*'` empty), so these were **latent in prior commits**, not merge-introduced. Two sources, both my own cuts' debt: HUD-4's `MatorWatermark` carried an `AR_169` const used only type-side (the byte-faithful relocation pulled a const the moved block references only in `typeof`); RH-3's `pipeline-c.test.ts` had five literals repeated 3–4× (`sonarjs/no-duplicate-string`). Fixed render/behavior-neutrally (drop the const + inline `"16x9"`; extract five named consts), tsc clean, 84 tests pass. **Banked: verify must run `lint:ci`, not just tsc — these slipped because HUD-4's verify, RH-3's verify, and the post-merge check all ran tsc and stopped; `lint:ci --max-warnings=0` is the committed standard and a single warning fails it. From here `lint:ci` is part of every verify and part of declaring a merge sound.**
3. **`.sa-backup` tracked-shadow flag → WP (urgent).** `.sa-backup/packages/{atmospherics,dynamics}` (12 tracked files, zero importers) rode into `feat/54-arxiv` on WP's `fb1b7bee` refactor. It's a **tracked** dead duplicate of the live packages — worse than `.bak` cruft because it's committed and *propagates to every track that takes integration*, a recon trap in the shared branch. WP's to remove (its artifact; zero-importer intent-check is WP's), but **soon** — routed with that urgency.
4. **HUD-5 scoped on master's rulings (§0.L, §6).** Adopt `renderLivingBackground` from `@sa/atmospherics` as a new L1 layer in `VideoShell`; accent-derived palette + post-date seed (Q1); per-format default + per-post override starting all-null (Q2); full-frame inverted gate; a living-bg-set fixture.

**Scope (HUD-5, pending cut):** `packages/hud-sm-shorts/src/brand/VideoShell.tsx` (new L1 layer), a `FORMAT_LIVING_BG` preset map, `schemas/index.ts` (a field reusing the cc variant enum), `content-collections.ts` mirror, a new living-bg-set fixture. **`@sa/atmospherics` is READ-ONLY** (import, never modify — Rev E §VI). **Out of scope:** the `.sa-backup` removal (WP's); `DailyVideoSchema` freeze (HUD-8); dead `posts.ts` (HUD-8).

**Repo:** worktree `sovereignagents-hud/`, branch `feat/hud-format-repatriation`, **HEAD `e2388da0`** (post-merge + lint cleanup). Phase commits through HUD-4 `9eac9e24`; the integration merge; lint cleanup `e2388da0`. hud is now current with `feat/54-arxiv` + HUD's Arc-1/HUD-4 work + the lint fix. Node ≥22, npm workspaces, zod 4.x. Operator = riverar. SOWs home: `sovereignagents-sows` (`sow/hud/`).

**Doctrine:** Rev 22 §I–II verbatim — grep first, **live bytes win (over recon, over this SOW's prior claims, over inferences, over a file's own comments, over a prior rev's pin)**, one idempotent reproducible artifact at a time with a **UNIQUE VERSIONED NAME**, read-only pre-flight + count==1 anchors + exit-3 fail-loud + `.bak`-once + POST-sentinel, sandbox-proven before delivery, **APPLY≠COMMIT — the render is the verdict; for visual cuts the gate measures the EXPECTED DELTA (byte-identical = FAILURE)**, explicit-path commits (never `git add -A`). **Verify runs the FULL gate (`lint:ci` + tsc + tests), not a subset — a cache can hide a failing gate; the fresh-cache run is the real verdict.** **An error/guard reports the real condition, never a proxy or a guess.** **Where this doc disagrees with the live repo, the live repo wins.**

---

## 0.L Status of the rulings (HUD-5 Q1/Q2 — both resolved by master)

- **HUD-5-Q1 — palette + seed. RULED: accent-derived palette + post-date seed.** The living-bg palette derives from each format's accent (`formatAccents`), keeping the background in the format's existing visual family (cohesive per-format identity, adopt-not-build at the palette level); atmospherics-default as the fallback where a format lacks an accent. Seed from the post date (deterministic per-post placement variety). **Mechanism ruled; the VISUAL ruled on the render** — render the accent-derived bg and the operator confirms it reads as polished-family-member, not muddy-wash (a full-bleed behind content; some accents may be too saturated/dark for a good atmospheric palette — eyeballed, not assumed, same as HUD-4's default).
- **HUD-5-Q2 — opt-in granularity. RULED: both per-format default and per-post override, starting all-null.** Mirrors the `FORMAT_MOTION` / scene-director `VARIANT_MAP` recipe-with-override pattern: format provides the baseline, post overrides per-instance. **Start `FORMAT_LIVING_BG` all-null** so Rev E's "opt-in" stays honest — nothing shows a living-bg until a format's entry is populated or a post sets it; populate per-format as authored. Ships fully opt-in (all null), formats get backgrounds as authored in, posts override either way.

No open rulings. The cut writes on these.

---

## 1. What HUD is (recap)

`@sa/hud-sm-shorts` — fast branded social shorts from one markdown file + a `make` command. Six formats (`format`-keyed union → `DailyVideoSchema`), each a template composing primitives in the `VideoShell` chrome. Product bar: *"a video you'd share with a friend."* Full end-state Rev E §0–§I. **Render-delta contract:** HUD-1…3 byte-identical (Arc 1 ✅); HUD-4…9 intentionally change pixels, each behind the inverted gate + operator eyeball.

---

## 2. Arc status — Arc 1 COMPLETE; Arc 2: HUD-4 ✅, HUD-5 scoped

**Arc 1 (Consolidate): ✅** HUD-1 `abf6af85` → HUD-RH (…`17476c5e`) → HUD-2 `c4b9fd2c`+`3deeae11` → HUD-3 `494045f5`. Detail Rev J §2.
**Arc 2 (Finish & Elevate):** HUD-4 `9eac9e24` ✅ (Rev K §6). **HUD-5 scoped (§6), ready to cut.** HUD-6…9 pending.

---

## 3. The integration merge — hud took WP's atmospherics (the HUD-5 unblock)

**Why.** HUD-5 adopts "unused atmospherics" (Rev E). Discovery established that's WP's `@sa/atmospherics`, merged to integration via `b5e39453`. hud (29 behind) had only a stale `.sa-backup` copy, not the live package — reconning HUD-5 against hud's old tip would have found nothing and built a duplicate. So hud had to take integration first.

**How (verified).** `git merge feat/54-arxiv --no-ff` — **empty conflict surface** (predicted by `comm -12` of the two change-sets, confirmed by the clean merge), "Merge made by the 'ort' strategy," 43 files (all additive: atmospherics, comic-primitives, core scene-engine, episode-compiler, fixtures — WP's + BR's committed work; **zero under `packages/hud-sm-shorts`**). Pre-merge tip recorded as the escape hatch (`9eac9e24`). Post-merge **verified: `@sa/atmospherics` linked, `MatorWatermark` intact, tsc clean** — and, after the lint cleanup, **`lint:ci` clean** (the verification that was initially incomplete; see §4). APPLY≠COMMIT for merges too: the merge *combining* cleanly wasn't the verdict; the merged tree *building + linting* is.

**The order, confirmed correct.** Discovery → consolidate (hud takes integration) → recon HUD-5 against the atmospherics-bearing tree → adopt (not build). The merge-first sequencing is why HUD-5 is a clean adoption.

---

## 4. The lint-debt cleanup (`e2388da0`) — and the verify-runs-lint lesson

**What surfaced.** Clearing the post-merge `.bak` cruft triggered a `lint:ci` that failed — but the eslint config was *unchanged* by the merge (verified). The warnings were **latent in prior commits**, hidden by the lint `--cache`; the merge/cleanup invalidated the cache and forced a fresh lint that exposed them.

**What they were (both my own cuts' debt).** HUD-4's `MatorWatermark.tsx` carried an `AR_169` const used only in a `typeof` (the byte-faithful relocation pulled a const the moved block references only type-side) → `unused-imports/no-unused-vars`. RH-3's `pipeline-c.test.ts` had five literals repeated 3–4× → `sonarjs/no-duplicate-string`. Fixed render/behavior-neutrally (drop const + inline `"16x9"`; extract `DATE_STEM`/`RATIO_916`/`TMP_PREFIX`/`FIXTURE_MD`/`STILL_PNG`). **`lint:ci` green (fresh cache), tsc clean, 84 tests pass.** Committed `e2388da0`.

**The banked lesson (firm).** *Verify must run `lint:ci`, not just tsc.* HUD-4's verify, RH-3's verify, and the post-merge check all ran tsc and stopped — so lint warnings sat latent under the cache until a cache invalidation surfaced them at the worst time (blocking HUD-5). tsc proves compilation; `lint:ci --max-warnings=0` proves the committed standard. Corollaries: when fixing lint duplicates, run the exhaustive `grep | uniq -c | awk '>=N'` scan *first* (fixing reported ones surfaces below-threshold ones — this cleanup took extra passes for exactly that); and a `--cache` can hide a failing gate, so the fresh-cache run is the true verdict. From here `lint:ci` is part of every verify and of declaring a merge sound.

---

## 5. The render gate (recap) + HUD-5's full-frame form

Cut-agnostic driver (`phase-render-gate-v2`, stale-worktree bug fixed Rev K). **Arc-2 inverted verdict** via per-cut localized comparators. **HUD-5 inverts again — full-bleed:** the living-bg is L1 (behind everything), so the check isn't "only a corner changed" (HUD-4) but **"stills differ *substantially* (bg appeared) AND a high-opacity foreground reference (L9 chrome bar / L10 content text) is *unchanged* (the bg didn't disturb the foreground)"** — catching bg-didn't-render (no substantial diff) and bg-rippled-into-foreground (the reference changed). Designed against actual layer opacities once Q1's palette settles. **Opt-in means the gate fixture must explicitly set a living-bg** — a silent fixture renders identical (correct-but-uninformative, the HUD-4-hero-suppression subtlety again). So HUD-5 authors a living-bg-set fixture as part of the cut.

---

## 6. HUD-5 — living-backgrounds: scoped, ready to cut

**The adoption surface (live bytes, post-merge).** `@sa/atmospherics/adapters/remotion` exports `renderLivingBackground(variant, seed, palette, speedSeed, subvariant?)` — a drop-in for the legacy render-remotion call site (header says so). hud *calls* it gated on `isLivingBackground(variant)` (the `NarrativeStage`/`ComicCover` pattern). 9 variants; `LivingBackgroundVariantSchema` is the cc enum **hud reuses** (Rev E: reuse, don't redefine). Insertion point: a new **L1** between the `AbsoluteFill` base (`gradients.hero`) and L2 grid — the lowest visual layer (VideoShell's stack: L2 grid → L3 starburst → L4/5 radar → L6 noise → L7 scan → L8 chevron → L9 chrome → L10 content → L10.5 watermark → L11 ticker). Per-format preset mirrors `FORMAT_RADAR_RPS`/`FORMAT_GRID_OPACITY`.

**The cut (on the rulings).** New L1 layer calling `renderLivingBackground(variant, seed, palette, speedSeed)` gated on a resolved variant; `FORMAT_LIVING_BG: Record<VideoFormat, variant|null>` **all-null** (opt-in); a `schemas/index.ts` field reusing `LivingBackgroundVariantSchema` + cc mirror (per-post override); palette from `formatAccents[format]` (Q1), seed from post date; a living-bg-set fixture. `@sa/atmospherics` read-only.

**Status:** scoped on master's Q1/Q2; cut to be written + sandbox-proven, then the full-frame inverted gate, then the operator eyeball on the accent-derived bg.

---

## 7. Updated tarball ledger

**Arc 1 — ✅ COMPLETE** (Rev J §7). **Tooling:** `phase-render-gate-v2` (stale-worktree fixed), `phase-hud-watermark-v2` (comparator honest-errors).

**Arc 2 — Finish & Elevate**

| # | Tarball | State |
|---|---|---|
| HUD-4 | `phase-hud-watermark` | ✅ DONE `9eac9e24` (+ lint fix `e2388da0`) |
| **HUD-5** | **`phase-hud-living-backgrounds`** | **▶ SCOPED — rulings resolved, cut to be written** |
| HUD-6 | `phase-hud-motion-signatures` | pending (5–7 any order) |
| HUD-7 | `phase-hud-template-primitives` | pending |
| HUD-8a/b/c | new formats | after 7; **HUD-8 freezes `DailyVideoSchema` — LS's trigger** |
| HUD-9 | `phase-hud-audio` | after 8a |

Ordering: Arc 1 ✅ → HUD-4 ✅ → **HUD-5 (cutting)** → 6/7 → 8 → 9 → 10 last. **Cross-track:** hud has *taken* integration (HUD-5 unblocked); HUD's give-back *into* integration (the Arc-1+HUD-4 set) is owed but deferrable — recommend landing it after HUD-5 (bundle). `.sa-backup` removal routed to WP. Signal LS at HUD-8's schema freeze.

---

## 8. Decisions

**Ruled this rev:** HUD-5-Q1 (accent palette + date seed, visual on render); HUD-5-Q2 (both, all-null start). §0.L.

**Banked lessons (program-wide):**
- **Verify runs the full gate (`lint:ci` + tsc + tests), not a subset.** Three cuts (RH-3, HUD-4, the merge) were declared sound on tsc alone while lint warnings sat latent under the cache. The committed standard is `lint:ci --max-warnings=0`; run it every cut and before declaring a merge sound.
- **A cache can hide a failing gate.** Fresh-cache lint is the true verdict (the warnings only showed on cache invalidation).
- **When fixing a class (lint duplicates), enumerate the full set first.** Fixing the reported instances surfaces the below-threshold ones; the exhaustive scan up front avoids the multi-pass churn this cleanup hit.
- **A merge is APPLY≠COMMIT too** — clean combine isn't the verdict; the merged tree building + linting is. Record the pre-merge tip as the escape hatch.
- **Don't delete another track's tracked files** (`.sa-backup` is WP's — flag, don't remove). **Carried:** bytes > pin/comment/inference; grep-miss ≠ absence; guard/error reports the real thing; non-ASCII edits need a UTF-8 tool; fixtures at/before baseline.

**Carry-forward (Rev E §VII):** HUD-4 default ✅ (Rev K), HUD-5 palette/opt-in ✅ (this rev). Remaining: HUD-7 ambition (3), shell naming (5), HUD-10 sign-off (6), ConceptOfTheDay motion (9), HUD-9 fit (10), apps/preview (11), `.bak` chore (12 — partially addressed: hud `.bak` cleaned; the installer-self-clean refinement banked), convergence (13), HUD-LS seam (14).

---

## 9. Risks & gotchas (binding)

- **Verify the FULL gate.** `lint:ci` + tsc + tests, fresh cache, every cut and every merge. The lint-debt episode is the cautionary tale: tsc-only verification let warnings accumulate silently and surface at the worst time.
- **HUD-5's gate is full-frame-inverted:** substantial-diff AND high-opacity-foreground-unchanged; the fixture must opt into a living-bg or the gate measures nothing.
- **`@sa/atmospherics` is read-only for hud.** Import the adapter; never modify the package (it's WP's, shared via integration).
- **`.sa-backup` is a tracked shadow in the shared branch** — route removal to WP with urgency; don't let a recon mistake it for the live package.
- **Carried (Rev K/J/I/H):** Arc-2 byte-identical = FAILURE except where a fixture legitimately suppresses; bytes > pin; grep-miss ≠ absence; error/guard reports the real thing; non-ASCII edits need a UTF-8 tool; hygiene forbids build artifacts under `packages/*/`; the gate's two fixtures are the render sample; worktree/vault preconditions in the driver.

---

## 10. Acceptance

**Arc 1 — ✅ MET. HUD-4 — ✅ MET** (Rev K; + lint fix `e2388da0`). **The integration merge — ✅ MET:** hud current with `feat/54-arxiv`, `@sa/atmospherics` available, tsc + lint clean, HUD-1..4 intact.

**HUD-5 — ▶ PENDING (scoped, ruled):** new L1 living-bg layer adopting `renderLivingBackground`; `FORMAT_LIVING_BG` all-null + per-post schema override reusing the cc enum; accent palette + date seed; **full gate (`lint:ci` + tsc + tests) + full-frame inverted render gate (substantial-diff + foreground-unchanged) + operator eyeball** on the accent-derived bg; a living-bg-set fixture. On all green → commit.

**Phase HUD done (unchanged, Rev E §X):** render-remotion format-agnostic; one `VideoShell` repo-wide; the unfinished intentions finished; nine formats render share-with-a-friend + thumbnail + optional VO/bgm; `make verify-full` green; HUD-10 guards wired.

*End — Phase HUD Rev L. Three events this rev: hud took the integration merge to gain WP's atmospherics (the HUD-5 unblock — discovery, then consolidate, then adopt, exactly as sequenced, so HUD-5 reads WP's work instead of duplicating it); a lint-debt cleanup that taught the plainest lesson yet — verify the full gate, not a subset, because tsc-green is not lint-green and a cache can hide the difference; and a tracked shadow flagged to WP before it misleads a recon in the shared branch. The atmospherics seam is the two-world architecture working as intended: WP grows the ether, HUD reads it. HUD-5 is scoped, ruled, and waiting on a clean tree — which it now has. Adopt, don't rebuild; verify the whole gate; the render is the verdict.*
