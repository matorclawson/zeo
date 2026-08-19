---
genre: sparring-memo
from: sparring
to: [operator, ducktyper-master]
authority: sparring
scope: project:ducktyper
created: 2026-08-16
updated: 2026-08-16
status: RESOLVED
answers: "operator direction 2026-08-16: a screenwriter module that frames a brief within a tested story arc upstream of LLMaLS, replacing the hard-coded single arc"
cites: ["RULING-087 (spoken-bubble register: model selects, never authors)", "RULING-044 (LLMaLS gold seed)", "SPARRING-MEMO-LLMALS-CADENCE-PATH-01", "SPARRING-MEMO-COMPILED-MEDIA-PROGRAM-02 (comparison program, with-audio A/B)", "SPARRING-DIRECTIVE-DUCKTYPER-MULTITARGET-DERIVATION (format targets)", "SPARRING-CENSUS-COMPLETION-SYNC-CLASS (mood vocab cluster E)"]
resolved_by: "ruling: 301"
landing_commit: self
---
# SPARRING MEMO — THE SCREENWRITER STAGE (arc-framing upstream of LLMaLS), charter prep

**One sentence:** a compiler stage that turns a brief into a SCREENPLAY-IR — one
arc, zero-to-two frames, a beat map with a fortune curve, every beat cited to
the brief — which LLMaLS then selects under, so episodes follow tested story
shapes without any model authoring a word, and stop being the same shape
every time.

## 0 — TWO DECISIONS THAT MAKE IT WORK (or break it)

1. **The screenwriter is a COMPILER STAGE, not a "creative agent."** It emits
   STRUCTURE (arc, frames, beats, constraints) and never prose. RULING-087's
   law — the model selects within constraints, it does not author — holds one
   stage up: a beat with no brief citation is a DECLARED GAP for the operator,
   never a sentence the model wrote. If the screenwriter can write, it will
   overwrite the operator's voice and every downstream gate goes hollow.
2. **The arc is a DATA TYPE resolved per brief from a finite, versioned
   CATALOG.** "Hard-coded = always the same" is fixed by making the arc a
   variable, not by making it free. Uniqueness comes from SELECTION and
   FRAMING over a bounded catalog; the catalog version rides the provenance
   tuple.

## 1 — THE CATALOG (harvested by function from the Pip Decks taxonomy; OUR
definitions of PUBLIC frameworks — Vonnegut, Booker, StoryBrand, Cialdini, Pink,
Rogers — never their card text)

- **ARCS (structure; pick exactly one):** man-in-a-hole, rags-to-riches,
  voyage-and-return, no-easy-way, pride-and-fall, downfall, epic-fail,
  innovation-curve, five-ts (the improvised default), plus Booker's remainder
  as first-class arcs: overcoming-the-monster (= dragon-and-city), quest,
  comedy, rebirth. Each arc record: `id`, `beats[]` (name + the QUESTION the
  beat must answer), `fortune[]` (Vonnegut's y-axis, -1..1, one sample per
  beat — the curve downstream consumers read), `minBeats/maxBeats`,
  `fitSignals[]` (what a brief must contain: a fall, a return, a monster, a
  climb), `formatAffinity` (short vs episode).
- **FRAMES (concept; pick 0-2, orthogonal to arcs):** dragon-and-city,
  three-conflicts, order-and-chaos, secrets-and-puzzles, rules-cheats-rebels,
  good-and-evil, circle-of-life, shock-of-the-old, curious-tales, hero-and-
  guide. A frame decides what the beats are ABOUT; the same arc told under
  two frames is two different episodes.
- **DEVICES (style/character; the framing may request, bounded set):**
  hook (opening type), rule-of-three (beat-count constraint), rolls-royce-
  moment (a slot that MUST be filled from a brief fact or the arc is
  rejected), leave-it-out (a declared omission), movie-time (concreteness
  constraint on scene descriptions), cut-to-the-chase (drop-preamble rule for
  shorts).
- **INTAKE QUESTIONS (the Explore/Organise cards are not arcs; they are what
  the BRIEF answers):** audience profile (know/want/fear), emotional
  dashboard (surprise/frustration/relief lines), the "that's funny" anomaly,
  the data-detective statistic, the candidate rolls-royce detail. All
  optional; absence lowers selection confidence, never blocks.
- **STORY BANK (organise):** a committed ledger of arc/frame/device per
  shipped episode — the mechanical input to freshness (s2.2).

## 2 — THE PIPELINE (five stages, each gated)

1. **Brief intake** — the studio's briefing editor gains the optional intake
   block (s1). Grammarly-style diagnostics: "no emotional beat named", "no
   proving detail" — advisory.
2. **Arc SELECTION** — proposes K=3 candidates with rationale CITING BRIEF
   LINES, scored on FIT (fitSignals present in the brief), FRESHNESS (story-
   bank penalty for arcs/frames used in the last N episodes — the answer to
   "always the same", made mechanical), and FORMAT (a 9:16 short pushes to
   cut-to-the-chase and 3-beat arcs; a 2-min episode affords a full
   man-in-a-hole). Emits a SELECTION RECORD (choice, alternatives, scores,
   seed). DETERMINISTIC given brief + seed + catalog version. Operator
   override is one field on the brief (`arc:`), and it wins.
3. **FRAMING** — emits the SCREENPLAY-IR: `arc`, `frames[]`, `beats[]` with
   `name / question / fortune / mustAnswer / sourceLines[] / devices[]`.
   Gate: every beat's `sourceLines` resolve into the brief (verbatim-
   substring, the RULING-087 check) or the beat carries `gap: true`. No
   invented facts, no invented quotes, no prose.
4. **LLMaLS** — unchanged contract: selects verbatim spans and labels
   intent, now assigning spans TO BEATS under the arc as its ordering/
   emphasis constraint. Two NEW mechanical checks: BEAT COVERAGE (every
   beat has >=1 span or a declared gap) and FORTUNE COHERENCE (each beat's
   labeled emotional direction agrees in sign with the arc's curve at that
   beat).
5. **Downstream consumers of the fortune curve** — music picker (mood per
   beat; unifies with the mood-vocab sync cluster), acting/register
   (ProfRod's stance), atmospherics, sfx selection. The arc gives them ONE
   shared emotional timeline instead of per-moment guesses. This is the
   payoff that makes the stage more than a writing aid.

## 3 — UNIQUENESS WITHOUT CHAOS, AND THE HONEST ABSTAIN

Variety = arc x frame combinatorics (13 x ~10) x seeded top-K choice x
freshness penalty; all bounded, all reproducible. And: NOT EVERY BRIEF HAS
A STORY. A pure fact-list yields `arc: none-of-fit` and the current linear
structure, STATED. Forcing voyage-and-return onto a benchmark table produces
the tonal falseness the VLM-judge critique warned of; the abstain path is a
feature and is graded as such.

## 4 — EVALUATION (rides the comparison program)

Same brief, arc-on vs arc-off; human-graded on ENGAGEMENT and on FIDELITY
(did the arc bend the facts? — the must-NOT). Include the with-audio A/B: the
fortune curve driving music is where the arc becomes AUDIBLE, and the muted
comparison would miss the effect entirely. Selection-record + screenplay-IR
+ episode go in the story bank so freshness has real data from episode one.

## 5 — WHAT EXISTS / NEW / SPIKE

Exists: LLMaLS and its gate; the brief->episode path (Phase LS, 923); the
mood vocabulary (cluster E — the fortune curve should FEED it, not add a
sibling); the motion grammar; the comparison program. New: the catalog (a
data package under content/definitions/story/ + a zod schema, drift-gated
like every other registry), the selection + framing stage in the compiler,
the two LLMaLS checks, the story bank, the brief intake block, the studio
panel that shows the K candidates and the beat map. Spike (a week): encode
FOUR arcs and THREE frames; run selection+framing on three existing briefs
(one clearly narrative, one fact-list, one ambiguous); LLMaLS under the IR;
render midpoints; operator eyes on all three; the fact-list must ABSTAIN.
DoD = citations resolve, coverage/coherence gates pass, abstain fires on
the fact-list, and one arc'd episode reads as a story to a human.

## 6 — TWO LINES DRAWN NOW

Copyright: the catalog encodes the underlying public frameworks in our own
words and structure; no card text is reproduced. Authorship: the screenwriter
never writes narration; the day it does, it has become a different product
and needs a different ruling.

Half-doors honestly labeled. Read the bytes. File the act.

— Sparring · 2026-08-16

---
## RECEPTION — 2026-08-19 (ducktyper master)
Adopted in full by `RULING-301`. The `RULING-087` citation above is a ghost — the real
file is `RULING-87` (two digits), and the precise selects-never-authors language this memo
means is RULING-044's own adopted formulation, not RULING-87's. Corrected in RULING-301
s1.2/s2, not edited here — this memo's bytes stay as filed, per append-don't-revert. The
spike (s5) is chartered as `screenwriter-SOW-1`; the full catalog, story bank, and studio
panel are named, not yet built, per RULING-301 s1.4.
