# SOW — FX-905 / FX-906 · Notation + Animated-Text Fixture Coverage

**Status:** 🟡 PLANNING — Phase 0 recon gates everything below.
**Parent:** Master SOW Rev 24 §V.7 (Fixture Coverage), §I.6 (every feature ships a fixture), §IV (FX workstream).
**Workstream prefix:** `fixture-*.md` deliverables + (only if recon forces wiring) `phase-fx-*` tarballs — non-prefixing with `phase-e2-/e6-/e7-/ms-/rt-`.
**Goal:** Ship the two fixtures that finally guard the features that shipped without a regression net — **T4 KaTeX/notation + `\term{}` + term-binding** and the **T2 animated-text primitives** — as living documentation + byte-deterministic baselines, per the §V.7 convention proven by fixtures 900–904.

> **One line to internalize:** the live `MomentSchema` in `content-collections.ts` (v3.2, `.strict()`) has **no notation/text/viz field**. Phase 0's first job is to find *how notation and animated text reach a comic-episode moment*. That answer decides whether 905/906 are pure `.md` files or need a wiring tarball. Do not author a single field shape before R1/R5/R6 come back.

---

## 0. Critical finding from the supplied bundle (read first)

The config bundle (`content-collections.ts`, generated 2026-06-08, the live file) tells us, with certainty:

1. **`MomentSchema` is `.strict()`** and its keys are: `id, audio, visual, characters, overlays, codeBlock, music, sfx, frameCaption, locationCaption, overlayText, bubbleStyle, effects, notes`. There is **no `notation`, `text`, `animatedText`, or `viz` field.** A moment cannot carry a structured notation block the way `ConceptOfTheDayVideo.notation` does.
2. **The only block-level notation authoring surface in the repo's content layer is the shorts path** — `NotationBlockSchema` → `ConceptOfTheDayVideo` (glossary / equation / termTimeline / algorithm / citation), wired into `hud-sm-shorts`, **not** into protocols/moments.
3. **KaTeX is bundled into comic-episodes**: `@sa/render-remotion` and `@sa/episode-visuals` declare `katex` as a dependency, and `comic-episodes/remotion.config.ts` adds the `.woff2/.ttf` asset rule explicitly *"because `@sa/render-remotion/viz/notation` is consumed by this package."*

**Inference (to be confirmed, not assumed):** episode notation is authored **inline** in existing string fields — `\term{}` macros and math delimiters embedded in `audio.text` / `frameCaption` / `locationCaption` / `overlayText` / bubble text — and rendered by the caption/bubble path calling a `viz/notation` sub-renderer. If true, **905 needs no schema change and no tarball — just an `.md`**. The T2 effects and the block-level notation primitives (`Equation`/`TheoremBox`/`Algorithm`/`NotationGlossary`/`CitationPop`) may have **no episode authoring seam at all**; if so, **906 (and any block-notation beats) need a `phase-fx-*` wiring tarball before the fixture can render** — the exact shape of the 901 "step 3: composition must read the active moment's furniture" trap.

This SOW therefore front-loads recon and keeps 905 (pure inline notation) cleanly separable from 906 (T2 effects), which carries the wiring risk.

---

## 1. Scope & the 905-vs-906 split decision (operator-gated, §VII Fixtures)

§V.7 leaves open whether to fold T2 animated-text into 905 or split to 906. **Recommendation: SPLIT.**

* §V.7's own rule is "comprehensive coverage of **one** feature surface." 905 = T4 (notation/term-binding); 906 = T2 (animated text) are two distinct surfaces with two distinct owners and two regressions to prove.
* 905 must stay a **zero-API byte-deterministic** baseline except for exactly **one** live `speech` beat (Thing 3). Folding in 10 hold-audio effect beats makes the capture large and conflates the determinism story.
* Splitting yields two clean `make fixture-capture` baselines and two clean `make fixture-diff` nets — one per feature, matching §I.6.
* Cost of split: two files, two captures. Acceptable; cleanliness wins.

**905** — `fixture-notation-text-coverage`, id `905`. T4 surface. One live beat, rest deterministic.
**906** — `fixture-text-effects-coverage`, id `906`. T2 surface. All hold-audio, fully deterministic.

This is a §I.5 gated decision — confirm SPLIT vs FOLD before building. The build plans below assume SPLIT; the fold variant is just 905 with §4's beats appended.

---

## 2. Phase 0 — Recon (the file request; run BEFORE any authoring)

Per §VIII: run each as a **separate paste**, not one compound block (stray text silently no-ops under the heap-bump shell). `find` is aliased to `fd` → use `/usr/bin/find`. Append all output to one file and paste **and** upload it back.

```bash
RECON=/tmp/fx905-recon.txt; : > "$RECON"
```

### R0 — Freeze the schema version (mandatory first move, §I / §IX)
```bash
grep -n "SCHEMA_VERSION" packages/episode-ir/src/constants.ts | tee -a "$RECON"
```
Fixtures should touch **no** IR — confirm this number doesn't move. If §3 reveals a wiring tarball that edits IR, that re-opens the §IX freeze and must be surfaced before building.

### R1 — Is there ANY notation/text field in the authoring layer? (the seam)
```bash
grep -niE "notation|katex|equation|theorem|animat|texteffect|viz" content-collections.ts | tee -a "$RECON"
grep -nF '\term' content-collections.ts | tee -a "$RECON"
```
Expectation from the bundle: hits only inside the shorts `NotationBlockSchema`, none on `MomentSchema`. A surprise hit (a moment-level field this bundle predates) changes 905's shape — that's why we look.

### R2 — `\term{}` parse path + `NOTATION_COLORS` (Thing 1)
```bash
grep -rnF 'NOTATION_COLORS' packages/ | tee -a "$RECON"
grep -rnF '\term' packages/ content/ | head -80 | tee -a "$RECON"
grep -rniE 'term[-_]?bind|termId|termTimeline' packages/ | head -80 | tee -a "$RECON"
```
Need: where the colour map is defined, what consumes `\term{}`, and whether episode term-highlighting is the same code as the shorts `termTimeline`.

### R3 — Inline math render path + delimiter convention
```bash
/usr/bin/find packages/render-remotion/src/viz -type f | sort | tee -a "$RECON"
grep -rniE 'katex|renderToString|\.render\(' packages/render-remotion/src/viz | head -80 | tee -a "$RECON"
cat packages/render-remotion/src/viz/notation/*.ts* 2>/dev/null | grep -niE 'displayMode|\$\$|inline|delimiter|macros' | head -60 | tee -a "$RECON"
```
Need: what delimiter the episode path keys off (`$…$` / `$$…$$` / `\(…\)` / a custom macro), and `displayMode` toggling, so the fixture's inline-vs-display beats use the *real* syntax.

### R4 — Thing 3 (ASR-aligned caption word highlighting) trigger
```bash
/usr/bin/find packages/comic-episodes/src/dispatchers -type f | sort | tee -a "$RECON"
grep -rniE 'wordTimings|highlight|caption.*active|active.*word' packages/comic-episodes/src/dispatchers | head -80 | tee -a "$RECON"
```
Need: is per-word highlight automatic for any `speech` caption, or does it require a flag on the moment/caption? Determines whether the live beat needs anything beyond `kind: speech`.

### R5 — The 10 T2 animated-text primitives + their authoring surface (906 gate)
```bash
/usr/bin/find packages/render-remotion/src/viz -maxdepth 2 -type d | sort | tee -a "$RECON"
grep -rn 'export' packages/render-remotion/src/viz/index.ts 2>/dev/null | tee -a "$RECON"
cat packages/render-remotion/src/viz/discovery.manifest.json 2>/dev/null | tee -a "$RECON"
grep -rniE 'sfxText|overlayText|effect' packages/comic-episodes/src/dispatchers | head -80 | tee -a "$RECON"
```
Need: the 10 primitive **names**, and — critically — whether a **moment** can select any of them today. If the only authoring channel is `overlayText`/`sfxText` strings with no effect selector, **906 is blocked on a wiring tarball**, not authorable as a pure `.md`.

### R6 — How an episode mounts notation/viz (composition + dispatcher wiring)
```bash
/usr/bin/find packages/comic-episodes/src -type f \( -name '*.ts' -o -name '*.tsx' \) | sort | tee -a "$RECON"
grep -rniE 'notation|viz|equation|term' packages/comic-episodes/src | head -100 | tee -a "$RECON"
```
Need: confirm the render path actually consumes inline notation from caption/bubble text (the 901-step-3 check). If `EpisodeComposition` never feeds notation through, 905 won't render despite valid authoring → wiring tarball.

### R7 — Existing live `\term{}` / math usage = the real authoring template (§V.7)
```bash
grep -rnF '\term' content/episodes/*.md content/protocols/*.md 2>/dev/null | head -80 | tee -a "$RECON"
grep -rnF '$$' content/episodes/*.md content/protocols/*.md 2>/dev/null | head -80 | tee -a "$RECON"
```
If any production episode already authors math/`\term{}`, copy that exact syntax — it is ground truth over every doc.

### R8 — Confirm the StageEvent surface vs the §III locked list
```bash
grep -rniE 'discriminatedUnion|StageEventSchema|frameCaption|overlayText|notation' packages/episode-ir/src | head -80 | tee -a "$RECON"
```
Confirms whether notation is a string inside existing caption events (inline hypothesis) or a dedicated event member (would contradict the bundle — flag if so).

**Phase 0 exit:** R1+R3+R7 pin the 905 authoring syntax; R5+R6 decide whether 906 is `.md`-only or needs `phase-fx-text-effects-mount-*`; R0/R8 confirm no IR move.

---

## 3. Gates & risks (resolve before the gated thing — §I.5)

| # | Gate | Resolves on | If "no" |
|---|---|---|---|
| G1 | Episode notation authoring seam | R1/R3/R6/R7 | inline-in-text hypothesis fails → re-spec 905 against the real surface |
| G2 | Notation actually mounted in `EpisodeComposition` | R6 | `phase-fx-notation-mount-*` wiring tarball (901-step-3 shape) **before** the `.md` can render |
| G3 | T2 effects episode-authorable | R5/R6 | 906 blocked → `phase-fx-text-effects-mount-*` tarball first |
| G4 | No IR / `SCHEMA_VERSION` change | R0/R8 | any wiring that touches IR re-opens the §IX freeze — coordinate with MS/RT/E6 before flipping |
| G5 | 905-vs-906 split | operator sign-off | fold = append §6 beats to §5 |
| G6 | Thing 3 live beat voice | E305 (§III) | narrator palette is `TODO-fill-after-audition` — **use `profrod`, never fabricate a voiceId** |

Any wiring tarball follows the §II installer contract (root scripts, `.bak`-once, `count==1` anchors, marker-append for barrels given the Prettier hook, deterministic `tar`, negative `verify.sh` checks) and the §II.2 non-prefixing rule.

---

## 4. FX-905 `fixture-notation-text-coverage` — beat plan (recon-gated)

Conventions inherited from 900–904: `fixture-` slug (filtered from the site), id **905**, self-documenting prose header that becomes the canonical T4 reference, an **empty closer** proving the dispatcher renders nothing, `audio.kind: hold` everywhere **except** the single Thing-3 beat (live-API like 904's path, paid-once-cached). File: `content/episodes/fixture-notation-text-coverage.md`. Frontmatter mirrors 904 (`format: moments`, `characters: [profrod]`, `pillar: architecture`, `cta`).

| Beat id | Surface exercised | Audio | Determinism |
|---|---|---|---|
| `nt-inline-math-01` | **inline** KaTeX inside a caption/dialogue (e.g. inline softmax) | `hold` | zero-API |
| `nt-display-math-02` | **display** KaTeX (scaled dot-product attention, `$$…$$` or real delimiter from R3) | `hold` | zero-API |
| `nt-term-colours-03` | a caption/equation with several `\term{}` macros → proves the shared `NOTATION_COLORS` binding (Thing 1) | `hold` | zero-API |
| `nt-multi-eq-04` | a second/third equation in one act so "multiple equations across beats" is covered; mixes inline + display | `hold` | zero-API |
| `nt-asr-highlight-05` | **the only live beat** — `kind: speech`, `speaker: profrod`, spoken caption whose `\term{}` words highlight word-by-word against Speechmatics timings (Thing 3) | `speech` | live-API, cached |
| `nt-clear-06` | empty closer — no notation/text | `hold` | zero-API |

**Recon-gated optional beats** (only if R5/R6 prove a comic-episode can mount block-level notation primitives, not just inline): `nt-equation-block-07`, `nt-theorembox-08`, `nt-algorithm-09`, `nt-glossary-10`, `nt-citation-11` — one per `viz/notation` primitive. If R1/R6 show these have **no** episode seam, they are explicitly **out of 905's scope** (inline KaTeX is the surface 905 guards) and become a future authoring-surface SOW.

Exact field syntax for every beat is filled from R3/R7 (the real delimiter + the real `\term{}` form) — **not** authored speculatively here.

---

## 5. FX-906 `fixture-text-effects-coverage` — beat plan (gated on G3)

Only buildable as a pure `.md` if R5/R6 prove a moment can select a T2 effect. All beats `audio.kind: hold` → fully deterministic, zero-API. File: `content/episodes/fixture-text-effects-coverage.md`, id **906**, same conventions + empty closer.

Plan: **one beat per primitive** (`te-<name>-NN`), names supplied by R5, exercising each effect's authoring params, then a `te-clear-final` empty closer. If R5 returns the 10 names but R6 shows no moment selector, this section converts into a `phase-fx-text-effects-mount-*` tarball spec (add the authoring field + dispatcher consumption + the §II installer) with the `.md` shipping immediately after the mount lands and renders.

---

## 6. Acceptance (per §V.7 + the §I.3 bar)

Both fixtures:
1. Pass `content-collections build` then the episode-compiler with **zero diagnostics** (a field-shape mismatch surfaces as a clear compiler diagnostic — fix to the diagnostic, not to this doc).
2. `make fixture-capture episode=<slug>` produces a baseline; **commit the baseline**. `make fixture-diff` is the standing regression.
3. The **empty closer renders nothing** (negative case verified end-to-end, like 900/901/903).
4. `make verify-full` green across workspaces **plus an actual render** — per-package green is not the bar (§I.3).

905-specific:
5. Every beat except `nt-asr-highlight-05` is **byte-deterministic / zero-API**; the live beat pays narrator+Rime+Speechmatics **once**, then cache hits (the 904 model). Capture for the live beat needs `make link-media`, `$SA_MEDIA_ROOT`, and ASR/TTS keys present.
6. The capture **is** the standing proof that **KaTeX renders in comic-episodes** — the guard T4 never had — and hands RT (§V.5) a concrete notation fold fixture.

906-specific:
7. Fully deterministic, zero-API; the capture is the standing proof that all **10 T2 primitives** render in a comic-episode.

---

## 7. Deliverables

* `content/episodes/fixture-notation-text-coverage.md` (905) + committed capture baseline.
* `content/episodes/fixture-text-effects-coverage.md` (906) + committed capture baseline.
* (Only if G2/G3 fail) `phase-fx-notation-mount-*.tar.gz` and/or `phase-fx-text-effects-mount-*.tar.gz` — §II-compliant, shipped and green **before** the dependent `.md`.
* Coverage-matrix update in the master SOW §V.7: 905 ✅, 906 ✅ (and the split recorded under §VII).

---

## 8. Sequencing

1. **Phase 0 recon** → paste `/tmp/fx905-recon.txt` back. *(blocks everything)*
2. Resolve G1–G5 from the recon; confirm SPLIT.
3. If G2/G3 fail → ship the mount tarball(s) first (prove red→green in sandbox against a faithful strict fixture, then live).
4. Author **905** against the real syntax (R3/R7) → compile → `make fixture-capture` → commit baseline → render.
5. Author **906** (or its mount tarball + `.md`) → compile → capture → commit → render.
6. `make verify-full` + render; update §V.7 matrix.

*End — FX-905/906 SOW. Two gates above all: confirm the inline-notation seam (R1/R3/R6/R7) before writing a single field, and confirm `SCHEMA_VERSION` doesn't move (R0). The fixtures are the regression nets T4 and T2 shipped without.*
