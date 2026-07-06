# SOW — PH1: Platform Hardening (baseline burn-down + KaTeX fit + font centralization)

## Status
Fresh stream, new worktree, fresh Claude ("PH1"). Three chartered tasks that every
prior stream flagged but correctly did not fix mid-flight. This SOW bundles them
because they share one theme: **make the platform's instruments tell the truth** —
a gate whose green means green, a fit mechanism that actually fits, and fonts that
provably exist. Read top to bottom before touching anything.

---

## §0. How we work (operational doctrine — non-negotiable)

The repo is NOT in the Claude container. It lives on the operator's machine
(macOS, zsh + oh-my-zsh, iTerm2). Claude proposes bash blocks; the operator runs
them and pastes output back. Claude's file tools do NOT reach the repo.

- **0.1 Mono-block scripts only.** Every action is a self-contained heredoc or a
  downloadable script (`present_files` → `bash ~/Downloads/<name>.sh`). Never
  "go edit line N yourself." Scripts set `GIT_PAGER=cat PAGER=cat GIT_EDITOR=true`.
  Multi-line/quote-heavy content goes via script file, not pasted heredoc (zsh
  wedges on continuation prompts).
- **0.2 Every consequential block asserts its location first**: `cd` to the exact
  worktree path, then `pwd && git rev-parse --abbrev-ref HEAD` in the banner.
  A block that runs in the wrong tree and SUCCEEDS is the failure mode that cost
  us a false-CLEAN recon during the integration. Wrong path in a received block →
  STOP and say so; don't silently adapt.
- **0.3 A command that errors on a path voids the whole block's output** —
  including any fallback "OK" message printed after it. Never read past an error
  to the green text below. (This produced a false purity-check pass in E1's
  stream; the pattern is banked.)
- **0.4 The gate is `make verify-full` run to COMPLETION, and certification
  happens on the PLATFORM worktree's run, not yours.** Worktree-local caches
  (e.g. a materialized 913 IR in `.episode-cache`) can hide baseline reds — E2's
  worktree gate showed zero reds; the platform gate showed the true set. Your
  worktree gate is a development signal; the platform gate is the certification.
- **0.5 Per-commit, run the full committed standard**: `lint:ci --max-warnings=0`
  + typecheck, not typecheck alone. And **bust `node_modules/.cache/eslint` after
  any tsconfig edit** before trusting a lint result (stale caches survive tsconfig
  changes — cost E2 a round).
- **0.6 The render is the verdict** for anything visual (Part B here). The
  operator attaches stills; Claude reads pixels. Computational green is necessary,
  never sufficient, for visual work.
- **0.7 Recon → design → ruling → build.** For each Part below: read the bytes,
  state the plan, get Master's confirm on anything structural, then build.
  Stop-and-report beats forcing a ruling that hits a documented invariant
  (the resolver-injection episode is the precedent).

## §0b. Roles
- **PH1 Claude (you):** executor. Diagnose on bytes, build via operator-run bash,
  verdict by gate/render.
- **Master Claude:** rules structure, sequencing, merges. You surface evidence
  and request rulings; you never self-authorize shared-branch writes or scope
  changes.
- **Operator (riverar):** runs commands, attaches renders, arbitrates shared
  files, holds taste calls.

---

## §1. Git reality on arrival (VERIFY, don't trust)

- Integration branch: `feat/54-arxiv` in the `sovereignagents-platform` worktree.
  At handover-writing it is at `cd3a171e` (E2 merged) with **E1's tweet-spotlight
  merge landing next**. **This SOW starts AFTER E1 lands** — Part C touches
  `packages/image` and `hud-sm-shorts`, which are E1's active lane; starting
  before E1 merges would open a second front on its files.
- First action: operator cuts a fresh worktree + branch
  (`feat/ph1-platform-hardening`) from the CURRENT `feat/54-arxiv` tip. Your
  first block confirms: worktree path, branch, and that the tip contains E1's
  merge seam (`git log --oneline --merges -3` should show the E1 and E2 seams).
- Push discipline: you never push. Rebase-then-`--no-ff`-merge at the end, run
  from the platform worktree, Master clears each step. One push at the end of
  the round, Master's call.

---

## §2. THE CURRENT KNOWN-RED BASELINE (what Part A retires)

The honest baseline, established in commit `dc2ce497` ("integration: establish
honest test baseline") and held stable across seven merges since:

1. `episode-materializer` — `retime-stage.test.ts > retimeEpisode > anchors each
   audio-event kind correctly` — deterministic. Expects hold `[800,1100,300]`,
   gets `[1500,1800,300]`.
2. `episode-visuals` — `notationPanelGeometry.913.test.ts` — deterministic:
   "913 IR not found", wants
   `make episode-materialize episode=913-fixture-notation-reflow-matrix`.
3. `studio` — `voice-loader.test.ts` — SUITE-LOAD failure: vitest cannot resolve
   `@sa/studio/character` imported from `packages/voice/src/registries/voice-loader.ts`.
   The error itself suggests the fix ("install vite-tsconfig-paths").
4. `studio` — `cache-key-and-cache.test.ts` evict pair — **FLAKY**: `evict(0)
   removes everything` + `evict ignores non-mp3` oscillate 0/1/2 reds by run
   order. State-dependent; the tests share cache-dir state.

Plus: office-hours-scenes visual regression = 11 tests `describe.skip`'d
(TICKET-OH-REDO — broken pre-integration, baselines non-reproducible, NOT yours,
stays skipped).

Historical context you may find in older docs: the baseline was once described as
"7 reds" — that count included two IR snapshots and a schema length assertion
that were re-blessed in `dc2ce497`. **Four is the current truth. Trust the newest
documentation and verify against a live platform gate on arrival.**

---

## PART A — Baseline burn-down (FIRST; everything else gates against it)

**Goal:** `make verify-full` on the platform worktree comes back **fully green**
(save the intentional office-hours skip), and the known-red lore is retired.

### A1. voice-loader (`@sa/studio/character` resolution)
Vitest can't resolve a workspace subpath export that webpack/tsconfig paths make
work elsewhere. Two candidate fixes — recon decides:
- (i) `vite-tsconfig-paths` in studio's vitest config (what the error suggests), or
- (ii) fix `@sa/studio`'s `exports` map to actually export the `./character`
  subpath — which is the same disease as **E2's wart #6** (`@sa/brand` exports map
  lacks subpaths like `./colors` that only webpack aliases resolve; E2 worked
  around it with a package-local vitest config mirroring renderer aliases).
Recon both; prefer (ii) if the exports map is simply incomplete — fixing the
package is truer than teaching every test runner the workaround. If you fix the
studio exports map, ALSO check whether the same one-line class of fix closes
wart #6 for `@sa/brand` (small, same commit family, retire E2's workaround if so
— but confirm with Master before touching brand, it's the brand/engine-split
stream's declared territory; a pure exports-map addition is likely fine, ASK).

### A2. evict flaky pair (temp-dir isolation)
The two evict tests share filesystem state (cache dir survives between tests /
ordering-dependent counts). Fix: each test constructs its cache in a fresh
`fs.mkdtemp` directory (per-test, not per-suite), asserting against its own
isolated state. The fix is TEST-side isolation; do NOT change eviction logic
unless the isolated tests then reveal a real logic bug — if they do, STOP and
report (that's a finding, not a flake).

### A3. 913 fixture
`make episode-materialize episode=913-fixture-notation-reflow-matrix`, then
decide with Master how the artifact becomes durable: either the materialized IR
is committed as a fixture asset (if the test contract intends a pinned IR), or
the test gains a setup step / clear skip-with-instruction when absent. A test
that's red on every fresh clone because an artifact wasn't generated is a
broken contract either way — fix the contract, not just today's red.

### A4. retime audio-anchor
The one genuine logic-shaped red. Read the test + `retime-stage` bytes: the test
expects hold events to re-anchor to `[800,1100]` and the code produces
`[1500,1800]`. Determine which is right — the test may pin a pre-SP contract
(SP's stage-2 added stages that legitimately changed anchoring), or the code may
have a real off-by-segment bug. **Evidence to Master before changing either
side.** If the code is right → test re-bless with the diff shown (the SP
stale-test precedent: re-bless only when something OTHER than the test proves
the behavior correct). If the test is right → the fix is a code fix with its own
render-verify on a retimed episode (925 is the stress case, +822% drift).

### A5. Retire the lore
The commit that lands the burn-down UPDATES the record: `dc2ce497`'s baseline
documentation is superseded — state in the commit message that `verify-full` is
now expected fully green and **any red is attributable and blocks, no lore
required**. Grep the sows/handoff docs for baseline references and list them for
the operator to annotate (don't edit other streams' filed docs yourself).

**Part A DoD:** platform-worktree `verify-full` fully green twice in a row
(the second run catches the flake class), office-hours still intentionally
skipped, lore retired in the commit message.

---

## PART B — KaTeX fit + TheoremBox (micro-stream B; E2's §2.2 is the brief)

**The finding (E2, verified on renders):** `Equation`'s `maxWidth` scale-to-fit
**provably does nothing in still renders** — pixel-identical output with and
without the fit on an overflowing equation. Suspected causes: (a) the still
screenshot fires before the fit's layout effect paints (timing), or (b) the fit
measures the wrong box (`.katex` vs `.katex-display`). If (a), **episode mp4
FIRST FRAMES are exposed too** — wide equations clipped for opening frames,
masked because later frames settle.

### B1. Diagnose (a) vs (b) — cheap and decisive
Render the SAME deliberately-overwide single-line equation fixture as (i) a still
and (ii) an mp4. Compare mp4 frame 0 vs frame 30 vs the still:
- frame 0 clipped, frame 30 clean → (a) timing. Fix: deterministic fitting —
  compute the scale from measured-once metrics BEFORE paint (pre-measure or
  synchronous layout), never a post-paint effect racing the screenshot.
- all frames clipped identically → (b) measurement. Fix the measured element.
Fix lands in `episode-visuals`. Report the diagnosis to Master before the fix
commit (the fix shape differs materially by branch).

### B2. Harness canary
Add ONE new notation-harness case: a deliberately-overwide single-line equation.
`make render-harness HARNESS_PKG=notation` is the regression gate — the fit
mechanism gets the permanent canary it never had. Operator eyeballs the harness
render: the equation must be scaled-to-fit, not clipped.

### B3. TheoremBox
Ruled shape (do not deviate without a new ruling): **width-proportional
internals, NOT font-size props.** The box knows its `width`; DEFINITION/title/
reference typography scales proportionally to it — one internal change, every
consumer inherits legibility. No `titleFontSize`/`referenceFontSize` props
(that pushes a design decision to every consumer). Render-verify on the post
that surfaced it (the attention ConceptOfTheDay uses TheoremBox) at mobile size.

**Part B DoD:** diagnosis reported; fit fixed with the overwide canary green in
the notation harness; if branch (a), one episode mp4 frame-0 spot-check confirms
first frames no longer clip; TheoremBox proportional, render-verified at 9x16
mobile size by the operator.

---

## PART C — Font centralization (vault + symlinks + integrity manifest)

**The rot (operator finding):** the same font faces multiply through the repo —
`packages/image/assets/fonts/` has 7 COMMITTED binaries (~1.6MB: Inter×2,
SourceSerif4×3, SpaceGrotesk×2); `hud-sm-shorts/public/fonts/` carries fonts
(E1's Inter strays already converted to vault symlinks + gitignored; check what
else is committed there — Space Grotesk from the BrandFont work likely is);
nobody is ever sure which branch/worktree actually has which face. The media
vault (`$SA_MEDIA_ROOT`, symlinks, Makefile setup pattern) is the established
home for exactly this.

**The guardrail (Master's ruling, non-negotiable):** fonts are not ordinary
media — they are **inputs to deterministic renders**. E1's newsletter path is
byte-deterministic PNG "with pinned Inter"; committing fonts to git was the
crude mechanism doing the pinning. The vault breaks that implicit pin (a vault
file can change with no git diff). So centralization ships WITH its replacement:
a **committed `fonts.manifest`** (filename → sha256) and a **`make doctor` check**
that every expected font (i) resolves through its symlink and (ii) sha256-matches
the manifest. Determinism preserved, duplication killed.

### C1. Recon: enumerate every font in the repo
All `.ttf`/`.otf`/`.woff*` under `packages/` + `apps/`: which are committed,
which are strays, which are symlinks already, and — critically — **every code
path that loads them** (`@sa/image`'s Resvg font loading, `BrandFont.tsx`,
Remotion `staticFile`/public-dir serving, anything in comic-episodes). The
consumers determine what the symlink targets must look like (Remotion serves
`public/` — confirm it follows symlinks in both dev and render; the E1 Inter
links are the live experiment: if E1's card rendered with true Inter, symlinks
work under the renderer — verify that before scaling the pattern).

### C2. The move
- Vault is source of truth: `$SA_MEDIA_ROOT/fonts/` (already populated —
  verify contents match/exceed what the repo carries; any face in the repo but
  not the vault gets copied INTO the vault first).
- Repo paths become symlinks created by the Makefile setup target (extend the
  existing media-symlink pattern — read how the Makefile does it for media and
  mirror it, don't invent a second mechanism).
- Committed binaries are REMOVED from git (`git rm`) with the symlink + ignore
  replacing them. This is the one destructive-looking step: the vault copy is
  verified present + sha256-recorded BEFORE the `git rm` lands, in the same
  block, with the manifest committed in the same commit.
- `make doctor` gains the fonts check (resolve + hash vs manifest), failing loud
  with the exact fix instruction ("run make setup-media" or the equivalent).

### C3. Verify by render
Fonts are visual inputs: after the move, re-render one consumer per face —
an episode still (Space Grotesk via BrandFont), the E1 tweet card PNG (Inter via
Resvg — must remain byte-identical to its pre-move golden if one exists, else
eyeball), a notation still (whatever face notation uses). Identical-looking
renders = the links serve correctly end to end.

**Part C DoD:** zero font binaries committed in `packages/`; all fonts served
via vault symlinks created by setup; `fonts.manifest` committed; `make doctor`
verifies presence + hashes; one render per face confirmed by the operator;
fresh-clone story documented in one paragraph (clone → setup → doctor green).

---

## §3. Sequencing + boundaries

- **Order: A → (B and C in either order).** A first because B and C both end in
  gates, and those gates should run against a green baseline.
- **Wait for E1's merge before starting** (Part C touches E1's lane). Base =
  post-E1 `feat/54-arxiv`.
- Lanes: A = studio + episode-materializer-tests + episode-visuals-tests +
  possibly one exports-map line; B = episode-visuals; C = packages/image +
  hud-sm-shorts/public + Makefile + doctor. **Publish this file list** on
  arrival per the coordination protocol; the SpeechBubble stream (SB) runs in
  parallel in core/comic-primitives/comic-episodes — disjoint, but exchange
  lists anyway. `@sa/brand` is the one ASK-FIRST territory (wart #6, A1).
- Commits: one concern each, per-commit lint:ci + typecheck, gate before each
  merge step, `--no-ff` seam with a message that documents what changed and why.

## §4. Definition of done (whole SOW)
1. Platform `verify-full` fully green (twice), lore retired.
2. Overwide-equation canary green in the notation harness; TheoremBox
   proportional; both render-verified.
3. Fonts centralized per Part C DoD.
4. Handoff note filed: what changed, wart-registry updates (close #1/#2/#5,
   status on #6, #3 `fonts.mono` if touched — likely queued for the brand
   stream, record it), lessons banked.
5. Branch rebased onto current integration, gated, `--no-ff` merged on Master's
   clearance. No push without Master.

## §5. The one-line ethos
Make the instruments honest: a green gate that means green, a fit that fits,
fonts that provably exist — then every future stream inherits a platform it can
trust without lore.
