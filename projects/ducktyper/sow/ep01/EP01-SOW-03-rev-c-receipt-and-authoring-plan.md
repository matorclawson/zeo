---
project: ducktyper
sow: ep01
rev: c
n: 3
schema_rev: 14
created: 2026-07-20
updated: 2026-07-20
supersedes: b
status: DESIGN
lifecycle: DECISION-RECORD
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/ducktyper
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 98d6468
last_head_work_repo: 5cfe8ea4c173d5c8ff9e3b4f537199366d866caf
issue_first: true
ledger: []
---

# SOW — EP 01 · Rev c — UNBLOCKED: the directive is ratified; the authoring plan, locked

> **Created:** 2026-07-20 · **Last-updated:** 2026-07-20 · **Status:** DESIGN
> Supersedes rev-b (SOW-02, BLOCKED). The blocker is cleared: the Sparring directive is durable
> on origin (`6257ad9`) and RATIFIED AS WRITTEN by DuckTyper Master (`98d6468`). This rev is the
> receipt — it cites the directive by name, which flips the chain out of BLOCKED — and it locks
> the five-beat authoring plan with per-beat moment/fixture mapping. `ledger: []`: no code landed
> yet; the ledger fills at rev-d when moments compile.

## 0. THE RECEIPT (this is what flips BLOCKED → active)

This SOW cites **`ducktyper/ruling/SPARRING-DIRECTIVE-EP01-GOLDEN-EPISODE.md`** (exact tracked name,
read off disk via `git ls-files`, not from memory) and **RULING-033** (incl. Amendment 1). Those
citations are the receipts that the directive and the charter landed and were read to EOF. Master's
ratification (appended to the directive at `98d6468`) binds it AS WRITTEN, zero adjustments, and
resolves the SOW-02 escalation as landed. Ground is confirmed; authoring proceeds against it.

## 1. DoD — the three deliverables (directive §0, §5)

EP 01 is DONE when all three exist, not when the script compiles:
1. **The episode script** — conforms to the directive; compiles end-to-end in `ducktyper`
   (`make`-target compile green is the behavioral proof, RULING-033 §1.4).
2. **Template notes** — what every future question-lane episode inherits from EP 01 (the five-beat
   structure, the register canon, the length) and why. EP 01 is the mold; this names the mold.
3. **Measurement handoff** — the artifact letting editorial-recon run the operator-minutes count,
   split AUTHORED vs MANUAL-OPS (RULING-033 §1.8). The episode is DONE only when it renders AND the
   integer is logged.

## 2. THE FIVE BEATS → MOMENTS (the plan, mapped to captured authoring syntax)

Binding structure (directive §1). Each beat names the moment vocabulary it uses and the fixture whose
syntax I studied for it. Coverage serves the beat; a feature that does not earn a beat is cut (the
episode is the mold — directive §0, A1.4). Character classes are law (RULING-011 A2.1-A2.4): Prof Rod
the academy wizard, Mator the powerhouse/earnest-new-operator, Quackster the street mage (cocky stance,
deadpan delivery). Narrator is scaffolding (R1a).

**Beat 1 — THE OLD PROBLEM (why meetings emerged).**
- Mator asks the honest question (register `confused`); Prof Rod answers (register `explainer`).
- Scene `office` (the meeting room — under-shown at 5x across the corpus, so this is showcase value).
- Chesterton's-fence line ties to our own don't-delete-what-you-can't-explain doctrine.
- Moments: speech + a `hold` beat; `frameCaption`/`locationCaption` ("The meeting", "Prof Rod's Lab").

**Beat 2 — THE HIDDEN ASSUMPTION (Coase + Thompson).**
- Prof Rod, academy register. TWO theorists max (directive §4 — a third means overbuilt, cut).
- **`notation: {kind: citation, mode: expanded, author: "Coase", year: 1937, subtitle: "The Nature
  of the Firm"}`** — syntax from fixture 905. Same for Thompson (interdependence). Metaphor before
  definition; each term defined on first use.
- Optionally a `notation: {kind: glossary, entries: [...]}` for pooled/sequential/reciprocal.
- Scene `lab` (academy default). Camera `hold` with a `push-in` on the key definition.

**Beat 3 — THE DISRUPTION (Company A vs B; "coordination changed address").**
- The thought experiment. Quackster's deadpan turn ("yeah, that breaks in production").
- **`splitScreen: true`** (fixture 002 pattern) — Prof Rod left ("the paper says") / Quackster right
  ("breaks in production"): the academy-vs-street teaching engine (RULING-011 A2.4) made visual.
- **`diagram: {kind: matrix, ...}`** (fixture 907) — the meeting-cost matrix: rows
  `[Company A, Company B]` × cols `[calendar-sync, verification, re-litigation]`, `colorRamp:
  diverging`, `highlightedCell` on where the cost moved. Grid must be rowLabels×colLabels (E274).
- "coordination changed address" — the ONE permitted coinage (directive §3).

**Beat 4 — THE NEW FRONTIER (the receipts beat).**
- Our own newsroom shown as what ACTUALLY runs: SOW chains, rulings, the generated board. Show only
  the demonstrable (directive §1 receipts clause). The honest cost stated: the bill moved to one
  verifier; whether it shrinks is the open question we are MEASURING — never asserted (directive §4:
  claimed victory dies in review).
- Vocabulary: `codeBlockVisual`/code-snippet or `key-value-grid`/`numbered-list` for the artifacts;
  `sfx` (`typewriter`/`data_blip`) — thin at 2x corpus, so showcase value. Tools appear as receipts
  INSIDE this beat, never as the subject (directive §4).
- The lens line "organizations are becoming programmable" may appear ONCE here as thesis (directive §3).

**Beat 5 — WHAT REMAINS HUMAN (end unresolved).**
- Judgment, dissent, trust, the authority to say no — didn't move to files, moved to one person.
- Register `reveal`/`warm-cta` (Prof Rod). Camera `pull-back` on the close. End on the unresolved,
  not the triumphant (directive §1).
- **Serial hook:** narrator scaffolding plants "if meetings can become files... why do we need
  managers?" (directive §1 — every episode opens the next door).

## 3. COVERAGE — bent to the thin corpus (fixtures recon, RECON-04/05/06)

Master's note endorsed this framing: coverage bent to where the corpus is THIN is the golden episode
earning its adjective. Showcase priorities, highest value first (all grounded in real fixture usage):
- `splitScreen` (1 fixture only) — beat 3.  `office`/`server-room`/`marketplace` scenes (5x/2x/2x) — beats 1,3.
- `sfx` + `music` (2 fixtures) — beats 3,4.  Rare bubble styles `narrator`/`caption`/`ambient` (1x each).
- `diagram matrix` (beat 3), `notation citation`/`glossary` (beat 2) — the formal-content showcase.
- **NOT leaned on:** `pan-left` (ZERO fixtures — untested authoring path; if used at all, a compile
  check gates it first, never assumed). Full enum inventory from rev-a §3 stands.

## 4. BINDING CONSTRAINTS (directive §2-§4 — review gates)
No hype vocab; NO exclamation points in Prof Rod's voice (Quackster may be playful); honesty-about-
difficulty is content; never anti-labor (values frame = leverage for the small); credit Coase/Thompson,
one coinage max ("coordination changed address"); **ZEO ABSENT** (D19 not cleared in-session); lens
line once; NO employer content (Rasa/Maestro). Banned: listicle, rant, "meetings are dead", claimed-
victory, three-theorist seminar, tool demo. voiceIds NOT set by ep01 (resolve from voice.yaml; recast
is voice-cast's path, RULING-036 active).

## 5. EXECUTION — the path from here (each stage files its rev)
- **rev-d — provision + author.** Provision `feat/ep01` off `ducktyper` (CLAUDE.md §10 ritual, ONE
  step per block, each verified: worktree add → dedup `.env` → `npm ci` → `make link-fonts` →
  type-producers → `make doctor`). First write into work_repo; every block anchored. Then author the
  five beats as moments in `content/episodes/`, studying each fixture per-beat (002/905/907).
- **rev-e — compile green.** `make`-target compile end-to-end; ledger claims bound to commits with
  checks that RUN the gate (§14 behavior-not-presence). The compile is the voice-path behavioral proof.
- **rev-f — template notes + measurement handoff** (deliverables 2+3), then downstream per RULING-033
  §1.6-1.8: editorial-recon cold-lint → materialize/render → operator eyes+ears → ship → Master files
  the minutes measurement.

## 6. Flags dispositioned (Master resolved all three from SOW-02 §6 — recorded closed)
1. STATE.md "sovereignagents-sows" title: a known template string, already ruled at RULING-027 §3. CLOSED.
2. sow-authoring skill field-gap (`project:`): relayed to Governance with SOW-02 as the finding of
   record. CLOSED (tracked at Governance).
3. voiceId recast timing: read correctly against standing law. CLOSED.
All four paid lessons accepted for the diary (see resume pointer).

## Channel audit
All decisions, the plan, and the receipt are filed HERE in the SOW chain — none in chat. The directive
is the brief; it is ratified and cited by name. No open ruling-request from this rev.

## Resume pointer
ep01 resumes at rev-d: provision `feat/ep01` off `ducktyper` (§10 ritual, one step per block), then
author the five beats (§2) as moments, studying 002/905/907 per-beat, and compile green. Also owed: a
diary entry in `learnings/` recording the four paid lessons from this session (clean-tree≠committed;
case-insensitive-FS masks case-mismatched paths; escalate-at-block-3-not-8; and the index-ghost cure).
SOW-01/02/03 are all durable on origin/main.
