# DELTA SINCE REV 38 — running addendum (maintained by Master; folds into Rev 39)

**Purpose:** Rev 38 of the Master Document predates everything below. A fresh
Claude reads Rev 38 for vision/doctrine, then THIS for current reality. Where
they disagree on state, this document wins; where this document disagrees with
the live repo, the repo wins (the honesty clause is transitive).
**Maintained:** by Master, updated per round. Last update: 2026-07-06.

---

## D1. Shipped since Rev 38 (both on origin/feat/54-arxiv)

- **Round 1 — five-stream integration → `a56af679`.** SpeechBubble grounding
  foundation (`c382aff4`), WorldProps Rev S/GROW (`cc37df4c`), SP spoken-form
  notation (`1b8ad26d`), DG point-cloud diagram (`d2b2f7a7`), HUD formats
  (`a56af679`). Honest-baseline commit `dc2ce497` (IR snapshots re-blessed to
  carry bubble fields; LIVING_BACKGROUND_VARIANTS 9→10; office-hours 11 tests
  intentionally skipped, TICKET-OH-REDO).
- **Round 2 — OpenCLAW Daily engineering → `412c61d0`.** E2: HUD layout
  system (hudScale roles/bands, SceneBand, Kicker, headlineEmphasis,
  accent maps, all 7 templates + CtaScene recomposed; hudScale.test.ts 15
  tests incl. accent-map totality guard; wide-equation authoring convention).
  E1: tweet-card dual render (ONE source `XCardFields`/`buildXCardSvg` →
  animated HUD `tweet-spotlight` + newsletter PNG via `render-card.mjs`;
  shared avatar resolver injected into resolve-overlays per its no-@sa/image
  pattern; karpathy fixture as regression anchor; fidelity verdict PASSED —
  inline-SVG stands). **P1's authoring path is live**: one daily-post .md →
  video + newsletter image. §29's design is SB's active build; §31 is largely
  moot (Equation already shared in episode-visuals; PH1 Part B reports the
  boundary).

## D2. The baseline arc (supersedes any "7-red" or "4-red" lore)

Rev 38-era lore said 7 reds; `dc2ce497` honest-pinned 4 test reds + 1 flaky
pair; fresh-eyes enumeration then found 2 additional CONFIG reds
(`@sa/sa-agents`, `apps/preview` — "No test files found, exit 1") invisible to
marker-based filters for the project's whole life. **Current pin: dynamic.**
PH1 is burning it to ZERO. Mechanisms found so far (none were logic bugs):
A1 voice-loader = vitest alias gap (fixed `e5d06ee5`); A2 evict "flake" =
integer-ms cutoff vs float stat-times clock race (fixed `216dc8ad`,
reclassified deterministic-given-timing); A4 retime = pre-pad test literals
missed by the pad commit's own test update (re-bless approved); A3 913
fixture-contract ruling in flight; A5.5 = the two config reds
(passWithNoTests vs echo, per package nature). **Certification standard:**
platform-worktree `verify-full` run to completion, every nonzero workspace
exit enumerated from the full log; **pin attribution** — record pin at fork
AND certification, delta mapped line-by-line to named PH1 ledger commits.

## D3. Active streams (relay ceiling: three; quiet mode in effect)

- **PH1 — Platform Hardening** (`feat/ph1-platform-hardening`, base
  `412c61d0`): A = baseline burn-down (closing), B = KaTeX fit
  (Equation.maxWidth provably does nothing in stills; possible episode-mp4
  first-frame exposure; overwide canary into notation harness; TheoremBox
  width-proportional, NOT font-size props), C = font centralization (vault +
  link-fonts extension + committed sha256 fonts.manifest + make doctor check;
  E1 proved symlink-under-Remotion works).
- **SB — unified bubble primitive** (`feat/sb-unified-bubble`, base
  `412c61d0`): verdict FOUNDATION-WIDE (905/925 "equally bad"; old branch's
  polish is the step-7 taste bar — reference stills kept). Build: skeleton +
  segment strategy (smooth/scalloped/spiky) + path-unioned tail; routing keys
  IR `style` field; ambient = spiky+tail:none with an ambient beat ADDED to
  921 coverage; instrument-first gates (tailAttachmentProbe, textFitProbe —
  committed green with their fixes, core-boundary-respecting); Master
  checkpoint before the global default flip (renderer-side; IR gates hold all
  seven steps; 905 pixels eye-judged post-flip); CSS deletion gate = step-7
  full certification.
- **SEAM — brand/engine seam** (`feat/seam-brand-descriptor`, base
  `412c61d0`): descriptor = brand-as-data YAML at
  `content/definitions/brand/`, new zero-dep `@sa/brand-descriptor` loader
  (fail-closed, frozen), colocated strict consumer contracts + no-orphan-keys
  test, consumer-slice validation at consumer LOAD time. Format vocabulary
  stays ENGINE-side (schemas/index.ts is source; registry/formatTokens
  derive; descriptor totality enforced at load — E2's guard relocated, never
  deleted). Gates: byte-identical migration render, then TWO brands from one
  unedited engine (the stream verdict). Exports map: +./pillarMaps honest
  entry; NO ./colors, NO ./fonts (don't legitimize drifted forks).

## D4. KNOWN ISSUES (pinned — do not certify against these unknowingly)

1. **The @sa/brand colors fork (SEAM F1): the repo renders two slightly
   different brands TODAY.** Deep importers (`@sa/brand/colors` via aliases:
   comic-episodes, comic-primitives incl. SpeechBubble, comic-slides,
   worldProps, preview) get the DEPRECATED colors.ts; barrel importers
   (office-hours, image covers, render-remotion tokens) get designTokens.
   Values drift (e.g. foregroundDim 65% vs 55% L). Nobody certifies
   brand-correctness against whichever fork their import graph resolved.
   Unification: chartered, POST-SB (its consumers include SB's active pixel
   surface), with render verification across all consumers.
2. **KaTeX first-frame exposure (suspected):** if the Equation fit bug is
   timing-class, episode mp4s may clip wide equations on opening frames.
   PH1 Part B diagnoses via still-vs-mp4-frame-0 comparison.
3. **fonts.mono = Space Grotesk in fonts.ts** (proportional in the mono
   slot) while the CORRECT JetBrains value exists in tokens.ts same package —
   W2, fixed in the descriptor for HUD consumers; fonts.ts's stale value
   remains for legacy importers until the fork cut.
4. **Format vocabularies duplicated** (content-collections vs hud schemas;
   two parallel VideoFormat types) — W3/W4, inside SEAM's plan.
5. **Comment-mirror class** (episode-visuals diagrams carry brand literals
   annotated "mirrors @sa/brand …") — recorded for the SPLIT audit.

## D5. Governance now in force (post-Sparring review)

- **Quiet mode:** in-flight streams run to chartered completion, zero scope
  growth, batched updates; no new spawns until issue #1 ships. Operator task
  card: today S1, tomorrow P1.
- **Content-gated spawn ratchet:** every new engineering stream requires a
  named content artifact shipped since the previous spawn. Exception
  category — verdict-system repairs — must name the specific lie removed +
  numeric DoD (baseline=0, fonts=1 location, brands=1 source); open-ended
  cleanup never qualifies. Exception NOT exercised at adoption.
- **SPLIT road:** SEAM's seam → MH (manifest hygiene) → DuckTyper monorepo
  extraction. Dependency law: consumers import the engine; the engine
  imports no brand; brand reaches the engine only as validated descriptor
  data. Trigger hardened: seam holding + MH done + **buffer ≥ D4 threshold**.
- **Brands: FOUR.** SA (Mator/atomic), AIPE (Quackster/JRPG), profrod.ai
  (blended), **Cosmovitral (new — facts pending from operator)**. Descriptor
  is brand-count-agnostic; character axis optional-by-construction.
- **Proxy doctrine (generalized):** every derived signal — diff, exit
  status, grep filter, script green text, implicit SOW context, spawn menus —
  is an instrument; proxies fail closed; end-state proof over self-report;
  full-log enumeration over marker filters. Instruments gate; renders
  verdict; every committed probe names its predicted render-visible failure
  in its header; certification ends with eyes on frames.

## D6. Operational doctrine amendments (banked this period)

- **Worktree ritual (canonical, 4 steps):** `git worktree add` from platform
  → copy `.env` → `npm ci` → one generation pass (build-brand,
  generate-tool-tokens, content-gen, prisma-generate — or one verify-full)
  before per-commit lint tells the truth. Episode content is TRACKED (33
  files); slugs are FULL filenames (`905-fixture-notation-text-coverage`,
  not `905`). First block asserts all of it.
- **eslint cache:** keys on linted-file content only; replays stale verdicts
  across ANY type-environment change (generation, installs, tsconfig). Bust
  `node_modules/.cache/eslint` after any of them.
- **Paste safety:** pastes are inert one-liners; logic lives in downloadable
  scripts run as subprocesses; never `set -e`/bare `exit` in an interactive
  paste (a shell was killed). Prompt `*N` glyphs are not tree state —
  `git status --short` only.
- **Location assertion** in every consequential block; a path error voids
  the block's entire output including trailing green text; certification on
  the PLATFORM worktree, never a stream worktree (caches flatter).
- **HUD renders:** post slugs are DATES (`post=2026-06-22`). Newsletter
  card: `npm run card -w @sa/hud-sm-shorts -- --post=<date>`. Avatars:
  `$SA_MEDIA_ROOT/avatars/` + `make normalize-avatars`.

## D7. Retired / superseded

- E1, E2 streams complete, worktrees retired (E2 removal to re-verify — a
  mangled paste left its state uncertain). Handoffs Rev 2 filed.
- Old five-stream worktrees are history; WP partition + DG 951 attention
  figure remain STASHED on their branches (promote to named branches before
  any worktree deletion).
- The "7-red baseline" and "4-red baseline" lore: superseded by D2's
  dynamic-pin-with-attribution.
- §31 as a standalone arc: superseded (largely already true in-tree; PH1
  Part B reports the boundary).
