# SOW — SEAM-01: the brand/engine seam — **Rev 6**

## Revision line
Rev 1 charter · Rev 2 recon · Rev 3 rulings R1–R4 · Rev 4 Gate 1 + R5 ask ·
Rev 5 Gate 2 VERDICT + F-1..F-3. **Rev 6 (SEAM→Master): Parts 4 and 5
COMPLETE.** One ruling requested (R6: the vocabulary atom). One open
operator item (AIPE taste line — non-blocking, lands verbatim when given).
Next: rebase onto `377add36`, full-depth certification, merge sequence.

## §P4. PART 4 — executed as ruled
- **`664d34e0` (F-1/F-2):** `series` → OPTIONAL content metadata in all
  THREE schema homes (VideoBase; the second collection at cc.ts:451 which
  also carried `default("Sovereign Agents")` — a code-side brand default
  for a content field, removed per ruling; the hud union base), each field
  carrying Master's semantics sentence verbatim. DEFAULT_SERIES mirror
  deleted with its 8 fixture feeds (evidence: post-nameplate-fix, NOTHING
  rendered series). Gates incl. `content:gen` — additive-loosening proven
  against the real content build.
- **`2a2b1687` (W2/W1b):** fonts.ts mono aligned with canon (JetBrains
  stack). pillarMaps was absent from BOTH the tsup entry list and the
  exports map — build omission + manifest omission, both fixed, build gate
  proving dist/pillarMaps.{js,d.ts}. hud vitest comment truth-up (E2's
  wart-#6 note retired; the @sa/brand alias documented as TRANSITIVE via
  render-remotion). ./fonts and ./colors got NO entries per R1.
- **W2 render verdict: BYTE-IDENTICAL** (sha 98451911…, before=664d34e0 /
  after=2a2b1687, quick-tip 2026-04-03, frame 60). Finding: the mono slot
  had NO live reader — the lying token's only effect had been driving
  episode-visuals' CodeBlock to inline its own correct stack (its line-20
  comment confesses it: the import-that-lies-gets-reimplemented failure in
  the flesh). W2 closes as a drift-kill, render-proven zero regression.
  Evidence: vault seam-part4-w2/.

## §P5. PART 5 — docs/BRAND-SEAM.md committed
Carries everything §N.3 enumerated: the model, claimed-or-orphaned, slice
optionality + the expressibility fixture, the four field-proven selection
constraints, the three-loader corollary, the content-vs-brand line with the
series-nameplate tale ("Gate 1 proved the migration changed nothing; only
Gate 2 could prove the engine KNEW nothing"), FORK-COLORS with the full
consumer map + post-SB trigger, FONTS-DEEP-IMPORTS, F-1..F-3, remaining
surface, and the how-tos (add a brand = one YAML; add a format = engine
work that every descriptor must then satisfy or fail loud).

## §R6. RULING REQUESTED — the vocabulary atom (W3/W4 completion)
Concrete shape:
- New PURE file `packages/hud-sm-shorts/src/schemas/formats.ts`: exports
  `HUD_FORMATS` (literal tuple) + `VideoFormat`. Zero imports.
- Derivers: `schemas/index.ts` builds its `z.literal` set from it;
  `registry.ts` replaces its local FMT_* union (W4 closes) — SAFE on the
  node/tsx path because the atom is pure; `src/brand/descriptor.ts` imports
  it (HUD_FORMATS moves out, re-exported for compat — totality guard
  unchanged).
- `content-collections.ts` imports the atom via a NEW honest exports entry
  `"./schemas/formats"` on hud-sm-shorts (source-shipping, episode-ir
  precedent; hud currently has NO exports map — this adds the first,
  narrow entry). It must NEVER import schemas/index.ts, whose graph reaches
  React through the atmospherics remotion adapter (the F7 purity finding).
- W3 then completes: collections' video schemas derive their format
  literals from the atom instead of hand-mirroring (its own comment already
  documents the mirroring intent).
Scope note: this touches registry (node path), schemas, cc.ts — mechanical
but four-file; SEAM proposes it as ONE commit with embedded gates incl.
content:gen + a still-render smoke. Approve/amend; SEAM builds on ruling.
(If Master prefers it deferred past merge as a follow-up cut, SEAM has no
objection — W4 is half-closed already and nothing regresses by waiting.)

## §RB. REBASE PLAN (§N.4, updated per broadcast)
Target `377add36` (was 1dd24d64; PH1 Part B landed — Equation fit fix +
overwide canary). Procedure, the paranoid way: fetch; ASSERT the local
base ref equals 377add36 by SHA (never trust "up to date" — the lesson
from PH1's paste); rebase; full re-gate; then platform `verify-full`
full-depth. **B1 caveat acknowledged:** ConceptOfTheDay verdict frames
re-rendered post-rebase may legitimately shift geometry (the Equation fit
fix landing). Judged for correctness, not byte-parity with vault stills;
any shift recorded here as B1-attributed, not re-diagnosed.

## Open items
1. Operator's one-line AIPE taste verdict (non-blocking; appended verbatim
   on receipt; retunes = YAML + re-render).
2. R6 ruling (atom: build now vs follow-up cut).
3. Rebase + certification + merge on Master's clearance.

## State pointers
Branch `feat/seam-brand-descriptor`: 412c61d0 → 60e6246b (P2) → e386f159
(P3/Gate1) → 7ee2567d (Gate2) → 664d34e0 (P4-A) → 2a2b1687 (P4-B) →
[Part 5 doc commit at tip]. Tree clean, nothing pushed, all gates green.
Vault: seam-gate1/, seam-gate2/ (both generations + constraint1 log),
seam-part4-w2/. SOW chain Rev1–Rev6 complete.
