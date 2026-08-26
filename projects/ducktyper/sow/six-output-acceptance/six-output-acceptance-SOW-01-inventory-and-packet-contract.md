---
sow: six-output-acceptance
n: 1
schema_rev: 17
project: ducktyper
status: FINDING
lifecycle: DESIGN-MEMO
created: '2026-08-26'
updated: '2026-08-26'
genre: sow
done_when: A shared ProductionRun implementation has produced and recorded operator
  acceptance for two real episodes, two real comic decks, and two real HUDs.
restaufwand: 12
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: 'ruling: RULING-382'
depends_on:
  - 'ruling: RULING-381'
  - 'ruling: RULING-382'
---

# SOW-01: six-output acceptance inventory and packet contract

## Status

**FINDING — no production output is accepted by this filing.** This is the
canonical inventory and acceptance-packet design for the RULING-382 program.
It records the measured starting point, the required evidence, and the safe
execution order. It does not authorize a fixture, repeated rerender, or a
generated-but-unreviewed output to count toward the 2+2+2 goal.

## Grounded inventory

| Surface | Canonical real source currently evidenced | What the media root proves | What it does not prove |
| --- | --- | --- | --- |
| Episode | `content/episodes/004-skill-tool-boundaries.md` | Three provenance-bearing E04 attempts: `.../20260824150916`, `.../20260824220058`, and `.../20260825155533` | A second real episode, shared RULING-381 consumption, a RunRecord, or acceptance |
| Comic deck | `content/protocols/975-rasa-local-global-tools.md` | Several rendered attempts, including complete deck plus manifests at `.../20260824015824` | A second real deck, a RunRecord, or acceptance; `001-memory-architecture` contains zero files and does not count |
| HUD | Real daily posts dated 2026-08-18 through 2026-08-24; provenance-bearing runs include 2026-08-21 and 2026-08-22 | More than two generated HUD run directories | Any operator-accepted HUD; existing HUD `RunSpec`s are planner receipts, not render lifecycle records |

Fixture-named sources and outputs, including episode `9xx` and comic protocol
`974`, are permanently excluded from the acceptance denominator. Repeated
renders of one source are attempts, not multiple accepted outputs.

## Verified gap

`packages/cli/src/commands/render.ts` dispatches episode, HUD, and comic
renderers independently. Its nested manifests contain command/SHA/brand/format
metadata but no RunSpec hash, immutable RunRecord, or operator verdict.
`packages/run-contract/src/record.ts` already defines the required immutable
state machine: only an operator can append `operator-accepted`, and only an
accepted run can become `DISTRIBUTION_ENABLED`. That contract is currently not
the lifecycle owner for all three production adapters. No `*run*record*` or
`*run*spec*` files were found under `SA_Media/renders` during this recon.

## Acceptance packet contract

Each candidate is one new run identity, never a mutation of a rejected or prior
candidate. Its run directory must contain:

1. immutable `run-spec.json`, content-addressed from repository-relative input
   identities/hashes, code SHA, brand, format, effective seed(s), and provider
   plan;
2. append-only `run-record.json` with queued, started, mechanical evidence,
   promoted review package, then the operator verdict; a rejection is terminal;
3. full normal `make verify` result plus the surface canonical smoke on the
   exact code SHA;
4. artifact hashes and a surface-specific review package:
   - episode/HUD: MP4, baked cover proof, full-duration contact sheet, frame
     audit, and audio report covering narration/SFX/music/ducking/fade;
   - comic: ordered PNG deck, carousel manifest, thumbnail, complete deck
     montage/contact sheet, and per-slide bounds/readability report;
5. a rubric record with explicit story clarity, composition, cast consistency,
   motion where applicable, typography/readability, audio where applicable,
   and safe framing outcomes; and
6. the operator's durable `operator-accepted` or `operator-rejected` event.

Only a final `operator-accepted` event counts. Distribution is separately
blocked until `distribution-enabled` is appended. The accepted denominator is
therefore source-distinct RunRecords, not files or directory counts.

## Required candidate identities

| Slot | Required source class | Current eligibility |
| --- | --- | --- |
| Episode A | `004-skill-tool-boundaries` under shared composition plan | held pending RULING-381 implementation and fresh run |
| Episode B | a second non-fixture episode source, not a `9xx` fixture | `001-memory-architecture` and `002-loops-forever` require source/contract readiness review; neither is accepted |
| Comic A | `975-rasa-local-global-tools` | held for common ProductionRun adapter and fresh run |
| Comic B | second non-fixture protocol | `001-memory-architecture` has source but its media directory is empty; it must be rendered anew, not inferred |
| HUD A | one distinct real post/brand/content identity | held for lifecycle adapter and fresh run |
| HUD B | a second distinct real post/brand/content identity | held; must differ in source identity and receive its own verdict |

## Binding sequence

1. Implement RULING-381 semantic-only intent, deterministic composition plan,
   and typed obstacle inventory; prove E04 plus one non-fixture episode.
2. Adapt all three surface entry points to one ProductionRun lifecycle, reusing
   the existing `@sa/run-contract` state machine rather than inventing three
   acceptance formats.
3. Close RULING-382 false-green, source-identity, deterministic RNG, hosted
   gate, and quarantined-debt visibility gaps.
4. Trace and disposition each named orphan before declaring platform evidence.
5. Render the six new, source-distinct candidates from clean RunSpecs.
6. Present each review packet for operator eyes/ears; append its verdict before
   counting it.

No Episode 004-only prop placement, bubble exception, or fixture-only plan is
permitted at any stage. A failed candidate remains useful evidence but cannot be
renamed, overwritten, or counted as an accepted replacement.

## Next owner handoff

The shared-contract implementation stream owns steps 1–3. Surface render
streams may create candidates only after the common lifecycle lands. This stream
has no code changes, render action, acceptance claim, or orphan disposition.
