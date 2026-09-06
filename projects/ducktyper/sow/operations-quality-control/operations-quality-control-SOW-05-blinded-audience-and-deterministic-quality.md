---
sow: operations-quality-control
n: 5
schema_rev: 17
project: ducktyper
status: PROGRESS
lifecycle: DESIGN-MEMO
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: npm test -w @sa/audience-panel and npm test -w @sa/quality-scorecard and
  dt verify all exit zero
restaufwand: 3
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: operator directive 2026-09-06
abweichung: DISCOVERED-WORK
branch: principal/dtp2/operations-quality-foundation-20260906
resume_cost: 0
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp2-operations-quality-foundation-20260906
supersedes: 4
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/principal-dtp2-operations-quality-foundation-20260906
---

# SOW-05: Blinded audience and deterministic quality foundation

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `PROGRESS`

## Outcome targeted

Land the contract-safe foundation of DuckTyper operations while Master and
Sparring are unavailable: deterministic quality scorecards, blinded synthetic
audience preference, and auditable variant selection. This slice performs no
actor launch, provider choice, external effect, publication, or Runtime state
transition.

## Hard-byte findings

1. `packages/audience-panel` already owns persona prompts, structured votes,
   vote lineage, and an explicit `NOT-CALIBRATED` retention fence. A second
   audience implementation would fork the contract.
2. The existing panel evaluates one compiled episode beat-by-beat. It does not
   compare anonymous variants or produce a cross-variant verdict.
3. `packages/narrative-author/src/hud-eval.ts` scores correctness against gold
   pairs, while content lint checks structural validity. Neither scores
   deliverable quality such as hook, coherence, brand fit, or feasibility.
4. `packages/run-contract` owns local production-run state and artifacts. It is
   not the place to invent Runtime actor admission while `LCA-P1A` is
   `HELD_P0`.
5. No Runtime Principal response exists after the SOW-04 request on issue #224.
   Operator direction authorizes DuckTyper execution coverage while Master and
   Sparring are down; it does not make an unreviewed Runtime lifecycle safe.

## Desired invariant

- Every candidate receives the same versioned deterministic rubric.
- Each dimension exposes its score, weight, and machine-readable evidence;
  hard blockers cannot be averaged away.
- Audience personas see anonymous labels and content only. Provider, author,
  model, cost, and original variant identifiers never enter their prompt.
- The private mapping from anonymous label to variant identifier is recorded
  with content hashes, persona hashes, model identity, rubric version, and
  timestamps.
- Audience preference remains `NOT-CALIBRATED`; it is an advisory consistency
  signal, never a claim of measured virality or retention.
- Selection is deterministic, replayable, and refuses missing, duplicate, or
  mismatched evidence.

## Approach

### Package ownership

- Extend `@sa/audience-panel` with a blinded multi-variant panel. Preserve its
  existing single-episode API and calibration fence.
- Add `@sa/quality-scorecard` as a pure package with no provider dependency. It
  owns the rubric, deterministic scoring, panel-verdict aggregation, and
  selection decision types.
- Do not import either package into compiler, IR, Remotion, or rendering paths.

### Edge and must-NOT contract

- Fewer than two candidates: refuse; there is no comparison.
- Duplicate candidate ids, duplicate anonymous labels, duplicate persona ids,
  duplicate rankings, unknown labels, or incomplete rankings: refuse.
- Equal totals: break ties by explicit panel preference, then by stable
  candidate id. Input order must never decide.
- A hard safety blocker makes a candidate ineligible regardless of its numeric
  total.
- Empty text, unknown speakers under a configured cast, impossible duration,
  and missing required brand terms surface explicit evidence.
- Never send candidate identity or generation metadata to an audience model.
- Never describe synthetic votes or heuristic scores as actual audience
  retention, reach, or virality.

### Verification

Focused unit tests must cover deterministic replay, blindness, counterbalanced
label ordering, empty and duplicate edges, hard blockers, tie-breaking, and the
uncalibrated report fence. The repository `dt verify` gate remains the final
mechanical verdict.

## Temporary seat coverage

The DuckTyper Principal is executing this slice directly because the Operator
reported Master and Sparring unavailable and directed continued execution.
Review is deferred, not simulated. The returning seats must inspect the code
diff, SOW-05/06 chain, and exact gate logs; no self-authored Sparring verdict is
claimed.

## Resume pointer

Work repo:
`/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/principal-dtp2-operations-quality-foundation-20260906`
on `principal/dtp2/operations-quality-foundation-20260906`. Implement the pure
packages first, run focused tests, then run `dt verify`; file SOW-06 with exact
commits and any unresolved wiring boundary.

## Done when

`npm test -w @sa/audience-panel`, `npm test -w @sa/quality-scorecard`, and
`dt verify` all exit zero, with implementation and handback evidence recorded
append-only in SOW-06.
