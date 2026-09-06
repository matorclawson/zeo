---
sow: operations-quality-control
n: 1
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: sow-lint projects/ducktyper/sow/operations-quality-control/operations-quality-control-SOW-01-ducktyper-operations-audience-quality-and.md
  -> exit 0; brief inspection confirms P0 P1 P2 ownership and negative controls; returning
  seats can split repo-owned streams without chat
restaufwand: 3
sow_repo: zeroemployeeorg/org
work_repo: same-as-sow_repo
requested_by: intake:2026-09-06-ducktyper-operations-audience-loops-quality-scoring-and-runtime
branch: principal/dtp2/operations-audience-quality-runtime-20260906
sow_worktree: /private/tmp/org-dtp2-operations-audience-quality-runtime-20260906
work_worktree: /private/tmp/org-dtp2-operations-audience-quality-runtime-20260906
---

# SOW-01: DuckTyper Operations audience quality and Runtime control

_Promoted from intake `intake/2026-09-06-ducktyper-operations-audience-loops-quality-scoring-and-runtime.md` (grounded proposal)._

## Problem

DuckTyper can generate and validate deliverables, but daily nonlinear creative operations have no stable organizational seat topology, no durable candidate and refinement records, no deterministic creative-quality scorecard, no blinded variant selection, and no calibrated outcome feedback. Current Newsroom acceptance also retains a mandatory human receipt.

## Desired invariant

A candidate freezes only when exact hard gates pass, a complete versioned quality vector exists, blinded audience evaluation completes or honestly abstains, independent Operations Sparring has filed a disposition, Operations Principal accepts under policy, severe objections are resolved, and the bounded Loopie continuation policy says stop; the Operator is absent from the ordinary transition predicate.

## Approach

- P0: charter stable DuckTyper Operations Principal, Master, and Sparring seats; add Runtime ProductionRun, CandidateSet, Candidate, EvaluationBundle, RefinementRound, BlindComparison, MarginalDisposition, and RoundAllowance records plus typed task and receipt boundaries; revise Newsroom acceptance policy without fabricating human participation.
- P1: add a pure deterministic QualityScorecard beside existing hard gates and extend packages/audience-panel with tenant cohorts, randomized blinded pairwise comparison, ties, abstentions, identical-candidate handling, and immutable evaluation identity.
- P2: link exact accepted candidates and evaluation versions through Creator delivery and publication receipts into PerformanceAssessment and Newsroom calibration memory, returning CANNOT_CALIBRATE when outcomes are insufficient.
- Route Claude Code and Codex through Runtime-managed actor endpoints for Operations seats; retain Nebius and Ollama for tested bounded leaf calls; keep ZEO Connect limited to credentialed reads and effects.
- Split implementation into repository-owned SOWs after the authority ruling; this coordination SOW authorizes no cross-repo mutation.

## Files expected to change

- `projects/ducktyper/briefs/ducktyper-principal-operations-audience-quality-runtime-model-2026-09-06.md`
- `projects/ducktyper/sow/operations-quality-control/`

## Non-goals

- A second Loopie Louie lifecycle or audience-agent platform
- A universal or uncalibrated viral score
- Direct Claude Code or Codex adapters inside DuckTyper LlmClient
- Model session management inside ZEO Connect
- Cross-repo implementation from this coordination filing
- A hidden Operator approval token in ordinary production

## Grounded observations

- The existing audience design already requires per-beat drop-off profiles, CANNOT-GRADE before measured retention correlation, pinned model and vote identity, and tenant-owned personas. (`ruling/AUDIENCE-EVAL-SOW-01-synthetic-panel-design-memo.md:47-76`)
- Loopie Louie is already ruled as a marginal-continuation policy over a durable refinement-round record, with blind comparison and bounded operator-absent continuation, rather than a new lifecycle. (`ruling/SPARRING-CHALLENGE-LOOPIE-LOUIE-CONTROLLING-TOPOLOGY-2026-08-30.md:119-132`)
- Organizational authority belongs to ZEO while provider runtimes execute bounded attempts; same-context helpers cannot satisfy independent review. (`ruling/SPARRING-CHALLENGE-LOOPIE-LOUIE-CONTROLLING-TOPOLOGY-2026-08-30.md:134-145`)
- The accepted App-to-production control brief already directs that the Operator is not a daily dispatcher or mandatory final approver and that this authority change must be implemented explicitly. (`projects/ducktyper/briefs/ducktyper-principal-app-newsroom-creator-control-contract-2026-09-06.md:21-35`)
- The new Principal recon found that DuckTyper's audience mechanism exists but lacks tenant cohorts, blinded variant comparison, explicit tie and abstention semantics, Runtime attempt identity, and outcome calibration. (`projects/ducktyper/briefs/ducktyper-principal-operations-audience-quality-runtime-model-2026-09-06.md:63-82`)
- The current deterministic instruments prove validity, pacing, and legibility constraints but do not score general creative quality. (`projects/ducktyper/briefs/ducktyper-principal-operations-audience-quality-runtime-model-2026-09-06.md:84-99`)
- Runtime, not ZEO Connect, owns Claude Code and Codex actor endpoints, while fresh Codex allocation and creative-round records remain gaps. (`projects/ducktyper/briefs/ducktyper-principal-operations-audience-quality-runtime-model-2026-09-06.md:115-133`)
- The current Newsroom acceptance contract requires a human participation reference, conflicting with the directed no-Operator-final-say transition predicate. (`projects/ducktyper/briefs/ducktyper-principal-operations-audience-quality-runtime-model-2026-09-06.md:151-159`)

## Interpretations

- The audience proposal should adapt the existing panel as an evaluator cohort inside the already-ruled refinement policy, not create another agent or lifecycle.
- Stable Operations seats must be separate from per-occurrence provider sessions and independent Sparring cannot share the producer context.
- Quality needs three distinct evidence planes: binary correctness, deterministic proxy dimensions, and synthetic blinded preference, all eventually checked against real outcomes.
- Removing the Operator from ordinary acceptance is a shared contract and authority revision, not a DuckTyper-local prompt change.

## Done when

- command: `sow-lint projects/ducktyper/sow/operations-quality-control/operations-quality-control-SOW-01-ducktyper-operations-audience-quality-and.md` expects exit 0
- inspection: The brief names P0 authority and Runtime records, P1 scorecard and blinded cohort, and P2 outcome calibration, with exact ownership and negative controls.
- inspection: Returning Master and Sparring can identify the human-acceptance contract conflict and split implementation into repository-owned streams without consulting chat history.

## Held disposition and resume pointer

This coordination stream rests `HELD` because the proposal crosses Runtime,
Newsroom, Creator, and DuckTyper authority boundaries. It authorizes no product-code
mutation. When Master returns, the next three acts are:

1. rule the no-Operator-final-say acceptance policy against the current Newsroom
   human-participation requirement and older DuckTyper acceptance rulings;
2. commission repository-owned P0 streams for Runtime creative records and Newsroom
   decision-policy versioning; and
3. after P0 contracts settle, commission DuckTyper P1 scorecard/audience-panel work
   and Creator/Newsroom P2 outcome-lineage work.

Sparring's first descent is independence: prove that the candidate-producing context
cannot also satisfy the independent verdict, then attack score gaming, cohort bias,
and calibration leakage.

All decisions and ruling requests from this session are filed in the SOW chain: yes.
