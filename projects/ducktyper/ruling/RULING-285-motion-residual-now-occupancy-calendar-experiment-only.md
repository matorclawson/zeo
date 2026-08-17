---
ruling: "285"
title: "Two operator intakes (2026-08-14) on the temporal-IR spec sequenced per the design document's own §10: the motion layer (Matérn-3/2 residual, no schema change) is chartered for immediate build; the occupancy calendar (reservation types, corridors, a schema-version bump) is chartered ONLY as the falsifying experiment in §10 -- the full calendar build is explicitly NOT authorized until that experiment's result is written up as a learning"
authority: master
scope: project:ducktyper
status: ACTIVE
supersedes:
requested_by: "intake/2026-08-14-ducktyper-motion-residual.md (pre-schema intake, no n: yet), intake/2026-08-14-ducktyper-temporal-ir-experiment.md (pre-schema intake, no n: yet)"
created: 2026-08-17
updated: 2026-08-17
landing_commit: self
binds: [motion-residual, temporal-ir-experiment]
binds-class: role
conformance: "motion-residual's next SOW builds only @sa/motion (Matérn residual, eases, path
  generation, clamping) with NO changes to @sa/episode-ir's schema; temporal-ir-experiment's next
  SOW builds ONLY the reservation types + conflict validator as a standalone, throwaway-if-failed
  probe, runs the two-elements-crossing scenario against a real model, and files its result as a
  learning -- it does not land a schema-version bump on ducktyper main regardless of outcome, and
  does not touch feat/54-arxiv"
genre: ruling
---

# RULING-285 — the operator's own sequencing, minted

## 0 — what happened

The operator delivered a full design document, "Temporal Placement in the DuckTyper IR," directly
in-session, together with two already-drafted intake files (`2026-08-14-ducktyper-motion-
residual.md`, `2026-08-14-ducktyper-temporal-ir-experiment.md`) and an instruction to file both
and dispatch subagents. Per this org's intake doctrine (`intake/README.md`), an intake's bytes are
the operator's own and a Master converts, never edits — both intakes are filed verbatim at
`intake/2026-08-14-*.md`, and the design document itself is filed verbatim as this project's
charter (`projects/ducktyper/sow/motion-residual/Charter-motion-residual-temporal-ir-spec.md`).

This ruling does exactly one thing: **it makes the document's own §10 sequencing binding**, so a
future stream seat reads a ruling, not just a design doc's prose, before deciding what it may
build.

## 1 — the ruling

**(a) The motion layer is chartered for immediate, full build.** `intake/2026-08-14-ducktyper-
motion-residual.md`'s own `DONE WHEN:` is the DoD: a fixture episode renders with per-element
residual on four channels at different lengthscales, two consecutive renders are byte-identical,
`make verify-full` is green from a fresh cache, and the operator's eye passes the render. This
work touches `@sa/motion` only. **It must not touch `@sa/episode-ir`'s schema** — the charter's
own §8 table is explicit that the calendar (not the motion layer) is the schema-version bump, and
conflating the two would smuggle an unreviewed schema change in under a "no schema change" ticket.

**(b) The occupancy calendar is chartered ONLY as the falsifying experiment named in the
charter's §10.** `intake/2026-08-14-ducktyper-temporal-ir-experiment.md`'s own `DONE WHEN:` is the
DoD: the conflicting authoring is refused by the builder and the model restages by timing or by
route; the same authoring under a static-`position` schema is shown to be accepted silently; a
weaker local model is tried; both results are written up as a learning. **This is explicitly not
authorization to build corridors, the motion layer's integration with the calendar, any renderer
change, or a real `SCHEMA_VERSION` bump on `@sa/episode-ir`.** Both intakes' own `NOT THIS:` lines
already say this; this ruling exists so a stream seat that reads only the board sees the fence too.

**(c) Why these bind as two separate charters rather than one.** The design document's own §10
argues this from first principles — the motion layer is "a few hundred lines with no schema
change" solving a problem every episode has *today*; the calendar "binds the moment the IR's
temporal model is touched" and "an IR schema bump for a failure mode you do not currently have is
exactly the kind of infrastructure work that absorbs capacity from shipping." Sequencing by
urgency, not by dependency, is the operator's own stated reasoning — recorded here so it survives
past this session's chat.

**(d) The experiment's pass/fail result governs nothing beyond itself, and does not need a second
ruling to be actionable.** If the experiment passes (the model reliably restages against the
reservation-only builder), that is evidence FOR eventually chartering the full calendar as its
own future intake — not an automatic green light. If it fails, that is evidence the field-blindness
premise this whole design rests on needs revisiting before more design work happens. Either
result is a `learnings/` entry, not a ruling amendment; a future intake re-opens the calendar
question if and when the operator wants to spend the schema-bump budget.

## 2 — what this does not decide

Whether `@sa/motion`'s eases/lengthscales ship as hardcoded defaults or are already wired through
a universe descriptor on first landing (the charter's own §8 constraint that motion-style presets
are brand facts, not engine constants, still applies — but whether the FIRST landing threads that
through completely or defers the descriptor-wiring to a fast-follow is an implementation call for
whichever stream builds it, not fixed here). Also not decided: which model(s) the experiment uses
beyond "a real model" and "a weaker/local model" per its own DoD — a stream seat picks concretely
available options (the corpus already has local Ollama reachable, used successfully by
`llmals-ls` this session) and records the choice in its own SOW.

— ducktyper Master (AGENT, RULING-206), 2026-08-17
