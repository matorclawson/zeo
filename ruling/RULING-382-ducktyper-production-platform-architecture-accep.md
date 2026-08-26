---
ruling: 382
title: "DuckTyper production platform architecture and six-output acceptance boundary"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
landing_commit: self
binds: [ducktyper/master]
genre: ruling
created: 2026-08-26
updated: 2026-08-26
requested_by: "operator directive 2026-08-26 for a DuckTyper architecture review and durable ruling"
conformance: "Master files a successor implementation SOW that preserves RULING-381 as the first dependency, makes all three production surfaces use one versioned ProductionRun lifecycle, closes the named false-green and determinism gaps, disposes every production-orphan candidate by integration or explicit archive, and presents two operator-accepted episodes, two operator-accepted comic decks, and two operator-accepted HUDs before claiming premium production readiness."
---

# RULING-382 — DuckTyper production platform architecture and six-output acceptance boundary

## 0 — Disposition and attestation

**APPROVED AS A BINDING RESTRUCTURE PROGRAM; CURRENT PLATFORM-READINESS CLAIM
WITHHELD.** DuckTyper has capable episode, comic, and HUD renderers, but the
sampled production paths do not yet form one governed platform and do not yet
prove two accepted outputs per surface. Master must sequence the shared
composition contract, production-run unification, gate repairs, orphan
disposition, and a six-output operator acceptance packet before representing the
system as premium-production-ready.

This ruling is an AGENT-mode Sparring architecture review against DuckTyper PR
#82 head `dbeba32d6b9401ac90276c77710724bff915761a`, org RULING-381 at
`c1f068dc120496e4c36546c6df49473c7e88ce20`, and the operator media-root
inventory sampled on 2026-08-26. It attests the architecture and doctrine
boundary supported by those bytes. It does not self-grade visual or audible
quality, approve PR #82, or claim that an unrendered refactor works.

## 1 — Ground: three renderers, not yet one production platform

[BYTES-READ] DuckTyper exposes 84 `dt` commands, 173 Make targets, and 38
compositions at the reviewed head. `dt ship` selects three independent procedural
paths in `packages/cli/src/commands/render.ts:893-978`; it does not build a shared
RunSpec or append a shared RunRecord. The immutable `@sa/run-contract` package is
wired only into the HUD paired-pilot command, not episode, HUD, or comic shipping.

[BYTES-READ] The normal output manifests record render time, Git SHA, command,
brand, formats, and baked-cover provenance. They do not record an operator
creative verdict even though `@sa/run-contract` defines an `operator-accepted`
event. Generated and accepted are therefore separate, unconnected states.

[BYTES-READ] The operator media root contains one non-fixture animated episode
(004), one non-empty non-fixture comic deck (975; the 001 render directory is
empty), and six HUD render IDs. Quantity is therefore proven only for HUD. No
normal manifest proves operator creative acceptance for any of the three
surfaces.

[INFERRED] More primitives, commands, or fixtures cannot close this gap. The
platform claim becomes true only when the same governed lifecycle produces
repeated, operator-accepted real outputs across all three surfaces.

## 2 — Composition authority: RULING-381 is the first dependency

[BYTES-READ] Production episode source still authors physical character
positions and concrete visual choices. The episode IR additionally permits
concrete prop IDs, nine-position placement tokens, literal world-prop `x`/`y`,
and render seeds. `PropDispatcher` independently converts position tokens into
CSS bands and silently returns `null` after warning when a compiler-accepted prop
ID does not resolve (`packages/comic-episodes/src/dispatchers/PropDispatcher.tsx:46-81,110-136`).

[BYTES-READ] Bubble head anchors remain eye-measured character constants inside
`BubbleDispatcher` with a permissive default for unmeasured cast
(`packages/comic-episodes/src/dispatchers/BubbleDispatcher.tsx:193-220`).

RULING-381 already disposes the architectural fork correctly: semantic-only
scene intent compiles through one deterministic resolver into a frozen,
content-addressed composition plan and one canonical obstacle inventory. This
ruling does not replace or widen that decision. Master must implement
RULING-381 first and make Episode 004 plus a non-004 real episode consume it.
No E04-only coordinates, asset IDs, bubble exceptions, or fixture-only plan may
be introduced as a shortcut.

## 3 — One ProductionRun lifecycle is binding

Master must define one versioned production lifecycle shared by episode, HUD,
and comic adapters:

1. resolve the selected source and every effective input;
2. validate the surface contract and fail required content visibly;
3. freeze an immutable RunSpec with repository-relative input identities,
   hashes, code SHA, brand, format, seeds, and provider plan;
4. render into one run-identity directory;
5. append mechanical evidence without mutating the RunSpec;
6. append the operator's perceptual verdict to the RunRecord; and
7. permit distribution only after `operator-accepted`.

Surface renderers remain separate adapters; their lifecycle, provenance,
terminal states, and acceptance semantics do not. A generated file, a green
mechanical gate, or an output manifest without the acceptance event is not a
released premium artifact.

Boundary behavior is binding:

- unresolved required registry assets fail before render; optional decoration
  may omit only with a typed diagnostic;
- production rendering never calls `Math.random`, invents a missing seed, or
  uses machine-specific absolute source identity;
- operator rejection is a durable terminal event for that run, never overwritten
  by a later rerender; and
- a new attempt receives a new RunSpec/RunRecord identity.

## 4 — False-green and reproducibility repairs

[BYTES-READ] The canonical image renderer imports `ComicSlideCore` from
`@sa/comic-slides`, but that package's `test` script only echoes "no tests" while
five `*.test.ts` files exist. Root `npm test`, `make verify`, and pre-push invoke
workspace test scripts, so those tests are currently outside the reported green
gate.

[BYTES-READ] `make verify` is materially broader than GitHub: the local gate runs
hygiene, strict lint, typecheck, workspace tests, Compose browser screenshots,
dependency checks, and variant coverage; GitHub defines only content-lint and ZEO
workflows. A code-only PR therefore has no hosted full-project gate.

[BYTES-READ] `SovereignGrid` and `RadarSweep` mint SVG IDs with `Math.random()` at
render time. `createRng(seed?)` also supplies an unseeded `Math.random()` fallback.
Fifty-six committed episode IR files carry machine/worktree-specific absolute
`sourcePath` values. The office-hours visual-regression suite is wholly skipped
because its baselines are documented as non-reproducible.

Before the six-output packet, Master must:

1. execute every canonical comic test from the normal workspace gate;
2. run the full project gate in hosted CI for code-bearing PRs;
3. add one real canonical render smoke per production surface;
4. replace render-time random IDs and prohibit unseeded production RNG;
5. emit repository-relative content identity and move host provenance into the
   RunRecord; and
6. keep skipped or quarantined perceptual suites visible as named debt, never as
   implicit green coverage.

## 5 — Production-orphan disposition and package boundary

[BYTES-READ] The review found no code consumer outside their own directories for
`@sa/sfx`, `@sa/screenwriter`, or `@sa/prefs`. The SFX and screenwriter fixtures
describe those packages but do not wire them into a production data path.
Meanwhile covers independently implements the same preference-GP method with an
ARD kernel, leaving two related mathematical stacks. Definite tracked residue
also includes `.sa-backup/` and the 2,495-line
`packages/episode-compiler/src/stages/02-validate.ts.presplit-bak`.

Every candidate receives one explicit, evidence-backed disposition:

- **INTEGRATE** into a real Level-4 production path with behavioral proof;
- **EXTRACT** a shared kernel where two active consumers need distinct adapters;
  or
- **ARCHIVE/REMOVE** after caller tracing and history review.

"Keep for later" is not a disposition. This ruling does not pre-authorize a
particular deletion: Master must trace callers, explain origin, and preserve any
historical artifact in the proper archive before removal.

The canonical static comic renderer currently imports browser-safe core code
from the held legacy Remotion comic package. Master should extract that shared
layout/solver kernel into a production-named package, make the image renderer
depend on it directly, and quarantine the held video adapter separately. The
five existing comic tests then belong to the shared kernel's normal gate.

## 6 — Six-output acceptance gate

The minimum platform proof is exactly two real, non-fixture outputs for each
surface:

| Surface | Current measured real output | Required accepted output |
| --- | ---: | ---: |
| Animated episode | 1 | 2 |
| Comic deck | 1 | 2 |
| HUD | 6 generated | 2 accepted |

Each of the six candidate runs must carry:

- exact source identities, code SHA, RunSpec hash, and output paths;
- clean-run reproducibility and deterministic-plan evidence where applicable;
- the full mechanical gate and the surface's canonical render smoke;
- full-duration video/contact sheets or the complete ordered deck;
- audio evidence for animated surfaces;
- explicit checks for story clarity, composition, cast consistency, motion,
  typography/readability, audio, and platform-safe framing; and
- an operator-eyes/ears verdict appended to the RunRecord.

"Pixar-level" or "Kurzgesagt-level" is not a mechanically decidable label and
must not be emitted by a test or model. The binding operational meaning of
premium here is: all six artifacts satisfy the versioned rubric and are
explicitly accepted by the operator. Automated instruments narrow defects; the
operator's render/listen verdict disposes quality.

## 7 — Execution order and release boundary

Master must sequence the program as follows:

1. file the successor implementation SOW citing RULING-381 and RULING-382;
2. implement the shared semantic composition plan and obstacle verifier;
3. make E04 and a second real episode consume that contract;
4. unify all surfaces behind the ProductionRun lifecycle;
5. close the false-green, determinism, and source-identity gaps;
6. integrate, extract, or archive the named production-orphan candidates;
7. render two episodes, two comic decks, and two HUDs from clean RunSpecs; and
8. deliver the six-artifact packet for operator eyes/ears acceptance.

This ruling does not hold all DuckTyper maintenance or prohibit small correctness
repairs. It does prohibit representing fixture volume, generated-but-unaccepted
artifacts, or a green local gate as proof that the premium 2+2+2 platform goal is
complete.

**DISPOSITION: RESTRUCTURE PROGRAM AUTHORIZED; RULING-381 FIRST; ONE SHARED
PRODUCTIONRUN REQUIRED; PREMIUM PLATFORM-READINESS WITHHELD UNTIL SIX REAL
OUTPUTS ARE OPERATOR-ACCEPTED.**

— SPARRING (`sparring-ducktyper-1`), 2026-08-26.
