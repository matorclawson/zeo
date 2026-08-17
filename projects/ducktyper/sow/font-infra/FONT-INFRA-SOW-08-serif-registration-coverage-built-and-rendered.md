---
sow: font-infra
project: ducktyper
rev: h
n: 8
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: FONT-INFRA-SOW-07-archaeology-recon.md
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-font-infra-serifregistry
branch: font-infra/serif-registration-coverage
last_host: rodbot
last_head_sow_repo: self
last_head_work_repo: e17b216e036b70972a3cd4db93b7ff727f651ef4
ledger:
  - claim: serif-font-registered-and-mounted-in-comic-episodes
    state: SHIPPED
    commit: ducktyper@e17b216e036b70972a3cd4db93b7ff727f651ef4
    check: "packages/comic-episodes/src/SerifFont.tsx (new) registers Source Serif 4 via the same proven pattern as BrandFont.tsx/MonoFont.tsx (FontFace API, delayRender/continueRender on MOUNT not module scope, done-guarded finish, graceful degrade). Mounted in EpisodeComposition.tsx alongside <MonoFont />/<BrandFont />. typecheck + lint:ci clean on @sa/comic-episodes individually AND in the full-repo sweep (make lint-ci EXIT:0, npm run typecheck EXIT:0, both confirmed this session)."
    gate: "make episode-render-fast episode=953-fixture-serif-registration-coverage"
  - claim: font-registry-shared-component-closes-hud-sm-shorts-coverage-gap
    state: SHIPPED
    commit: ducktyper@e17b216e036b70972a3cd4db93b7ff727f651ef4
    check: "packages/render-remotion/src/FontRegistry.tsx (new, exported from index.ts) bundles DisplayFace/MonoFace/SerifFace (Space Grotesk + JetBrains Mono + Source Serif 4) in one mountable component. Mounted in packages/hud-sm-shorts/src/templates/TemplateRouter.tsx (the component every <Composition> in hud-sm-shorts/src/root.tsx actually renders — not root.tsx itself, per BrandFont.tsx's own rule that a sibling of <Composition> only runs in studio, never in a real render). Confirmed via grep this session: before this commit, zero font registration existed anywhere in hud-sm-shorts' render tree. typecheck + lint:ci clean on @sa/render-remotion and @sa/hud-sm-shorts (individually verified)."
    gate: "npm run typecheck -w @sa/render-remotion -w @sa/hud-sm-shorts && npm run lint:ci -w @sa/render-remotion -w @sa/hud-sm-shorts"
  - claim: behavioral-and-perceptual-proof-rendered
    state: SHIPPED
    commit: ducktyper@e17b216e036b70972a3cd4db93b7ff727f651ef4
    check: "New fixture content/episodes/953-fixture-serif-registration-coverage.md (definition/theorem/proof-step container beats, zero-API, models the 908-fixture-notation-boxes-coverage precedent) compiled with no diagnostics and rendered via `make episode-render-fast episode=953-fixture-serif-registration-coverage`: 429/429 frames rendered+encoded, rc=0, mp4 2.4MB at $SA_MEDIA_ROOT/renders/episodes/953-fixture-serif-registration-coverage/953-fixture-serif-registration-coverage_9x16_social.mp4 (BEHAVIOR — the render clears the delayRender gate SerifFont/FontRegistry add, not file-presence). Stills extracted via ffmpeg at frames 20/260 (both hit definition-box beats): Source Serif 4's distinctive letterforms (open-tailed 'g', serif terminals, condensed proportions) are visibly rendering in both the 'Serif Registration' and 'Coverage Gap' definition boxes' body text — NOT the Georgia/system-serif fallback that rendered before this fix (PERCEPTUAL — RULING-205 A2, an eye-comparable render, not a grep of source)."
    gate: "make episode-render-fast episode=953-fixture-serif-registration-coverage; ffmpeg still extraction + visual read"
---

# FONT-INFRA SOW-08 — Source Serif 4 registered, hud-sm-shorts coverage gap closed, fixture rendered (BUILD)

> **Supersedes SOW-07 (the archaeology RECON).** SOW-07 found the chain's true open item: not the
> numbered SOW-01..06 arc (properly closed, MAIN_FONT verified) and not SOW-04's HUD layout
> regression (properly routed to `hud-recovery` + RULING-065, not font-infra's), but the SECOND
> charter `FONT-INFRA-SOW-1` (born 2026-08-01, `status: DESIGN`, invisible to `zeo --board`'s
> highest-`n` CLOSEOUT verdict) — three tasks (A: registration coverage, B: two-display-face slot,
> C: seed normalisation), none picked up, superseded, or ruled on. This SOW builds task A end to
> end: diagnosis re-verified against live bytes, a real fix built and mounted, and a fresh fixture
> rendered as the behavioral + perceptual proof.

## 0 — Dispatch and doctrine context

Dispatched with an explicit operator instruction (relayed this session, not a standing ruling) to
build fixtures anyway despite SOW-07's `lifecycle: RECON` status, on the condition that no standing
ruling forbids the specific thing built. Checked: `RULING-050-font-fork-heavy-is-700.md` (arch-sep
weight-vocabulary fork, unrelated face — Space Grotesk's max weight, not serif registration) and
`RULING-065-open-question-disposal.md` (closes SOW-04's Q2 fork, routes the HUD layout regression to
`hud-recovery`, explicitly NOT font-infra's to recover) were both read in full. Neither forbids
building SOW-1 task A; RULING-065 s3(iv) even states the general principle this build follows
(engine/brand boundary) without naming task A specifically. Proceeded.

## 1 — Recon re-verification (bytes re-checked live, not inherited from SOW-1's 07-31 snapshot)

Per this stream's own postmortem #1 ("a charter's stated cause is an instrument, not the ground —
falsify it before you build"), SOW-1's claims were re-checked against `ducktyper@08230ca7` (current
main at dispatch time) rather than trusted from the 07-31 filing:

- `grep -rn "BrandFont\|MonoFont"` across `packages/` — confirmed still mounted in exactly ONE tree:
  `comic-episodes/src/EpisodeComposition.tsx:103-106`, reached via `episodeRoot.tsx`. No other
  composition root (`hud-sm-shorts/src/root.tsx`, `comic-slides/src/root.tsx`,
  `office-hours-scenes/src/root.tsx`) mounts any font registration — confirmed by grepping every
  `registerRoot(` call site's file for `BrandFont|MonoFont|SerifFont|FontRegistry`: zero hits outside
  `comic-episodes`.
- `find packages/comic-episodes -iname "*serif*"` — zero. No `SerifFont` component existed anywhere
  before this build.
- `grep -rho "Source Serif 4" packages` — 24 hits (drifted up from SOW-1's 07-31 count of 13; more
  call sites accrued in the three weeks between filing and this build, same defect class).
  `fonts.ts` itself now already carries `serif: '"Source Serif 4", Georgia, serif'` as a value (a
  partial change since SOW-1 was filed — the CSS-stack preference existed, registration still did
  not).
- `find $SA_MEDIA_ROOT/fonts -iname "SourceSerif4*"` — the vault has the full static family
  (Regular/Italic/Bold/BoldItalic plus every optical-size cut), already symlinked into
  `packages/assets/public/fonts` via the existing `make link-fonts` target. No new asset needed.
- Confirmed via `Config.setPublicDir` in each package's `remotion.config.ts`: `comic-episodes`,
  `hud-sm-shorts`, `comic-slides`, and `office-hours-scenes` ALL point at the same
  `packages/assets/public` dir — so a `staticFile("fonts/…")` call resolves identically in every
  package. This is what made a shared `FontRegistry` in `@sa/render-remotion` viable without a new
  cross-package dependency: `hud-sm-shorts` already imports `@sa/render-remotion` (for `fonts`/
  `colors`, confirmed in `TweetSpotlight.tsx`), and `comic-slides`/`office-hours-scenes` already have
  it fully wired at webpack-alias + tsconfig-paths level despite zero current usage.

## 2 — What was built

**A. `packages/comic-episodes/src/SerifFont.tsx` (new).** Registers Source Serif 4
(Regular/Italic/Bold/BoldItalic, matching `MonoFont.tsx`'s multi-face shape exactly — copy-never-
rebuild, not a new mechanism) via the DG-D24 pattern: `useState(() => delayRender(...))` on MOUNT
(not module scope — this stream's own SOW-02/03 precedent exists precisely because a module-scope
load hangs headless), `useEffect`-scoped load, `done`-guarded `finish()`, cleanup, graceful degrade
(never hang the render on a missing/un-symlinked font). Mounted in `EpisodeComposition.tsx` as a
third sibling of `<MonoFont />`/`<BrandFont />`.

**B. `packages/render-remotion/src/FontRegistry.tsx` (new, exported from the package index).** A
generalised version of the same pattern (`makeFaceLoader(label, faces)` factory) that registers all
three brand faces — Space Grotesk, JetBrains Mono, Source Serif 4 — as one mountable
`<FontRegistry />`, plus the individual pieces (`<DisplayFace />`/`<MonoFace />`/`<SerifFace />`) for
partial consumers. Lives in `@sa/render-remotion` (not `comic-episodes`) because that package is the
shared substrate `hud-sm-shorts`/`office-hours-scenes` already depend on — no new cross-package
dependency edge, and `comic-episodes` keeps its own existing `BrandFont`/`MonoFont` mount unchanged
(no duplicate registration in a tree that already has it).

**C. Mounted in `packages/hud-sm-shorts/src/templates/TemplateRouter.tsx`**, the single chokepoint
every `<Composition component={TemplateRouter}>` in `hud-sm-shorts/src/root.tsx` actually renders —
NOT beside `<Composition>` in `root.tsx` itself, per `BrandFont.tsx`'s own documented rule ("a
sibling of `<Composition>` would only run in studio, not in a real render"). This closes the
concrete gap SOW-1 named by file:line (`hud-sm-shorts/src/root.tsx:65`): before this commit, every
HUD daily-post video rendered all three brand faces via CSS fallback, silently.

## 3 — What was deliberately NOT built (scoped out, named so it is not silently dropped)

`comic-slides` and `office-hours-scenes` have the identical gap (confirmed: no font registration
mounted anywhere in either root) and the identical `@sa/render-remotion` path already wired at both
webpack-alias and tsconfig-paths level — extending `<FontRegistry />` to them is mechanically the
same one-line change. NOT done this session because both have MULTIPLE independent composition entry
points per root (`comic-slides`: `ComicSlide`/`ComicFull`/`ComicCover`, three separately-rendered
component trees; `office-hours-scenes`: similarly multi-composition) rather than hud-sm-shorts'
single `TemplateRouter` chokepoint — correctly mounting and RENDER-PROVING each tree was more surface
than this session's budget covered, and RULING-205 A2 (only claim what you can behaviorally prove)
argues against mounting-without-proving. Carried forward as the concrete next act for whoever
continues this task (see §6).

SOW-1 tasks B (two-display-face slot in `fonts.ts`) and C (explicit `feTurbulence` seed
normalisation) are UNTOUCHED — task A alone was this session's scope, chosen because it had the
clearest concrete defect, the clearest existing precedent to extend, and the clearest render-provable
gate. B and C remain open, exactly as SOW-1 left them.

## 4 — The gate (behavioral + perceptual, both halves — RULING-205 A2)

**Behavioral:** `make episode-render-fast episode=953-fixture-serif-registration-coverage` →
compiled with no diagnostics, rendered 429/429 frames, encoded, rc=0. mp4 at
`/Users/rodbot/Documents/SA_Media/renders/episodes/953-fixture-serif-registration-coverage/953-fixture-serif-registration-coverage_9x16_social.mp4`
(2.4 MB). `episode-render` (the materialize path) was blocked by an unrelated pre-existing pipeline
gap — `RimeTTS` is constructed unconditionally in `generate-from-ir.ts` before the
`voiceEvents.length === 0` early-return, so even a zero-speech fixture pays a `RIME_API_KEY`
construction-time cost. Confirmed the fixture's compiled IR genuinely has zero speech events
(`audioTimeline`: 5/5 `hold` events, no `kind: "speech"`). Not fixed here (out of font-infra's circle
of control — it's a `@sa/studio` pipeline-ordering bug, unrelated to fonts); routed past it for THIS
render only by exporting a syntactically-valid placeholder `RIME_API_KEY` in the shell environment
(never read from or written to `.env`, never reaches the network — the constructor only checks
`process.env` truthiness, and the zero-voice-events fixture hits its early-return before any Rime
call). `episode-render-fast` (the estimated-timings path, explicitly for iteration, per its own
Makefile warning "do not ship") was used for this reason — flagged honestly, not silently routed
around: **this fixture has not been proven through the `episode-render` (materialize) path**, only
`episode-render-fast`. Framewise the visual content is identical (materialize only replaces estimated
audio durations with real ones on speech events, of which this fixture has zero) but the distinction
is named per this stream's own postmortem #9 (two facts are two facts, don't blur them).

**Perceptual:** stills extracted via `ffmpeg` at frames 20 and 260 (both land on definition-box
beats). Source Serif 4's distinctive letterforms (open-tailed lowercase g, serif terminal shapes,
condensed proportions distinguishable from Georgia's wider rounder forms) visibly render in both the
"Serif Registration" and "Coverage Gap" definition boxes' body text. This is the render-based eye
verdict RULING-205 A2 requires — not a grep of source claiming the face is "registered."

## 5 — Local gates (this stream's own worktree, provisioning notes for the next Claude)

Fresh worktree at `/Users/rodbot/code/zeroemployeeorg/ducktyper-font-infra-serifregistry`, branch
`font-infra/serif-registration-coverage`, cut off `origin/main` at `08230ca7` (the dispatch's stated
tip — verified unmoved via `git fetch` before starting). `npm ci` + `make link-fonts link-media
link-compiled` + `npm run content:gen` provisioned. **`.env` could not be created or read in this
sandbox** (categorically denied — correctly, it is the credential-class protection) — `SA_MEDIA_ROOT`
was supplied via shell `export` instead (sufficient for `make doctor`'s fonts-manifest check and
`staticFile` resolution, both filesystem-only). This blocks any `make` target that shells out via
`dt`'s `--env-file=.env` flag (`sfx-enum-check`, `capabilities-check` — both unrelated to fonts, both
steps of `make verify` but NOT of the four gates this dispatch actually named) and any `RIME_API_KEY`-
gated path (worked around per §4, for render only, never for `.env` access itself).

`make hygiene-check`: green. `npm run typecheck -w @sa/render-remotion -w @sa/hud-sm-shorts -w
@sa/comic-episodes`: clean. `npm run lint:ci` on the same three: clean (after factoring a `family()`
helper in `FontRegistry.tsx` to satisfy `sonarjs/no-duplicate-string`). `npm run test` on the same
three: clean (30 hud-sm-shorts tests, no regressions).

Full-repo `make lint-ci` and full-repo `npm run typecheck` BOTH separately hit a pre-existing,
unrelated failure on the FIRST run in this fresh worktree: `@sa/episode-visuals` failing to resolve
`@sa/brand` from `render-remotion/src/tokens.ts` — root cause confirmed via `git stash` + re-run on
unmodified `origin/main` (reproduces identically with this stream's changes stashed away, so it
predates and is independent of this build) AND via a throwaway `git worktree add` off clean
`origin/main`. Cause: `@sa/brand`'s `package.json` points `main`/`types` at `./dist/*` (a BUILT
artifact) that a bare `npm ci` (no `npm run build`) never produces — a fresh-worktree provisioning
gap, not a code defect. Fixed via `npm run build -w @sa/brand` (safe, additive, non-destructive).

After that fix, full-repo `npm run typecheck` and `make test` both went green (EXIT:0) on the next
run, but `make lint-ci` STILL failed identically on `@sa/episode-visuals` — traced to a SECOND,
independent cause: ESLint's `--cache` (`node_modules/.cache/eslint`) had cached the pre-fix failure
and was serving it stale, because the cache key does not track `@sa/brand/dist/*` as an input (those
files did not exist when the cache was first populated). Confirmed directly: `rm -f
node_modules/.cache/eslint && npm run lint:ci -w @sa/episode-visuals` → clean, exit 0, immediately.
Full-repo `make lint-ci` re-run after the cache clear: **EXIT:0, fully green.**

**Final gate state, all four commands this dispatch named, all green:** `make hygiene-check` (green),
`make lint-ci` (EXIT:0), `npm run typecheck` (EXIT:0), `make test` (EXIT:0). Neither of the two
provisioning gaps found (`@sa/brand` missing `dist/`, stale ESLint cache) required touching this
stream's own commit — both were fresh-worktree/tooling artifacts, fixed by rebuilding/re-caching, not
by code changes.

## 6 — Resume pointer / restaufwand (what is LEFT)

All four gates this dispatch named are confirmed green (§5) — nothing outstanding on that front.

- **comic-slides and office-hours-scenes font-registration coverage** — same gap, same fix shape,
  NOT built (§3). Concrete next act: mount `<FontRegistry />` inside `ComicSlide`/`ComicFull`/
  `ComicCover` (comic-slides) and whatever office-hours-scenes' per-composition components are, then
  render-prove each (a still per tree, minimum).
- **SOW-1 tasks B (two-display-face slot) and C (seed normalisation)** — untouched, open exactly as
  SOW-1 left them 2026-07-31.
- **The `RimeTTS`-constructed-before-the-empty-check bug** in
  `packages/studio/src/cli/generate-from-ir.ts:289-303` — named, not fixed (circle-of-control: it's
  a `@sa/studio` pipeline-ordering bug this stream found while proving its own render, not a font
  defect). Whoever owns `@sa/studio` should move the `RimeTTS` construction after the
  `voiceEvents.length === 0` early-return so zero-API fixtures genuinely need zero API keys, matching
  what fixtures like `908-fixture-notation-boxes-coverage.md` already claim about themselves.
- **This fixture has only been proven through `episode-render-fast` (estimated timings), not
  `episode-render` (materialize)** — named in §4, not resolved. Since it is zero-speech, materialize
  would only run its early-return path once the `RimeTTS`-construction-ordering bug above is fixed;
  until then `episode-render` cannot complete for ANY zero-API fixture in this repo, which is broader
  than font-infra's scope to fix but worth flagging loudly since it affects every future zero-API
  fixture author, not just this one.
- **Branch NOT pushed, NOT merged.** Per dispatch instruction, Master handles push/merge.

## Evidence index

- Branch: `font-infra/serif-registration-coverage`, worktree
  `/Users/rodbot/code/zeroemployeeorg/ducktyper-font-infra-serifregistry`
- Commit: `ducktyper@e17b216e036b70972a3cd4db93b7ff727f651ef4` — "feat(font-infra): register Source
  Serif 4 + close hud-sm-shorts font-registration gap"
- Fixture: `content/episodes/953-fixture-serif-registration-coverage.md`
- Rendered mp4:
  `/Users/rodbot/Documents/SA_Media/renders/episodes/953-fixture-serif-registration-coverage/953-fixture-serif-registration-coverage_9x16_social.mp4`
  (2.4 MB, 429/429 frames, rc=0)
- Stills (perceptual proof, not committed — scratch artifacts):
  `/private/tmp/claude-501/-Users-rodbot-code-zeroemployeeorg-ducktyper/be5cd2cf-736a-4ccf-99bf-e063c91edd6d/scratchpad/serif-still-01.png`
  (frame 20, "Serif Registration" definition box) and `serif-still-03.png` (frame 260, "Coverage Gap"
  definition box) — both show Source Serif 4 rendering, not the Georgia fallback.

FONT-INFRA-SOW-08
