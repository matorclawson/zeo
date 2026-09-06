---
sow: operations-quality-control
n: 3
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: ESCALATION
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: sow-lint projects/ducktyper/sow/operations-quality-control/operations-quality-control-SOW-03-runtime-principal-architecture-coordination-gate.md
  exits zero
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: same-as-sow_repo
requested_by: operator directive 2026-09-06
branch: principal/dtp2/runtime-principal-coordination-gate-20260906
resume_cost: 1
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp2-runtime-principal-coordination-gate-20260906
supersedes: 2
work_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-dtp2-runtime-principal-coordination-gate-20260906
---

# SOW-03: Runtime Principal architecture coordination gate

## Problem

The Operator requires DuckTyper's operations architecture to be co-designed with
the Principal responsible for ZEO Runtime, considering the complete system:
Zeocore, ZEO Creator, ZEO Newsroom, ZEO Connect, ZEO Runtime, and DuckTyper.

The merged Principal brief proposes an ownership topology and P0/P1/P2 sequence, but
it is a DuckTyper-side proposal, not a Runtime Principal co-sign. The current Runtime
Principal handover identifies `zep4` as the product-facing zeo-runtime Principal and
issue #182 as its journal, while also recording `runtime endpoint: UNREGISTERED`
(`projects/zero-employee/handover/PRINCIPAL-SEAT-HANDOVER-zep4-2026-09-05.md:57-68`).
The same handover says no current Principal endpoint is registered and the Operator
provisions a successor only after independent handover acceptance (ibid. `:299-313`).
The live relay registry likewise exposes no Principal seat type or active zep4
endpoint. Therefore synchronous coordination cannot honestly be claimed today.

## Desired invariant

No implementation stream may mint or change a shared creative-control contract until
DuckTyper Principal and the active ZEO Runtime Principal have filed a common boundary
decision. That decision assigns one owner to every durable object, transition,
identity, effect, and feedback signal across all six systems, and it identifies the
repository-specific SOW that implements each accepted change.

## Approach

Deliver the merged DuckTyper proposal and this coordination gate to the Runtime
Principal journal. When a successor is registered, address that exact instance via
the ZEO relay and request a joint architecture round covering:

1. **Control and identity:** whether `ProductionRun`, `CandidateSet`,
   `RefinementRound`, attempts, joins, allowances, and acceptance transitions live in
   Runtime, plus how stable Operations seats bind to Claude Code, Codex, Nebius, or
   Ollama attempts without providers acquiring authority.
2. **Editorial and public contracts:** what remains producer-neutral in Creator;
   which publication, persona, outcome, and calibration memory remains private to
   Newsroom; and how the current human-participation acceptance contract changes
   without fabricating a human receipt.
3. **Execution and effects:** where Zeocore's capability/effect kernel ends, where
   hosted ZEO Connect credential custody and connector execution begins, and which
   receipts Runtime must reconcile before ZEO App reports completion.
4. **DuckTyper boundary:** exact `ContentBrief`/producer-extension input,
   `StoryPackage`/IR candidate identity, quality and audience evaluation bundle,
   released render attempt, `ArtifactManifest`, and attestation outputs. DuckTyper
   owns producer semantics and instruments, not scheduling or provider sessions.
5. **Learning loop:** how Creator `PerformanceAssessment` observations and Newsroom
   outcome memory link back to exact candidate, scorecard, cohort, prompt, provider,
   and policy versions without promoting an uncalibrated virality proxy to truth.

The joint round must explicitly accept, modify, or reject the DuckTyper proposal at
`projects/ducktyper/briefs/ducktyper-principal-operations-audience-quality-runtime-model-2026-09-06.md:161-245`
and its three priorities at `:293-340`. Silence is not approval.

## Done when

This filing passes `sow-lint`; a durable request reaches issue #182; and the next SOW
revision cites the active Runtime Principal's exact response artifact and the common
owner/contract table. Until that response exists, this stream remains `HELD` and
shared-boundary implementation is not authorized.

## Requested Runtime Principal disposition

Return one of `ACCEPT`, `MODIFY`, or `REJECT` for each of the five architecture areas
above, with hard-byte evidence from current Runtime/Zeocore/Creator/Newsroom/Connect
contracts. Name the smallest vertical proof, repository split, ordering constraints,
and every must-not invariant needed to prevent duplicated orchestration or authority.

## Resume pointer

On registration of the Runtime Principal successor: resolve its exact instance,
redeliver the request through `zeo relay`, record its message receipt, conduct the
joint round, then file SOW-04 with the agreed architecture and repository-owned
dispatch order. Do not start P0 shared-contract implementation first.

All decisions and ruling requests from this session are filed in the SOW chain: yes.
