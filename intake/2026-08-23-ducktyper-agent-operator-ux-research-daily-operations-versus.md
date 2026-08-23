---
genre: intake
id: 2026-08-23-ducktyper-agent-operator-ux-research-daily-operations-versus
intake: 2026-08-23-ducktyper-agent-operator-ux-research-daily-operations-versus
created: '2026-08-23'
updated: '2026-08-23'
status: PROMOTED
promoted_to: projects/ducktyper/sow/ducktyper-agent-operator-ux-research/ducktyper-agent-operator-ux-research-SOW-01-ducktyper-agent-operator-ux-research.md
---

WHAT:
Research how DuckTyper's UI and operating surfaces can make an AI seat materially
more efficient and reliable when acting as both production operator and developer.
The research must separate two workflows rather than collapsing them into one:

1. daily production operations — create, validate, render, inspect, and publish a
   new episode, HUD, or comic-slide artifact; and
2. development operations — add features, diagnose regressions, run gates, produce
   focused test renders, compare evidence, and integrate branches safely.

WHY:
The 2026-08-23 recovery exposed repeated friction that a friendlier DuckTyper UI
could remove: branch/base uncertainty; opaque render commands and props; long gates
whose state is difficult to inspect; failures whose exact frame/event is truncated;
manual separation of final renders from temporary evidence; contact-sheet creation
and targeted timestamp review; provenance/cost tracking for generated assets; and
the risk of confusing a production render with a diagnostic render. The operator
wants a grounded implementation roadmap based on real session evidence, not a
generic dashboard proposal.

DONE WHEN:
- A research SOW inventories current DuckTyper surfaces and reconstructs the actual
  operator/agent journey for episode, HUD, and comic-slide daily production.
- A separate development journey covers feature work, regression diagnosis, test
  samples, branch integration, full gates, and render/debug evidence.
- Every observed struggle is tied to live repo bytes, commands, logs, or committed
  SOW evidence; inferred needs are labelled as interpretations.
- Recommendations distinguish UI changes from CLI/API/instrumentation prerequisites,
  identify must-NOTs, and prioritize by sustainable-cadence time saved, safety, and
  implementation dependency.
- The research proposes measurable acceptance criteria and a phased implementation
  cut line without implementing product changes.
- Sparring performs sampled descent against the evidence and files a durable verdict;
  Master returns the research findings and verdict to the operator.

NOT THIS:
- No DuckTyper product implementation, render retry, new dependency, or provider spend.
- No single workflow that mixes daily production controls with development/debug controls.
- No self-graded claim that a perceptual workflow is friendly without operator evidence.
- No replacement of CLI automation with a UI-only path; the UI must expose and compose
  deterministic underlying operations rather than create a second source of truth.

CONTEXT:
- Operator directive, 2026-08-23, during DuckTyper 004 recovery.
- Start with committed handover `403f6e3` and the recovery branch audit/gate history.
- Inspect current Studio/preview/render CLI/Makefile surfaces and relevant SOW chains.
- Treat daily production as issue-first and sustainable-cadence critical; development
  machinery must not preempt or destabilize a production session.
