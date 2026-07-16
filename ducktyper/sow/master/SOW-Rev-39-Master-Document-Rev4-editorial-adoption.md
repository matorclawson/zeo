# SOW Revision 39 — The DuckTyper Master Document (canonical, self-contained, fresh-Claude handoff)

**Status:** 🟢 ACTIVE & AUTHORITATIVE. **Rev 39 = Rev 38 carried forward, plus THE EXECUTION EPOCH** — the first revision in this document's history where the delta is not new vision but *built, certified, shipped reality*. Between Rev 38 and this document: **eleven streams ran to completion AND MERGED** (five-stream integration; E1/E2 OpenCLAW engineering; PH1 platform hardening A/B/C; SB unified bubble; SEAM brand seam — all shipped, in-flight column now empty), **the gate went from lore-managed to fully green at full depth with a ZERO pin**, **the brand/engine seam went from doctrine (§28) to a field-proven descriptor system with a byte-identity proof**, **the bubble went from "still very brittle" (§29) to a single certified primitive with the CSS path deleted**, **fonts left git for a hash-manifested vault**, **main was promoted to and now carries the certified tip `1c0d6314`**, and **a governance layer above Master (Sparring Claude) reviewed the period and installed the content-gated spawn ratchet**. Rev 38's PART VII arcs are therefore RESOLVED and their outcomes folded into the state; the vision (Parts I–II), the method (Part V), and the research frontier (Part VI) carry forward with amendments flagged inline. This document supersedes Rev 38 and absorbs the running "Delta since Rev 38" addendum (Rev 3), which retires with this revision; a fresh "Delta since Rev 39" starts empty. (This is the epoch-closed state; an earlier same-session draft of Rev 39 predates SEAM's merge — this file supersedes it.)

**What Rev 39 adds over Rev 38, in brief:**
1. **PART IV (state) fully rewritten** — the board, the branch/desk map (two desktops, six branches, every one explained), the ratchet-gated queue, the honest debt ledger.
2. **§7.1 NEW — the spawn governance** (quiet mode, the content-gated ratchet, the verdict-repair category, the Sparring reporting layer, the operator task card S1→P1 in plain words).
3. **§28–§32 outcomes folded**: §29 SHIPPED (the bubble is single); §31 RESOLVED (the shared Equation primitive existed; its fit bug found and fixed); §28 BUILT (descriptor + two-brand proof; Gate 2b closing); §32 READY behind the ratchet; §30 unchanged (buffer-gated).
4. **Method additions (§16/§15.1)**: the generalized proxy rule (nine logged instances, one pattern), the certification standard (full-depth, double-run, pin attribution), the worktree ritual, embedded gates, A/A diagnosis, per-loader proof, the probe rule, v2-form IR identity, and the `sourceHash`/`compilerVersion` charter.

**Rev 4 delta (2026-07-10, this file):** folds in **Sparring's Remotion adoption map** as ratchet-queue entry 7 (the EDITORIAL ADOPTION) — RECON-GATED, not spawned: it spawns a read-only feasibility study (EDITORIAL-RECON) that verifies each adoption's premise against live bytes before any implementation, because every claim the map makes about our codebase is an unverified instrument until recon reads the ground. The map's ONE method item — the **motion-review protocol** (0/25/50/75/100% easing check) — lands immediately in §15.1 as a certification-technique addition (no recon needed; it's a review method over renders we already produce). The three adoption families (editorial verifier check family extending §26; seeded taste parameters seeding §27.5; micro-moments as a typed budgeted primitive) are recorded as recon targets, not commitments. Convergence note: the map is a **fifth independent derivation** of our closed-palette + measurable-defect + micro-moment doctrine (Alan from artisan practice) — adopted as compiled constraints, workflow rejected.
5. **Corrected ground truths**: four brand surfaces (Cosmovitral added — character-less; the descriptor's character axis is optional-by-construction), two desktops with a one-active-location protocol, the canonical remote (`sovereignagents` org, renamed from `localainet`), two worktrees not seven, `SA_MEDIA_ROOT` per machine, main promoted.

**Honesty clause (unchanged in spirit, updated in mechanics).** This is a snapshot; the live repo wins every disagreement. First actions of any cut: the §0 first-moves block. The gate is now expected FULLY GREEN at FULL DEPTH — any red anywhere is attributable and blocks; there is no known-red lore to consult, by design.

---

## CONTENTS
**§0 — How to use this document + ground truths**
**PART I · THE VISION** — §1 the soul · §2 the freeze line · §3 the studio boundary · §4 the engine/universe split *(amended: four surfaces; the seam is now real)*
**PART II · THE GOVERNANCE** — §5 business context · §6 invisible-compiler law · §7 the three buckets · **§7.1 spawn governance (NEW)**
**PART III · THE ARCHITECTURE** — §8 pipeline map · §9 package map *(amended)* · §10 character-continuity surface · §11 invariants *(amended #8)*
**PART IV · THE STATE (rewritten)** — §12 the board + the desk map · §13 live detail (SEAM; the queue) · §14 the roadmap *(Phase 1 = issue #1, now)*
**PART V · THE METHOD** — §15 core method · **§15.1 the certification standard (NEW)** · §16 banked failure classes *(extended)* · §17 structural-over-behavioral · §18 coordination · §19 operator & roles *(amended)* · §20 re-grounding *(amended)*
**PART VI · STRATEGY & RESEARCH** — §21–§27 carried forward condensed (Rev 38 remains the full-treatment archive)
**PART VII · THE ARCS, RESOLVED** — §28–§32 outcomes and what remains

---

## §0 — How to use this document

**Read order for a fresh Claude:** §0 ground truths → §1–§4 (what good is) → §5–§7.1 (whether your work runs at all — the ratchet decides) → §8–§11 (architecture) → §12–§14 (the board, the desk, your charter) → §15–§20 (how to work here; §15.1 and §16 are the law) → Parts VI–VII for direction. **If you are a stream Claude, your SOW chain in the sows repo is your primary charter; this document is the world it lives in.**

**First moves, every session (each its own paste):** `pwd && git rev-parse --abbrev-ref HEAD` (location assertion — wrong-tree-that-succeeds is the banked killer); `git status --short` (the ONLY tree truth — prompt `*N` glyphs lie); `git log --oneline -10`; `grep SCHEMA_VERSION packages/episode-ir/src/constants.ts` (expect `8`) before any IR-touching cut. New worktree? Run the full ritual (§15.1) before trusting any gate.

**Ground truths (the constants, corrected for Rev 39):**
- Target: dense technical source → ~70%-of-*Kurzgesagt* explainer episodes, generatable daily. Engine = **DuckTyper**; Prof Rod is its first universe; code namespace is still `@sa/*` (rename deferred; SPLIT road in §12).
- **Product now live end-to-end: OpenCLAW Daily** — one authored daily-post `.md` → tweet-spotlight HUD video + newsletter PNG from ONE source. **Issue #1 has not shipped; it is the entire critical path** (§7.1).
- **Repos & desks:** canonical remote = `git@github.com:sovereignagents/<repo>.git` (org renamed from `localainet`; redirects exist but are not guarantees — always canonical). **Primary desktop** (`riverar`): worktrees `sovereignagents-platform` (`feat/54-arxiv`) and `sovereignagents-seam` (the one active stream), plus the `sovereignagents-sows` docs repo; `SA_MEDIA_ROOT=/Users/riverar/Documents/SA_Media`. **Secondary desktop** (`rodrivera`): a plain clone; `SA_MEDIA_ROOT=/Users/rodrivera/Documents/SA_Media`; one-active-location rule — a stream works on ONE machine, hand-off by push→pull at a committed pause, never simultaneous.
- **Branches:** `main` = **`86ceb474`** (the epoch's final tip — SEAM's format atom is the last commit; the integration worktree `platform` now HOLDS main; ALL new worktrees cut from main) · `held/wp-rng-partition`, `held/dg-951-attention` (deliberately-held work, pushed) · that's it. `feat/54-arxiv`, `feat/seam-brand-descriptor`, `feat/seam-format-atom` all retired (deleted local + remote — their stories live in the merge seams). LS's `feat/ls-notation` was discovered ALREADY-MERGED (squashed 2026-06-18 as `aaffb5cd`) and its ref deleted; its 14-rev SOW chain remains at `sows/sow/llmals/`.
- **The gate:** `make verify-full`, platform worktree, run to completion, FULL DEPTH (the build stage runs — it never had before this epoch), expected FULLY GREEN, **pin = ZERO**. `SCHEMA_VERSION = 8`. Episode slugs are FULL filenames; HUD post slugs are DATES.
- Env quirks carried forward: `find`→`/usr/bin/find`; `cat` pages (use `sed -n`); zsh history-expands `!`; **pastes are inert one-liners — logic lives in downloaded scripts** (§16).
- **Operator = riverar/Rod.** Sows repo = the paper-trail home; **standing operator action: commit it — it is the last single-copy artifact in the program.**

---

# PART I · THE VISION *(carried forward; read Rev 38 §1–§3 for the full prose — the load-bearing content is here)*

## §1 — The soul: a compiler, not a generator
DuckTyper compiles simple text scripts into **deterministic, backend-agnostic educational animated episodes** (flat 2D sticker-cutout, ~70% Kurzgesagt), generatable daily, eventually unreviewed. Three locked theses: (1) **compiler, not generator** — same script in, same episode out; that property is what makes "the render is the verdict" and daily-unreviewed coherent; (2) **the sticker-cutout aesthetic is the enabling constraint** — flat vector with named addressable elements is what a compiler can hit at quality; (3) **daily/automated is the spec the engine makes possible, never a mandate to keep building the engine** (§5–§7). Forward form (Rev 34): the compiler is the current implementation of the **harness** — a typed IR a generative model authors programs against, verified before render; the renderer commoditizes, the harness is the moat.

## §2 — The freeze line
**Agentic to decide, deterministic to render.** Decisions (Loopy Louie loops, taste, asset blessing) live above the freeze; the instant a decision aligns it freezes into the IR; downstream is a compiler. Determinism is the moat because it is the precondition for a character you can attach to — consistency, not charisma, is what nobody else compiles. The freeze also disciplines the operator's perfectionism per-episode — and its dark twin is the Engine itself absorbing everything, which §7/§7.1 exist to prevent structurally.

## §3 — The movie-studio boundary
**Brief-in → MP4-out.** The brief is clean human markdown; acquisition is deliberately open; distribution is someone else's job. QuackVerse (the headless company) is the far horizon; DuckTyper is its render limb.

## §4 — The engine / universe split *(amended: the seam is now REAL)*
**The mandate stands: the engine renders a universe descriptor; it must not contain a universe.** What changed this epoch: **the descriptor exists.** `@sa/brand-descriptor` (a zero-dep, loadable-everywhere-by-construction package) parses brand YAML from `content/definitions/brand/` fail-closed into a frozen object; consumers declare colocated strict contracts; the HUD consumes it end-to-end; **two brands rendered from one unedited engine** (Gate 2: SA/Mator vs AIPE/Quackster), selection by explicit `--brand` job parameter that fails closed on unknown ids.

**§4.1 The surfaces are now FOUR** *(amended)*:
| Surface | Lead | World |
|:---|:---|:---|
| Sovereign Agents | Mator | Atomic-age retrofuturism |
| AI Product Engineer | Quackster | JRPG-alchemy |
| Prof Rod | Prof Rod | Blended |
| **Cosmovitral** | **none — character-less** | (facts pending from operator) |

**Not all brands have characters or use the comic engine** — some are HUD + logo/slogan only. Consequence, now structural: the descriptor's character axis is **optional-by-construction**; slices come in two flavors — *required-by-consumer* (formats, ground: absence throws loud at consumer load) and *presence-optional* (chrome, links: absence renders NOTHING — what a brand lacks simply isn't there, never inherited). An expressibility fixture (character-less, HUD-only descriptor parsing green) is the standing proof.

**§4.4 The Margin Rule** and **§4.5 the stress test** carry forward verbatim: *would this line render a children's-math universe AND an adult-pulp universe by swapping one descriptor, or would I edit code?* The posture updates: single-source + injection is no longer only a margin discipline — the descriptor is the built home; new brand facts go INTO it via a consumer contract, never inline. Dependency law (binding, ratified): **consumers import the engine; the engine imports no brand; brand reaches the engine only as validated descriptor data.** SPLIT road: seam (done) → MH → extraction (§12).

---

# PART II · THE GOVERNANCE

## §5 — Business context *(carried forward verbatim in force)*
D4 studio governance, D8 preemption, **D11 the hard guard** (no revenue outcome ever routes through the Engine), D16 distribution-is-the-moat. The flywheel needs *differentiated daily output*; the documented **#1 failure mode remains "~100% of time to studio infrastructure while zero comics shipped"** — and this epoch proved the failure mode survives excellent engineering: the engineering org completed its half of the critical path and kept running past the finish line (Sparring's verdict, accepted). The defense is now structural (§7.1), not vigilance.

## §6 — The invisible-compiler law *(verbatim)*
We compile for consistency; we must never look compiled. Sameness is determinism done thin; the cure is depth and authored variety above the freeze.

## §7 — The three buckets *(verbatim in force)*
Differentiation floor (with production) · cadence floor (minimum, when binding) · the long road (buffer-gated, last: `<6 ready comics → production sprint; ≥12 → long-road allowed`). Corrected preemption: `SA revenue > {production + its floor + minimum cadence} > everything else > long-road engine work`.

## §7.1 — SPAWN GOVERNANCE *(NEW — the Sparring layer and the ratchet)*
Installed after the period review by **Sparring Claude** (a strategic-review layer above Master: little Claudes report to Master; Master reports to Sparring; the operator decides). In force:
1. **Quiet mode:** in-flight streams run to chartered completion, zero scope growth, batched updates; the engineering org minimizes operator-relay demand.
2. **The content-gated spawn ratchet:** every new engineering stream requires a **named content artifact shipped since the previous spawn**. The ratchet keys on content, never on engineering completions. First unlock: **issue #1**.
3. **The verdict-repair exception:** a repair of the verdict system itself (a gate/instrument that lies) may proceed at zero buffer ONLY if it names the specific lie removed and carries a numeric definition-of-done (baseline=0; fonts=1 location; brands=1 source). Open-ended cleanup never qualifies. **Jurisprudence (the ledger Sparring requested):** exercised zero times; declined twice — once on principle (MH qualified at adoption; refused to lawyer the exception in the round it was granted), once on evidence (the fixture-prefix check, 2026-07-08: Sparring pre-cleared the category, a read-only recon then disproved the premise — no listing surface exists — and the item re-chartered as a design constraint instead). The standing rule the pair teaches: the exception's gate is *the shot actually depends on it*, proven by recon, never assumed.
4. **Master's output metric = issues shipped.** Currently **0**. Commits merged appear nowhere in the headline.
5. **The operator task card, in plain words:** **S1 = curate the X (Twitter) lists** that source OpenCLAW Daily — pure editorial judgment, operator-only, the canary. **S1 → P1 = produce issue #1**: author real daily-post `.md` files from those lists and run the (fully built, fully green) pipeline. **Line three (Sparring, at ratification): eyeball the `.env` triple** — DIRECT_URL / DATABASE_URL / NEXT_PUBLIC_SUPABASE_URL each carry two real values with last-wins choosing silently; it is the one debt item sitting UPSTREAM of the gate, in the layer this epoch proved can shadow truth. Nothing else on the board outranks these three.
6. **Promotion doctrine:** `main` advances by fast-forward from certified states, never calendars.

---

# PART III · THE ARCHITECTURE

## §8 — Pipeline map *(carried forward; two amendments)*
The Stage A–D map stands (Rev 38 §8). Amendments: **SP's spoken-form normalization SHIPPED** (materialize-time verbalizer; 925 is its stress fixture) — with one known integration gap: **bubble text does not route through the notation-narrator** (925 bubbles show raw `$...$` while floating notation renders correctly; queued, §12). **compile() purity stands lint-enforced**; the compiler's one known determinism wart is the `generatedAt` stamp (charter in §12 replaces it with `sourceHash` + `compilerVersion`).

## §9 — Package map *(carried forward; additions)*
Rev 38 §9 stands, plus: **`@sa/brand-descriptor`** (pure parse loader, zero deps, main entry pure with fs behind a `/node` subpath — the §4 seam's home); `packages/render-diagnostics/scripts/ir-identity/` (deep-diff-paths + strip-hash — the identity instruments); `fonts.manifest` at root (71 faces, sha256 — git carries the manifest, the vault carries the bytes; `make doctor` verifies). `@sa/comic-primitives` now hosts ONE bubble renderer (the CSS path is deleted). E1/E2 additions live in `hud-sm-shorts` (layout system, tweet-spotlight, `render-card.mjs`) and `@sa/image/sourceCards`.

## §10 — Character-continuity surface *(verbatim)* — bibles, `relationships.yaml`, `voice.yaml` SSOT, memory JSONL, `@sa/sa-agents` quarantined.

## §11 — Invariants *(all twelve stand; #8 amended)*
#8 now reads: brand facts live in the **descriptor**, validated fail-closed, consumed via colocated contracts; the two optionality flavors (§4.1) are part of the invariant; the §28.1 precedence + colocation rules are binding on ALL config (one home per value; no fallback chains; resolve-once frozen; content and deployment on separate paths — a lesson re-paid this epoch by the `.env` empty-shadow incident, §16).

---

# PART IV · THE STATE *(fully rewritten)*

## §12 — THE BOARD + THE DESK

### ✅ SHIPPED THIS EPOCH (all on origin, every merge double-certified, main promoted to the tip)
`a56af679` five-stream integration (grounding → WorldProps → SP → DG → HUD) · `412c61d0` OpenCLAW round (E2 HUD layout system + E1 tweet-card dual render — **P1's authoring path live**) · `1dd24d64` PH1-A baseline burn-down (**pin = ZERO**; four reds → four mechanisms → zero logic bugs; gate un-blinded to FULL DEPTH) · `377add36` PH1-B (KaTeX stale-denominator fit fixed; overwide canary; TheoremBox proportional) · `fa7b410b` SB (**the bubble is single**; CSS path deleted with its two-defect case file; probes at zero committed beside their fixes) · `e6648442` PH1-C (fonts → vault + manifest + doctor) = **the current tip = main**.

### 🟡 IN FLIGHT
**None** — the first empty in-flight column in this document's history. SEAM SHIPPED at **`1c0d6314`**: Gate 1 (sha256-identical migration), Gate 2 (two brands, one unedited engine, four selection constraints field-proven), Gate 2b (declared chrome / ground slice / social-watermark ticker; the byte-identity proof: SA's frame IDENTICAL through the entire migration at `a2a94008`, while the same engine renders AIPE unrecognizably different one YAML away). Three leak classes found only by a second brand on screen. One chartered tail remains — **SEAM's R6 format-vocabulary atom** (in-stream scope, small: pure `schemas/formats.ts`, registry/collections derive, closes W3/W4) — then the stream retires and the engineering org is fully quiet.

### 🟢 THE RATCHET QUEUE (nothing spawns until issue #1; ranked, re-rank at unlock)
1. **Golden episode (§32)** — trigger satisfied (SB landed); inherits SB's stress scenes.
2. **MH manifest hygiene** — SPLIT step 2; DoD: zero undeclared workspace imports.
3. **Colors-fork unification** — `@sa/brand` holds TWO live `colors` objects; deep-importers (comics, worldProps, preview) get the deprecated fork, barrel-importers get canon — **the repo renders two slightly different brands by import graph TODAY** (known-issue; nobody certifies brand-correctness against an unexamined import path). Post-SB trigger satisfied; SEAM's consumer map is the brief; eye-judged render verification across all consumers.
4. **Comic/compiler bundle** — CUT 2 (beat-08 shout clearance, honestly unresolved) + `organicBubble` schema-field removal (the deprecated field is a deliberate tripwire meanwhile) + the **`generatedAt` → `sourceHash`+`compilerVersion` charter** (ratified: staleness by content identity, not time; recompile-of-unchanged-source becomes byte-identical; the v2-form exclusion list shrinks to EMPTY; one re-bless event covers all three).
5. **Notation-narrator integration gap** — the narrator is MERGED (LS, squashed June 18) yet 925 bubbles render raw `$...$`; wire bubble text through it; render-verdict on 925.
6. Smaller verdict-repairs: materializer `actions.json` serializer churn (discard-never-commit meanwhile); school's build-time env validation (makes the gate env-dependent); vitest 2.x/3.x per-workspace drift; the **fixture-prefix filter — recon (2026-07-08) proved NO listing surface exists today (sole collection consumer = the cover-gen CLI; publishing is per-slug), so this is a DESIGN CONSTRAINT born WITH the first listing surface (newsletter index / site archive): fixture-prefixed posts excluded, part of that surface's DoD**; the Makefile `card` target.
7. **THE EDITORIAL ADOPTION (Sparring's Remotion map, RECON-GATED — added Rev 4).** Sparring produced a filtered adoption map from Alan's Remotion skill (a fifth independent derivation of our closed-palette + measurable-defect + micro-moment doctrine — convergence, not import). The binding filter Sparring set and I ratify: **adopt vocabulary/parameters/checks as compiled artifacts — a typed constraint, a lint, a descriptor/format fact, or a certification-method addition — NEVER as per-render craft labor** (we are compiler-mode, not artisan-mode; reject the per-video-subagent-review workflow wholesale). The map proposes three landing families: (A) an **EDITORIAL verifier check family** statically computable from the IR (words-on-screen ≤7 body/≤4 headline; type-size %H; exactly-one-element-mid-animation-per-frame; ASL bands; safe-area membership; micro-moment budget) — extends §26's geometric+temporal verifier with a third composition/pacing lane; (B) **seeded taste parameters** (pre-cue 4–8f, pacing bands, easing palette closed, entrance grammar, density caps) as the INITIAL frozen §27.5 parameter set the operator re-tunes from, not derives from zero; (C) **micro-moments as a typed, budgeted primitive category** (≤24f, one element, 2–4/episode, ≤1 wink — the §6 anti-sameness cure made structural). **BUT: every claim in the map about our current codebase is UNVERIFIED against live bytes** (that `@sa/motion` holds a closed palette; that the IR statically exposes words-on-screen/timing; that Speechmatics wordTimings are already in the IR for kinetic captions; that panels are clipped containers not absolute-inset-0). Per the proxy rule, a plausible claim about the repo is an instrument, not the ground. **Therefore this entry does NOT spawn implementation — it spawns EDITORIAL-RECON first** (charter: `EDITORIAL-RECON-Charter-Rev1.md`), a read-only feasibility study that verifies each adoption's premise against current bytes, sorts them into ready/needs-scaffolding/blocked, and returns a ranked, feasibility-graded implementation plan. Sparring's map is EDITORIAL-RECON's brief, not its conclusion. Sequencing after recon (Sparring's proposed order, subject to what recon finds): safe-area format-fact + lint → word-density/type-%H lints → kinetic captions behind D2-A's landed voice → micro-moment primitive category with the golden episode as its proving fixture → the editorial verifier family folds into the §26 roadmap. **The ONE immediate change Sparring routed as method-not-engineering (no ratchet slot, no recon needed): the motion-review protocol → §15.1** (below).

### 🔒 HELD (durable on origin, promoted from stashes)
`held/wp-rng-partition` (WP's rng partition + PatchPanel) · `held/dg-951-attention` (DG's attention figure; an intensity-ramp verdict awaits pickup).

### 🧊 DEFERRED *(carried)*: UD-2 descriptor extraction (largely superseded by the built descriptor — reassess at SPLIT); **SPLIT** (DuckTyper monorepo extraction) — road: seam ✅ → MH → extract; trigger hardened: **buffer ≥ the D4 threshold**, not merely consulted; dependency law per §4.
### ⚠️ LATENT DEBT *(updated)*: operator's `.env` triple (DIRECT_URL / DATABASE_URL / NEXT_PUBLIC_SUPABASE_URL each carry TWO different real values; last-wins is choosing silently — eyeball, keep one, re-propagate) · sows repo untracked (THE standing operator action) · `tokens.dead/` in live src · comment-mirror class in episode-visuals diagrams · narrator audition (never fabricate voiceIds) · office-hours 11 tests intentionally skipped (TICKET-OH-REDO).

## §13 — Live detail
Only SEAM carries live per-track detail; its SOW chain (Rev 1–7 + the Gate 2b design note, in `sows/`) is authoritative. Every completed stream's detail lives in its chain (SB5-01..12; PH1 UPDATE-001..009; E1/E2 handoffs Rev 2) — **the SOW chains are now the per-track sagas**; this document no longer duplicates them.

## §14 — The roadmap *(Phase 1 sharpened)*
**Phase 1 — The Daily Engine: the engine half is DONE.** Brief→MP4 works; one post-md → video + newsletter PNG; the gate is green at full depth; the seam renders any brand. **What Phase 1 now lacks is Phase 1's POINT: shipped issues. Exit = issue #1, then a cadence.** Phases 2–5 (agents/LL · cleanliness/SPLIT · RT/second-universe · the harness) carry forward unchanged, all behind §7/§7.1.

---

# PART V · THE METHOD

## §15 — Core method *(carried forward, one evolution)*
Grep first, live bytes win · design-first for cross-cutting decisions · one concern per commit, full committed standard (`lint:ci --max-warnings=0` + typecheck + tests) · every feature ships a fixture · the render is the only aesthetic verdict. Evolution: the tarball relay is retired; streams work in **per-stream worktrees with operator-run bash blocks**, merge via rebase-then-`--no-ff` from the platform worktree on Master's clearance, and **never push without Master**.

## §15.1 — THE CERTIFICATION STANDARD *(NEW — binding)*
- **The worktree ritual (any new worktree):** `git worktree add` (from main, post-arxiv) → copy root `.env` DEDUPLICATED (one home per key — empty declarations shadow real values under make's last-wins include) → `npm ci` → `make link-fonts` → one generation pass (or one `verify-full`) before per-commit lint tells the truth → `make doctor`. First block asserts location + all of it.
- **Certification** = platform-worktree `verify-full` to COMPLETION, full depth, every nonzero workspace exit enumerated from the full log, **TWICE** (variance check; zero variance is the expected norm since the flake class was retired). **Pin attribution:** record the pin at fork and at certification; any delta maps to named ledger commits. **Certification ends with eyes on frames.**
- **Embedded gates:** commit scripts run the full standard in-process; the commit is unreachable past a red.
- **The probe rule:** every committed probe/test names, in its header, the render-visible failure it predicts. A probe that can't name its render consequence doesn't get committed.
- **IR identity is v2-form:** byte identity modulo an EXPLICIT minimal exclusion list (currently exactly `$.meta.generatedAt`; the §12 charter shrinks it to empty). The list never grows by convenience — any new volatility gets A/A-diagnosed, its path named, the diagnosis cited. Tools in `render-diagnostics/scripts/ir-identity/`.
- **The motion-review protocol (NEW Rev 4 — adopted from Sparring's Remotion map as METHOD, not engineering; no ratchet slot, costs a handful of stills per certification).** Our stills-based "eyes on frames" is blind to the MOTION dimension — endpoints can look right while the easing between them is wrong. So for each key animation window, render stills at **0/25/50/75/100%** and check them as a sequence: (a) progression is non-linear (equally-spaced values mean linear snuck in — a defect, our easing palette is closed and excludes linear); (b) at 50% an ease-out is PAST its midpoint; (c) 25% differs visibly from start. **Any "no" is a defect, not a preference** — the easing is wrong even if the endpoints look correct. This extends the certification's eyes-on-frames from static composition to motion correctness, and it's the one Remotion-map item that needs no recon because it's a review technique over renders we already produce.

## §16 — Banked failure classes *(all Rev 38 classes stand; this epoch's additions)*
- **THE GENERALIZED PROXY RULE (the epoch's spine — nine logged Master instances, one pattern):** every derived signal — a diff, an exit status, a grep filter, a `tail` window, a script's green text, a pipeline's exit code (it is the LAST command's), prompt glyphs, a spawn menu, implicit SOW context — is an **instrument**, and *trusting a proxy without verifying the ground it summarizes* is the single failure wearing new costumes. **Proxies fail closed.** End-state proof over self-report; full-log enumeration over marker filters; a path error voids a block's ENTIRE output including trailing green text; assert location before trusting output. False REDS get the same treatment (A/A-diagnose against ground truth before believing the instrument in either direction — the flip's `generatedAt` false-red is the precedent). Instruments gate; **renders verdict**.
- **The fail-fast-masked stage:** a gate that fail-fasts at an early red silently never exercises later stages — verify-full's BUILD stage had never run in this project's life until the baseline hit zero. When you retire a red, expect the gate's newly-reached territory to hold latent failures that were always there.
- **The env empty-shadow class:** duplicated env declarations where an EMPTY later line shadows a real earlier value under make's last-wins include+export; Next's process-env precedence means no `.env.local` can rescue it. Cure: one home per key, dedupe as a class, and (operator) resolve two-real-values duplicates by judgment.
- **The stale-line-number edit:** never delete/patch by line numbers captured earlier — files change between blocks; match by CONTENT with must-contain asserts. Companions: anchored replacements never contain their own anchor; refuse-or-idempot (double-runs happen — survived four); marker-bounded deletions; numbered byte baselines (plain-paste strips blank lines); call-site replacements before declaration insertion.
- **The partial test update:** a behavior change lands, the author updates the sibling assertions they remember, misses one, and the miss fossilizes into "known red" lore (the retime red's true story). Baseline lore is retired; attribution replaces it.
- **Per-loader truth:** any bundled-context mechanism must be proven per-loader (vite transform/load double-wrap; esbuild's empty `import.meta.url`; webpack's colon-as-URI-scheme — three loaders lied three different ways under one green suite).
- **The eslint cache** replays stale verdicts across ANY type-environment change (generation, installs, tsconfig) — bust `node_modules/.cache/eslint` after each.
- **Render mechanics:** renders go through `make` targets (bare `npm run` silently falls back to repo paths — artifacts live in the VAULT, never the repo); Remotion stills of spring-entry components need `--frame` past the entry (frame-0 stills are silently blank); a render's brand/job parameters are logged and fail closed on unknown ids.
- **The second-brand exposure class:** a brand fact hiding in CONTENT or code is invisible to every green gate and even to byte-identical renders — *only a second brand on screen exposes it* (the wordmark leak; the decorative-chrome leak). Gate 1 proves a migration changed nothing; only Gate 2 proves the engine KNEW nothing.

## §17 — Structural over behavioral *(verbatim, plus)* the IR-design rules stand; add: optionality is typed (discriminated unions, two declared slice flavors), never null-checks scattered through consumers.

## §18 — Coordination *(updated)*: streams publish file-list lanes on arrival and exchange them; overlap goes to the operator BEFORE either side edits; `@sa/brand`-class shared surfaces are ask-first routed to their owning stream; per-track names stay mutually non-prefixing; schema owner + `SCHEMA_VERSION` discipline verbatim.

## §19 — Operator & the roles *(amended)*
The three roles stand (operator = eye/final verdict; Master = CTO, rules structure/sequencing/merges, enforces §7/§7.1, reports upward; implementers = recon→design→ruling→build→render→file honestly). **New above Master: Sparring Claude** (§7.1). The operator profile carries forward (conclusion-first, options+tradeoffs, disagreement when evidence warrants, anti-sycophancy is the assignment — *including upward*: when the operator's question presupposes an engine answer, sometimes the job is to reject the presupposition; the null-spawn lesson is banked). **Two desktops** per §0; the operator's eye remains the scarce resource — quiet mode exists to spend it on content, not relay.

## §20 — Re-grounding *(amended)*
(1) First-moves block (§0). (2) Read the newest stream SOWs in `sows/` — they are the live per-track truth. (3) The gate expectation is FULLY GREEN full-depth, pin ZERO — if you see a red, it is attributable, not lore; if you see the build stage fail, check env provisioning (§16) before suspecting code. (4) Buffer/ratchet check before ANY new engineering (§7.1). (5) Where this doc and the repo disagree, the repo wins; file the drift for Rev 40.

---

# PART VI · STRATEGY & RESEARCH *(carried forward condensed; Rev 38 §21–§27 is the full-treatment archive and remains valid)*
§21 the moat is IP + distribution + the consistency guarantee; plumbing commoditizes. §22 the harness thesis (renderer swappable; the constrained instruction set + verification layer is the asset). §23 the three-layer reliability envelope (constrained decoding — adopt, don't build · reasoning channel before the freeze · the geometric-temporal verifier + repair loop — OURS, the moat). §24 Code2Video learnings. §25 the one-shot horizon + the collision experiment (still the gate before solver work). §26 the Execution-Spatial Gap ("valid syntax does not yield valid geometry") — the verifier must be geometric AND temporal; invariant #12. §27 the spatial-resolver layer (Kiwi/Cassowary for static placement; SDE-GP for traversal; proposers propose, the verifier disposes; §27.7 the TS-vs-Python sizing test). **All of PART VI is direction, not a work queue; it licenses nothing the buffer and the ratchet haven't earned.**

# PART VII · THE ARCS, RESOLVED
- **§28 brand/engine seam → PARTIAL (SEAM, `1c0d6314`) — CORRECTED Rev 3.**
  SEAM built the descriptor, the fail-closed loader, the colocated contracts,
  and proved byte-identity **for the HUD render path** (SA unchanged through the
  migration, AIPE unrecognizable one YAML away). That proof is REAL — *for the
  HUD*. **It is NOT true for the engine as a whole.** ARCH-SEP's dependency-law
  audit (2026-07-09, verified bytes) found the render/comic/image layer still
  imports `@sa/brand` design tokens (colors/fonts/typography) AS CODE, broadly
  and mostly UNDECLARED: `render-remotion`, `image`, `comic-{slides,episodes,
  primitives}`, `office-hours-scenes`. So the sentence previously carried here —
  "the engine byte-provably does not know whose brand it wears" — is FALSE for
  most of the engine; it holds only for the HUD path SEAM actually migrated.
  **SEAM succeeded partially and was documented as total — a verdict-repair-class
  gap (documented-success ≠ actual-state).** The completion is chartered as
  SEAM-2 (brand-token-to-data across the render engine), verdict-repair priority,
  NOT queued hygiene. Until SEAM-2 lands, the brand/engine seam is HUD-only and
  every doc must say so. The third-party opportunity is NOT unlocked (a partner's
  brand would leak SA tokens through the comic/render path). §28.1's rules held
  where applied; they were simply not applied engine-wide.
- **§29 the single bubble → SHIPPED (SB).** One primitive, CSS path deleted, probes at zero, taste bar exceeded (the old branch's own tail also floated). Residue chartered: CUT 2; schema-field removal; the `$...$` item (which turned out to be §13.5's gap, not a bubble defect).
- **§30 Kiwi PlacementSolver → unchanged**: long-road, buffer-gated, behind the §25 experiment.
- **§31 shared KaTeX primitive → RESOLVED**: the shared `Equation` already existed in episode-visuals serving both pipelines; the real defect was its stale-denominator fit (fixed, canaried, PH1-B). The arc closes.
- **§32 golden episode → READY**, first in the ratchet queue; inherits SB's stress scenes; coverage-complete first, beautiful second.

---

**The one-line state of the world at Rev 39:** the machine is built, green at full depth, brand-agnostic, documented, and durable on two machines — and the only number that matters is still zero. **S1, then P1.** Ship issue #1; everything else on this board is waiting behind it on purpose.
