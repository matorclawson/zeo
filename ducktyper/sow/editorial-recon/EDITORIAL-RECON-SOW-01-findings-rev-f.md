---
sow: editorial-recon
project: ducktyper
rev: f
created: 2026-07-11
updated: 2026-07-11
supersedes: e
status: PROGRESS             # Master ruled both forks (this rev's inbound); cleared to BUILD the spine + first check
lifecycle: SELF-CORRECTION   # genre: this rev corrects a Master-ruled DECISION-RECORD (rev-e) against the bytes
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform
branch: main
last_host: riverar
last_head_sow_repo: ed85739                 # VERIFIED @ ER2-SOWS-BOOT-01 (origin/main contains it — durability green); rev-e was f2b8fd9
last_head_work_repo: 36187fe0              # VERIFIED @ ER2-BOOT-01; rev-e recorded 6614cb9f, +2 docs-only commits
issue_first: true
stream_renamed: EDITORIAL-DESIGN
ledger:
  - claim: "GEOM-LAYER SPLIT [finding, byte-grounded] — rev-e's 'safe-area over CompiledMoment[]' is THREE distinct things on the bytes, not one: (a) PLACED elements (characters/bubbles/notation panels) — rects computed at RENDER time by choosePlacement.ts + characterRect.ts, NOT in the IR, AND already safe-area-enforced there as an inviolable hard obstacle (impossible to lint at the artifact layer AND redundant to the solver); (b) AUTHORED structured geometry (diagram/container/textLayout) — real x/y/width/height fields ARE in the IR, so an artifact-layer off-canvas/safe-area check on these IS buildable; (c) NO gate-wired aggregate-lint host exists"
    state: FINDING
    commit: n/a
    check: "RESOLVED-BY reads ER2-RECON-02 + ER2-VERIFY-GEOM-01. Evidence: CompiledMomentSchema schema.ts:635-669 has no top-level rect (positions are semantic enums, schema.ts:181,207); authored geometry x/y/width/height at schema.ts:507-522,557-620; placement solver + safe-area obstacle at choosePlacement.ts:12,145 + safeArea.ts:11 + notationPanelLayout.ts:243; existing 'host' = episode-lint.ts (pacing-only, warn-only, exit 0, ungated, Makefile:481) and lint-moments (source-frontmatter .md validator)"
  - claim: "SELF-CORRECTION [mine, prior turn — named plainly per §14, not buried] — my ER2 turn-3 assertion 'the artifact carries NO render geometry' was TOO STRONG. The geometry read partially FALSIFIED it: authored structured geometry (x/y/w/h) IS present in the IR (schema.ts:507-620). Corrected form: the IR carries no resolved PLACED-element rects, but it DOES carry authored structured geometry. The verification gate did its job — it caught my own overclaim before it reached Master (§6 adversarial self-review; §12 Rev-5 'no conclusion filed against an unverified cause')"
    state: FINDING
    commit: n/a
    check: "RESOLVED-BY ER2-VERIFY-GEOM-01 S3: x/y/width/height field defs at schema.ts:507-620 falsify the sweeping form; absence of top-level rect on CompiledMoment (635-669) + render-time placement (choosePlacement.ts) confirm the placed-element form"
  - claim: "MASTER RULING [recorded, this rev's inbound message] — F-HOST: YES, building the gate-wired aggregate-lint spine IS in scope (build it NEW/clean, exit!=0 on violation; do NOT retrofit the warn-only episode-lint.ts). F-CHECK: authored-geometry safe-area is the FIRST check, proven on a known-good/known-bad fixture pair. Placed-element safe-area = resolved NON-ITEM (render-time + solver-enforced). Density/micro-moment budget DEFERRED to their own dependencies (frame-resolution / the micro-moment primitive, neither of which exists yet)"
    state: FINDING
    commit: n/a
    check: "RESOLVED-BY Master ruling (inbound). Binds the ARTIFACT-LINTER CHARTER build plan below and the scope boundary (§Master's boundaries)"
  - claim: "PLACED-ELEMENT SAFE-AREA = RESOLVED NON-ITEM [recorded so no later stream re-charters it] — do NOT lint placed-element (character/bubble/notation-panel) safe-area at the artifact layer: the rects are absent from the IR (render-time) AND the placement solver already guarantees safe-area clearance as an inviolable hard obstacle. If placed-element coverage is ever wanted, it is a RENDER-layer task (extend the dispatcher's obstacle check), a different stream shape — not this linter"
    state: FINDING
    commit: n/a
    check: "RESOLVED-BY Master ruling + choosePlacement.ts:12,145 (inviolable hard-obstacle clearance) + safeArea.ts:11 feeding it via notationPanelLayout.ts:243"
  - claim: "ARTIFACT-LINTER CHARTER [mine, EDITORIAL-DESIGN Stream 2] — RULED and cleared to build. The buildable-now artifact-layer linter, no LLMaLS dep, sustainability DoD"
    state: PROGRESS
    commit: n/a
    check: "BUILD (ruled): (1) NEW gate-wired aggregate-lint spine that walks CompiledMoment[] (clean contract, exit!=0 on violation — NOT a retrofit of episode-lint.ts); (2) FIRST CHECK reads the diagram/container/textLayout authored x/y/width/height (schema.ts:507-620) and flags off-canvas / safe-area-strip intersection via safeAreaObstacles(); (3) PROVE on a known-good/known-bad fixture pair (authored cell inside strips → pass; cell off-canvas or intersecting → red). GATE: make verify (§6a), green twice, then operator eyes on the flagged fixture. DoD (unchanged): operator TRUSTS a compiled episode/HUD is legible+correct without hand-checking every frame, REPEATABLY"
  - claim: "JOIN [carry-forward from rev-e, unchanged] — when Stream 1 lands LLMaLS-HUD + my artifact linter is done, the SOURCE-layer linter becomes ONE build for both products. Depends on LLMaLS-HUD being real"
    state: HELD
    commit: n/a
    check: "RESOLVED-BY: Stream 1 lands + artifact linter done. THEN source-layer linter (shared, one build) + source-expressible content items consolidate"
  - claim: "MOTION PALETTE [carry-forward from rev-e, unchanged] — grep-ban raw interpolate/spring/cubic-bezier across both renderers' @sa/motion imports, atmospherics-exempt. Coupled to neither stream"
    state: HELD
    commit: n/a
    check: "Independent source-grep; lands whenever. Done-check: lint reds on a fresh scene-local interpolate(; atmospherics Starfield passes"
---

# EDITORIAL-DESIGN — Rev F: the safe-area layer split — corrected, ruled, and now the build charter (SELF-CORRECTION)

> rev-f supersedes rev-e. rev-e (a Master-ruled DECISION-RECORD) cleared me to BUILD the artifact-layer
> linter, first cut = "safe-area via safeAreaObstacles() over CompiledMoment[]", on the premise that an
> aggregate-lint spine already existed as the host. Recon-before-build (ER2-RECON-01/02 + a targeted
> geometry falsification read, ER2-VERIFY-GEOM-01) found that premise does not survive the bytes. This rev
> records what the bytes say, self-corrects both rev-e and my own prior-turn overclaim, and — with Master's
> ruling now landed (F-HOST: yes; F-CHECK: authored-geometry safe-area first) — flips from an escalation to
> the corrected build charter. Status PROGRESS: cleared to build; worktree not yet provisioned.

## Self-correction, first and plainly (§14 — a correction is not a footnote)

Last turn I told the operator "the artifact carries no render geometry." **That was too strong, and the
geometry read I ran to check it partially falsified it.** The honest form: the compiled IR carries no
resolved rects for *placed* elements (characters, speech-bubbles, notation panels) — those are computed at
render time — **but it does carry authored structured geometry** (`x/y/width/height`) for diagram cells,
container boxes, and text layout (`schema.ts:507-522, 557-620`). I gated the escalation behind that read
specifically so an overclaim wouldn't reach a ruling; it worked, and Master affirmed the corrected picture.

## What the bytes say: rev-e's "safe-area over CompiledMoment[]" is three things, not one

`safeAreaObstacles(viewport, margins)` (`safeArea.ts:11-30`) is a **render-space** helper: it returns four
hard edge-strip rects and expects *candidate element rects* to test against them. Where those rects come
from splits the problem:

**(a) Placed elements — render-time, and already enforced.** Character / bubble / notation-panel rects are
computed at render by `choosePlacement.ts` and `characterRect.ts` ("computed IDENTICALLY by both dispatchers
so visual == obstacle can never drift", `characterRect.ts:58`). The solver already consumes
`safeAreaObstacles()` as an **inviolable hard obstacle** and rejects any placement that intersects it
(`choosePlacement.ts:12`, `:145`; wired via `notationPanelLayout.ts:243`). For placed elements a lint is
**impossible** at the artifact layer (rects absent) *and* **redundant** (the solver guarantees it).
`scripts/episode-lint.ts:11-14` states this design decision outright.

**(b) Authored structured geometry — in the IR, and checkable.** Diagram cells, container boxes, and text
layout carry authored `x/y/width/height` (`schema.ts:507-522, 557-620`), reachable from
`CompiledMoment.diagram / .container / .textLayout`. An artifact-layer check flagging an authored element
**off-canvas** or **intersecting the safe-area strips** IS buildable against the IR today — the real
checkable kernel of rev-e's safe-area intent.

**(c) No host exists.** rev-e's "aggregate-lint spine (chartered first) IS the host" is not on the bytes.
`scripts/episode-lint.ts` is a pacing walk over the IR that is **warn-only, always `exit 0`, ungated**
(`make episode-lint episode=<slug>`, `Makefile:481`). `packages/lint-moments` is a schema-derived
**source-frontmatter .md** validator (a pattern for the future source-layer linter, a different layer). No
gate-wired aggregate host to hang a check on. The HUD side is consistent: `VideoPropsSchema`
(`schemas/index.ts:207`) is semantic, never imports `@sa/episode-ir`, carries no geometry.

## The ruling (Master ruled — recorded; my leans were affirmed)

> **F-HOST — RULED YES.** Building the gate-wired aggregate-lint spine is in scope: it IS the artifact-layer
> linter's core, rev-e assumed it existed and it doesn't, so building it is building the chartered deliverable,
> not scope creep.
>
> **F-CHECK — RULED: authored-geometry safe-area FIRST.** It proves the spine end-to-end on data that genuinely
> exists in the IR, has the fewest dependencies (no render-time, no not-yet-existing primitive), and has a real
> falsifiable done-condition. Density/micro-moment budget come after (density needs a frame-resolution decision;
> micro-moment budget needs the primitive to exist).

### Master's binding boundaries (recorded — do not drift)

1. **Build the spine NEW and clean — do NOT retrofit `episode-lint.ts`.** That script is ungated-by-design
   (pacing warnings, `exit 0`); converting it to a hard gate would change its contract and entangle the new
   spine with an existing tool. Build the new aggregate-lint spine gate-wired (`exit != 0` on violation). If
   the pacing checks *should* later fold into the gated spine, that is a **flagged proposal**, not a silent fold.
2. **First check = authored-geometry safe-area**, proven on a **known-good / known-bad fixture pair** (authored
   cell inside strips → passes; cell off-canvas or intersecting a strip → reds). That is the spine's first
   done-check and proves the walk→check→gate path end-to-end before any second check is added.
3. **Placed-element safe-area is a RESOLVED NON-ITEM** — render-time and already solver-enforced. Recorded so
   no later stream re-charters it. If ever wanted, it is a render-layer task (extend the dispatcher), a
   different stream shape — flag, don't fold.
4. **Density / micro-moment budget come after** the spine is proven, each on its own dependency.

## What is unchanged / inherited (not re-litigated)

The rev-e north-star (SUSTAINABLE cadence; per-issue-manual-time reduction is critical path) and the LLMaLS-HUD
unlock (Stream 1, a different Claude) are Master-ruled and stand. My charter's spirit (artifact-layer linter,
buildable now, no LLMaLS dep, sustainability DoD) is intact; only rev-e's stated host and first check were
corrected. JOIN and MOTION-PALETTE carry forward HELD, unchanged.

## Discipline ledger (gaps the process caught, this stream)

- Recon-before-build reversed a Master-ruled plan detail — the intended value of §3, exercised.
- I gated the escalation behind a falsification read; it caught my *own* overclaim ("no geometry") before it
  was filed. Banked: a sweeping negative ("carries NO x") is exactly the claim to verify against field bodies,
  not a comment, before asserting it to a ruler.

## RESUME POINTER (the build plan — status PROGRESS, cleared)

Cleared to build. Next work, in order, ONE step per block:
1. **Provision the worktree (§10)** — `git worktree add ../sovereignagents-editorial-design -b feat/editorial-design-artifact-linter origin/main`, base `origin/main @ 36187fe0`; dedup `.env`; `npm ci`; `make link-fonts`; `make prisma-generate content-gen build-brand` (type-producers); one `verify`/`doctor`. Watch the type-starvation tell (§10) — if `make verify` reds with `no-unsafe-*` in foreign packages at 0 TS errors after producers run green, it's the lint-infra condition: escalate, do NOT touch foreign packages.
2. **Build the NEW gate-wired aggregate-lint spine** — a walk over `CompiledMoment[]` with a clean contract, `exit != 0` on violation, wired so `make verify` runs it. NOT a retrofit of `episode-lint.ts`.
3. **Land the first check — authored-geometry safe-area** — walk `.diagram/.container/.textLayout` authored `x/y/width/height` (`schema.ts:507-620`) vs `safeAreaObstacles()` strips + canvas bounds.
4. **Resolve edges BEFORE coding** — empty episode (walk over zero moments) → clean pass; a moment with no diagram/container/textLayout → skip cleanly; an authored element sitting EXACTLY on the safe-top line → decide inclusive/exclusive and encode it as a test case.
5. **Prove on a known-good/known-bad fixture pair**, `make verify` green twice, then operator eyes on the flagged fixture.
6. **HUD** parallel walk is semantic-only (no geometry) — its first check is schema/budget, not safe-area; scope later.

rev-a..rev-e remain the chain; rev-f is the corrected-and-ruled build charter.
