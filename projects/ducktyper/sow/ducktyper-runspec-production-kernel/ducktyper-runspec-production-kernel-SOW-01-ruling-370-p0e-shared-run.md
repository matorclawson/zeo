---
sow: ducktyper-runspec-production-kernel
rev: a
n: 1
schema_rev: 17
project: ducktyper
incarnation: 29b82e5c
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
done_when: "npm test -w @sa/run-contract && npm run typecheck -w @sa/run-contract && npm run lint:ci -w @sa/run-contract && make verify-full -> exit 0 with canonical hash, append-only transition, two-lane, dirty-policy, tmp-only failure, atomic-promotion, and operator-verdict acceptance tests green"
restaufwand: 9
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-ducktyper-runspec-production-kernel-20260823
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-runspec-production-kernel-20260823
branch: stream/ducktyper-runspec-production-kernel-20260823
last_host: matormini-01.local
last_head_sow_repo: 868ff65ba998b1378ef987327504ec06fccf19da
last_head_work_repo: 46507b36b7e1b91d5115f8179e2b461587bd61db
requested_by: "ruling/RULING-370-ducktyper-agent-operator-runspec-production-development.md"
issue_first: true
ledger: []
---

# SOW-01: RULING-370 P0E shared run contract and Episode production pilot

**Created:** 2026-08-23 · **Last-updated:** 2026-08-23 · **Status:** DESIGN

## Why this phase exists

RULING-370 chooses a single execution truth for DuckTyper: an immutable,
versioned, content-addressed RunSpec and an append-only RunRecord consumed by
both `dt` and Studio. Production and Development are separate lanes, not presets
that happen to run different commands. The first proof is the production kernel
and Episode adapter/review package; HUD, comic slides, the Development cockpit,
and provider operations UI remain later phases.

Live bytes at DuckTyper `46507b36` confirm the paid seams:

- the CLI catalog owns typed flags, enums, defaults, examples, and descriptions
  (`packages/cli/src/types.ts:3-13,39-69`);
- Studio manufactures episode argv independently
  (`apps/studio-web/src/server/pipeline.ts:56-77`);
- its run store infers stages from human text and trims events every 500 appends
  (`apps/studio-web/src/server/runs.ts:13-16,248-268`);
- `dt status` reads `.git/HEAD` as if `.git` were always a directory, so linked
  worktrees lose branch identity (`packages/cli/src/commands/meta.ts:266-320`).

These bytes falsify a UI-only fix: friendliness without a shared durable
contract would preserve split semantics and incomplete provenance.

## Desired invariant

For one resolved action and input set, CLI and Studio produce byte-identical
canonical RunSpec JSON and the same SHA-256 hash. A run appends only valid events
against that hash, stages Production output on the media volume, promotes a
complete mechanically valid artifact set atomically, and requires a later
explicit operator ACCEPT before distribution. Diagnostic and Gate intent never
promotes to renders.

## Sequence

1. File the dated design defining schemas, canonicalization, states, dirt policy,
   staging/promotion, provider envelope, surface boundary, rollout, and tests.
2. Land `@sa/run-contract`: v1 RunSpec/RunRecord types, canonical serializer and
   hash, MP4 and ordered-deck classes, optional provider/cost envelope,
   append-only validation, and catalog-command resolution primitives.
3. Add worktree-aware context and selected-dirt classification.
4. Add Episode staging, structural validation, atomic promotion, durable logs,
   progress/failure events, and review-package generation.
5. Wire one catalog-to-RunSpec path through CLI and Studio, then add the minimal
   Production confirmation/review surface.

No provider call or render is authorized by this stream.

## Acceptance tests and must-NOTs

- Canonicalization rejects undefined/non-finite values, sorts object keys
  recursively, preserves array order, and hashes equal semantics identically.
- Runtime observations cannot enter RunSpec; RunRecord sequences strictly and
  follows legal states.
- Production refuses unclassified/non-selected dirt and permits only selected
  content bytes hashed into the spec. Diagnostic and Gate remain tmp-only.
- A still cannot satisfy MP4; an incomplete deck cannot satisfy ordered-deck.
- Failed, cancelled, partial, still-only, and Diagnostic runs create no renders
  entry. Valid promotion yields `REVIEW_PENDING`; ACCEPT alone gates distribution.
- No UI-only default, silent branch/flag reconstruction, hidden recovery mode,
  trimmed-only log, self-acceptance, uncapped provider spend/retry, or Development
  preemption of active Production is permitted.
- Episode success does not claim HUD, comic, Development UI, or provider UI.

## Restaufwand and resume pointer

Nine implementation/gate blocks remain: shared types, canonicalization, record
validation, focused gate, context/dirt classifier, Episode staging/validation,
progress/review package, CLI/Studio conformance, and full repo gate. Resume from
the dated design and DuckTyper base `46507b36`; the first code act adds no external
dependency, provider call, or render.
