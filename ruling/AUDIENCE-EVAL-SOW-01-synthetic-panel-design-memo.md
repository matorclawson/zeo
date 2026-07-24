---
sow: audience-eval
project: ducktyper
rev: a
n: "01"
schema_rev: 16
created: 2026-07-23
updated: 2026-07-23
supersedes:
status: HELD
lifecycle: DESIGN-MEMO
held_on: "the operator's word. A design memo capturing an operator proposal plus this seat's recon and fences, filed so a future stream continues from bytes. Nothing built, nothing chartered."
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: TBD
branch: TBD
last_host: ENG-UK-0006
last_head_sow_repo: 36e85ed
last_head_work_repo: 42b87e5f
issue_first: true
ledger:
  - claim: the-ollama-provider-and-two-cost-surfaces-ALREADY-EXIST-this-is-assembly-not-invention
    state: FINDING
    commit: 42b87e5f
    check: "Block DT-RECON-EVAL-02 against live ducktyper: packages/llm/src/providers/ollama.ts exists with packages/llm/test/ollama.test.ts beside it and providers/index.ts + types.ts - a local-LLM provider is BUILT, not hypothetical. packages/episode-visuals/src/codeblocks/densityReport.ts exists and its header names DENSITY_BUDGETS as 'OPERATOR-TUNABLE legibility budgets (taste defaults, NOT asserted truth)' tuned against real renders; pacingReport.ts sits beside it. So the org already has a local-LLM client and two artifact-layer cost surfaces with hand-set taste constants. Falsifiable: read those four paths."
  - claim: the-scene-optimizer-was-not-located-in-code-only-in-the-SOW-corpus
    state: FINDING
    commit: 36e85ed
    check: "grep for costFunction|optimizer|optimise|optimize across packages --include=*.ts returned only dynamics/attractors, voice/translator, and the narrate-code family - no scene-optimizer package. The phrase matches in the SOW corpus at ducktyper/sow/worldprops/sow-phase-wp-world-props-rev-a.md, master/SOW-Rev-36/37/38, llmals/SOW-phase-ls-llm-language-server-rev-k.md and editorial-recon rev-e. CONCLUSION, tagged [INFERRED]: the scene optimizer with its cost function is a DESIGN in the corpus, not shipped code. Whoever takes this reads those five documents FIRST - this memo does not restate them and did not read them to EOF."
---
# AUDIENCE-EVAL - the synthetic panel, and why per-beat retention is the real target

> **Status:** HELD (design memo, operator proposal + this seat's recon). Nothing built. Filed per
> the operator's standing directive that ideas live in bytes, not in a transcript.

## A. THE OPERATOR'S PROPOSAL, recorded first and in their frame
Instead of the operator hand-crafting an episode to validate the scene optimizer's cost function,
treat it as a REGRESSION problem. Run local LLMs via ollama over multiple turns as a synthetic
audience: give each a persona from the expected viewership ("junior AI learner", "AI manager",
...), feed it the episode's IR (small, fast, structured), request STRUCTURED OUTPUT scoring
against named numeric criteria, and consume that as X. The real f(X) is what YouTube says. Over
time a dataset of votes and outcomes accumulates and the cost function optimizes against it.
**The operator's own framing of why:** what counts is what viewers say and want, not what the
operator thinks - the operator supplies ideas, direction and editorial; the audience decides.

## B. THE SHARPENING THIS SEAT PROPOSES: predict a CURVE, not a score
An episode-level score gives ~365 labeled samples a year against a multivariate X, and every one
of them is confounded by thumbnail, title and publish time - none of which are the content.
**YouTube's RETENTION CURVE is content-shaped and time-indexed, and the IR carries beats with
timestamps.** Join them and each episode yields ~20 labeled samples instead of one: this beat lost
8% of viewers, that beat held them. Same year, ~7,000 samples - and the whole-episode confounds
largely wash out because they affect every beat equally.
So the panel's output should NOT be a scalar. Each persona reads the IR beat by beat and answers
*would I keep watching here, and why*; the aggregate is a PREDICTED DROP-OFF PROFILE. The loss is
the distance between the predicted curve and the real one. Three properties a scalar cannot give:
it is falsifiable per EPISODE rather than per year; it resists Goodhart (predicted retention
cannot be inflated without the real curve disagreeing); and it lands in the shape a scene
optimizer already thinks in - beats.

## C. THE FENCES (write these before anyone builds)
1. **THE PANEL IS AN INSTRUMENT, NOT GROUND TRUTH.** It starts as a CONSISTENCY instrument -
   does it rank two edits of the same episode stably, does it reproduce across runs - and is
   PROMOTED to predictive only when correlation against real retention is MEASURED. This is s6
   instrument-vs-ground applied to a model's opinion, and RULING-024's uncertainty-is-a-verdict
   applies: an uncalibrated panel reports CANNOT-GRADE, never a confident score.
2. **PANEL PROPOSES, RETENTION DISPOSES.** The optimizer must NEVER train on the panel alone.
   Panel-only optimization converges on whatever the local model finds pleasant, which is not the
   audience. This is also the circular-test rule (s6): a baseline generated by the system under
   test proves consistency, not correctness.
3. **PIN THE MODEL AND RECORD THE VOTE.** A local model that silently updates invalidates every
   prior label. Each vote record carries: model id + version, the persona prompt's content hash,
   the IR's content hash, the structured output verbatim, and the date. Content-addressed, per
   RULING-082's logic - votes are as much a paid artifact as ASR timings.
4. **PERSONAS ARE TENANT DATA (Directive 4).** The panel MECHANISM is engine; the persona set and
   the criteria weights are descriptor-fed. A tenant brings its own audience.

## D. THE THREE LOOPS (the operator's framing, recorded as architecture)
The operator names three "loopy louie" moments, and they are genuinely different systems:
- **L1 - TOPIC SELECTION.** Which stories to cover, what the broad idea is. Feedback: audience
  demand signals, search, comments. Slowest loop, no instrument today.
- **L2 - SCRIPT.** The story hashed out, characters chiming in. Feedback: editorial judgment,
  register canon, the guide's first requirement. Partially instrumented (the moments-linter round
  with Sparring covers its countable half).
- **L3 - EDITING FLOOR.** The scene optimizer, post-filming. Feedback: THIS memo's retention
  signal. **Only L3 has a real ground-truth signal available today**, which is why it is the one
  worth building first - and why building it teaches the shape the other two will need.

## E. THE CHEAPEST FIRST ACT, and it is not a build
**From the next published episode onward, save YouTube's retention CSV next to that episode's IR
in `.episode-cache/`** (tracked since RULING-082). That is a two-minute manual act per episode
that costs nothing and cannot be recovered retroactively. By episode 20 there are ~400 labeled
beats and the regression becomes possible. Without it, no amount of panel engineering has a
target. **The dataset is the bottleneck, not the model.**

## F. WHAT EXISTS ALREADY (ledger above; this is assembly, not invention)
`packages/llm/src/providers/ollama.ts` - a local-LLM provider, built and tested.
`densityReport.ts` + `pacingReport.ts` - two artifact-layer cost surfaces, with DENSITY_BUDGETS
explicitly documented as operator-tunable taste defaults tuned against real renders. **Those
hand-set constants are exactly what a learned score would eventually replace** - and note the
continuity: the taste-ratchet already works this way, a human tunes a number against a render.
This proposal automates the tuning, it does not invent the mechanism.
The scene optimizer itself was NOT found in code - it lives as design in the SOW corpus
(worldprops rev-a, master SOW-36/37/38, llmals rev-k, editorial-recon rev-e). **Whoever takes
this reads those five to EOF FIRST**; this memo did not, and says so rather than pretending.

## G. Resume pointer
Nothing built, nothing chartered. On the operator's word this becomes a charter whose first act
is the corpus read in s F, then the s E data act, then a consistency-only panel. Cites RULING-082
(tracked cache, where the retention data lands), RULING-024 (uncertainty is a verdict),
RULING-053/062 (the engine/tenant split for personas and thresholds).
- Filed by the DUCKTYPER Master, 2026-07-23, on the operator's proposal
