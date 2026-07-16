# SOW — SEAM-01: the brand/engine seam — **Rev 2**

## Revision line
- **Rev 1** (Master → SEAM): the charter. Authoritative for vision (§2), binding
  doctrine (§3), build plan (§4), wart brief (§5), gates/DoD (§6). Rev 2 does
  not restate what it doesn't amend — read Rev 1 first if you are a fresh Claude.
- **Rev 2** (SEAM → Master, this document): Part 1 recon COMPLETE. Contains the
  evidenced brand surface, one material discovery that reframes W1, the
  descriptor design proposal, and four ruling requests. **Status: BLOCKED on
  Master's rulings (§R below). No build has begun; zero writes to the seam
  worktree.**

## Continuity protocol (for any Claude picking this up)
- Latest revision = highest RevN in this directory. Rev 2 is latest at writing.
- Comms: SEAM ↔ Master exchange happens ONLY through SOW revisions in
  `sovereignagents-sows/sow/seam/`. The operator relays.
- Operational doctrine is Rev 1 §0, with two amendments learned the hard way
  this session (see "Session log" at bottom): (a) paste-blocks are ALWAYS
  subshell-wrapped with no `set -e`/`exit` — a bare `exit` killed the
  operator's shell once already; anything needing abort semantics ships as a
  downloadable script run via `bash ~/Downloads/<n>.sh`; (b) the zsh prompt's
  `*N` glyph proved stale THREE times — `git status --short` is the only tree
  truth (Rev 1 §0.8 vindicated).

---

## §S. STATE OF THE STREAM

### Done
1. **Worktree ritual certified** (Rev 1 §0.9, all four steps):
   - `sovereignagents-seam` at `/Users/riverar/repos/profrodai/sovereignagents/sovereignagents-seam`
   - branch `feat/seam-brand-descriptor`, cut from `412c61d0` (the E1 seam
     merge — matches platform tip `feat/54-arxiv` at certification time)
   - `.env` copied; `npm ci` completed clean (1721 packages, verified by
     re-run after an interrupted first attempt); `content/daily-posts/`
     present (8 entries — HUD render content available)
   - `git status --short` empty at certification.
   - Platform path (correcting Rev 1's placeholder):
     `/Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform`
2. **Part 1 recon complete** — two read-only evidence blocks, findings below.
   All findings are from live bytes at `412c61d0`.

### Not done (the entire build)
- Part 2 (descriptor + loader + tests), Part 3 (HUD adapter: byte-identical
  migration, then two-brand proof render), Part 4 (warts), Part 5
  (BRAND-SEAM.md). Sequencing per Rev 1 §6, possibly amended by ruling R3.

### Blocked on
- Master rulings R1–R4 (§R). Design-first gate, Rev 1 §0.7.

---

## §F. FINDINGS — the true brand surface (evidence, live at 412c61d0)

### F1. THE MATERIAL DISCOVERY: `@sa/brand` contains TWO live `colors` objects, forked and drifted
`packages/brand/src/designTokens.ts`'s header comment declares colors.ts
deprecated: "NOT re-exported from the barrel any more… designTokens.ts is the
sole source of `colors`… delete the unused colors.ts in that follow-up." The
follow-up never happened, and colors.ts is NOT unused:

- **Deep importers** (`import { colors } from "@sa/brand/colors"`) resolve —
  via tsconfig-paths/webpack/vite aliases only — to the DEPRECATED colors.ts:
  comic-episodes (EpisodeComposition, CharacterDispatcher, episodeRoot),
  comic-primitives (7 files incl. SpeechBubble, ComicFrame, tokens.ts),
  comic-slides (6 files), render-remotion/worldProps.tsx,
  apps/preview/src/app/brand.ts (also `@sa/brand/fonts`).
- **Barrel importers** (`from "@sa/brand"`) get designTokens' colors:
  office-hours-scenes (~20 files via show-tokens + direct),
  @sa/image cover designs, render-remotion tokens.ts.
- **The two objects differ in keys AND values.** Example: `foregroundDim` is
  `hsl(30, 8%, 65%)` in colors.ts vs `hsl(30 8% 55%)` in designTokens.ts.
  colors.ts also carries comic-specific keys (panelBorder, captionBg,
  bubbleBg…) absent from designTokens.

**Consequence:** W1 (exports map lacks `./colors`) is not a lying-manifest bug
to be patched; the entry is missing because the file behind it is supposed to
be dead. Adding `./colors` to the exports map would LEGITIMIZE the deprecated
fork. The deep-import graph is currently rendering a *different brand* than
the barrel graph. This is Rev 1 §2's diagnosis proven inside the SSOT package
itself.

Also missing from the exports map: `./fonts` (used by preview, comic-primitives,
comic-slides) and `./pillarMaps` (used by @sa/image covers — a REAL,
non-deprecated module; genuinely just a manifest omission).

### F2. W2 confirmed, same disease shape
`fonts.ts` → `fonts.mono` = `"Space Grotesk", "Courier New", monospace`
(proportional face in the mono slot — the wart). But `tokens.ts` →
`fontTokens.mono` = `"JetBrains Mono", ui-monospace, SFMono-Regular, monospace`
— **the correct value already exists in the same package, in the canonical
layer.** Two homes for one fact, one stale: a §3-rule-1 violation inside the
package that was supposed to be the single source.

### F3. The package is two things fused
- **Data core** (descriptor material): tokens.ts (canonical: HSL triples +
  fontTokens + radiusTokens), designTokens.ts (hsl()-wrapping adapter +
  back-compat aliases), colors.ts (deprecated fork, live via aliases),
  fonts.ts (drifted duplicate), pillarMaps.ts (pillar→accent/primitive/palette
  maps; also re-exports @sa/atmospherics types), primitives/world/palette.ts.
- **Artwork library** (NOT descriptor material; v1 untouched): characters
  (Mator/ProfRod/Quackster .tsx), primitives (RetroShapes, RadarSweep, etc.),
  compositions, tailwind-preset, css-variables, globals. framer-motion dep
  lives here. apps/web consumes this heavily (30+ import sites), school and
  @sa/image SSR too. The descriptor extracts DATA; the artwork stays a
  component library.

### F4. UD-1 mirrored facts: all three named instances LIVE, plus one more class
- `packages/atmospherics/src/dispatch.ts` hardcodes the full brand palette as
  hex literals (#FAF7F0, #D4A017, #E8621A, #3D9990, #2A2520, #5E9470…).
- `apps/preview/src/app/tailwind.config.mjs` duplicates the palette as static
  hex WITH the comment: "keep in sync with @sa/brand" — the anti-pattern
  documented as convention.
- `packages/episode-compiler/src/stages/03-cross-validate.ts:121`
  CANONICAL_REGISTERS — live (voice-domain; recorded-not-mine per Rev 1).
- **New class — comment-mirrors:** `packages/episode-visuals/src/diagrams/*`
  carries brand values as literals annotated "Mirrors the @sa/brand card token
  #F5F1E8", "Mirrors @sa/brand fonts.display", "kept as literal strings" —
  deliberate, documented mixing. Same disease, politer handwriting.

### F5. The HUD proto-descriptor (E2's foundation) — confirmed, enumerated
All in `packages/hud-sm-shorts/src/brand/`, all shaped `Record<VideoFormat, V>`:
- `formatTokens.ts`: formatAccents (identity), wayfindingAccents,
  emphasisAccents, formatLabels. **Three inline hexes** not in any token file:
  `#1E5A6F` (concept deep teal), `#E4C567` (announcement soft golden),
  `#6B7F8E` (tweet slate — PROVISIONAL per E1, retune is an operator taste
  call at Part 3 render sessions, per Rev 1 §5).
  Imports `colors` from `@sa/render-remotion` (which re-exports @sa/brand's
  barrel = designTokens colors).
- `VideoShell.tsx` (485 lines): FORMAT_RADAR_RPS (line 81),
  FORMAT_GRID_OPACITY (line 92) — per-format chrome params.
- `livingBackgrounds.ts`: FORMAT_LIVING_BG. `motionSignatures.ts`:
  FORMAT_MOTION, FORMAT_STATUS. `MatorWatermark.tsx`: the watermark (brand
  character ref — descriptor gets a logo/watermark REF, not the artwork).
- `hudScale.ts`: type scale + fit functions — mostly LAYOUT math (engine),
  with accent-consuming edges only; v1 descriptor does NOT own the scale.

### F6. W4 confirmed live
`registry.ts:74` local `type VideoFormat = (typeof FORMATS)[number]` (from
FMT_* consts) vs `formatTokens.ts:29` exported
`type VideoFormat = keyof typeof formatAccents`. Same 8 formats today, two
sources, drift armed. A THIRD implicit vocabulary exists in
`schemas/index.ts`'s discriminated union (8 `z.literal` formats,
VideoPropsSchema at line 206).

### F7. W3 confirmed, direction evidence gathered
`content-collections.ts` hand-builds VideoBase + per-format schemas
(~line 308+), carrying `bgm` (BgmTrackEnum, default "ambient_data") and
`audioMood` — which the hud-side `schemas/index.ts` union does NOT carry.
The collections file's own comment says its concept schema "Mirrors the
structural shape declared in packages/hud-sm-shorts/src/schemas/index.ts" —
intent to derive is documented, derivation is manual. Open evidence gap:
whether content-collections.ts can import workspace packages at its build
time (determines derivation direction). One cheap check owed before R3 rules.

### F8. Vitest workarounds inventoried (retirement targets)
- `packages/hud-sm-shorts/vitest.config.ts` lines 5–7 name wart #6 explicitly
  and alias `@sa/brand` → `brand/src` (E2's workaround).
- `packages/office-hours-scenes/vitest.config.ts` — dual-form alias
  (exact + subpath) with a comment explaining the exports-map hole forces it,
  citing `@sa/brand/pillarMaps` transitively via @sa/image.
- Retire each only when the migration that obsoletes it lands (HUD's in
  Part 3; office-hours' depends on the pillarMaps exports fix, R1(b)).

### F9. The precedent, located
`content/definitions/characters/{mator,profrod,quackster,rod}/voice.yaml` →
`packages/voice/src/registries/rime-voices.ts`. YAML-as-content-SSOT, typed
runtime registry. The descriptor copies this shape.

---

## §P. PROPOSAL (what SEAM will build, pending rulings)

### P1. Descriptor home & format
`content/definitions/brand/sovereign-agents.brand.yaml` — content path (§3
rule 4: never env-resolvable, no deployment-path contact). Second descriptor
`aipe-quackster.brand.yaml` authored at Part 3-proof (Rev 1 §4.1 surface
table: SA=Mator/atomic vs AIPE=Quackster/JRPG).

### P2. Loader: new package `@sa/brand-descriptor`
Tiny, ZERO React/framer/tailwind deps — loadable in node, vite, and Remotion
contexts without a single alias BY CONSTRUCTION (the structural fix for the
"import that can't load gets reimplemented" failure). Parses YAML →
fail-closed structural validation → `Object.freeze` (deep) → typed object.
Throws on: file absent, unparseable, structurally malformed. Unit tests per
Rev 1 §4 Part 2: valid load, missing-key throw, unknown-key throw (see P3
split), frozen immutability.

### P3. Validation split (§3 rules 3+5 reconciled)
- Loader guarantees: parseable, structurally sound, frozen. (Rule 3 at load.)
- Each consumer ships a COLOCATED zod contract for its slice, `.strict()`,
  parse-don't-validate: HUD's contract lives in `hud-sm-shorts`, declares
  exactly what the HUD consumes, throws on missing/unknown within its slice.
  (Rule 5: no central monolith enumerating consumers' needs.)
- Repo-level test composes all registered consumer contracts and FAILS on any
  descriptor key no consumer claims — dead config is unconstructable (rule 7:
  blast-radius as compile/test-time fact; the center never grows by
  supposition).

### P4. v1 descriptor slice (HUD demand only, per Rev 1 §4 Part 2 scoping)
- `palette`: canonical color values (HSL-triple layer, per tokens.ts — the
  adapters wrap; keeps one canonical form, N presentations).
- `fonts`: display / serif / mono — **mono corrected to the JetBrains Mono
  value from fontTokens (W2 fix lands as a data fix + TerminalCard
  before/after render per Rev 1 §5)**.
- `formats`: per-format map — identityAccent, wayfindingAccent,
  emphasisAccent, label, radarRps, gridOpacity, livingBg (variant/palette/
  null), motionSignature, status. The three F5 inline hexes become NAMED
  palette entries referenced by format maps (no anonymous hexes in format
  rows — swap-a-descriptor test demands nameability).
- `watermark`: character/logo REF (string key into the artwork library), not
  artwork.

### P5. W4 folded into the seam design
Format VOCABULARY stays ENGINE-side, single-sourced. Proposed source:
`schemas/index.ts`'s discriminated union (it's the outward contract that
content validates against); `registry.ts` and `formatTokens.ts` derive their
unions from it. The descriptor supplies per-format brand VALUES; the loader's
HUD contract enforces TOTALITY of the descriptor's `formats` map against the
engine's union — E2's `Record<VideoFormat, …>` guard survives as a load-time
fail-closed check. Stress test holds: a new BRAND is a new YAML; a new FORMAT
is engine work (correctly — formats are product structure, not brand).

### P6. Migration & proof mechanics (Part 3, unchanged from Rev 1)
Adapter in hud-sm-shorts: descriptor in → existing export names out
(formatAccents et al. keep their names; the SOURCE moves). Gate 1:
byte-identical render of the same post pre/post plumbing. Gate 2: second
descriptor (Quackster/AIPE) renders a differently-branded HUD with ZERO engine
edits; operator judges both frames at mobile size. Gate 2 is the stream
verdict per Rev 1 §4/§7.

---

## §R. RULING REQUESTS (Master answers in Rev 3)

- **R1 — W1 disposition (hybrid):** (a) HUD-path brand-data deep imports die
  via descriptor injection in Part 3. (b) Add honest exports entries for
  `./pillarMaps` (+`./fonts`? — or does fonts die into the descriptor for ALL
  consumers? SEAM recommends: exports entry NO, preview/comic fonts imports
  are recorded-wart, they migrate with their packages later). (c) NO `./colors`
  exports entry — do not legitimize the deprecated fork. comic-* stay on
  aliases; **the colors.ts/designTokens.ts fork with value drift is filed as a
  named wart for the next cut** (out of v1 scope). QUESTION: does the VALUE
  drift (F1: foregroundDim differs) raise (c) into scope, or is
  recorded-and-chartered enough?
- **R2 — Descriptor home + new `@sa/brand-descriptor` package + YAML-with-
  typed-loader (P1/P2):** approve/amend?
- **R3 — Format vocabulary engine-side, schemas/index.ts as its source,
  descriptor totality enforced at load (P5):** approve? This fixes W4's
  unification target and likely pulls W3's direction with it (hud schemas
  SSOT → collections derives), pending the F7 build-time-import check, which
  SEAM will run as recon-3 before touching W3.
- **R4 — Validation split (P3):** does loader-structural + strict-colocated-
  slices + no-orphan-keys-test satisfy the Rev 1 §3 rule-3 reading?

---

## §D. DOUBTS / RISKS (honest register)
- **PH1 collision surface:** PH1 owns fonts-as-FILES (public/fonts, manifest,
  Makefile). SEAM treats descriptor font entries as pure family-name
  references — no file paths — so W2 is a data fix on SEAM's side. If PH1's
  font work renames families, the descriptor value must follow: coordination
  point, flagged.
- **Baseline drift:** PH1 is burning the test baseline mid-stream; Rev 1 §1's
  re-pin-before-certification rule is live and SEAM will re-run platform
  verify-full immediately before any gate.
- **formatTokens imports colors via `@sa/render-remotion`** (which re-exports
  @sa/brand). The adapter migration must not accidentally change which of the
  two forked color objects feeds the HUD (today: designTokens via barrel —
  the descriptor takes ITS values as canonical for HUD-consumed keys).
- **hudScale boundary:** scale math is engine; only its accent-consuming
  edges touch brand. If migration reveals scale VALUES that are actually
  brand voice (e.g. type family per role), Part 3 surfaces it rather than
  presuming.
- **Uncertainty:** whether content-collections.ts can import workspace TS at
  build time (F7) — recon-3 owed.

## Session log (context for continuity, condensed)
1. First ritual block killed the operator's shell (`set -e`+`exit` in an
   interactive paste) → doctrine amended (see Continuity protocol).
2. Ritual state recovered by read-only recon; `npm ci` re-run for certainty;
   certified clean.
3. A paste-routing mixup delivered SB-stream output (tailAttachmentProbe,
   Block 13) into SEAM's channel → damage assessment run → seam tree clean,
   no cross-contamination; SB advised (via operator) to confirm their block
   completed in THEIR tree since their paste ended in a zsh parse error.
4. Recon blocks 1+2 completed → this Rev.

## Next actions on Rev 3 receipt
1. Recon-3 (F7 check) if R3 needs it.
2. Part 2 build: `@sa/brand-descriptor` + `sovereign-agents.brand.yaml` +
   loader + tests — delivered as downloadable script(s), committed per Rev 1
   §0.5 gates (lint:ci --max-warnings=0 + typecheck per commit).
