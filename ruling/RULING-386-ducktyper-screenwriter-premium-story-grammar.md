---
ruling: 386
title: "DuckTyper screenwriter integration and premium story grammar"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
requested_by: "operator directive 2026-08-27 to validate the screenwriter improvement proposal against hard bytes, reconcile RULING-384 and RULING-385, and expand the story arcs"
created: 2026-08-27
updated: 2026-08-27
landing_commit: self
binds: [ducktyper/master]
genre: ruling
conformance: "Master files a resting successor SOW citing RULING-384 through RULING-386 that names StoryCoreCandidate before final StoryPackageV1 freeze, repairs compiler/catalog false-green seams before adding arcs, integrates screenwriter without landing an orphan contract package, and treats all twenty arcs as candidate or trial until their per-arc evidence and operator golden acceptance pass."
---

# RULING-386 — DuckTyper screenwriter integration and premium story grammar

## 0 — Disposition and attestation

**PROPOSAL APPROVED WITH CORRECTIONS; RULING-384 AND RULING-385 RECONCILED.**
`@sa/screenwriter` remains the single public creative owner ruled by RULING-385.
RULING-384 remains the production operating model. This ruling supplies the
missing integration and story-grammar contract between them.

The reviewed proposal is
`/private/tmp/ducktyper-screenwriter-improvement-and-integration-2026-08-27.md`.
The hard-byte audit is recorded in
`/private/tmp/ducktyper-screenwriter-hard-byte-validation-and-expanded-arcs-2026-08-27.md`.
The review sampled DuckTyper `origin/main@0cb96f3c`, PR-83 line `4741c5e3`, and
integrated production-platform head `b1475ec6`.

This ruling attests architecture and the code facts explicitly cited below. It
does not attest that focused tests currently run in the integrated worktree:
that worktree lacks installed `tsc`/Vitest, so the attempted focused gate stops
at missing tooling. It does not attest visual quality or RULING-383 closure.

## 1 — The three-ruling architecture

The boundaries are now exact:

- **RULING-384 owns production operations:** released engine versus content
  lane, bundle SKU, ProductionRun, `dt produce-bundle`, premium render grammar,
  artifact review and ten-bundle cadence proof.
- **RULING-385 owns creative architecture:** bounded LLMaLS room, showrunner,
  relevant cast, critics, memory transaction, three LLMaLS-authored surface
  plans, one final creative truth and deterministic lowering.
- **RULING-386 owns screenwriter integration and story grammar:** artifact
  lifecycle, dependency direction, compiler-v2 prerequisites, hybrid arc
  selection, catalog admission and expanded candidate arcs.

None supersedes the other. Where RULING-384 §4 says “freeze the StoryPackage,
then derive all requested surface plans,” the word `StoryPackage` means the
shared story candidate, not the final canonical package. The unambiguous
artifact lifecycle is:

```text
accepted EditorialBrief
  -> StoryCoreCandidate
  -> LLMaLS episode/comic/HUD planning and cast/critic review
  -> reconciled StoryPackageV1 containing all SurfacePlans
  -> one final hash/freeze
  -> deterministic surface IR compilers
  -> RULING-384 production DAG and final operator verdict
```

There is no creative authoring after `StoryPackageV1` freezes. A surface
compiler may compress, validate, select approved catalog entries, or abstain;
it may not introduce a claim, line, beat, joke, character consequence or visual
thesis absent from its frozen SurfacePlan.

## 2 — Hard-byte findings that change the proposal

### Confirmed foundations

- `@sa/screenwriter` is an intentionally narrow deterministic spike. Its
  `ScreenplayIR` carries arc/frame/beat/citation provenance
  (`packages/screenwriter/src/types.ts:14-73`), and compilation is deterministic
  over brief, seed and catalog (`src/compile.ts:37-63`).
- The catalog really contains four arcs, three frames and three devices. The
  tests hardcode four/three as the current drift gate
  (`tests/catalog.test.ts:23-69`).
- The package really depends downstream on `@sa/narrative-author` through
  `LabelledBeat`, while production `brief-derive` calls narrative-author
  directly and never calls screenwriter. The dependency inversion and orphan
  status are real.
- Citation, declared gaps, stable selection provenance and honest abstention
  are worth preserving.

### Incomplete or false-green foundations

- Adding new YAML arcs does not add functioning arcs. `frame.ts:62-81` hardcodes
  evidence hints for today's beat names; an unknown beat name receives no
  hints and becomes a gap (`frame.ts:89-97,145-160`).
- Catalog loaders insert IDs directly into a `Map` without duplicate rejection
  (`catalog.ts:128-179`). A later duplicate silently replaces an earlier entry.
- Unknown fit signals deliberately return false instead of failing catalog
  load (`fit-signals.ts:142-196`). A typo can silently change selection.
- Arc selection is keyword-fraction scoring with one global `0.2` threshold and
  seeded tie breaking. Format affinity and freshness are named but unbuilt
  (`select.ts:18-73`).
- Beat coverage and fortune coherence are package-local utilities with tests,
  but no external production caller. Fortune coherence derives emotion from a
  hardcoded register table and treats unknowns as neutral.
- The current HUD and comic paths remain human-finished skeletons; they cannot
  count as the RULING-385 LLMaLS SurfacePlans.

## 3 — Package and dependency ruling

### 3.1 `@sa/screenwriter` is the application boundary

The package owns:

- brief interpretation and claim ledger;
- deterministic participation planning;
- showrunner/cast/director/critic orchestration;
- story-arc shortlist and LLMaLS selection;
- StoryCoreCandidate and final StoryPackage construction;
- surface-specialist plan coordination;
- validation, abstention, freeze and provenance; and
- ports for immutable memory reads and acceptance-gated memory deltas.

Its existing deterministic compiler moves behind an explicit compiler module.
It is preserved behaviorally while its extension seams are replaced.

### 3.2 Story contracts may not become another orphan

The proposed `@sa/story-contract` dependency leaf is architecturally valid only
when extraction and real consumption land atomically. Contracts begin under
`@sa/screenwriter/contracts`. They may be extracted to a zero-upward-dependency
workspace package in the same verified change that gives them at least two
live external consumers, such as screenwriter plus a surface adapter.

The contract package, if extracted, may depend only on schema/canonicalization
utilities already approved in the lockfile. It may not import screenwriter,
narrative-author, surface IR, renderer, Studio or filesystem orchestration.
Landing an unused type package first repeats the exact orphan failure this
review is repairing and is prohibited.

### 3.3 Existing packages finish forward

`@sa/narrative-author` is caller-traced before movement. Its math verbalizer,
label types, staging and real external consumers are not blindly folded into
screenwriter. Only creative-authoring responsibilities migrate behind the
single screenwriter entry. Render/compiler purity boundaries remain intact.

The broken Python/filesystem agent prototype is harvested then retired as
RULING-385 requires. No new orchestration stack is created beside it.

## 4 — Compiler v2 precedes catalog expansion

Before any fifth production arc is enabled, the compiler must:

1. define a versioned fit/evidence signal registry; unknown IDs fail load;
2. reject duplicate arc, frame, device, signal and per-arc beat IDs;
3. move beat evidence rules out of the central beat-name switch into validated
   catalog data or a typed semantic evidence classifier;
4. add `requiredEvidence`, `optionalEvidence`, `contraindications`,
   `surfaceAffinity`, `durationBand`, `castPattern`, `allowedCompression`, and
   lifecycle status to each arc;
5. preserve deterministic shortlist evidence separately from LLMaLS selection
   rationale;
6. require an explicit confidence margin or typed ambiguity result instead of
   letting seeded tie-break choose a creative winner;
7. carry explicit emotional movement in StoryPackage beats instead of deriving
   it from vocal register;
8. wire citation, beat coverage and emotional coherence into the real freeze
   gate;
9. derive catalog identity from canonical content bytes, not only manual
   `spike-1`; and
10. record accepted arc/frame/device use in a StoryBank so freshness is real.

Fresh model deliberation is not claimed deterministic. The frozen StoryPackage
must lower byte-identically, and a recorded/cached transcript may replay under
its exact model/prompt/policy/memory identities. A new model run from the same
brief receives a new generation identity and may differ.

## 5 — Hybrid arc selection

Production selection is bounded search, not keywords or free invention:

1. deterministic evidence detectors reject contraindicated arcs and shortlist
   compatible approved entries;
2. showrunner and relevant specialists evaluate the shortlist semantically,
   citing brief claims and lines;
3. critics challenge fact bending, forced conflict, tonal falseness and surface
   incompatibility;
4. the showrunner returns winner, alternatives, confidence and rejection
   rationale as structured data;
5. validators check catalog membership, evidence and prohibitions; and
6. low confidence, unresolved conflict or no fit produces another bounded round
   or `none-of-fit`, never a silent default.

`five-ts` is a candidate editorial shape, not a universal fallback. A fact list
may remain linear or abstain without being forced into a dramatic arc.

## 6 — Expanded twenty-arc candidate catalog

The catalog has four implemented entries. The prior screenwriter design named
nine more. This ruling adds seven educational/system arcs, yielding twenty
**candidates**. Candidate status is not production approval.

| # | Arc | Beat spine | Fortune | Critical contraindication |
| --- | --- | --- | --- | --- |
| 1 | `man-in-a-hole` | setup → fall → struggle → climb-out → better state | `[0,-.8,-.4,.5,.9]` | no evidenced problem/recovery |
| 2 | `rags-to-riches` | constrained start → rise → setback → earned result | `[-.6,.2,-.3,.9]` | improvement is merely claimed |
| 3 | `voyage-and-return` | familiar → unfamiliar → disorientation → changed return | `[.3,-.2,-.6,.7]` | no real departure/changed view |
| 4 | `five-ts` | thing → trend → tension → take → task | `[0,.2,-.4,.3,.6]` | pure fact list or no actionable take |
| 5 | `no-easy-way` | goal → obvious paths fail → constraint → viable cost → choice | `[.2,-.4,-.7,-.1,.5]` | easy safe answer actually exists |
| 6 | `pride-and-fall` | competence → warning → overreach → consequence → reckoning | `[.7,.5,.8,-.8,-.3]` | assigns motive without evidence |
| 7 | `downfall` | unstable success → flaw → no return → loss → boundary | `[.6,.2,-.3,-.9,-.5]` | manufactured tragedy or no causal chain |
| 8 | `epic-fail` | confident try → warning → comic failure → diagnosis → retry | `[.5,.2,-.9,-.3,.7]` | humiliates a real person or hides harm |
| 9 | `innovation-curve` | old normal → possibility → friction → inflection → new default | `[.3,.4,-.3,.5,.8]` | adoption evidence absent |
| 10 | `overcoming-the-obstacle` | protected value → threat → failed defence → capability → overcome | `[.4,-.5,-.7,.1,.8]` | turns nuance into a fake villain |
| 11 | `quest` | objective → commitment → trials/allies → final test → value returned | `[.2,.4,-.4,-.7,.8]` | objective or trials are invented |
| 12 | `comic-misunderstanding` | assumptions → misread → escalation → reveal → shared model | `[.2,0,-.4,-.7,.7]` | relies on private-knowledge leakage |
| 13 | `rebirth` | stuck pattern → cost → confrontation → changed choice → new state | `[-.4,-.7,-.5,.3,.8]` | unearned personality transformation |
| 14 | `misconception-to-model` | intuitive belief → counterexample → mechanism → corrected model → transfer | `[.3,-.5,-.2,.5,.8]` | audience misconception not evidenced |
| 15 | `mystery-to-mechanism` | anomaly → clues → plausible lead → mechanism reveal → consequence | `[.2,0,-.4,.7,.8]` | false lead presented as fact |
| 16 | `experiment-to-verdict` | question → hypothesis → test → observation → verdict → limit | `[.1,.3,0,-.1,.6,.4]` | no real method/results or omitted limit |
| 17 | `debate-to-synthesis` | question → case A → case B → conflict → synthesis → decision rule | `[0,.3,.3,-.5,.6,.8]` | straw-person disagreement |
| 18 | `tradeoff-frontier` | goal → constraint A → constraint B → options → frontier → choice rule | `[.3,-.2,-.2,.1,.4,.6]` | one option is simply unsafe/false |
| 19 | `hidden-system-reveal` | visible effect → hidden layer → interactions → mechanism → leverage | `[.1,-.2,-.4,.5,.8]` | causal mechanism is speculative |
| 20 | `signal-cascade-containment` | signal → propagation → stakes → intervention → containment → prevention | `[.1,-.4,-.8,-.3,.5,.7]` | cascade causality unverified |

All descriptions are DuckTyper's own functional definitions. No third-party
card text or protected wording enters the catalog.

## 7 — Arc admission and lifecycle

Every arc has status `candidate | trial | approved | retired`. Production uses
only `approved`. `trial` requires a diagnostic ProductionRun and cannot enable
distribution.

Before promotion to approved, each arc needs:

- one positive real brief and one contraindicated real brief;
- pairwise ambiguity tests against its two nearest arcs;
- complete beat-evidence assignment with no accidental all-gap map;
- deterministic shortlist evidence plus cited LLMaLS rationale;
- episode, comic and HUD treatments proving adaptation without story drift;
- same-brief arc-on/arc-off comparison graded for engagement and fidelity;
- operator-approved visual/audio golden bundle; and
- a StoryBank record enabling freshness measurement.

The twenty arcs are therefore a governed candidate library, not a bulk YAML
change and not twenty claims of premium quality.

## 8 — Implementation and acceptance order

Master sequences:

1. correct the RULING-384 StoryCoreCandidate/final-StoryPackage terminology in
   the successor SOW;
2. land compiler/catalog v2 false-green repairs while preserving the existing
   four-arc fixtures;
3. define StoryPackage contracts inside screenwriter and extract only
   atomically with live consumers;
4. wire the bounded TypeScript room and hybrid selection;
5. wire LLMaLS EpisodePlan, ComicPlan and two HudPlans before final freeze;
6. admit new arcs one evidence packet at a time, beginning with
   `misconception-to-model`, `experiment-to-verdict`, and
   `debate-to-synthesis` because they exercise three distinct educational
   families; and
7. complete RULING-383, then the RULING-382 two-of-each packet, then
   RULING-384's ten consecutive real bundles.

Acceptance requires two materially different real briefs before any
architecture-integration claim, and the full ten-bundle gate before a daily-
cadence claim. Operator eyes/ears remain the only premium verdict.

**DISPOSITION: INTEGRATE SCREENWRITER; PRESERVE ITS DETERMINISTIC KERNEL;
REPAIR COMPILER EXTENSION SEAMS BEFORE ARC EXPANSION; FREEZE SURFACE PLANS
INSIDE STORYPACKAGEV1; GOVERN TWENTY ARCS AS EVIDENCE-GATED CANDIDATES.**

— Sparring (`sparring-ducktyper-1`), 2026-08-27
