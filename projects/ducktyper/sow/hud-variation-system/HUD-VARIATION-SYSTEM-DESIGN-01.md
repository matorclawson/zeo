# HUD variation system — Design 01

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** RULING-REQUESTED

Companion: `hud-variation-system-SOW-01-twice-daily-craft-system-ruling-request.md`.

## 1. Design premise

The daily pair needs recognisable authorship and surprise at the same time. The answer is not
random decoration and not a new bespoke visual system for every 35-second render. It is a small
library of **physical narrative surfaces**. Each surface has a story it naturally tells, an
in-universe material language, a cast role, a motion grammar, an audio behavior, and conditions
under which it is forbidden.

One HUD uses one primary surface. A subordinate insert can show evidence from a second surface,
but only when it is causally coupled to the main one. A terminal can emit a stamped chalkboard
conclusion; it must not sit beside an unrelated statistics card.

The two brands deliberately share production craft but not a paint job:

| Brand | Core promise | Persistent anchors | Things it must not become |
|---|---|---|---|
| ProfRod | A playful professor makes technical judgement concrete. | Routed Gothic annotations, chalk/graph paper/projector material, ProfRod as tutor, Quackster/Mator as example actors. | Generic SaaS dashboard, corporate keynote, code wall narrated verbatim. |
| ZeroEmployeeOrg | An operating system shows agents doing consequential work. | Mator-led operational evidence, blueprint/dispatch material, queue/trace vocabulary, Quackster/ProfRod as contributors where story requires. | A metrics dashboard with disconnected cards, a reskinned Professor lecture. |

## 2. Universal shell and hard gates

Every mode fills this one shell:

`[isolated 1–2-frame poster] → [2-second intro] → [concise narrated visual demonstration] → [3-second shared audiovisual CTA outro]`

The shell is immutable. Mode changes the content chapter only.

| Gate | Requirement |
|---|---|
| Poster | Use dedicated cover system. Frame 0–1 are a settled poster chapter only; hard cut into intro. Persist cover source/provenance in receipt. |
| Outro | Use shared in-universe CTA component and stored CTA voice; no custom CTA regeneration, no content VO spilling into it. |
| Voice/music | Voice explains the changing visual in simple spoken language. The shared ducking contract lowers eligible music under voice and recovers on deliberate gaps. |
| Typography | Minimum primary reading tier: 4% of canvas height (77 px at 1920). Terminal/code uses JetBrains Mono + Better Solarized roles. Schematic labels use Routed Gothic. |
| Density | No more than 7 body words or 4 headline words simultaneously; no more than one active focal animation. If text exceeds the surface, paginate, narrate, or select another mode. |
| Cast | Only registry resolved true SVG. Expression/idle uses named character-life behavior; no pixel nudge as fake life. Full-body movement only after its named SVG cel sequence exists. |
| World | Important elements fit vertical safe area. Every data object has plausible in-universe provenance: command, notebook, evidence card, transmission, index card, or workshop object. |
| Review | Full MP4, full-duration contact sheet, selected transition frames, audible review; no still substitute. |

## 3. The v1 repertoire: eight differentiated modes

| ID / physical surface | Best story shapes | Brand fit | Required motifs and data behavior | Motion / sound grammar | Do not use when |
|---|---|---|---|---|---|
| `terminal-trace` — live terminal / file tree | Tool scope, imports, commands, build/recovery, agent action trace. | Both; ProfRod explains a decision, ZEO shows actual execution. | Better Solarized (`base03/base02`, blue/cyan commands, green success), JetBrains Mono, typed command, concrete file/tree/output, cursor hesitation. One schematic verdict may pin to terminal edge. | Type/reveal only the action currently narrated; cursor pauses then clicks; brief success chime. | Evidence is conceptual rather than operational, or lines would become illegible. |
| `chalkboard-proof` — professor’s slate | Trade-off, rule, causal chain, “why this boundary exists”. | ProfRod primary; ZEO only when ProfRod is genuinely explaining its operation. | Routed Gothic annotation, chalk strokes, atom/arrows, erasure/rewrite, graph-paper or slate ground. The conclusion is drawn, not a green web pill. | One stroke/idea at a time; voice anticipates then drawing completes; music opens slightly in the held proof beat. | The story needs authentic live output or more than three nodes. |
| `anki-drill` — flashcard / retrieval deck | Definitions, myth-vs-fact, terminology, short decision criteria. | Both, distinctly coloured/worded by brand. | Big front prompt, deliberate flip, reverse/back evidence, stamped “remember this” not a metric. Use either a small character reaction or an object—not both. | Physical card flip / stack shift; one tactile flip SFX; silence before answer can carry emphasis. | It needs a multi-step process or explanatory paragraphs. |
| `case-file` — evidence folder / incident board | Bug investigation, “what changed”, audit trail, decision record. | ZEO primary; ProfRod can narrate an illustrative case. | Manilla/blueprint dossier, one pinned exhibit at a time, timestamps/source tags, redaction only where real, Mator/Quackster evidence markers. | Reveal exhibits in causal order; paper slide + stamp; no unrelated dashboard counters. | It is not an actual case with evidence identifiers. Never fake an incident. |
| `dispatch-board` — work queue / agent hand-off | Orchestration, ownership, run status, dependency chain, successful recovery. | ZEO primary. | Three max lanes, named agent/character tokens, one task travels and changes state; state reflects a real brief/manifest. Blueprint grid and physical routing lines are permitted. | One ticket moves at a time; notification arrives, nearby element reacts; chiptune gets room between hand-offs. | The viewer needs code/file detail; switch to terminal trace. |
| `specimen-lab` — labeled workbench / comparison tray | Before/after, asset/material comparison, test sample, “which is genuine?” | Both; especially cast/visual quality and product experiments. | Two or three physical samples, microscope/ruler/pencil annotation, affirmative conclusion shown by a test stamp or comparison result. ProfRod uses chalk labels; ZEO uses inspection labels. | Focus rack / slide tray; one reveal per sample; measured tick or camera shutter, not busy scanning. | More than three alternatives, or results are subjective without source evidence. |
| `signal-receiver` — transmission / inbox / field note | External input, customer request, social post response, headline-to-action. | Both; differentiated sender/recipient identities. | Cropped message/transmission, clear sender, one response/decision, real or explicitly illustrative source. A favicon/head portrait may be a messenger token. | Incoming transmission, pause, response gets stamped/forwarded. J-cut notification is allowed. | The story is an internal process without a message trigger. |
| `field-manual` — folded instruction card / annotated map | Repeatable workflow, checklist with consequence, orientation, “how to do this right”. | ProfRod primary; ZEO for operator runbooks. | Large numbered landmarks, folded-paper panels, one route/callout at a time; use schematic language for direction labels. | Camera-like pan across one route; a single marker advances; brief page-turn SFX. | The lesson is a definition (use Anki) or a live action (use terminal/dispatch). |

### Named asset inventory, not generic decoration

Existing reusable inventory: ProfRod graph paper, halftone, chalk atom, margin rule, punch holes,
projector sweep; brand-aware shell/chrome; true-SVG Mator/Quackster/ProfRod; current cover system;
social belt; shared CTA and Rime/audio route; BGM and ducking; motion primitives; terminal palette
and font implementation.

First asset commissions after pilot, only where a mode proves durable: three field-manual paper
textures; three evidence stamps; three ZEO dispatch token silhouettes; five brand-specific
messenger/favicon tokens; four Anki edge/tape variants; three specimen tray labels. These are
finite vector/SVG additions with named provenance—not prompt-time generated scene filler.

## 4. Distinctness policy: deterministic selection, not randomisation

Each rendered HUD writes a small immutable receipt before rendering:

```yaml
date: 2026-08-24
brand: profrod
format: tool-of-the-day
mode: terminal-trace
secondary_insert: chalkboard-proof
layout_silhouette: single-main-with-annotation
hero_character: profrod
hero_pose_or_idle: greeting/approved-idle-v1
cover_recipe: hud-cover/<id>
intro_recipe: professor-question-v1
outro_recipe: shared-profrod-cta-v1
motifs: [file-tree, cursor-hesitation, chalk-verdict]
audio_recipe: chiptune-<id>/adaptive-duck-v1
source_evidence: [daily-post, manifest/path]
```

`dt hud-plan` (the proposed future command) reads receipts from the prior 28 days, filters invalid
choices, and emits the first deterministic candidate from `hash(date + brand + editorial-id)`.
The hash only breaks ties; it never permits an excluded combination.

Hard exclusions:

1. Same primary mode cannot repeat for the same brand in the prior **four publication days**.
2. The two HUDs on the same date cannot use the same primary mode, layout silhouette, or hero
   character. A shared secondary insert is permitted only if it depicts the exact same external
   event, which is rare and must be named in both receipts.
3. Same mode + same silhouette cannot recur for either brand in the prior **eight outputs**.
4. Same hero pose/idle recipe cannot recur for a character in the prior **five appearances**.
5. Same cover pose/field/motif selection obeys existing cover recency rules and cannot be chosen
   merely because the content mode changed.
6. A mode may not be selected if its required real evidence field is absent. `case-file` without
   an actual case is invalid; it does not degrade into fake paper texture.

Soft scoring among valid candidates: +3 unseen in 14 outputs, +2 mode/format pairing not seen in
14 outputs, +2 actor not seen in five outputs, +1 available approved motif. The receipt stores the
eligibility ledger and winning score so a human can tell whether variety was real.

If no candidate is valid, fail closed with a human-readable exclusion report. The remedy is to
choose a different editorial brief, approve a new named motif, or relax a threshold by explicit
Sparring/operator change—not silent reuse.

## 5. Mode selection flow

1. Classify the editorial story: definition, decision, live action, causal hand-off, comparison,
   investigation, incoming signal, or repeatable procedure.
2. Select modes permitted by that story shape and brand.
3. Reject receipt conflicts with the 28-day ledger.
4. Verify the source evidence required by the mode exists.
5. Compose the mode with one foreground action and optional causally-bound evidence insert.
6. Generate plain spoken narration that names what the viewer sees. Do not read terminal syntax or
   schematic labels verbatim.
7. Run density/type/safe-area checks, render, inspect full-duration sheet and selected transitions,
   and route the MP4/audio to operator eyes/ears.

## 6. Pilot schedule: seven days, two deliberately different HUDs/day

This schedule exercises all modes, repeats none for a brand inside four days, and avoids pairing
the same primary world on one date. Topics are placeholders; actual editorial briefs determine
whether a mode remains eligible.

| Day | ProfRod HUD | ZeroEmployeeOrg HUD |
|---|---|---|
| 1 | `chalkboard-proof`: a technical boundary | `dispatch-board`: a job moves across agents |
| 2 | `anki-drill`: one precise definition | `terminal-trace`: a real operation resolves |
| 3 | `field-manual`: one operator route | `case-file`: an evidence-backed correction |
| 4 | `specimen-lab`: compare two artifacts | `signal-receiver`: input becomes a decision |
| 5 | `terminal-trace`: tool in action | `specimen-lab`: quality gate result |
| 6 | `signal-receiver`: question answered | `field-manual`: a durable operating procedure |
| 7 | `case-file`: professor examines evidence | `chalkboard-proof`: operation’s governing rule |

## 7. Operator review rubric

Rate each output at review, then write the rating into the receipt. Any “no” is a fix, not taste
debt.

| Test | Pass question |
|---|---|
| Story | Muted, can I tell what happens—not just see data changing? |
| Readability | Can I read the smallest information at 1:1 social scale without pausing? |
| World | Does every foreground element belong to the declared physical/in-universe surface? |
| Differentiation | Compared with the previous seven tiles, would I recognise this as a different kind of short before reading the copy? |
| Purpose | Does the mode make this particular story clearer, or is it decorative? |
| Cast life | Does the character look intentionally alive, never jittering or drifting like a rendering defect? |
| Sound | Does speech own the mix, with music naturally returning in gaps and no lost SFX? |
| Bookends | Is frame 0 a standalone poster, and is the last three seconds a recognisable narrated CTA outro? |
| Craft | Does it plausibly read as an art-directed short rather than generated UI cards? |

Pilot success requires at least 12/14 outputs rated pass on all non-subjective technical gates,
and the operator says the fourteen-tile wall does not feel repetitive. Any mode receiving two
“purpose” or “craft” failures is suspended pending a named redesign.

## 8. Build boundary after Sparring

The implementation stream owns a `visualMode` field in the HUD plan/receipt, one mode registry,
a deterministic selection CLI, pre-render policy validation, and review-wall generation. Individual
mode components land only after their compact design card names source evidence, type roles,
motion primitive, audio cue, and test/render fixture. This prevents a broad `mode: string` switch
from turning into an unbounded AI-style vocabulary.
