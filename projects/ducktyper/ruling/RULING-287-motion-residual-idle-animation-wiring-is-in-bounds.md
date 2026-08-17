---
ruling: "287"
title: "motion-residual-SOW-2's §F fork: wiring the new @sa/motion residual additively into
  packages/comic-primitives/src/characterKinematics.ts's applyIdleAnimation is IN BOUNDS for
  RULING-285(a)'s 'touches @sa/motion only' fence -- idle-sway composition is neither the
  @sa/episode-ir schema nor a renderer's collision/placement logic, the two things that fence
  actually names"
authority: master
scope: project:ducktyper
status: ACTIVE
supersedes:
requested_by: "motion-residual-SOW-2-matern-baked-channels.md §F (RULING-REQUESTED, filed by
  the motion-residual stream, options A/B/C named, no lean forced per doctrine)"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [motion-residual]
binds-class: role
conformance: "a follow-up motion-residual rev (or a fresh stream scoped to
  packages/comic-primitives + packages/comic-episodes, Master's implementation-detail call, not
  fixed here) may edit characterKinematics.ts's applyIdleAnimation body and thread whatever new
  prop/plumbing is needed through EpisodeComposition.tsx -> CharacterDispatcher ->
  ResolvedCharacter (SOW-2 §F already named the concrete gap: CharacterDispatcherProps has no
  actions field today, this is new plumbing) to compose the new Matern residual additively on
  top of, not replacing, the existing sine-wave sway -- still must not touch
  @sa/episode-ir's schema, still must not touch any calendar/reservation/corridor code
  (temporal-ir-experiment's separate lane), and the composition must remain additive (existing
  idle sway keeps working with the residual absent/disabled, not a hard replacement)"
genre: ruling
---

# RULING-287 — motion-residual-SOW-2 §F, decided: option (A)

## 0 — what happened

`motion-residual-SOW-2-matern-baked-channels.md` built everything RULING-285(a) authorized
(`MaternResidual`, four non-harmonic channels, hierarchical layer drift, envelope-correct
anticipation/overshoot eases, clamping, baking, caching, presets, the full charter §9 test
suite, a rendered fixture) and, correctly, did NOT unilaterally decide whether wiring the new
residual into a renderer package's existing idle-animation composition falls within its own
charter's "touches `@sa/motion` only" fence. It named the fork precisely, offered three options
(A: in bounds / B: out of bounds, separate intake / C: something else), built everything else
to completion regardless, and stopped there — exactly what `roles/agents/zeo-stream.md`'s "YOU
DO NOT RULE" and `claude-md/CLAUDE.md`'s SCOPE-REDUCTION PROHIBITION require.

## 1 — the ruling: option (A)

**Wiring the new residual into `characterKinematics.ts`'s `applyIdleAnimation`, additively, is
IN BOUNDS for the `motion-residual` charter.**

Reasoning: RULING-285(a)'s fence is stated in terms of two specific things — "must not touch
`@sa/episode-ir`'s schema" and (implicitly, per the charter's own §8 package-placement table)
must not become a calendar/reservation/corridor system, which is explicitly `@sa/episode-ir`'s
future territory, not `@sa/motion`'s. Idle-sway composition is neither. It is cosmetic
per-frame visual offset, driven purely by `frame`/`charId`/`charIndex` — SOW-2 §F confirms
`applyIdleAnimation` ALREADY imports from `@sa/motion` (`easeOutElastic`,
`easeOutSpringAnticipate`, `lerp`, `remap`) and composes a hand-rolled sway/breathe offset at
three real renderer dispatcher call sites, unconditionally, today, with zero IR involvement.
Composing the new residual on top of that existing pattern is the same shape of work already
happening in that file, using the same package boundary crossing (`@sa/motion` consumed by a
renderer) that already exists and is not itself in question.

This is also the literal point of building the motion layer at all: RULING-285(a)'s own DoD
(the intake's `DONE WHEN:`) requires "a fixture episode renders with per-element residual on
four channels at different lengthscales... the operator's eye passes the render." SOW-2's
already-rendered `981-fixture-matern-residual-channels` fixture, by its own honest admission
in §H, does NOT show the residual driving on-screen motion — it narrates the capability's
existence via code/terminal-output panels, the same shape `llmals-hud-eval`'s own fixture used
for the same reason. An operator's eye cannot pass a verdict on "does this residual read as
alive" without ever seeing a character actually move with it. Holding the wiring question OUT
of bounds would make RULING-285(a)'s own DoD structurally unsatisfiable without a second
ruling — which is not what RULING-285's own §2 anticipated when it left implementation-call
questions like this one open for "whichever stream builds it" to resolve.

## 2 — what this does not decide

**Whether this rev's own SOW gets amended/reopened, or a fresh stream is chartered separately,
to do the actual wiring work is Master's ordinary dispatch call, not fixed by this ruling** —
this ruling answers the SCOPE question (is it in bounds), not the SEQUENCING question (who
builds it, when). Also not decided: the exact plumbing shape (bake-once-per-render via
`calculateEpisodeMetadata`'s existing hook vs. a new sidecar file parallel to `.actions.json`)
— SOW-2 §F named both as live options; the implementing stream picks and states its reasoning,
same as RULING-285 §2 already delegated the eases/lengthscale-descriptor-wiring call.

**This does not reopen or widen RULING-285(b)'s fence on the calendar/temporal-ir-experiment
lane in any way** — that probe's own disposition (merge or not) is a separate question,
untouched by this ruling.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
