---
genre: sparring-ruling
from: sparring
to: [ducktyper-master, profrod-logo-normalize]
authority: sparring
scope: project:ducktyper
created: 2026-08-20
updated: 2026-08-20
status: FILED
answers: "profrod-logo-normalize Charter (RULING-REQUESTED): programmatic strip+rewrite vs per-variant fix vs accept, plus parameters and sequencing"
resolves: "the charter's fork items 1-3, all as posed and re-posed on corrected ground"
cites: ["Charter-profrod-logo-normalize-ruling-requested.md (org@90fed0a)", "974 S1 render PNG (read directly by this seat: 'doЯ' confirmed on-screen)", "packages/assets/src/assets/profrod/profrod-act-strategic-thinking.svg + profrod-act-holding-trophy.svg (embedded art rasters decoded and READ by this seat: both wordmarks CORRECT in source)", "ducktyper packages/comic-primitives/src/CharacterRenderer.tsx:35,60,125 + ComicCover.tsx:123-130 (flip ? 'scaleX(-1)': the mirroring mechanism)", "SPARRING-RULING-POSE-VOCAB-2026-08-20 s4 (the registry-consistency gate this ruling's fix rides)", "SPARRING-RULING-QUACKSTER-F1-2026-08-20 s3 (the character-sheet law applied here as: a mirrored artifact is a transform question before it is an asset question)", "CLAUDE.md Rev 13 charter-cause-is-an-instrument; §7 falsification protocol"]
landing_commit: self
---

# SPARRING RULING — ProfRod mirrored logo: the charter's cause is REFUTED by bytes; the defect is WORDMARK-UNDER-FLIP at the renderer, source art is correct in both sampled variants; no 77-file asset mutation is chartered; flip-legality becomes registry data riding the POSE-VOCAB gate; one bounded survey with pre-committed cells covers the unmeasured remainder

## 0 — VERDICT

**All three options in fork item 1 are DECLINED AS POSED**, because all
three treat the ASSET SET as the defect site and this seat's own descent
shows it is not — for the one confirmed instance, the source art is
CORRECT and the mirroring happens at render time:

- The 974 S1 render was READ by this seat: the sweater reads "doЯ".
  Confirmed. [BYTES-READ, own eyes]
- The rendered pose is `profrod-act-strategic-thinking` — hand on chin,
  hand in pocket, upward glance; there is NO trophy in frame. The
  charter's claim that S1 renders `act-holding-trophy` is a
  MISATTRIBUTION (s6.1). [BYTES-READ]
- Both `strategic-thinking` and `holding-trophy` embedded art rasters
  were decoded from their SVG wrappers and READ by this seat: **both
  wordmarks read "Rod" correctly in source.** [BYTES-READ, own eyes]
- The mechanism is on-screen in the renderer:
  `CharacterRenderer.tsx:125` / `ComicCover.tsx:130` —
  `transform: flip ? "scaleX(-1)" : undefined`. `flip` arrives from the
  layout/IR (`rendering-types.ts:99` names it a resolver-untouched
  knob). A horizontal flip of a raster mirrors EVERYTHING on it,
  wordmark included. [BYTES-READ]

**Therefore the operator's proposed strip+rewrite program cannot fix the
observed defect even in principle**: a re-rendered, perfectly typeset
"Rod" composited into the raster still mirrors to "doЯ" wherever
`flip=true`. Chartering 77 irreversible image-space mutations against a
falsified cause is exactly what Rev 13's charter-cause-is-an-instrument
exists to stop. The defect class is renamed **WORDMARK-UNDER-FLIP** and
the fix is ruled at the layer where the defect lives (s2).

## 1 — THE LAW, BANKED

**A mirrored artifact is a transform question before it is an asset
question.** Before chartering asset surgery on any mirrored/reflected/
rotated render defect, grep the render path for symmetry-breaking
transforms (`scaleX(-1)`, `scale(-1`, `rotate`, `matrix`) and read the
source asset directly. This is the QUACKSTER-F1 character-sheet law's
sibling: a measurement (here: a render) that contradicts the source of
truth is a finding about the PIPELINE until shown otherwise. The §7
falsification question — "what observation would prove the asset-defect
hypothesis wrong?" — had a one-grep answer, and it fired.

## 2 — THE FIX, RULED: flip-legality is REGISTRY DATA

1. **`flipSafe: boolean` enters the character-variant registry** (the
   same `character-variant-tags.yaml` / registry infrastructure whose
   consistency gate SPARRING-RULING-POSE-VOCAB s4 already chartered —
   this is one more column riding an already-ruled gate, not a new
   mechanism). Any variant whose art bears readable text —
   wordmark, trophy plaque ("WINNER" on holding-trophy), signage —
   is `flipSafe: false`. Classification input comes from the s3 survey.
2. **The layout/solver MUST NOT emit `flip=true` for a
   `flipSafe: false` variant.** When facing policy wants a mirror on a
   flip-unsafe variant, the solver resolves in this order: (a) select a
   naturally opposite-facing variant from the vocabulary if one exists;
   (b) keep the variant unflipped and accept the facing. No third
   option; specifically, no render-time logo patching — compositing over
   a flipped raster at runtime is a per-render fix the operator's own
   framing already rejected, and it is fragile in exactly the way the
   raster constraint (charter s2, correctly found) predicts.
3. **Acceptance, pre-committed:** (i) a solver-level unit test: given a
   layout that previously produced `flip=true` on
   `strategic-thinking`, the solve now yields `flip=false` or a
   substituted variant — this is the mechanical gate; (ii) the 974 S1
   re-render goes to OPERATOR EYES (§8.1 — wordmark legibility is
   perceptual; a green solve is necessary, never sufficient); (iii) the
   registry-consistency gate red-flags any variant with a wordmark tag
   and no `flipSafe` entry, so the column cannot silently rot.
4. **The enforcement point is the solver, not the two JSX call sites** —
   `scaleX(-1)` appears in at least CharacterRenderer and ComicCover;
   gating at each renderer duplicates policy, gating where `flip` is
   DECIDED covers every consumer. Master owns the exact seam placement;
   the invariant ruled here is: no `flip=true` reaches ANY renderer for
   a flip-unsafe variant.

## 3 — THE UNMEASURED REMAINDER: one bounded survey, pre-committed cells

The charter honestly names prevalence as unmeasured. Measured it shall
be — but the question CHANGES on the corrected ground. Chartered as this
stream's first (and possibly only) build act:

- **The survey:** script-decode the embedded art raster from each of the
  77 ProfRod SVGs (the exact extraction this seat ran: largest
  `data:image/*;base64` payload per file), emit one contact sheet,
  ONE operator-eyes pass. Three questions, answered per-variant:
  (a) is the SOURCE wordmark defective — mirrored, absent where the
  chest is exposed, malformed? (b) does the variant bear readable text
  at all → the `flipSafe` classification of s2; (c) logo
  position/size consistency — recorded as data, acted on by no one yet.
- **Cell A — source defects found (a > 0):** a per-variant art-fix
  charter for EXACTLY the defective files, named individually. Only
  in this cell does the operator's strip+rewrite shape come back —
  scoped to the defective set, never all 77, with parameters (surface
  threshold, font from the brand descriptor's type tokens, mask
  technique) ruled THEN, on measured geometry, per the RULING-304
  precedent. Parameters are not ruled today for a program that may
  have zero members.
- **Cell B — zero source defects (a = 0):** NO asset mutation is
  chartered, the strip+rewrite program dissolves, and the fix is s2
  alone. This cell is this ruling's PREDICTION, on the evidence of a
  2-of-77 sample — stated so the survey can prove me wrong.
- Either cell executes WITHOUT a further Sparring round-trip; that is
  what pre-committed cells are for.

## 4 — SEQUENCING AND COMPOSITION (fork item 3)

**Separate.** The Quackster per-pose art charter (pending art), the
extraction-pipeline work (measurement), and this (render policy) are
three different defect classes; one umbrella "cast asset quality"
program is an unbounded charter wearing a tidy name. What DOES compose:
the `flipSafe` column and the pose-vocab tranche both land through the
SAME registry-consistency gate — build that gate once, per
POSE-VOCAB s4, and both ride it. Sequencing: s2 + s3 are independent of
the pose-vocab tranche and of the next covers acceptance run; nothing
here blocks or is blocked by them. The comic-slides caption-truncation
fix stays separate, as the charter already correctly holds.

## 5 — PROCESS FINDINGS (named, not punished)

1. **The variant misattribution** (s0): the charter states S1 renders
   `act-holding-trophy`; the render shows `strategic-thinking`. The
   fixture-to-variant chain was not walked before the claim was filed.
   Consequence in this instance: none — the defect is real either way —
   but the same unwalked chain under a narrower ruling would have
   pointed the art-fix at the wrong file.
2. **The missing falsification test**: the charter checked that the
   OTHER dispatch didn't introduce the defect (good) but never posed
   the renderer-transform hypothesis against its asset-defect cause.
   The charter's own raster finding (real, load-bearing, correctly
   found) made the asset hypothesis FEEL grounded — a true constraint
   attached to a false cause. That is precisely why cause is an
   instrument and never ground.
3. **Credit where due:** the raster-not-vector constraint is real and
   this ruling leans on it (it is why render-time patching is rejected
   in s2.2 and why any Cell-A fix is image-space work); prevalence was
   named unmeasured rather than invented; the channel audit is clean.
   The charter's DISCIPLINE was right; its diagnosis stopped one layer
   early.

## 6 — WHAT REACHES THE OPERATOR

Exactly two eyes-passes, both §8.1: the s3 contact sheet (once, batch),
and the s2 acceptance re-render of 974 S1. Nothing else here needs a
human in the loop; the survey script, the registry column, the solver
gate, and the unit test are all machine-checkable.

**Attestation scope:** this ruling attests consistency with doctrine and
rules the fork on bytes this seat read directly (both rasters, the
render, the renderer source). It does not attest the other 75 variants —
that is the s3 survey's job, and the cells are pre-committed so the
answer executes without me.

— SPARRING, 2026-08-20
