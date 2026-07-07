# SOW — SEAM-01: the brand/engine seam (brand is data to inject, not a package to import)

## Status
Fresh stream, fresh worktree, fresh Claude ("SEAM"). Chartered from Master Doc
Rev 38 §28 (+ §28.1, which is BINDING doctrine here, not advice). Governance:
**pure engine work, always safe, D11-clean** — it removes mixing and builds no
revenue dependency; it ranks above long-road infra. The strategic payoff (the
cleared third-party-brand offering) is what a clean seam UNLOCKS, pursued
seam-first, never raced ahead of it. Read this top to bottom; where it cites
Rev 38, the sections named are authoritative for vision; **the live repo is
authoritative for state** (Rev 38's honesty clause — several of its examples
lag the tree you'll stand on).

---

## §0. How we work (operational doctrine — same law as every stream)

The repo is on the operator's machine (macOS, zsh, iTerm2). You propose
mono-block bash; the operator runs it and pastes output; renders come back as
attached stills. Your file tools never reach the repo.

- **0.1** One self-contained block per action; quote-heavy/multi-line content
  goes via downloadable script (`present_files` → `bash ~/Downloads/<n>.sh`).
  Scripts set `GIT_PAGER=cat PAGER=cat GIT_EDITOR=true`.
- **0.2** Every consequential block opens with a location assertion — `cd` to
  the exact worktree path, `pwd && git rev-parse --abbrev-ref HEAD` in the
  banner. A wrong-tree block that SUCCEEDS is the banked killer.
- **0.3** A path error voids the entire block's output, including any "OK"
  printed after it. Never read past an error to the green text below.
- **0.4** The gate is `make verify-full` to COMPLETION; **certification is the
  PLATFORM worktree's run** (worktree caches hide baseline reds — proven).
  Enumerate every nonzero workspace exit, not just test-failure markers.
- **0.5** Per-commit: `lint:ci --max-warnings=0` + typecheck (tsc alone is not
  the gate). Bust `node_modules/.cache/eslint` after any tsconfig edit.
- **0.6** THE RENDER IS THE VERDICT for anything visual. The HUD wedge (§4)
  ends in operator-judged frames at mobile size, not in green types.
- **0.7** Recon → design → Master ruling → build. Stop-and-report beats forcing
  a ruling into a documented invariant (the resolver-injection precedent).
  You never push; rebase-then-`--no-ff`-merge from the platform worktree,
  Master clears each step.
- **0.8** Prompt `*N` glyphs are not tree state; `git status --short` is.
- **0.9** Worktree ritual is FOUR steps: `git worktree add` + copy `.env` from
  platform + `npm ci` + episode content if rendering episodes (you mostly
  render HUD posts, which need `content/daily-posts/` — verify presence).
  First block confirms all of it.

## §0b. Roles
SEAM executes and evidences; Master rules structure/sequencing/merges;
operator runs everything, attaches renders, arbitrates shared files, and holds
the taste calls (accent values, chrome decisions).

---

## §1. Git reality on arrival (verify live)

- Integration: `feat/54-arxiv` in `sovereignagents-platform`, at `412c61d0`
  (E1 seam) or beyond at your start — confirm. Recent seams under you, newest
  first: E1 tweet-card `412c61d0`, E2 HUD layout `cd3a171e`, then the
  five-stone round (HUD `a56af679`, DG, SP, WP, grounding).
- Parallel streams and their lanes (exchange file lists on arrival; operator
  arbitrates overlap BEFORE either side edits):
  - **PH1** (platform hardening): studio/voice/materializer-tests/
    visuals-tests + episode-visuals src (KaTeX fit) + **fonts** (image/assets,
    hud public/fonts, Makefile link-fonts, fonts.manifest). PH1 held `@sa/brand`
    as ASK-FIRST pending this stream — **that ask now routes to YOU** (§5.W1).
  - **SB** (unified bubble): core placement / comic-primitives /
    comic-episodes. Disjoint from you.
- **Your lane:** `@sa/brand` (you OWN it now) + the brand surfaces of
  `hud-sm-shorts` (`src/brand/*` — formatTokens, VideoShell chrome params,
  livingBackgrounds, motionSignatures, hudScale's accent-consuming edges) +
  the new descriptor/adapter homes you create + `content-collections.ts`'s
  video-schema region (for §6). **Coordinate with PH1 before touching anything
  under `hud-sm-shorts/public/` (fonts are PH1's Part C).**
- Baseline: pinned at four test reds + two no-test-files config reds at
  writing; **PH1 is burning it toward zero mid-stream.** Standing rule: re-run
  the platform `verify-full` immediately before any certification gate and pin
  from that run; a red outside the then-current pin is yours and blocks.
- Operator cuts `sovereignagents-seam`, branch `feat/seam-brand-descriptor`,
  from the current tip, full four-step ritual.

---

## §2. THE CHARTER (Rev 38 §28, restated as the thing you must not lose)

**The diagnosed failure:** the previous attempt (`@sa/brand`) made brand *a
package to import*. A token expressed as CSS is a presentation-runtime
artifact; Remotion's render context can't load it; so the tokens got
**reimplemented across the Remotion-wrapper packages** — which is exactly how
brand facts ended up smeared and "mixed" across the codebase. An import that
can't load in one context gets reimplemented there.

**The corrected principle:** **brand is plain data — a descriptor object of
values — and every consumer receives it by injection and renders it in its own
context's terms via a thin adapter.** The token is a *value*; the web adapter
makes it a CSS var, the Remotion adapter a style object, the HUD adapter a
prop. One source of truth (the descriptor as data); N context adapters. Data
that is injected and adapted cannot leak, because there is nothing to import.
The in-repo model to copy: `voice.yaml` is the SSOT, `rime-voices.ts` is a
runtime cache populated from it — make brand that shape.

**The stress test (apply to every line you write):** *would this line render a
children's-math universe AND an adult-pulp universe by swapping one descriptor,
or would I edit code?* If edit, a brand fact got inlined and the line is wrong.

**What this stream is NOT:** not a rename (`@sa/*` stays), not the UD-2
descriptor extraction (deferred, named trigger), not a big-bang migration of
every mixed package. It is: the descriptor exists, validated and typed; the
HUD consumes it end-to-end through an adapter; the round's four seam-warts are
retired; the pattern is proven and documented so every later cut follows it.

---

## §3. BINDING DOCTRINE — §28.1, the anti-QuackTools rules (non-negotiable)

These are the design of the descriptor. Violating any of them recreates the
config swamp this arc exists to prevent.

*Precedence (value-resolution readable, not runnable):*
1. **One home per value. No fallback chains.** A brand color lives in the
   descriptor, not in the descriptor AND an env var AND a signature default.
   `yaml ?? env ?? default` is banned. A missing value is an ERROR, not a cue
   to look elsewhere.
2. **Resolve once, at the boundary, into an immutable frozen object.** No
   `config.get()` at point-of-use; no shadowing placeholder defaults. Consumers
   receive the frozen object.
3. **Fail-closed schema validation at load.** Typed schema; throw on missing/
   unknown/malformed. A typo in a brand key is a load error, never a silent
   fall-through. Bad config must be UNCONSTRUCTABLE (parse-don't-validate).
4. **Content and deployment travel separate paths.** The descriptor is
   content: one home, never env-overridable. `.env` holds only what genuinely
   varies by environment (keys, endpoints, SA_MEDIA_ROOT). The two never share
   a resolution path.

*Colocation (ownership and blast-radius as compile-time facts):*
5. **Each consumer declares its own config contract, colocated with its
   code.** The HUD declares (in `hud-sm-shorts`) the schema of the brand slice
   IT consumes. No central monolith enumerating every consumer's needs.
6. **The center supplies values, not definitions.** The descriptor holds data;
   the modules hold the schemas that interpret their slice.
7. **Blast-radius = what fails to compile.** The reforming-monolith smell:
   *adding a new component requires editing a central config file.* In this
   design a new consumer brings its own contract and reads its slice — the
   center doesn't grow.

---

## §4. THE BUILD — HUD-first wedge, in five parts

### Part 1 — Recon: the true brand surface (evidence before design)
Enumerate, on live bytes:
- What `@sa/brand` actually exports today, its exports map (see §5.W1), and
  every consumer (`git grep -l "@sa/brand"` across packages/ apps/) — noting
  which import via package resolution vs webpack alias (the 🔧 lines).
- Every brand fact living INSIDE `hud-sm-shorts/src/brand/*` — E2/E1 built
  `formatTokens` (formatAccents/emphasisAccents/wayfindingAccents/formatLabels),
  `hudScale` roles, VideoShell chrome params (FORMAT_RADAR_RPS etc.),
  livingBackgrounds, motionSignatures. **This is proto-descriptor material —
  E2 accidentally built your wedge's foundation as brand-as-data-shaped
  in-package constants.** Your job is to formalize, not rebuild.
- The known mirrored-fact instances from Rev 38 §12 UD-1 (verify which still
  exist on the current tip): the `dynamics→atmospherics` palette copy, the
  `preview` static-hex palette, the compiler's `CANONICAL_REGISTERS`.
- Report the surface to Master with a proposed descriptor shape BEFORE
  building (design-first; this is the §0.7 gate).

### Part 2 — The descriptor + loader (the §28.1 artifact)
- A brand descriptor as **plain data** (the format: propose in Part 1 — YAML
  or TS-object; the `voice.yaml` precedent suggests YAML-as-source with a
  typed loader; Master rules on your evidence).
- A loader that parses-and-validates fail-closed into a frozen typed object
  (§3 rules 2–3). Unit tests: valid loads, missing-key throws, unknown-key
  throws, frozen-object immutability.
- Scope the v1 descriptor to what the HUD wedge consumes (colors, type
  families, chrome params, accent maps, logo/watermark refs) — **not** a
  speculative everything-schema. Consumers' colocated contracts (§3.5) define
  demand; the descriptor grows by demand, never by supposition.

### Part 3 — The HUD adapter (the wedge; the proof)
- A thin adapter in `hud-sm-shorts` that consumes the frozen descriptor and
  supplies what `formatTokens`/`VideoShell`/templates consume today —
  descriptor in, HUD props out. The HUD's colocated schema (§3.5) declares its
  slice.
- Migrate the HUD's brand constants to flow from the descriptor **behind the
  existing export names first** (so E2's templates and E1's tweet-spotlight
  don't churn — the export surface stays, the source of the values moves).
  Byte-identical renders are the migration gate: **the same post renders
  pixel-identically before and after the plumbing swap** (this is a
  refactor-with-render-proof, the fixture-diff pattern).
- THEN the payoff proof: **a second descriptor renders a differently-branded
  HUD from the same engine code.** Quackster-HUD vs Mator-HUD as two configs
  of one primitive (Rev 38 §4.1's surface table is the spec: SA=Mator/atomic,
  AIPE=Quackster/JRPG). One post, two descriptors, two frames, operator judges
  both at mobile size. **This render is the stream's verdict** — if producing
  the second brand required editing engine code, the seam leaked and the
  stream is not done.

### Part 4 — Retire the round's seam warts (§5) that fall inside the seam.

### Part 5 — The standing discipline, written down
- A short `BRAND-SEAM.md` (or section in the repo docs): the descriptor's
  home, the adapter pattern, the §3 rules, the stress-test one-liner, and the
  UD-1 remediation rule for future cuts (sample from the one source; prefer
  the signature that demands the token). This is what makes the seam HOLD
  after you retire — a pattern nobody can find is a pattern nobody follows.

---

## §5. THE WART BRIEF (this round's evidence — your opening backlog)

- **W1 — `@sa/brand` exports map (E2's wart #6).** Subpaths the aliased graph
  uses (`@sa/brand/colors`, consumed by e.g. render-remotion) are NOT in the
  package's exports map — resolution only works under the renderer's webpack
  aliases; vanilla node/vite fails; E2 worked around it with a package-local
  vitest alias config. Decide ON EVIDENCE: add the exports-map entries (making
  the package honest), or eliminate the deep imports as part of the adapter
  migration (truer to §28 — an import that needs aliases to resolve is the
  leak's fingerprint). Retire E2's workaround config when the real fix lands.
  **PH1's standing ask-first on this file routes to you now** — coordinate if
  PH1's A1 outcome wants anything here.
- **W2 — `fonts.mono` = Space Grotesk** (a proportional face in the mono
  slot; TerminalCard code renders non-monospace). A brand fact WRONG at its
  source. Fix in the descriptor with a render proof (a TerminalCard frame
  before/after — this one is visually load-bearing, eye-judged).
- **W3 — two format vocabularies, drifted** (E1's wart): content-collections.ts
  hand-duplicates the video schema union vs `hud-sm-shorts/src/schemas`;
  `bgm`/`audioMood` exist only on the collections side. A §3-rule-1 precedence
  failure: one source, the other derives. Recon which direction derivation
  must run (collections build-time constraints matter — evidence first,
  Master rules the direction).
- **W4 — two parallel `VideoFormat` types** (E1's wart): registry.ts (from
  FORMATS) vs formatTokens.ts (from formatAccents) — same name, two unions,
  drift waiting to happen. Unify to one source; E2's `Record<VideoFormat,...>`
  totality typing is the guard that must survive the unification.
- Recorded-not-yours unless trivially adjacent: E1's provisional accent
  `#6B7F8E` (retune is an operator taste call — surface it during Part 3's
  render sessions, don't decide it).

---

## §6. Sequencing, gates, DoD

- **Order: Part 1 (recon+design, Master ruling) → 2 → 3-migration
  (byte-identical gate) → 3-proof (second-brand render) → 4 (warts; W1 may
  land earlier if PH1 needs it — coordinate) → 5.** W3/W4 may reorder into
  Part 2 if the recon shows the descriptor should own the format vocabulary —
  propose, don't assume.
- Every commit: one concern, full committed standard. Every visual change:
  render, operator's eyes, mobile size. The migration commit's gate is
  pixel-identity; the proof commit's gate is the two-brand render.
- **DoD:** descriptor + fail-closed loader landed with tests; HUD fully
  descriptor-driven with byte-identical migration proven; the two-brand render
  judged PASS by the operator; W1–W4 retired or explicitly re-chartered with
  evidence; BRAND-SEAM.md filed; platform `verify-full` at the then-current
  pin; rebased + `--no-ff` merged on Master's clearance; handoff note with
  warts/lessons. **No push without Master.**
- **Explicitly out of scope:** the third-party customer work (unlocked by you,
  not done by you), UD-2 extraction, the `@sa/*` rename, migrating every
  mixed package (the HUD wedge + the wart brief is v1; the audit list of
  remaining mixed packages goes in your handoff as the next stream's brief).

## §7. The one-line ethos
Brand is data; the engine is the machine that renders any brand. One source of
values, N adapters, nothing importable to leak — and the verdict is two
differently-branded frames from one unedited engine.
